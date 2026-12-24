import 'dart:ui' as ui;

import 'package:flutter/services.dart' show SystemNavigator;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../core/backend_config.dart';
import '../../core/mendstead_mark.dart';
import '../../core/page_background.dart';
import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../announcements/announcement_card.dart';
import '../announcements/announcements_screen.dart';
import '../auth/auth_controller.dart';
import '../auth/auth_repository.dart';
import '../auth/profile_screen.dart';
import '../auth/user_avatar.dart';
import '../auth/user_role.dart';
import '../checklists/checklist_jobs_screen.dart';
import '../checklists/checklist_repository.dart';
import '../equipment/equipment_hub_screen.dart';
import '../equipment/equipment_repository.dart';
import '../feedback/feedback_inbox_screen.dart';
import '../feedback/report_problem_screen.dart';
import '../jobs/crew_repository.dart';
import '../jobs/job_detail_screen.dart';
import '../jobs/job_form_screen.dart';
import '../jobs/job_search.dart';
import '../jobs/job_status.dart';
import '../jobs/jobs_screen.dart';
import '../moisture/moisture_logs_screen.dart';
import '../moisture/today_weather_card.dart' show todayWeatherProvider;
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

/// The admin screens this person may open.
List<_AdminItem> _adminItems(AppUser user) => [
      if (user.role.canManageUsers || user.isPlatformAdmin)
        const _AdminItem('Manage Employees', 'Crew and roles',
            Icons.groups_outlined, ManageUsersScreen()),
      if (user.isPlatformAdmin)
        const _AdminItem('Companies', 'Sign up, owners',
            Icons.apartment_outlined, CompaniesScreen()),
      if (user.isPlatformAdmin && backendConfigured)
        const _AdminItem('Feedback', 'Problems, ideas',
            Icons.inbox_outlined, FeedbackInboxScreen()),
      if (user.role.canEditSettings || user.isPlatformAdmin)
        const _AdminItem('Settings', 'Account, lists',
            Icons.settings_outlined, SettingsScreen()),
    ];

List<List<_AdminItem>> _rowsOf(List<_AdminItem> items, int size) => [
      for (var i = 0; i < items.length; i += size)
        items.skip(i).take(size).toList(),
    ];

/// The buttons in the bottom bar that keep a place of their own. Menu isn't one:
/// it slides up over whichever is showing.
enum _Tab { home, jobs, newJob, logs }

/// The job form's name, so tapping "New job" again comes back to it.
const _newJobForm = 'new-job';

/// The bottom bar, and whatever it has open above it. The bar stays put: each
/// button keeps its own screens, so switching never loses your place.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _navigators = {
    for (final t in _Tab.values) t: GlobalKey<NavigatorState>(),
  };

  _Tab _tab = _Tab.home;

  /// Built the first time they're tapped, then kept.
  final _opened = {_Tab.home};
  bool _menuOpen = false;
  bool _newJobOpen = false;

  late final JobAlerts _alerts;

  NavigatorState? get _navigator => _navigators[_tab]!.currentState;

  @override
  void initState() {
    super.initState();
    _alerts = ref.read(jobAlertsProvider);
    // Tapping a job notification opens that job.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _alerts.attach((jobId) {
        if (!mounted) return;
        final screen = switch (jobId) {
          timeClockPayload => const MyHoursScreen(),
          newsPayload => const AnnouncementsScreen(),
          feedbackPayload => const FeedbackInboxScreen(),
          _ => JobDetailScreen(jobId: jobId),
        };
        // Something full screen is open (a photo, a signature): go on top of it.
        final root = Navigator.of(context);
        if (root.canPop()) {
          root.push(MaterialPageRoute<void>(builder: (_) => screen));
        } else {
          _open(screen);
        }
      });
    });
  }

  @override
  void dispose() {
    _alerts.detach();
    super.dispose();
  }

  /// Opens a screen above the bar, under the button that is lit.
  void _open(Widget screen) =>
      _navigator?.push(MaterialPageRoute<void>(builder: (_) => screen));

  void _show(_Tab tab) => setState(() {
        _tab = tab;
        _opened.add(tab);
      });

  void _select(_Tab tab) {
    if (tab == _tab) {
      // Tapped again: back to its first screen, but never past unsaved changes
      // that ask first, or a half-filled new job.
      _navigator?.popUntil(
        (r) =>
            r.isFirst ||
            r.settings.name == _newJobForm ||
            r.popDisposition == RoutePopDisposition.doNotPop,
      );
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    // The phone may have moved since Logs was last looked at.
    if (tab == _Tab.logs) ref.invalidate(todayWeatherProvider);
    _show(tab);
  }

  /// The job form, then the new job itself under Jobs.
  Future<void> _newJob() async {
    if (_newJobOpen) return _select(_Tab.newJob);
    final from = _tab;
    _newJobOpen = true;
    FocusManager.instance.primaryFocus?.unfocus();
    _show(_Tab.newJob);
    await WidgetsBinding.instance.endOfFrame;
    final id = await _navigators[_Tab.newJob]!.currentState?.push<String>(
          PageRouteBuilder<String>(
            settings: const RouteSettings(name: _newJobForm),
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
            pageBuilder: (_, _, _) =>
                const PageBackground(child: JobFormScreen()),
          ),
        );
    _newJobOpen = false;
    if (!mounted) return;
    if (id == null) {
      _show(from); // Backed out.
      return;
    }
    _show(_Tab.jobs);
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) _open(JobDetailScreen(jobId: id));
  }

  /// Android's back button: back one screen, then to Home, then out.
  void _back() {
    final navigator = _navigator;
    if (navigator != null && navigator.canPop()) {
      navigator.maybePop();
    } else if (_tab != _Tab.home) {
      _show(_Tab.home);
    } else {
      SystemNavigator.pop();
    }
  }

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

  Future<void> _openMenu(AppUser user) async {
    final navigator = _navigator;
    if (navigator == null) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _menuOpen = true);
    final action = await showModalBottomSheet<VoidCallback>(
      // Slides up above the bar, not over it.
      context: navigator.context,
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
                  leading: const Icon(Icons.flag_outlined),
                  title: const Text('Report a problem'),
                  onTap: () => Navigator.pop(
                    ctx,
                    () => _open(const ReportProblemScreen()),
                  ),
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
    if (!mounted) return;
    setState(() => _menuOpen = false);
    action?.call();
  }

  Widget _firstScreen(_Tab tab) => switch (tab) {
        _Tab.home => const _HomePage(),
        _Tab.jobs => const JobsScreen(),
        _Tab.newJob => const Scaffold(), // The form opens on top.
        _Tab.logs => const MoistureLogsScreen(),
      };

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const Scaffold();
    final colors = AppColors.of(context);

    bool lit(_Tab t) => !_menuOpen && _tab == t;
    final bar = <({IconData icon, String label, bool lit, VoidCallback onTap})>[
      (
        icon: Icons.home_outlined,
        label: 'Home',
        lit: lit(_Tab.home),
        onTap: () => _select(_Tab.home),
      ),
      (
        icon: Icons.work_outline,
        label: 'Jobs',
        lit: lit(_Tab.jobs),
        onTap: () => _select(_Tab.jobs),
      ),
      if (user.role.canQuickCreateJobs)
        (
          icon: Icons.add_circle_outline,
          label: 'New job',
          lit: lit(_Tab.newJob),
          onTap: _newJob,
        ),
      (
        icon: Icons.description_outlined,
        label: 'Logs',
        lit: lit(_Tab.logs),
        onTap: () => _select(_Tab.logs),
      ),
      (
        icon: Icons.menu,
        label: 'Menu',
        lit: _menuOpen,
        onTap: () => _openMenu(user),
      ),
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        // The back button is handled above, so the screens inside must not
        // tell the phone there is nothing to go back to.
        body: NotificationListener<NavigationNotification>(
          onNotification: (_) => true,
          // Several of these have a round button. Without this, they would
          // clash when a full-screen page opens.
          child: HeroMode(
            enabled: false,
            child: PageMargin(
              margin: 6,
              child: IndexedStack(
                index: _tab.index,
                sizing: StackFit.expand,
                children: [
                  for (final t in _Tab.values)
                    if (_opened.contains(t))
                      Navigator(
                        key: _navigators[t],
                        onGenerateRoute: (settings) => MaterialPageRoute<void>(
                          settings: settings,
                          builder: (_) => _firstScreen(t),
                        ),
                      )
                    else
                      const SizedBox.shrink(),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.bar,
            border: Border(top: BorderSide(color: colors.barBorder)),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 58,
              child: Row(
                children: [
                  for (final b in bar)
                    Expanded(
                      child: Semantics(
                        button: true,
                        selected: b.lit,
                        child: Material(
                          type: MaterialType.transparency,
                          child: InkWell(
                            onTap: () {
                              final menuWasOpen = _menuOpen;
                              if (menuWasOpen) _navigator?.pop();
                              // Menu tapped twice just closes it.
                              if (menuWasOpen && b.label == 'Menu') return;
                              b.onTap();
                            },
                            child: Center(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      b.icon,
                                      color: b.lit
                                          ? colors.teal
                                          : colors.textMuted,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      b.label,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: b.lit
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: b.lit
                                            ? colors.teal
                                            : colors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// What the Home button shows: search, today, and a way into everything.
class _HomePage extends ConsumerStatefulWidget {
  const _HomePage();

  @override
  ConsumerState<_HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<_HomePage> {
  String _query = '';
  bool _searching = false;

  void _open(Widget screen) => Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const Scaffold();
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();
    final jobs = ref.watch(jobsProvider).value ?? const <Job>[];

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
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: _query.trim().isEmpty
          ? _CaptureButton(onTap: () => quickCapture(context, ref))
          : null,
    );
  }

  Widget _header(AppUser user) {
    final colors = AppColors.of(context);
    final theme = Theme.of(context);
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(
              children: [
                const MendsteadMark(width: 34),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    user.companyName.isEmpty ? 'Mendstead' : user.companyName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: colors.text,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: _searching ? 'Close search' : 'Search jobs',
                  iconSize: 26,
                  color: colors.text,
                  icon: Icon(_searching ? Icons.close : Icons.search),
                  onPressed: () => setState(() {
                    _searching = !_searching;
                    _query = '';
                  }),
                ),
                const SizedBox(width: 6),
                SyncRing(
                  onTap: () => _open(const ProfileScreen()),
                  child: UserAvatar(user: user, radius: 19),
                ),
              ],
            ),
          ),
          if (_searching)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: JobSearchField(
                hint: 'Search jobs',
                bubble: true,
                autofocus: true,
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
        ],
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
          title: Text(
            job.clientName,
            style: urgent ? const TextStyle(color: emergencyColor) : null,
          ),
          subtitle: Text(
            urgent ? 'EMERGENCY • ${job.propertyAddress}' : job.propertyAddress,
          ),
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
    final people = admin.where((a) => a.screen is ManageUsersScreen);
    final company = admin.where((a) => a.screen is! ManageUsersScreen).toList();

    // The groups below Jobs. One with nothing in it for this person is left out.
    final groups = <(String, List<Widget>)>[
      (
        'On site',
        [
          _HomeTile(
            title: 'Photos',
            line1: _count(photoTotal, 'photo'),
            line2: unlabeled == 0 ? 'All labeled' : '$unlabeled without a room',
            onTap: () => _open(const PhotosHubScreen()),
          ),
          // Everyone can look; only the owner can add rooms.
          _HomeTile(
            title: 'Room Scanner',
            line1: _count(roomTotal, 'room'),
            line2: 'LiDAR and 3D plans',
            onTap: () => _open(const RoomScannerHubScreen()),
          ),
          // Owners open a job's checklist from the job itself.
          if (user.role != UserRole.owner)
            _HomeTile(
              title: 'Checklists',
              line1: '$openLists in progress',
              line2: stepsLeft == 0
                  ? 'All steps done'
                  : '${_count(stepsLeft, 'step')} left',
              onTap: () => _open(const ChecklistJobsScreen()),
            ),
          _HomeTile(
            title: 'Equipment',
            line1: '${equipmentOut.length} on site',
            line2: equipmentOut.isEmpty
                ? 'Air movers, dehumidifiers'
                : _count({for (final e in equipmentOut) e.jobId}.length, 'job'),
            onTap: () => _open(const EquipmentHubScreen()),
          ),
          _HomeTile(
            title: 'Selections',
            line1: _count(selectionTotal, 'selection'),
            line2: 'Flooring, tile, paint',
            onTap: () => _open(const SelectionsHubScreen()),
          ),
        ],
      ),
      (
        'Reports',
        [
          _HomeTile(
            title: 'Moisture Logs',
            line1: "Today's weather",
            line2: 'Readings by room',
            onTap: () => _open(const MoistureLogsScreen()),
          ),
          if (user.role.canExportEstimates)
            _HomeTile(
              title: 'Estimates',
              line1: 'Scope and quantities',
              line2: 'Coming soon',
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Estimates is coming soon')),
              ),
            ),
        ],
      ),
      (
        'Employees',
        [
          if (user.role.canSeeHours)
            _HomeTile(
              title: 'Hours',
              line1: 'Team hours',
              line2: 'Pay periods and rates',
              onTap: () => _open(const HoursScreen()),
            ),
          for (final a in people)
            _HomeTile(
              title: a.title,
              line1: a.subtitle,
              line2: 'Add or edit accounts',
              onTap: () => _open(a.screen),
            ),
        ],
      ),
    ];

    final list = ListView(
      // Can always be pulled down to sync, even when it all fits.
      physics: const AlwaysScrollableScrollPhysics(),
      // Room at the end so Quick Capture never covers the last row.
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 92),
      children: [
        _Welcome(name: user.displayName.trim()),
        const AnnouncementCard(),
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
        _HomeTile(
          title: 'Jobs',
          line1: _count(active.length, 'active job'),
          line2: emergencies > 0
              ? _count(emergencies, 'emergency', 'emergencies')
              : 'No emergencies',
          alert: emergencies > 0,
          big: true,
          onTap: () => _open(const JobsScreen()),
        ),
        for (final (title, tiles) in groups)
          if (tiles.isNotEmpty) ...[
            _SectionTitle(title),
            for (var i = 0; i < tiles.length; i += 2)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: tiles[i]),
                      // One left over gets the whole row.
                      if (i + 1 < tiles.length) ...[
                        const SizedBox(width: 12),
                        Expanded(child: tiles[i + 1]),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        if (company.isNotEmpty) ...[
          const _SectionTitle('Company'),
          for (final row in _rowsOf(company, 3))
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (i, a) in row.indexed) ...[
                      if (i > 0) const SizedBox(width: 12),
                      Expanded(
                        child:
                            _AdminTile(item: a, onTap: () => _open(a.screen)),
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ],
    );
    if (!backendConfigured) return list;
    return RefreshIndicator(
      onRefresh: () => ref.read(syncControllerProvider.notifier).syncNow(),
      child: list,
    );
  }
}

class _AdminItem {
  const _AdminItem(this.title, this.subtitle, this.icon, this.screen);
  final String title;
  final String subtitle;

  /// Shown in the menu only.
  final IconData icon;
  final Widget screen;
}

/// Quick Capture: a see-through gray camera button with a faint yellow glow.
class _CaptureButton extends StatelessWidget {
  const _CaptureButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final light = Theme.of(context).brightness == Brightness.light;
    return Tooltip(
      message: 'Quick Capture',
      child: DecoratedBox(
        decoration: ShapeDecoration(
          shape: const OvalBorder(),
          shadows: [
            // Outside only, so the glow doesn't fill in the see-through middle.
            BoxShadow(
              color: AppColors.yellow.withValues(alpha: light ? 0.5 : 0.28),
              blurRadius: 11,
              blurStyle: BlurStyle.outer,
            ),
          ],
        ),
        child: ClipOval(
          // Blurs what passes behind, so the camera always stands out.
          child: BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Material(
              color: colors.panelHigh.withValues(alpha: 0.4),
              shape: OvalBorder(
                side: BorderSide(color: colors.textMuted.withValues(alpha: 0.5)),
              ),
              child: InkWell(
                customBorder: const OvalBorder(),
                onTap: onTap,
                child: SizedBox(
                  width: 54,
                  height: 49,
                  child: Icon(
                    Icons.photo_camera_outlined,
                    size: 25,
                    color: colors.text,
                    semanticLabel: 'Quick Capture',
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// "Good morning," and the person's name, at the top of Home.
class _Welcome extends StatelessWidget {
  const _Welcome({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final theme = Theme.of(context);
    final hour = DateTime.now().hour;
    final greeting = hour >= 5 && hour < 12
        ? 'Good morning'
        : hour >= 12 && hour < 17
            ? 'Good afternoon'
            : 'Good evening';
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name.isEmpty ? greeting : '$greeting,',
            style: theme.textTheme.bodyLarge?.copyWith(color: colors.textMuted),
          ),
          if (name.isNotEmpty)
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: colors.text,
                fontWeight: FontWeight.w700,
              ),
            ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 10),
        child: Text(
          text,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.of(context).text,
                fontWeight: FontWeight.w700,
              ),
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
          title: Text(
            _count(count, 'active emergency job'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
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
    final colors = AppColors.of(context);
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
                    color: colors.accent,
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
                    color: colors.panelHigh,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    [
                      total == 0
                          ? 'No checklist steps'
                          : '$done of $total steps done',
                      _count(photos, 'photo'),
                    ].join(' • '),
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: OutlinedButton(
                    onPressed: onTap,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colors.text,
                      backgroundColor: colors.panelHigh,
                    ),
                    child: const Text('View job'),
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
    required this.line1,
    required this.line2,
    required this.onTap,
    this.alert = false,
    this.big = false,
  });

  final String title;
  final String line1;
  final String line2;

  /// Shows [line2] in red.
  final bool alert;

  /// For a tile with a row to itself.
  final bool big;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(big ? 16 : 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Shrinks long names instead of cutting them off.
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  title.toUpperCase(),
                  style: (big
                          ? theme.textTheme.titleLarge
                          : theme.textTheme.titleSmall)
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: 6),
              Text(line1, style: theme.textTheme.bodyMedium),
              Text(
                line2,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: alert ? colors.alert : colors.textMuted,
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
    final colors = AppColors.of(context);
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
                    ?.copyWith(color: colors.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
