import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../jobs/crew_repository.dart';
import '../jobs/job_search.dart';
import '../jobs/job_status.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import 'add_photo_flow.dart';

/// The yellow "Quick Capture" button on Home: pick a job, then take or choose a photo for it.
Future<void> quickCapture(BuildContext context, WidgetRef ref) async {
  final job = await showModalBottomSheet<Job>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => const _JobPicker(),
  );
  if (job == null || !context.mounted) return;
  await addPhotoToJob(
    context,
    ref,
    job.id,
    savedMessage: 'Photo saved to ${job.clientName}',
  );
}

class _JobPicker extends ConsumerStatefulWidget {
  const _JobPicker();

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
            Text('Add a photo to which job?',
                style: Theme.of(context).textTheme.titleMedium),
            Padding(
              padding: const EdgeInsets.all(12),
              child:
                  JobSearchField(onChanged: (v) => setState(() => _query = v)),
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
                          leading: Icon(
                            urgent
                                ? Icons.warning_amber_rounded
                                : Icons.work_outline,
                            color: urgent ? emergencyColor : null,
                          ),
                          title: Text(job.clientName),
                          subtitle: Text(job.propertyAddress),
                          onTap: () => Navigator.of(context).pop(job),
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
