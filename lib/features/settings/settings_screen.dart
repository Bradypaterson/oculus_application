import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/backend_config.dart';
import '../announcements/announcements_screen.dart';
import '../auth/auth_controller.dart';
import '../auth/change_password_dialog.dart';
import '../auth/profile_screen.dart';
import '../auth/user_avatar.dart';
import '../feedback/report_problem_screen.dart';
import 'company_settings.dart';
import 'customizations_screen.dart';
import 'form_settings_card.dart';
import 'pay_settings_card.dart';
import 'preference_cards.dart';
import 'settings_repository.dart';

/// Everyone: profile, password, light mode, units and notifications.
///
/// OWNERS ONLY, below that: pay periods, forms, and a way into Customizations
/// (job types, work types and checklists).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canEditLists =
        ref.watch(authControllerProvider).user?.role.canEditSettings ?? false;
    if (!canEditLists) {
      return Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _AccountCard(),
            AppearanceCard(),
            UnitsCard(),
            NotificationsCard(),
          ],
        ),
      );
    }
    final settings = ref.watch(settingsProvider);
    return settings.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _AccountCard(),
            const AppearanceCard(),
            const UnitsCard(),
            const NotificationsCard(),
            Text('$e'),
          ],
        ),
      ),
      data: (s) => _OwnerSettings(initial: s),
    );
  }
}

/// Who is signed in, and changing their own password.
class _AccountCard extends ConsumerWidget {
  const _AccountCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const SizedBox.shrink();
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            ListTile(
              leading: UserAvatar(user: user),
              title: Text(user.displayName),
              subtitle: Text(user.signInName),
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Profile'),
              subtitle: const Text('Photo, name, phone and email'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.key_outlined),
              title: const Text('Change password'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showDialog<void>(
                context: context,
                builder: (_) => const ChangePasswordDialog(),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.campaign_outlined),
              title: const Text('Announcements'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const AnnouncementsScreen(),
                ),
              ),
            ),
            if (backendConfigured)
              ListTile(
                leading: const Icon(Icons.flag_outlined),
                title: const Text('Report a problem'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ReportProblemScreen(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Owners: everyone's settings, plus pay periods, forms and customizations.
class _OwnerSettings extends ConsumerStatefulWidget {
  const _OwnerSettings({required this.initial});
  final CompanySettings initial;

  @override
  ConsumerState<_OwnerSettings> createState() => _OwnerSettingsState();
}

class _OwnerSettingsState extends ConsumerState<_OwnerSettings> {
  late CompanySettings _draft = widget.initial;
  bool _dirty = false;
  bool _saving = false;

  void _change(CompanySettings next) => setState(() {
        _draft = next;
        _dirty = true;
      });

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final settings = ref.read(settingsProvider);
    setState(() => _saving = true);
    try {
      // Only these two. The lists are edited on the Customizations screen.
      await ref.read(settingsProvider.notifier).save(
            (settings.value ?? _draft)
                .copyWith(pay: _draft.pay, forms: _draft.forms),
          );
      if (mounted) setState(() => _dirty = false);
      messenger.showSnackBar(const SnackBar(content: Text('Settings saved')));
    } on SettingsException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        actions: [
          TextButton(
            onPressed: (_dirty && !_saving) ? _save : null,
            child: _saving
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _AccountCard(),
          const AppearanceCard(),
          const UnitsCard(),
          const NotificationsCard(),
          PaySettingsCard(
            schedule: _draft.pay,
            onChanged: (v) => _change(_draft.copyWith(pay: v)),
          ),
          FormSettingsCard(
            forms: _draft.forms,
            onChanged: (v) => _change(_draft.copyWith(forms: v)),
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 16),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: const Icon(Icons.tune),
              title: const Text('Customizations'),
              subtitle: const Text('Job types, work types and checklists'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const CustomizationsScreen(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
