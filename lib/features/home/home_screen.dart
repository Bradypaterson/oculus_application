import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../core/backend_config.dart';
import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../auth/auth_controller.dart';
import '../auth/auth_repository.dart';
import '../auth/profile_screen.dart';
import '../auth/user_avatar.dart';
import '../checklists/checklist_jobs_screen.dart';
import '../checklists/checklist_repository.dart';
import '../equipment/equipment_hub_screen.dart';
import '../equipment/equipment_repository.dart';
import '../jobs/crew_repository.dart';
import '../jobs/job_detail_screen.dart';
import '../jobs/job_form_screen.dart';
import '../jobs/job_search.dart';
import '../jobs/job_status.dart';
import '../jobs/jobs_screen.dart';
import '../moisture/moisture_logs_screen.dart';
import '../notifications/job_alerts.dart';
import '../photos/photo_repository.dart';
import '../photos/photos_hub_screen.dart';
import '../photos/quick_capture.dart';
import '../rooms/room_repository.dart';
import '../rooms/room_scanner_hub_screen.dart';
import '../selections/selection_repository.dart';
import '../selections/selections_hub_screen.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import '../settings/settings_screen.dart';
import '../sync/sync_controller.dart';
import '../sync/sync_indicator.dart';
import '../sync/sync_service.dart';
import '../time/hours_screen.dart';
import '../time/my_hours_screen.dart';
import '../time/time_clock_card.dart';
import '../users/companies_screen.dart';
import '../users/manage_users_screen.dart';

String _count(int n, String one, [String? many]) =>
    '$n ${n == 1 ? one : many ?? '${one}s'}';

/// The job to feature at the top of Home: one happening now, otherwise the
/// next one coming up. Uses the person's own jobs first. Owners and managers
/// with none of their own see the company's.
({Job job, bool now})? _featuredJob(
  List<Job> jobs,
  Set<String> mine, {
  required bool canSeeAll,
}) {
  ({Job job, bool now})? pick(Iterable<Job> from) {
    final time = DateTime.now();
    final open = from
        .where((j) => j.jobStatus != JobStatus.completed && j.startAt != null)
        .toList()
      ..sort((a, b) => a.startAt!.compareTo(b.startAt!));
    for (final j in open) {
      final end = j.endAt;
      if (!j.startAt!.isAfter(time) && end != null && end.isAfter(time)) {
        return (job: j, now: true);
      }
    }
    for (final j in open) {
      if (j.startAt!.isAfter(time)) return (job: j, now: false);
    }
    return null;
  }

  return pick(jobs.where((j) => mine.contains(j.id))) ??
      (canSeeAll ? pick(jobs) : null);
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _query = '';
  late final JobAlerts _alerts;

  @override
  void initState() {
    super.initState();
    _alerts = ref.read(jobAlertsProvider);
    // Tapping a job notification opens that job.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _alerts.attach((jobId) {
        if (!mounted) return;
        _open(jobId == timeClockPayload
            ? const MyHoursScreen()
            : JobDetailScreen(jobId: jobId));
      });
    });
  }

  @override
  void dispose() {
    _alerts.detach();
    super.dispose();
  }

  void _open(Widget screen) => Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => screen));

  /// Tries to upload first. If changes are still waiting (no signal), warns
  /// before signing out.
  Future<void> _signOut() async {
    if (backendConfigured) {
      await ref.read(syncControllerProvider.notifier).syncNow();
      final pending = await ref.read(syncServiceProvider).pendingCount();
      if (pending > 0 && mounted) {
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

  /// The admin screens this person may open.
  List<_AdminItem> _adminItems(AppUser user) => [
        if (user.role.canManageUsers || user.isPlatformAdmin)
          const _AdminItem('Manage Users', 'Crew and roles',
              Icons.groups_outlined, ManageUsersScreen()),
        if (user.isPlatformAdmin)
          const _AdminItem('Companies', 'Sign up, owners',
              Icons.apartment_outlined, CompaniesScreen()),
        if (user.role.canEditSettings || user.isPlatformAdmin)
          const _AdminItem('Settings', 'Account, lists',
              Icons.settings_outlined, SettingsScreen()),
      ];

  Future<void> _openMenu(AppUser user) async {
    final action = await showModalBottomSheet<VoidCallback>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: UserAvatar(user: user),
                title: Text(user.displayName),
                subtitle: Text(
                  [
                    // The platform admin sits above Owner, so only that shows.
                    user.isPlatformAdmin ? 'Platform admin' : user.role.label,
                    if (user.companyName.isNotEmpty) user.companyName,
                  ].join(' • '),
                ),
                onTap: () =>
                    Navigator.pop(ctx, () => _open(const ProfileScreen())),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Profile'),
                onTap: () =>
                    Navigator.pop(ctx, () => _open(const ProfileScreen())),
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Settings'),
                onTap: () =>
                    Navigator.pop(ctx, () => _open(const SettingsScreen())),
              ),
              ListTile(
                leading: const Icon(Icons.schedule),
                title: Text(user.role.canSeeHours ? 'Hours' : 'My hours'),
                onTap: () => Navigator.pop(
                  ctx,
                  () => _open(user.role.canSeeHours
                      ? const HoursScreen()
                      : const MyHoursScreen()),
                ),
              ),
              for (final a in _adminItems(user))
                if (a.screen is! SettingsScreen)
                  ListTile(
                    leading: Icon(a.icon),
                    title: Text(a.title),
                    onTap: () => Navigator.pop(ctx, () => _open(a.screen)),
                  ),
              if (backendConfigured)
                ListTile(
                  leading: const Icon(Icons.sync),
                  title: const Text('Sync now'),
                  onTap: () => Navigator.pop(
                    ctx,
                    () => ref.read(syncControllerProvider.notifier).syncNow(),
                  ),
                ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Sign out'),
                onTap: () => Navigator.pop(ctx, () => _signOut()),
              ),
            ],
          ),
        ),
      ),
    );
    if (mounted) action?.call();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const Scaffold();

    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();
    final jobs = ref.watch(jobsProvider).value ?? const <Job>[];

    final bar = <({IconData icon, String label, VoidCallback onTap})>[
      (icon: Icons.home, label: 'Home', onTap: () {}),
      (
        icon: Icons.work_outline,
        label: 'Jobs',
        onTap: () => _open(const JobsScreen()),
      ),
      if (user.role.canQuickCreateJobs)
        (icon: Icons.add_circle_outline, label: 'New job', onTap: _newJob),
      (
        icon: Icons.description_outlined,
        label: 'Logs',
        onTap: () => _open(const MoistureLogsScreen()),
      ),
      (icon: Icons.menu, label: 'Menu', onTap: () => _openMenu(user)),
    ];

    return Scaffold(
      body: Column(
        children: [
          _header(user),
          Expanded(
            child: _query.trim().isEmpty
                ? _dashboard(user, jobs, settings)
                : _results(jobs, settings),
          ),
        ],
      ),
      // Floats above the bottom bar. Out of the way while searching.
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _query.trim().isEmpty
          ? SizedBox(
              height: 40,
              child: FloatingActionButton.extended(
                tooltip: 'Add a photo to a job',
                backgroundColor: AppColors.yellow,
                foregroundColor: const Color(0xFF241D00),
                onPressed: () => quickCapture(context, ref),
                icon: const Icon(Icons.photo_camera_outlined, size: 18),
                label: const Text('Quick Capture'),
              ),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.panel,
        selectedItemColor: AppColors.teal,
        unselectedItemColor: AppColors.textMuted,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        // The others open on top of Home, so Home is always the lit one.
        currentIndex: 0,
        onTap: (i) => bar[i].onTap(),
        items: [
          for (final b in bar)
            BottomNavigationBarItem(icon: Icon(b.icon), label: b.label),
        ],
      ),
    );
  }

  /// The job form, then the new job itself.
  Future<void> _newJob() async {
    final id = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(builder: (_) => const JobFormScreen()),
    );
    if (id != null && mounted) _open(JobDetailScreen(jobId: id));
  }

  Widget _header(AppUser user) {
    final theme = Theme.of(context);
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.panel,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'OCULUS',
                          style: theme.textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        if (user.companyName.isNotEmpty)
                          Text(
                            user.companyName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: AppColors.textMuted),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const SyncIndicator(),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: JobSearchField(
                      hint: 'Search jobs',
                      onChanged: (v) => setState(() => _query = v),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Tooltip(
                    message: 'Profile',
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => _open(const ProfileScreen()),
                      child: UserAvatar(user: user),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Replaces the dashboard while something is typed in the search box.
  Widget _results(List<Job> jobs, CompanySettings settings) {
    final shown = jobs.where((j) => jobMatchesQuery(j, _query)).toList()
      ..sort((a, b) {
        final ua = settings.isUrgent(a.lossType);
        final ub = settings.isUrgent(b.lossType);
        if (ua != ub) return ua ? -1 : 1;
        return a.clientName.toLowerCase().compareTo(b.clientName.toLowerCase());
      });
    if (shown.isEmpty) return const Center(child: Text('No jobs match.'));
    return ListView.builder(
      itemCount: shown.length,
      itemBuilder: (_, i) {
        final job = shown[i];
        final urgent = settings.isUrgent(job.lossType);
        return ListTile(
          leading: Icon(
            urgent ? Icons.warning_amber_rounded : Icons.work_outline,
            color: urgent ? emergencyColor : AppColors.yellow,
          ),
          title: Text(job.clientName),
          subtitle: Text(job.propertyAddress),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _open(JobDetailScreen(jobId: job.id)),
        );
      },
    );
  }

  Widget _dashboard(AppUser user, List<Job> jobs, CompanySettings settings) {
    final mine = ref.watch(myJobIdsProvider).value ?? const <String>{};
    final progress = ref.watch(checklistProgressProvider).value ?? const {};
    final photos = ref.watch(photoStatsProvider).value ?? const {};
    final rooms = ref.watch(roomCountsProvider).value ?? const {};
    final equipmentOut = ref.watch(equipmentOutProvider).value ?? const [];
    final selections = ref.watch(selectionCountsProvider).value ?? const {};

    final active =
        jobs.where((j) => j.jobStatus != JobStatus.completed).toList();
    final emergencies =
        active.where((j) => settings.isUrgent(j.lossType)).length;

    var openLists = 0, stepsLeft = 0;
    for (final j in active) {
      final p = progress[j.id];
      if (p == null || p.done >= p.total) continue;
      openLists++;
      stepsLeft += p.total - p.done;
    }
    var photoTotal = 0, unlabeled = 0, roomTotal = 0, selectionTotal = 0;
    for (final j in jobs) {
      photoTotal += photos[j.id]?.total ?? 0;
      unlabeled += photos[j.id]?.unlabeled ?? 0;
      roomTotal += rooms[j.id] ?? 0;
      selectionTotal += selections[j.id] ?? 0;
    }

    final featured =
        _featuredJob(jobs, mine, canSeeAll: user.role.canManageJobs);
    final admin = _adminItems(user);

    final tiles = [
      _HomeTile(
        title: 'Jobs',
        icon: Icons.work_outline,
        color: AppColors.yellow,
        line1: _count(active.length, 'active job'),
        line2: emergencies > 0
            ? _count(emergencies, 'emergency', 'emergencies')
            : 'No emergencies',
        alert: emergencies > 0,
        onTap: () => _open(const JobsScreen()),
      ),
      _HomeTile(
        title: 'Checklists',
        icon: Icons.checklist,
        color: AppColors.yellow,
        line1: '$openLists in progress',
        line2: stepsLeft == 0
            ? 'All steps done'
            : '${_count(stepsLeft, 'step')} left',
        onTap: () => _open(const ChecklistJobsScreen()),
      ),
      _HomeTile(
        title: 'Photos',
        icon: Icons.photo_camera_outlined,
        color: AppColors.teal,
        line1: _count(photoTotal, 'photo'),
        line2: unlabeled == 0 ? 'All labeled' : '$unlabeled without a room',
        onTap: () => _open(const PhotosHubScreen()),
      ),
      // Everyone can look; only the owner can add rooms.
      _HomeTile(
        title: 'Room Scanner',
        icon: Icons.view_in_ar,
        color: AppColors.teal,
        line1: _count(roomTotal, 'room'),
        line2: 'LiDAR and 3D plans',
        onTap: () => _open(const RoomScannerHubScreen()),
      ),
      _HomeTile(
        title: 'Equipment',
        icon: Icons.air,
        color: AppColors.teal,
        line1: '${equipmentOut.length} on site',
        line2: equipmentOut.isEmpty
            ? 'Air movers, dehumidifiers'
            : _count({for (final e in equipmentOut) e.jobId}.length, 'job'),
        onTap: () => _open(const EquipmentHubScreen()),
      ),
      _HomeTile(
        title: 'Moisture Logs',
        icon: Icons.water_drop_outlined,
        color: AppColors.teal,
        line1: "Today's weather",
        line2: 'Readings coming soon',
        onTap: () => _open(const MoistureLogsScreen()),
      ),
      _HomeTile(
        title: 'Selections',
        icon: Icons.format_paint_outlined,
        color: AppColors.textMuted,
        line1: _count(selectionTotal, 'selection'),
        line2: 'Flooring, tile, paint',
        onTap: () => _open(const SelectionsHubScreen()),
      ),
      if (user.role.canSeeHours)
        _HomeTile(
          title: 'Hours',
          icon: Icons.schedule,
          color: AppColors.yellow,
          line1: 'Team hours',
          line2: 'Pay periods and rates',
          onTap: () => _open(const HoursScreen()),
        ),
      if (user.role.canExportEstimates)
        _HomeTile(
          title: 'Estimates',
          icon: Icons.request_quote_outlined,
          color: AppColors.textMuted,
          line1: 'Scope and quantities',
          line2: 'Coming soon',
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Estimates is coming soon')),
          ),
        ),
    ];

    return ListView(
      // Room at the end so Quick Capture never covers the last row.
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 72),
      children: [
        if (user.role.canClockIn) const TimeClockCard(),
        if (emergencies > 0) ...[
          _EmergencyBanner(
            count: emergencies,
            onTap: () => _open(const JobsScreen(emergenciesOnly: true)),
          ),
          const SizedBox(height: 12),
        ],
        if (featured != null) ...[
          _FeaturedJobCard(
            job: featured.job,
            now: featured.now,
            workType: settings.workTypeLabel(featured.job.lossType),
            done: progress[featured.job.id]?.done ?? 0,
            total: progress[featured.job.id]?.total ?? 0,
            photos: photos[featured.job.id]?.total ?? 0,
            onTap: () => _open(JobDetailScreen(jobId: featured.job.id)),
          ),
          const SizedBox(height: 16),
        ],
        const _SectionTitle('Quick actions'),
        for (var i = 0; i < tiles.length; i += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: tiles[i]),
                  const SizedBox(width: 12),
                  Expanded(
                    child: i + 1 < tiles.length
                        ? tiles[i + 1]
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        if (admin.isNotEmpty) ...[
          const SizedBox(height: 4),
          const _SectionTitle('Admin and company'),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, a) in admin.indexed) ...[
                  if (i > 0) const SizedBox(width: 12),
                  Expanded(
                    child: _AdminTile(item: a, onTap: () => _open(a.screen)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _AdminItem {
  const _AdminItem(this.title, this.subtitle, this.icon, this.screen);
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget screen;
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(color: AppColors.textMuted),
        ),
      );
}

class _EmergencyBanner extends StatelessWidget {
  const _EmergencyBanner({required this.count, required this.onTap});
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
        color: emergencyColor,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          dense: true,
          leading:
              const Icon(Icons.warning_amber_rounded, color: Colors.white),
          title: Text(
            _count(count, 'active emergency job'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          trailing: const Icon(Icons.chevron_right, color: Colors.white),
          onTap: onTap,
        ),
      );
}

class _FeaturedJobCard extends StatelessWidget {
  const _FeaturedJobCard({
    required this.job,
    required this.now,
    required this.workType,
    required this.done,
    required this.total,
    required this.photos,
    required this.onTap,
  });

  final Job job;
  final bool now;
  final String workType;
  final int done;
  final int total;
  final int photos;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget line(String label, String value) => Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '$label: ',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: value),
              ],
            ),
            style: theme.textTheme.bodyLarge,
          ),
        );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.yellow.withValues(alpha: 0.18),
            blurRadius: 14,
          ),
        ],
      ),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.yellow, width: 2),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${now ? 'CURRENT JOB' : 'NEXT JOB'} • '
                  '${workType.toUpperCase()}',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: AppColors.yellow,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                line('Address', job.propertyAddress),
                line('Client', job.clientName),
                line('When', formatJobRange(job.startAt, job.endAt)),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.panelHigh,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.assignment_outlined,
                          size: 18, color: AppColors.yellow),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          [
                            total == 0
                                ? 'No checklist steps'
                                : '$done of $total steps done',
                            _count(photos, 'photo'),
                          ].join(' • '),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: OutlinedButton.icon(
                    onPressed: onTap,
                    iconAlignment: IconAlignment.end,
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    label: const Text('View job'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.text,
                      backgroundColor: AppColors.panelHigh,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeTile extends StatelessWidget {
  const _HomeTile({
    required this.title,
    required this.icon,
    required this.color,
    required this.line1,
    required this.line2,
    required this.onTap,
    this.alert = false,
  });

  final String title;
  final IconData icon;
  final Color color;
  final String line1;
  final String line2;

  /// Shows [line2] in red.
  final bool alert;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: color, size: 26),
                  const SizedBox(width: 8),
                  Flexible(
                    // Shrinks long names instead of cutting them off.
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        title.toUpperCase(),
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(line1, style: theme.textTheme.bodyMedium),
              Text(
                line2,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: alert ? AppColors.alert : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdminTile extends StatelessWidget {
  const _AdminTile({required this.item, required this.onTap});
  final _AdminItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Column(
            children: [
              Icon(item.icon, color: AppColors.textMuted, size: 28),
              const SizedBox(height: 6),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  item.title.toUpperCase(),
                  style: theme.textTheme.labelLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Text(
                item.subtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: AppColors.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
