import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import '../../core/backend_config.dart';
import '../auth/auth_controller.dart';
import '../notifications/job_alerts.dart';
import '../settings/preferences.dart';

/// Who an announcement is for.
const Map<String, String> announcementAudiences = {
  'everyone': 'Everyone',
  'managers': 'Owners and managers',
  'owners': 'Owners',
};

/// A message from the platform admin to the people using Mendstead.
class Announcement {
  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.audience,
    required this.createdAt,
    this.companyId,
  });

  factory Announcement.fromRow(Map<String, dynamic> m) => Announcement(
        id: m['id'] as String,
        title: m['title'] as String,
        body: m['body'] as String? ?? '',
        audience: m['audience'] as String,
        companyId: m['company_id'] as String?,
        createdAt: DateTime.parse(m['created_at'] as String).toLocal(),
      );

  final String id;
  final String title;
  final String body;
  final String audience;

  /// Null means every company.
  final String? companyId;
  final DateTime createdAt;
}

class AnnouncementsState {
  const AnnouncementsState({
    this.all = const [],
    this.closed = const {},
    this.ready = false,
  });

  /// Newest first.
  final List<Announcement> all;

  /// The ones this person tapped away on Home.
  final Set<String> closed;

  /// Whether [closed] has been read from the phone yet.
  final bool ready;

  /// The one for Home, or null. Old news is left out, so someone new doesn't
  /// start with a pile of it.
  Announcement? get forHome {
    if (!ready) return null;
    final since = DateTime.now().subtract(const Duration(days: 14));
    for (final a in all) {
      if (a.createdAt.isAfter(since) && !closed.contains(a.id)) return a;
    }
    return null;
  }

  AnnouncementsState copyWith({
    List<Announcement>? all,
    Set<String>? closed,
    bool? ready,
  }) =>
      AnnouncementsState(
        all: all ?? this.all,
        closed: closed ?? this.closed,
        ready: ready ?? this.ready,
      );
}

final announcementsProvider =
    NotifierProvider<AnnouncementsController, AnnouncementsState>(
        AnnouncementsController.new);

/// Fetched after each sync. The server only sends what this person may see.
class AnnouncementsController extends Notifier<AnnouncementsState> {
  static const _store = FlutterSecureStorage();
  String? _userId;
  Set<String> _notified = {};
  Future<void> _loaded = Future.value();

  sb.SupabaseClient get _client => sb.Supabase.instance.client;

  @override
  AnnouncementsState build() {
    _userId = ref.watch(authControllerProvider.select((s) => s.user?.id));
    _notified = {};
    if (_userId != null) _loaded = _load(_userId!);
    return const AnnouncementsState();
  }

  Future<Set<String>> _ids(String key) async {
    try {
      final text = await _store.read(key: key);
      if (text != null) return (jsonDecode(text) as List).cast<String>().toSet();
    } catch (_) {
      // Unreadable: at worst one shows twice.
    }
    return {};
  }

  Future<void> _load(String userId) async {
    final closed = await _ids('announcements_closed_$userId');
    final notified = await _ids('announcements_notified_$userId');
    if (_userId != userId) return;
    _notified = notified;
    state = state.copyWith(closed: closed, ready: true);
  }

  /// Gets the latest, and notifies about any that are new to this phone.
  /// Throws when they can't be fetched.
  Future<void> refresh() async {
    final userId = _userId;
    if (!backendConfigured || userId == null) return;
    await _loaded;
    final rows = await _client
        .from('announcements')
        .select('id, title, body, audience, company_id, created_at')
        .isFilter('removed_at', null)
        .order('created_at', ascending: false)
        .limit(50);
    if (_userId != userId) return; // Signed out in the meantime.
    final all = [for (final r in rows) Announcement.fromRow(r)];
    state = state.copyWith(all: all);
    await _notify(userId, all);
  }

  Future<void> _notify(String userId, List<Announcement> all) async {
    final fresh = [for (final a in all) if (!_notified.contains(a.id)) a];
    if (fresh.isEmpty) return;
    // Remembered first, so a second sync can't show them again.
    _notified = {for (final a in all) a.id};
    await _store.write(
      key: 'announcements_notified_$userId',
      value: jsonEncode(_notified.toList()),
    );
    final user = ref.read(authControllerProvider).user;
    if (user == null || user.id != userId || user.isPlatformAdmin) return;
    await ref.read(preferencesProvider.notifier).ready;
    if (!ref.read(preferencesProvider).news) return;
    final since = DateTime.now().subtract(const Duration(days: 3));
    for (final a in fresh.where((a) => a.createdAt.isAfter(since)).take(3)) {
      await ref
          .read(jobAlertsProvider)
          .showNews(id: a.id, title: a.title, body: a.body);
    }
  }

  /// Tapped away on Home. It stays under Settings > Announcements.
  Future<void> close(String id) async {
    final userId = _userId;
    if (userId == null) return;
    state = state.copyWith(closed: {...state.closed, id});
    try {
      await _store.write(
        key: 'announcements_closed_$userId',
        value: jsonEncode(state.closed.toList()),
      );
    } catch (_) {
      // It just comes back next time.
    }
  }

  /// Platform admin only. The server refuses anyone else.
  Future<void> send({
    required String title,
    required String body,
    required String audience,
    String? companyId,
  }) async {
    await _client.from('announcements').insert({
      'title': title,
      'body': body,
      'audience': audience,
      'company_id': companyId,
    });
    await _refreshQuietly();
  }

  /// Platform admin only. Takes it off everyone's phone at their next sync.
  Future<void> takeDown(String id) async {
    await _client
        .from('announcements')
        .update({'removed_at': DateTime.now().toUtc().toIso8601String()})
        .eq('id', id);
    state = state.copyWith(
      all: [for (final a in state.all) if (a.id != id) a],
    );
  }

  /// It was sent either way, so a failed refresh must not look like a failure.
  Future<void> _refreshQuietly() async {
    try {
      await refresh();
    } catch (_) {}
  }

  /// After a sync. Never throws.
  Future<void> afterSync() => _refreshQuietly();
}
