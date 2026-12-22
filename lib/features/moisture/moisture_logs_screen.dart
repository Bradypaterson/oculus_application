import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../jobs/crew_repository.dart';
import '../jobs/job_search.dart';
import '../jobs/job_status.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import 'today_weather_card.dart';

/// Home tile "Moisture Logs": today's weather at the chosen job on top, then
/// the jobs on the left. The right column is empty until the logs are designed.
class MoistureLogsScreen extends ConsumerStatefulWidget {
  const MoistureLogsScreen({super.key});

  @override
  ConsumerState<MoistureLogsScreen> createState() => _MoistureLogsScreenState();
}

class _MoistureLogsScreenState extends ConsumerState<MoistureLogsScreen> {
  String _query = '';
  String? _selectedId;

  @override
  Widget build(BuildContext context) {
    final jobs = ref.watch(jobsProvider);
    final mine = ref.watch(myJobIdsProvider).value ?? const <String>{};
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();

    return Scaffold(
      appBar: AppBar(title: const Text('Moisture Logs')),
      body: jobs.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Database error: $e')),
        data: (all) {
          // Emergencies first, then the person's own jobs, then A-Z.
          int rank(Job j) => settings.isUrgent(j.lossType)
              ? 0
              : mine.contains(j.id)
                  ? 1
                  : 2;
          final sorted = [...all]..sort((a, b) {
              final c = rank(a).compareTo(rank(b));
              return c != 0
                  ? c
                  : a.clientName
                      .toLowerCase()
                      .compareTo(b.clientName.toLowerCase());
            });
          final shown =
              sorted.where((j) => jobMatchesQuery(j, _query)).toList();

          // Until one is tapped, the first job is used for the weather.
          Job? selected = sorted.isEmpty ? null : sorted.first;
          for (final j in sorted) {
            if (j.id == _selectedId) selected = j;
          }

          return Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: Column(
              children: [
                TodayWeatherCard(job: selected),
                const SizedBox(height: 8),
                JobSearchField(onChanged: (v) => setState(() => _query = v)),
                const SizedBox(height: 8),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: shown.isEmpty
                            ? Center(
                                child: Text(
                                  all.isEmpty ? 'No jobs yet.' : 'No jobs match.',
                                ),
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.only(bottom: 16),
                                itemCount: shown.length,
                                itemBuilder: (_, i) => _JobTile(
                                  job: shown[i],
                                  urgent: settings.isUrgent(shown[i].lossType),
                                  selected: shown[i].id == selected?.id,
                                  onTap: () => setState(
                                      () => _selectedId = shown[i].id),
                                ),
                              ),
                      ),
                      const SizedBox(width: 8),
                      // Blank for now.
                      const Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: Card(margin: EdgeInsets.zero),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _JobTile extends StatelessWidget {
  const _JobTile({
    required this.job,
    required this.urgent,
    required this.selected,
    required this.onTap,
  });

  final Job job;
  final bool urgent;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      clipBehavior: Clip.antiAlias,
      color: selected ? theme.colorScheme.secondaryContainer : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: urgent
            ? const BorderSide(color: emergencyColor, width: 2)
            : selected
                ? BorderSide(color: theme.colorScheme.primary, width: 2)
                : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (urgent)
                const Text(
                  'EMERGENCY',
                  style: TextStyle(
                    color: emergencyColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              Text(
                job.clientName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall,
              ),
              Text(
                job.propertyAddress,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
