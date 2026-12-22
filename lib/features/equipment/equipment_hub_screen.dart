import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../jobs/job_picker.dart';
import '../jobs/job_search.dart';
import 'equipment_repository.dart';
import 'job_equipment_screen.dart';

/// Home tile "Equipment": where everything is right now, longest out first.
class EquipmentHubScreen extends ConsumerStatefulWidget {
  const EquipmentHubScreen({super.key});

  @override
  ConsumerState<EquipmentHubScreen> createState() => _EquipmentHubScreenState();
}

class _EquipmentHubScreenState extends ConsumerState<EquipmentHubScreen> {
  String _query = '';

  void _open(String jobId) => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => JobEquipmentScreen(jobId: jobId),
        ),
      );

  Future<void> _add() async {
    final choice =
        await showJobPicker(context, title: 'Equipment for which job?');
    final job = choice?.job;
    if (job != null && mounted) _open(job.id);
  }

  @override
  Widget build(BuildContext context) {
    final jobs = {
      for (final j in ref.watch(jobsProvider).value ?? const <Job>[]) j.id: j,
    };
    final now = DateTime.now();
    final byJob = <String, List<EquipmentLog>>{};
    for (final e
        in ref.watch(equipmentOutProvider).value ?? const <EquipmentLog>[]) {
      // Oldest first, so the job with the longest-standing unit comes first.
      byJob.putIfAbsent(e.jobId, () => []).add(e);
    }
    final shown = [
      for (final e in byJob.entries)
        if (jobs[e.key] != null && jobMatchesQuery(jobs[e.key]!, _query)) e,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Equipment on site')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _add,
        icon: const Icon(Icons.add),
        label: const Text('Pick a job'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: JobSearchField(onChanged: (v) => setState(() => _query = v)),
          ),
          Expanded(
            child: shown.isEmpty
                ? Center(
                    child: Text(byJob.isEmpty
                        ? 'Nothing is on site right now.'
                        : 'No jobs match.'),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.only(bottom: 96),
                    itemCount: shown.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final job = jobs[shown[i].key]!;
                      final list = shown[i].value;
                      return ListTile(
                        leading: const Icon(Icons.air),
                        title: Text(job.clientName),
                        subtitle: Text([
                          job.propertyAddress,
                          for (final t in equipmentTotals(list, now))
                            '${t.units} '
                                '${equipmentLabel(t.kind, t.units).toLowerCase()}',
                        ].join('\n')),
                        trailing: Text('up to\n'
                            '${daysText(equipmentDays(list.first, now))}'),
                        onTap: () => _open(job.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
