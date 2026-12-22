import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import '../../core/backend_config.dart';
import '../auth/auth_controller.dart';
import '../auth/user_role.dart';
import '../users/user_admin_repository.dart';
import 'pay_period.dart';

class HoursException implements Exception {
  const HoursException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// One person's shifts in a pay period, and all their rates.
class PersonHours {
  const PersonHours({
    required this.id,
    required this.name,
    required this.shifts,
    required this.rates,
    this.role,
  });

  final String id;
  final String name;

  /// Null if their account no longer exists.
  final UserRole? role;

  /// Oldest first.
  final List<Shift> shifts;
  final List<PayRate> rates;

  int get minutes => totalMinutes(shifts);
  bool get checkedIn => shifts.any((s) => s.end == null);
  ({double amount, bool missingRate}) get pay => payFor(shifts, rates);
  int minutesOn(DateTime day) => totalMinutes(shifts.where((s) => s.day == day));
}

final hoursRepositoryProvider =
    Provider<HoursRepository>((ref) => HoursRepository(ref));

/// Everyone's hours in one pay period. Owners only (the server checks).
///
/// Always read from the server and never saved on the phone, because it holds
/// what people are paid.
final companyHoursProvider = FutureProvider.autoDispose
    .family<List<PersonHours>, PayPeriod>((ref, period) {
  final companyId =
      ref.watch(authControllerProvider.select((s) => s.user?.companyId)) ?? '';
  return ref.watch(hoursRepositoryProvider).load(companyId, period);
});

class HoursRepository {
  HoursRepository(this._ref);
  final Ref _ref;

  static const _page = 1000; // the most the server returns at once

  sb.SupabaseClient get _client {
    if (!backendConfigured) {
      throw const HoursException(
          'Hours need Supabase. Run the app with your keys.');
    }
    return sb.Supabase.instance.client;
  }

  Future<List<PersonHours>> load(String companyId, PayPeriod period) =>
      _guard(() async {
        final members = await _ref
            .read(userAdminRepositoryProvider)
            .listMembers(companyId: companyId);

        final rows = <Map<String, dynamic>>[];
        while (true) {
          final page = await _client
              .from('time_entries')
              .select()
              .eq('company_id', companyId)
              .isFilter('deleted_at', null)
              .gte('clock_in_at', period.start.toUtc().toIso8601String())
              .lt('clock_in_at', period.end.toUtc().toIso8601String())
              .order('clock_in_at')
              .order('id')
              .range(rows.length, rows.length + _page - 1);
          rows.addAll(page);
          if (page.length < _page) break;
        }

        final rates = await _rates(companyId);

        final shifts = <String, List<Shift>>{};
        final names = <String, String>{};
        for (final r in rows) {
          final userId = r['user_id'] as String;
          names[userId] = r['display_name'] as String;
          shifts.putIfAbsent(userId, () => []).add(_shift(r));
        }

        final people = <PersonHours>[
          for (final m in members)
            // Owners don't check in. Deactivated people only show if they
            // worked in this period.
            if (shifts.containsKey(m.id) ||
                (m.active && m.role != UserRole.owner && !m.isPlatformAdmin))
              PersonHours(
                id: m.id,
                name: m.displayName,
                role: m.role,
                shifts: shifts[m.id] ?? const [],
                rates: rates[m.id] ?? const [],
              ),
        ];
        final known = {for (final m in members) m.id};
        for (final e in shifts.entries) {
          if (known.contains(e.key)) continue;
          people.add(PersonHours(
            id: e.key,
            name: names[e.key]!,
            shifts: e.value,
            rates: rates[e.key] ?? const [],
          ));
        }
        people.sort(
            (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
        return people;
      });

  /// Everyone who has worked on one job, with only their shifts on it.
  Future<List<PersonHours>> loadJob(String companyId, String jobId) =>
      _guard(() async {
        final rows = <Map<String, dynamic>>[];
        while (true) {
          final page = await _client
              .from('time_entries')
              .select()
              .eq('company_id', companyId)
              .eq('job_id', jobId)
              .isFilter('deleted_at', null)
              .order('clock_in_at')
              .order('id')
              .range(rows.length, rows.length + _page - 1);
          rows.addAll(page);
          if (page.length < _page) break;
        }
        if (rows.isEmpty) return const <PersonHours>[];

        final rates = await _rates(companyId);
        final shifts = <String, List<Shift>>{};
        final names = <String, String>{};
        for (final r in rows) {
          final userId = r['user_id'] as String;
          names[userId] = r['display_name'] as String;
          shifts.putIfAbsent(userId, () => []).add(_shift(r));
        }
        return [
          for (final e in shifts.entries)
            PersonHours(
              id: e.key,
              name: names[e.key]!,
              shifts: e.value,
              rates: rates[e.key] ?? const [],
            ),
        ]..sort((a, b) => b.minutes.compareTo(a.minutes));
      });

  Future<Map<String, List<PayRate>>> _rates(String companyId) async {
    final rows = await _client
        .from('pay_rates')
        .select('user_id, hourly_rate, effective_from')
        .eq('company_id', companyId);
    final out = <String, List<PayRate>>{};
    for (final r in rows) {
      out.putIfAbsent(r['user_id'] as String, () => []).add(PayRate(
            double.parse('${r['hourly_rate']}'),
            DateTime.parse(r['effective_from'] as String),
          ));
    }
    return out;
  }

  static Shift _shift(Map<String, dynamic> r) => Shift(
        id: r['id'] as String,
        userId: r['user_id'] as String,
        start: _time(r['clock_in_at'])!,
        end: _time(r['clock_out_at']),
        endTyped: r['out_typed'] == true,
        edited: r['edited_by'] != null,
        sentAt: _time(r['received_at']),
        jobId: r['job_id'] as String?,
      );

  /// Adds a shift or corrects one. [end] may only be null for someone who is
  /// still checked in.
  Future<void> saveShift({
    required String id,
    required String userId,
    required DateTime start,
    required DateTime? end,
    required String? jobId,
  }) =>
      _guard(() => _client.rpc<void>('owner_save_time_entry', params: {
            'p_id': id,
            'p_user': userId,
            'p_in': start.toUtc().toIso8601String(),
            'p_out': end?.toUtc().toIso8601String(),
            'p_job': jobId,
          }));

  Future<void> deleteShift(String id) => _guard(() =>
      _client.rpc<void>('owner_delete_time_entry', params: {'p_id': id}));

  /// [from] is the first day the rate counts. Earlier days keep the old rate.
  Future<void> setRate({
    required String companyId,
    required String userId,
    required double hourly,
    required DateTime from,
  }) =>
      _guard(() => _client.from('pay_rates').upsert(
            {
              'company_id': companyId,
              'user_id': userId,
              'hourly_rate': hourly.toStringAsFixed(2),
              'effective_from': isoDate(from),
            },
            onConflict: 'company_id,user_id,effective_from',
          ));

  static DateTime? _time(Object? v) =>
      v == null ? null : DateTime.parse(v as String).toLocal();

  Future<T> _guard<T>(Future<T> Function() work) async {
    try {
      return await work();
    } on HoursException {
      rethrow;
    } on UserAdminException catch (e) {
      throw HoursException(e.message);
    } on sb.PostgrestException catch (e) {
      throw HoursException(e.message);
    } catch (_) {
      throw const HoursException("Can't reach the server. Check your connection.");
    }
  }
}
