import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../auth/auth_controller.dart';
import '../checklists/checklist_repository.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import 'job_calendar_view.dart';
import 'crew_repository.dart';
import 'job_detail_screen.dart';
import 'job_search.dart';
import 'job_form_screen.dart';
import 'job_list_view.dart';

enum _JobsView { calendar, list }

class JobsScreen extends ConsumerStatefulWidget {
  const JobsScreen({super.key, this.emergenciesOnly = false});

  /// Opens straight to the list with only emergency jobs showing.
  final bool emergenciesOnly;

  @override
  ConsumerState<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends ConsumerState<JobsScreen> {
  late _JobsView _view =
      widget.emergenciesOnly ? _JobsView.list : _JobsView.calendar;
  String _query = '';

  void _open(Job? job) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => job == null
            ? const JobFormScreen()
            : JobDetailScreen(jobId: job.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final jobs = ref.watch(jobsProvider);
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();
    final progress = ref.watch(checklistProgressProvider).value ?? const {};
    final mine = ref.watch(myJobIdsProvider).value ?? const <String>{};
    final canManage =
        ref.watch(authControllerProvider).user?.role.canManageJobs ?? false;

    bool isUrgent(Job j) => settings.isUrgent(j.lossType);
    String typeLabel(Job j) =>
        '${settings.categoryLabel(j.jobCategory)} • ${settings.workTypeLabel(j.lossType)}';

    return Scaffold(
      appBar: AppBar(title: const Text('Jobs')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<_JobsView>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(
                    value: _JobsView.calendar,
                    icon: Icon(Icons.calendar_month),
                    label: Text('Calendar'),
                  ),
                  ButtonSegment(
                    value: _JobsView.list,
                    icon: Icon(Icons.view_list),
                    label: Text('List'),
                  ),
                ],
                selected: {_view},
                onSelectionChanged: (s) => setState(() => _view = s.first),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
            child: JobSearchField(onChanged: (v) => setState(() => _query = v)),
          ),
          Expanded(
            child: jobs.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Database error: $e')),
              data: (all) {
                final list =
                    all.where((j) => jobMatchesQuery(j, _query)).toList();
                return _view == _JobsView.calendar
                  ? JobCalendarView(
                      jobs: list,
                      onJobTap: _open,
                      isUrgent: isUrgent,
                    )
                  : JobListView(
                      jobs: list,
                      onJobTap: _open,
                      isUrgent: isUrgent,
                      typeLabel: typeLabel,
                      progress: progress,
                      myJobIds: mine,
                      emergencyOnly: widget.emergenciesOnly,
                    );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: canManage
          ? FloatingActionButton.extended(
              onPressed: () => _open(null),
              icon: const Icon(Icons.add),
              label: const Text('New job'),
            )
          : null,
    );
  }
}
