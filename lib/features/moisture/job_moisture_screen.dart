import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../data/database/app_database.dart';
import '../jobs/job_repository.dart';
import '../settings/preferences.dart';
import 'moisture_reading_screen.dart';
import 'moisture_repository.dart';
import 'weather_credit.dart';

/// Every moisture reading on one job, by room and spot, newest first.
class JobMoistureScreen extends ConsumerWidget {
  const JobMoistureScreen({super.key, required this.jobId});

  final String jobId;

  void _open(
    BuildContext context, {
    MoistureReading? existing,
    MoistureReading? sameSpotAs,
  }) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => MoistureReadingScreen(
            jobId: jobId,
            existing: existing,
            sameSpotAs: sameSpotAs,
          ),
        ),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final units = ref.watch(unitsProvider);
    final job = ref.watch(jobProvider(jobId)).value;
    final all = ref.watch(jobMoistureProvider(jobId)).value ??
        const <MoistureReading>[];
    final spots = moistureSpots(all);
    final withTarget = spots.where((s) => s.dry != null).length;
    final dry = spots.where((s) => s.dry ?? false).length;
    final when = DateFormat('MMM d, h:mm a');

    String details(MoistureReading r) => [
          [when.format(r.takenAt.toLocal()), ?r.takenBy].join(' • '),
          if (r.weatherAt != null)
            'Outside ${units.temp(r.weatherTempC!)}, '
                '${r.weatherHumidity!.round()}% humidity',
          ?r.notes,
        ].join('\n');

    Widget card(MoistureSpot s) {
      final r = s.latest;
      final change = s.change;
      final status = switch (s.dry) {
        true => 'Dry',
        false => '${moistureNumber(r.value - r.dryTarget!)} above target '
            '(${moistureValue(r.dryTarget!, r.unit)})',
        null => null,
      };
      return Card(
        margin: const EdgeInsets.only(bottom: 12),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.title, style: theme.textTheme.titleMedium),
                        if (status != null)
                          Text(
                            status,
                            style: TextStyle(
                              color: s.dry! ? colors.green : colors.accent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        if (change != null)
                          Text(
                            change == 0
                                ? 'Same as last time'
                                : '${change < 0 ? 'Down' : 'Up'} '
                                    '${moistureNumber(change.abs())} '
                                    'since last time',
                            style: theme.textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    moistureValue(r.value, r.unit),
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            for (final x in s.readings)
              ListTile(
                dense: true,
                title: Text(details(x)),
                trailing: Text(
                  moistureValue(x.value, x.unit),
                  style: theme.textTheme.titleSmall,
                ),
                onTap: () => _open(context, existing: x),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () => _open(context, sameSpotAs: r),
                  child: const Text('New reading here'),
                ),
              ),
            ),
          ],
        ),
      );
    }

    String? room;
    var first = true;
    final list = <Widget>[];
    for (final s in spots) {
      if (first || (s.room ?? '').toLowerCase() != (room ?? '').toLowerCase()) {
        list.add(Padding(
          padding: EdgeInsets.fromLTRB(4, first ? 0 : 12, 4, 8),
          child: Text(
            s.room ?? 'No room',
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ));
        room = s.room;
        first = false;
      }
      list.add(card(s));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(job == null ? 'Moisture' : '${job.clientName} moisture'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _open(context),
        icon: const Icon(Icons.add),
        label: const Text('New reading'),
      ),
      body: all.isEmpty
          ? const Center(child: Text('No readings on this job yet.'))
          : ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
                  child: Text([
                    '${spots.length} spot${spots.length == 1 ? '' : 's'}',
                    if (withTarget > 0) '$dry of $withTarget dry',
                    'last read ${when.format(all.first.takenAt.toLocal())}',
                  ].join(' • ')),
                ),
                ...list,
                if (all.any((r) => r.weatherAt != null)) const WeatherCredit(),
              ],
            ),
    );
  }
}
