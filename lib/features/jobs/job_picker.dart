import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import 'crew_repository.dart';
import 'job_search.dart';
import 'job_status.dart';

/// Client names by job id, deleted jobs included, so old records keep a name.
final jobNamesProvider = StreamProvider<Map<String, String>>((ref) {
  final db = ref.watch(databaseProvider);
  return db
      .select(db.jobs)
      .watch()
      .map((rows) => {for (final j in rows) j.id: j.clientName});
});

/// What was picked. No [job] means "no job".
class JobChoice {
  const JobChoice([this.job]);
  final Job? job;
}

/// A searchable list of jobs. Null if closed without picking. With [noJob], a
/// first row lets them pick no job at all.
Future<JobChoice?> showJobPicker(
  BuildContext context, {
  required String title,
  ({String title, String subtitle})? noJob,
}) =>
    showModalBottomSheet<JobChoice>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _JobPicker(title: title, noJob: noJob),
    );

class _JobPicker extends ConsumerStatefulWidget {
  const _JobPicker({required this.title, this.noJob});

  final String title;
  final ({String title, String subtitle})? noJob;

  @override
  ConsumerState<_JobPicker> createState() => _JobPickerState();
}

class _JobPickerState extends ConsumerState<_JobPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final jobs = ref.watch(jobsProvider).value ?? const <Job>[];
    final mine = ref.watch(myJobIdsProvider).value ?? const <String>{};
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();
    final noJob = widget.noJob;

    // The person's own jobs, then emergencies, then A-Z. Finished jobs last.
    int rank(Job j) => j.jobStatus == JobStatus.completed
        ? 3
        : mine.contains(j.id)
            ? 0
            : settings.isUrgent(j.lossType)
                ? 1
                : 2;
    final shown = jobs.where((j) => jobMatchesQuery(j, _query)).toList()
      ..sort((a, b) {
        final c = rank(a).compareTo(rank(b));
        return c != 0
            ? c
            : a.clientName.toLowerCase().compareTo(b.clientName.toLowerCase());
      });

    return Padding(
      // Keeps the list above the keyboard.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.6,
        child: Column(
          children: [
            Text(widget.title, style: Theme.of(context).textTheme.titleMedium),
            Padding(
              padding: const EdgeInsets.all(12),
              child:
                  JobSearchField(onChanged: (v) => setState(() => _query = v)),
            ),
            if (noJob != null)
              ListTile(
                title: Text(noJob.title),
                subtitle: Text(noJob.subtitle),
                onTap: () => Navigator.of(context).pop(const JobChoice()),
              ),
            Expanded(
              child: shown.isEmpty
                  ? Center(
                      child:
                          Text(jobs.isEmpty ? 'No jobs yet.' : 'No jobs match.'),
                    )
                  : ListView.builder(
                      itemCount: shown.length,
                      itemBuilder: (_, i) {
                        final job = shown[i];
                        final urgent = settings.isUrgent(job.lossType);
                        return ListTile(
                          title: Text(
                            job.clientName,
                            style: urgent
                                ? const TextStyle(color: emergencyColor)
                                : null,
                          ),
                          subtitle: Text(
                            urgent
                                ? 'EMERGENCY • ${job.propertyAddress}'
                                : job.propertyAddress,
                          ),
                          onTap: () => Navigator.of(context).pop(JobChoice(job)),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
