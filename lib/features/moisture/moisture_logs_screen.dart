import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../jobs/crew_repository.dart';
import '../jobs/job_address.dart';
import '../jobs/job_detail_screen.dart';
import '../jobs/job_search.dart';
import '../jobs/job_status.dart';
import '../settings/company_settings.dart';
import '../settings/preferences.dart';
import '../settings/settings_repository.dart';
import 'job_moisture_screen.dart';
import 'moisture_repository.dart';
import 'today_weather_card.dart';

/// Home tile "Moisture Logs": today's weather where the phone is on top, then
/// the jobs on the left and the selected job's details on the right.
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

          // Until one is tapped, the first job is selected.
          Job? selected = sorted.isEmpty ? null : sorted.first;
          for (final j in sorted) {
            if (j.id == _selectedId) selected = j;
          }

          return Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: Column(
              children: [
                const TodayWeatherCard(),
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
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: selected == null
                              ? const Card(margin: EdgeInsets.zero)
                              : _JobDetails(
                                  // A new job starts scrolled to the top.
                                  key: ValueKey(selected.id),
                                  job: selected,
                                  settings: settings,
                                ),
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

/// The right column: the main facts about the selected job.
class _JobDetails extends ConsumerWidget {
  const _JobDetails({super.key, required this.job, required this.settings});

  final Job job;
  final CompanySettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final crew =
        ref.watch(jobCrewProvider(job.id)).value ?? const <JobAssignment>[];
    final readings = ref.watch(jobMoistureProvider(job.id)).value ??
        const <MoistureReading>[];
    final temp = job.weatherTempC;
    final humidity = job.weatherHumidity;
    final dew = job.weatherDewPointC;

    // Empty fields are left out to save space.
    Widget field(String label, String? value) {
      if (value == null || value.trim().isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.labelSmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            Text(value, style: theme.textTheme.bodyMedium),
          ],
        ),
      );
    }

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Text(job.clientName, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Row(
            children: [
              CircleAvatar(backgroundColor: job.jobStatus.color, radius: 5),
              const SizedBox(width: 6),
              Expanded(child: Text(job.jobStatus.label)),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => JobMoistureScreen(jobId: job.id),
              ),
            ),
            child: Text(
              readings.isEmpty
                  ? 'Add readings'
                  : 'Readings (${readings.length})',
              textAlign: TextAlign.center,
            ),
          ),
          field(
            'Type',
            '${settings.categoryLabel(job.jobCategory)} • '
                '${settings.workTypeLabel(job.lossType)}',
          ),
          for (final a in job.addresses) field(a.label, a.address),
          field('Schedule', formatJobRange(job.startAt, job.endAt)),
          field('Crew', crew.map((c) => c.displayName).join(', ')),
          field('Phone', job.clientPhone),
          field('Claim number', job.claimNumber),
          field('Insurance carrier', job.insuranceCarrier),
          field('Adjuster', job.adjusterName),
          field('Branch', job.branch),
          if (job.weatherAt != null &&
              temp != null &&
              humidity != null &&
              dew != null)
            field(
              'Weather at creation '
                  '(${DateFormat('MMM d, y').format(job.weatherAt!)})',
              '${units.temp(temp)}\n'
                  '${humidity.round()}% humidity\n'
                  'Dew point ${units.temp(dew)}',
            ),
          field('Notes', job.notes),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => JobDetailScreen(jobId: job.id),
              ),
            ),
            child: const Text('Open job'),
          ),
        ],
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
