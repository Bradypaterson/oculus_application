import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/backend_config.dart';
import '../sync/sync_controller.dart';
import '../sync/sync_indicator.dart';
import '../sync/sync_service.dart';
import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../auth/auth_controller.dart';
import '../auth/auth_repository.dart';
import '../auth/change_password_dialog.dart';
import '../auth/user_role.dart';
import '../checklists/checklist_jobs_screen.dart';
import '../jobs/job_status.dart';
import '../jobs/jobs_screen.dart';
import '../photos/photos_hub_screen.dart';
import '../rooms/room_scanner_hub_screen.dart';
import '../selections/selections_hub_screen.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import '../settings/settings_screen.dart';
import '../users/companies_screen.dart';
import '../users/manage_users_screen.dart';

class _Tile {
  const _Tile(this.title, this.icon, {this.visibleTo, this.builder});
  final String title;
  final IconData icon;

  /// null = everyone. Otherwise a test on the signed-in user.
  final bool Function(AppUser user)? visibleTo;
  final Widget Function()? builder;
}

final _tiles = <_Tile>[
  _Tile('Jobs', Icons.work_outline, builder: () => const JobsScreen()),
  _Tile('Checklists', Icons.checklist,
      builder: () => const ChecklistJobsScreen()),
  _Tile('Photos', Icons.photo_camera_outlined,
      builder: () => const PhotosHubScreen()),
  _Tile('Selections', Icons.format_paint_outlined,
      builder: () => const SelectionsHubScreen()),
  const _Tile('Moisture Logs', Icons.water_drop_outlined),
  _Tile('Room Scanner', Icons.square_foot,
      visibleTo: (u) => u.role.canManageJobs,
      builder: () => const RoomScannerHubScreen()),
  _Tile('Estimates', Icons.request_quote_outlined,
      visibleTo: (u) => u.role.canExportEstimates),
  _Tile('Rate Presets', Icons.tune, visibleTo: (u) => u.role.canEditRates),
  _Tile(
    'Manage Users',
    Icons.admin_panel_settings_outlined,
    visibleTo: (u) => u.role.canManageUsers || u.isPlatformAdmin,
    builder: () => const ManageUsersScreen(),
  ),
  _Tile(
    'Settings',
    Icons.settings_outlined,
    visibleTo: (u) => u.role.canEditSettings,
    builder: () => const SettingsScreen(),
  ),
  _Tile(
    'Companies',
    Icons.business,
    visibleTo: (u) => u.isPlatformAdmin,
    builder: () => const CompaniesScreen(),
  ),
];

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  /// Tries to upload first. If changes are still waiting (no signal), warns
  /// before signing out.
  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    if (backendConfigured) {
      await ref.read(syncControllerProvider.notifier).syncNow();
      final pending = await ref.read(syncServiceProvider).pendingCount();
      if (pending > 0 && context.mounted) {
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Changes not uploaded'),
            content: Text(
              '$pending change${pending == 1 ? '' : 's'} on this phone '
              "haven't reached the cloud yet. Signing out now keeps them on the "
              'phone, but they only upload after you sign back in with this '
              'company. Sign out anyway?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Stay signed in'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Sign out'),
              ),
            ],
          ),
        );
        if (ok != true) return;
      }
    }
    await ref.read(authControllerProvider.notifier).signOut();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user!;
    final theme = Theme.of(context);
    final visible =
        _tiles.where((t) => t.visibleTo == null || t.visibleTo!(user)).toList();

    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();
    final allJobs = ref.watch(jobsProvider).value ?? const <Job>[];
    final emergencies = allJobs
        .where((j) =>
            settings.isUrgent(j.lossType) && j.jobStatus != JobStatus.completed)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Oculus'),
        actions: [
          const SyncIndicator(),
          if (user.role == UserRole.owner || user.isPlatformAdmin)
            IconButton(
              tooltip: 'Change password',
              icon: const Icon(Icons.key_outlined),
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => const ChangePasswordDialog(),
              ),
            ),
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: () => _signOut(context, ref),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Welcome, ${user.displayName}',
              style: theme.textTheme.headlineSmall),
          if (user.companyName.isNotEmpty)
            Text(user.companyName, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              // The platform admin sits above Owner, so only that shows.
              Chip(
                label: Text(
                  user.isPlatformAdmin ? 'Platform admin' : user.role.label,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (emergencies > 0)
            Card(
              color: emergencyColor,
              margin: const EdgeInsets.only(bottom: 16),
              child: ListTile(
                leading: const Icon(Icons.warning_amber_rounded,
                    color: Colors.white),
                title: Text(
                  emergencies == 1
                      ? '1 active emergency job'
                      : '$emergencies active emergency jobs',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: const Text(
                  'Tap to view',
                  style: TextStyle(color: Colors.white70),
                ),
                trailing: const Icon(Icons.chevron_right, color: Colors.white),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const JobsScreen(emergenciesOnly: true),
                  ),
                ),
              ),
            ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              for (final t in visible)
                Card(
                  child: InkWell(
                    onTap: () {
                      if (t.builder != null) {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => t.builder!()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${t.title} is coming soon')),
                        );
                      }
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(t.icon,
                            size: 40, color: theme.colorScheme.primary),
                        const SizedBox(height: 8),
                        Text(t.title, textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
