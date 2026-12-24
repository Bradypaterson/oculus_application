import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/units.dart';
import '../auth/auth_controller.dart';

/// How long before a job starts its reminder shows, in minutes.
const reminderChoices = <int, String>{
  30: '30 minutes before',
  60: '1 hour before',
  120: '2 hours before',
  1440: '1 day before',
};

/// One person's own choices on this phone.
class Preferences {
  const Preferences({
    this.units = const Units(),
    this.newJobs = true,
    this.assigned = true,
    this.reminders = true,
    this.checkout = true,
    this.news = true,
    this.reminderMinutes = 60,
  });

  final Units units;

  /// "A new job was created". Owners and managers only.
  final bool newJobs;

  /// "You were put on a job".
  final bool assigned;

  /// "Your job starts soon".
  final bool reminders;
  final int reminderMinutes;

  /// "You're still checked in". Employees and managers only.
  final bool checkout;

  /// Announcements about Mendstead.
  final bool news;

  Preferences copyWith({
    Units? units,
    bool? newJobs,
    bool? assigned,
    bool? reminders,
    int? reminderMinutes,
    bool? checkout,
    bool? news,
  }) =>
      Preferences(
        units: units ?? this.units,
        newJobs: newJobs ?? this.newJobs,
        assigned: assigned ?? this.assigned,
        reminders: reminders ?? this.reminders,
        reminderMinutes: reminderMinutes ?? this.reminderMinutes,
        checkout: checkout ?? this.checkout,
        news: news ?? this.news,
      );

  Map<String, dynamic> toJson() => {
        'metric': units.metric,
        'fahrenheit': units.fahrenheit,
        'new_jobs': newJobs,
        'assigned': assigned,
        'reminders': reminders,
        'reminder_minutes': reminderMinutes,
        'checkout': checkout,
        'news': news,
      };

  factory Preferences.fromJson(Map<String, dynamic> m) {
    final minutes = m['reminder_minutes'];
    return Preferences(
      units: Units(
        metric: m['metric'] == true,
        fahrenheit: m['fahrenheit'] == true,
      ),
      newJobs: m['new_jobs'] != false,
      assigned: m['assigned'] != false,
      reminders: m['reminders'] != false,
      checkout: m['checkout'] != false,
      news: m['news'] != false,
      reminderMinutes:
          minutes is int && reminderChoices.containsKey(minutes) ? minutes : 60,
    );
  }
}

final preferencesProvider =
    NotifierProvider<PreferencesController, Preferences>(
        PreferencesController.new);

final unitsProvider =
    Provider<Units>((ref) => ref.watch(preferencesProvider).units);

class PreferencesController extends Notifier<Preferences> {
  static const _store = FlutterSecureStorage();
  String? _userId;
  bool _changed = false;

  /// Finishes once the saved choices are loaded.
  Future<void> ready = Future.value();

  String get _key => 'preferences_$_userId';

  @override
  Preferences build() {
    _userId = ref.watch(authControllerProvider.select((s) => s.user?.id));
    _changed = false;
    if (_userId != null) ready = _load(_userId!);
    return const Preferences();
  }

  Future<void> _load(String userId) async {
    // Never set state while build() is still running.
    await Future<void>.value();
    try {
      final text = await _store.read(key: 'preferences_$userId');
      if (text == null || _userId != userId || _changed) return;
      state = Preferences.fromJson(jsonDecode(text) as Map<String, dynamic>);
    } catch (_) {
      // Unreadable: keep the defaults.
    }
  }

  Future<void> set(Preferences next) async {
    if (_userId == null) return;
    _changed = true;
    state = next;
    await _store.write(key: _key, value: jsonEncode(next.toJson()));
  }
}
