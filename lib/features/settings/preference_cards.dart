import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart' show Geolocator;
import 'package:material_ui/material_ui.dart';

import '../../core/light_mode.dart';
import '../../core/units.dart';
import '../auth/auth_controller.dart';
import '../notifications/job_alerts.dart';
import '../time/time_repository.dart';
import '../time/time_widgets.dart';
import 'preferences.dart';

/// Light or dark, for this phone. Changes as soon as it is tapped.
class AppearanceCard extends ConsumerWidget {
  const AppearanceCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final light = ref.watch(lightModeProvider);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: SwitchListTile(
        secondary: Icon(
          light ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
        ),
        title: const Text('Light mode'),
        subtitle: const Text('Easier to read in bright sun'),
        value: light,
        onChanged: (v) => ref.read(lightModeProvider.notifier).set(v),
      ),
    );
  }
}

/// Feet or metres, °C or °F. Saved as soon as it is tapped.
class UnitsCard extends ConsumerWidget {
  const UnitsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final prefs = ref.watch(preferencesProvider);
    final units = prefs.units;

    void save(Units next) => ref
        .read(preferencesProvider.notifier)
        .set(prefs.copyWith(units: next));

    Widget choice(
      String label,
      String first,
      String second,
      bool value,
      void Function(bool) onChanged,
    ) =>
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(label),
              const SizedBox(height: 6),
              SegmentedButton<bool>(
                segments: [
                  ButtonSegment(value: false, label: Text(first)),
                  ButtonSegment(value: true, label: Text(second)),
                ],
                selected: {value},
                onSelectionChanged: (s) => onChanged(s.first),
              ),
            ],
          ),
        );

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Units', style: theme.textTheme.titleMedium),
            choice(
              'Measurements',
              'Feet',
              'Metres',
              units.metric,
              (v) => save(Units(metric: v, fahrenheit: units.fahrenheit)),
            ),
            choice(
              'Temperature',
              '°C',
              '°F',
              units.fahrenheit,
              (v) => save(Units(metric: units.metric, fahrenheit: v)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Which job notifications this person gets on this phone.
class NotificationsCard extends ConsumerStatefulWidget {
  const NotificationsCard({super.key});

  @override
  ConsumerState<NotificationsCard> createState() => _NotificationsCardState();
}

class _NotificationsCardState extends ConsumerState<NotificationsCard> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // They may be coming back from turning it on in the phone's settings.
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.invalidate(alertsAllowedProvider),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _save(Preferences next) async {
    await ref.read(preferencesProvider.notifier).set(next);
    if (!mounted) return;
    final user = ref.read(authControllerProvider).user;
    if (user != null) await ref.read(jobAlertsProvider).refreshReminders(user);
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null || !JobAlerts.isSupported) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final prefs = ref.watch(preferencesProvider);
    final blocked = ref.watch(alertsAllowedProvider).value == false;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text('Notifications', style: theme.textTheme.titleMedium),
            ),
            if (blocked)
              ListTile(
                leading: Icon(Icons.notifications_off_outlined,
                    color: theme.colorScheme.error),
                title: const Text('Turned off on this phone'),
                subtitle: const Text('Tap to open settings and allow them.'),
                onTap: () => Geolocator.openAppSettings(),
              ),
            if (user.role.canManageJobs)
              SwitchListTile(
                title: const Text('New jobs'),
                subtitle: const Text('When someone creates a job'),
                value: prefs.newJobs,
                onChanged: (v) => _save(prefs.copyWith(newJobs: v)),
              ),
            SwitchListTile(
              title: const Text('Assigned to me'),
              subtitle: const Text("When you're put on a job"),
              value: prefs.assigned,
              onChanged: (v) => _save(prefs.copyWith(assigned: v)),
            ),
            SwitchListTile(
              title: const Text('Upcoming jobs'),
              subtitle: const Text("Before a job you're on starts"),
              value: prefs.reminders,
              onChanged: (v) => _save(prefs.copyWith(reminders: v)),
            ),
            if (user.role.canClockIn)
              SwitchListTile(
                title: const Text('Check-out reminder'),
                subtitle: Text("At ${formatTimeOfDay(ref.watch(payScheduleProvider).checkoutMinutes)} if you're still checked in"),
                value: prefs.checkout,
                onChanged: (v) => _save(prefs.copyWith(checkout: v)),
              ),
            SwitchListTile(
              title: const Text('Announcements'),
              subtitle: const Text('News about Mendstead'),
              value: prefs.news,
              onChanged: (v) => _save(prefs.copyWith(news: v)),
            ),
            if (prefs.reminders)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: DropdownButtonFormField<int>(
                  key: ValueKey(prefs.reminderMinutes),
                  initialValue: prefs.reminderMinutes,
                  decoration: const InputDecoration(
                    labelText: 'Remind me about upcoming jobs',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final e in reminderChoices.entries)
                      DropdownMenuItem(value: e.key, child: Text(e.value)),
                  ],
                  onChanged: (v) => v == null
                      ? null
                      : _save(prefs.copyWith(reminderMinutes: v)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
