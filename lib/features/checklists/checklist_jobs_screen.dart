import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../jobs/job_search.dart';
import '../jobs/job_status.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import 'checklist_repository.dart';
import 'job_checklist_screen.dart';

/// Home tile "Checklists": every job with its progress. Tap to open its checklist.
class ChecklistJobsScreen extends ConsumerStatefulWidget {
  const ChecklistJobsScreen({super.key});

  @override
  ConsumerState<ChecklistJobsScreen> createState() =>
      _ChecklistJobsScreenState();
}

class _ChecklistJobsScreenState extends ConsumerState<ChecklistJobsScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final jobs = ref.watch(jobsProvider);
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();
    final progress = ref.watch(checklistProgressProvider).value ?? const {};

    return Scaffold(
      appBar: AppBar(title: const Text('Checklists')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: JobSearchField(onChanged: (v) => setState(() => _query = v)),
          ),
          Expanded(
            child: jobs.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Database error: $e')),
        data: (list) {
          if (list.isEmpty) {
            return const Center(child: Text('No jobs yet.'));
          }
          final sorted = [...list.where((j) => jobMatchesQuery(j, _query))]
            ..sort((a, b) {
              final ua = settings.isUrgent(a.lossType);
              final ub = settings.isUrgent(b.lossType);
              if (ua != ub) return ua ? -1 : 1;
              final sa = a.startAt, sb = b.startAt;
              if (sa == null && sb == null) return 0;
              if (sa == null) return 1;
              if (sb == null) return -1;
              return sa.compareTo(sb);
            });

          if (sorted.isEmpty) {
            return const Center(child: Text('No jobs match.'));
          }

          return ListView.separated(
            itemCount: sorted.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final job = sorted[i];
              final urgent = settings.isUrgent(job.lossType);
              final p = progress[job.id];
              return ListTile(
                tileColor:
                    urgent ? emergencyColor.withValues(alpha: 0.08) : null,
                leading: Icon(
                  urgent ? Icons.warning_amber_rounded : Icons.checklist,
                  color: urgent ? emergencyColor : null,
                ),
                title: Text(job.clientName),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${job.propertyAddress}\n'
                      '${settings.categoryLabel(job.jobCategory)} • '
                      '${settings.workTypeLabel(job.lossType)}',
                    ),
                    if (p != null && p.total > 0) ...[
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: p.done / p.total,
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ],
                  ],
                ),
                isThreeLine: true,
                trailing: Text(
                  p == null ? '' : '${p.done}/${p.total}',
                ),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => JobChecklistScreen(job: job),
                  ),
                ),
              );
            },
          );
        },
            ),
          ),
        ],
      ),
    );
  }
}
