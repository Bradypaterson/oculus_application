import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import 'package:uuid/uuid.dart';

import '../../core/app_version.dart';
import '../../core/backend_config.dart';
import '../auth/auth_controller.dart';
import '../auth/auth_repository.dart';
import '../notifications/job_alerts.dart';

/// Private storage bucket for the pictures people attach.
const _bucket = 'feedback';

/// Something written on a report after it was sent.
class FeedbackMessage {
  const FeedbackMessage({
    required this.body,
    required this.fromAdmin,
    required this.createdAt,
  });

  factory FeedbackMessage.fromRow(Map<String, dynamic> m) => FeedbackMessage(
        body: m['body'] as String,
        fromAdmin: m['from_admin'] == true,
        createdAt: DateTime.parse(m['created_at'] as String).toLocal(),
      );

  final String body;

  /// True when the platform admin wrote it.
  final bool fromAdmin;
  final DateTime createdAt;
}

/// One "Report a problem" and what was written on it since.
class FeedbackReport {
  const FeedbackReport({
    required this.id,
    required this.isIdea,
    required this.area,
    required this.note,
    required this.appVersion,
    required this.phone,
    required this.personName,
    required this.personRole,
    required this.companyName,
    required this.createdAt,
    this.screenshotPath,
    this.doneAt,
    this.messages = const [],
  });

  factory FeedbackReport.fromRow(Map<String, dynamic> m) => FeedbackReport(
        id: m['id'] as String,
        isIdea: m['kind'] == 'idea',
        area: m['area'] as String? ?? '',
        note: m['note'] as String,
        appVersion: m['app_version'] as String? ?? '',
        phone: m['phone'] as String? ?? '',
        personName: m['person_name'] as String? ?? '',
        personRole: m['person_role'] as String? ?? '',
        companyName: m['company_name'] as String? ?? '',
        screenshotPath: m['screenshot_path'] as String?,
        createdAt: DateTime.parse(m['created_at'] as String).toLocal(),
        doneAt: m['done_at'] == null
            ? null
            : DateTime.parse(m['done_at'] as String).toLocal(),
        messages: [
          for (final x in m['feedback_messages'] as List? ?? const [])
            FeedbackMessage.fromRow(x as Map<String, dynamic>),
        ]..sort((a, b) => a.createdAt.compareTo(b.createdAt)),
      );

  final String id;
  final bool isIdea;
  final String area;
  final String note;
  final String appVersion;
  final String phone;
  final String personName;
  final String personRole;
  final String companyName;
  final String? screenshotPath;
  final DateTime createdAt;
  final DateTime? doneAt;

  /// Oldest first.
  final List<FeedbackMessage> messages;

  bool get isDone => doneAt != null;
}

final feedbackRepositoryProvider =
    Provider<FeedbackRepository>((ref) => FeedbackRepository());

/// Sending a report. People see their own again under "My reports"; only the
/// platform admin sees everyone's.
class FeedbackRepository {
  sb.SupabaseClient get _client => sb.Supabase.instance.client;

  /// Uploads the picture and gives its place in storage, for [send].
  Future<String> uploadScreenshot(AppUser user, String filePath) async {
    final ext = p.extension(filePath).toLowerCase();
    final type = switch (ext) {
      '.png' => 'image/png',
      '.webp' => 'image/webp',
      '.heic' => 'image/heic',
      _ => 'image/jpeg',
    };
    final path = '${user.companyId}/${user.id}/${const Uuid().v4()}'
        '${type == 'image/jpeg' ? '.jpg' : ext}';
    await _client.storage.from(_bucket).upload(
          path,
          File(filePath),
          fileOptions: sb.FileOptions(contentType: type),
        );
    return path;
  }

  /// The server adds who sent it, their company and the time.
  Future<void> send({
    required bool isIdea,
    required String area,
    required String note,
    String? screenshotPath,
  }) =>
      _client.from('feedback').insert({
        'kind': isIdea ? 'idea' : 'problem',
        'area': area,
        'note': note,
        'screenshot_path': screenshotPath,
        'app_version': appVersion,
        'phone': _phone(),
      });

  static String _phone() {
    if (kIsWeb) return 'Web';
    final text = '${Platform.operatingSystem} '
        '${Platform.operatingSystemVersion}';
    return text.length > 200 ? text.substring(0, 200) : text;
  }
}

/// Null until the first load.
final feedbackInboxProvider =
    NotifierProvider<FeedbackInbox, List<FeedbackReport>?>(FeedbackInbox.new);

/// The picture on a report.
final feedbackScreenshotProvider =
    FutureProvider.autoDispose.family<Uint8List, String>(
  (ref, path) =>
      sb.Supabase.instance.client.storage.from(_bucket).download(path),
);

/// Newest first. The platform admin gets every report from every company, and
/// everyone else gets only their own. The server decides.
class FeedbackInbox extends Notifier<List<FeedbackReport>?> {
  static const _store = FlutterSecureStorage();
  AppUser? _user;

  sb.SupabaseClient get _client => sb.Supabase.instance.client;

  @override
  List<FeedbackReport>? build() {
    ref.watch(authControllerProvider.select((s) => s.user?.id));
    _user = ref.read(authControllerProvider).user;
    return null;
  }

  /// Throws when the reports can't be fetched.
  Future<void> refresh() async {
    final user = _user;
    if (!backendConfigured || user == null) return;
    final rows = await _client
        .from('feedback')
        .select('*, feedback_messages(body, from_admin, created_at)')
        .order('created_at', ascending: false)
        .limit(300);
    if (_user?.id != user.id) return; // Signed out in the meantime.
    final all = [for (final r in rows) FeedbackReport.fromRow(r)];
    state = all;
    await _notify(user, all);
  }

  /// After a sync. Never throws.
  Future<void> afterSync() async {
    try {
      await refresh();
    } catch (_) {}
  }

  /// Tells the platform admin about new reports and answers, and everyone else
  /// about replies and resolved reports.
  Future<void> _notify(AppUser user, List<FeedbackReport> all) async {
    if (all.isEmpty) return;
    final key = 'feedback_seen_${user.id}';
    final seen = DateTime.tryParse(await _store.read(key: key) ?? '');
    var newest = all.first.createdAt;
    for (final r in all) {
      for (final at in [
        r.createdAt,
        ?r.doneAt,
        for (final m in r.messages) m.createdAt,
      ]) {
        if (at.isAfter(newest)) newest = at;
      }
    }
    if (seen != null && !newest.isAfter(seen)) return;
    // Remembered first, so a second sync can't show them again.
    await _store.write(key: key, value: newest.toUtc().toIso8601String());
    // First time on this phone: old news isn't news.
    if (seen == null && !user.isPlatformAdmin) return;

    bool fresh(DateTime at) => seen == null || at.isAfter(seen);
    final news = <({String title, String body})>[];
    for (final r in all) {
      if (user.isPlatformAdmin) {
        if (!r.isDone && fresh(r.createdAt)) {
          news.add((
            title: r.isIdea
                ? 'New idea from ${r.personName}'
                : '${r.personName} reported a problem',
            body: r.note,
          ));
        }
      } else if (r.doneAt != null && fresh(r.doneAt!)) {
        news.add((title: 'Your report was resolved', body: r.note));
      }
      for (final m in r.messages) {
        if (m.fromAdmin == user.isPlatformAdmin || !fresh(m.createdAt)) {
          continue;
        }
        news.add((
          title: m.fromAdmin
              ? 'Mendstead replied to your report'
              : '${r.personName} replied',
          body: m.body,
        ));
      }
    }
    if (news.isEmpty) return;
    await ref.read(jobAlertsProvider).showFeedback(
          title: news.length == 1
              ? news.first.title
              : user.isPlatformAdmin
                  ? '${news.length} new things in Feedback'
                  : '${news.length} updates on your reports',
          body: news.first.body,
        );
  }

  /// Either side writes on a report. Someone writing on their own resolved
  /// report opens it again.
  Future<void> reply(String reportId, String text) async {
    await _client
        .from('feedback_messages')
        .insert({'feedback_id': reportId, 'body': text});
    await afterSync();
  }

  /// Platform admin only.
  Future<void> setDone(FeedbackReport r, {required bool done}) async {
    await _client.from('feedback').update({
      'done_at': done ? DateTime.now().toUtc().toIso8601String() : null,
    }).eq('id', r.id);
    await afterSync();
  }

  /// Platform admin only. Also deletes its picture and messages.
  Future<void> delete(FeedbackReport r) async {
    final path = r.screenshotPath;
    if (path != null) await _client.storage.from(_bucket).remove([path]);
    await _client.from('feedback').delete().eq('id', r.id);
    state = [for (final x in state ?? const <FeedbackReport>[]) if (x.id != r.id) x];
  }
}
