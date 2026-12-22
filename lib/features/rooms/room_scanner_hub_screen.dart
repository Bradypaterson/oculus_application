import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/database_provider.dart';
import '../jobs/job_search.dart';
import '../jobs/job_status.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import 'job_rooms_screen.dart';
import 'room_repository.dart';

/// Home tile "Room Scanner": pick a job, then scan or measure its rooms.
class RoomScannerHubScreen extends ConsumerStatefulWidget {
  const RoomScannerHubScreen({super.key});

  @override
  ConsumerState<RoomScannerHubScreen> createState() =>
      _RoomScannerHubScreenState();
}

class _RoomScannerHubScreenState extends ConsumerState<RoomScannerHubScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final jobs = ref.watch(jobsProvider);
    final counts = ref.watch(roomCountsProvider).value ?? const {};
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();

    return Scaffold(
      appBar: AppBar(title: const Text('Room Scanner')),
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
                final shown = list
                    .where((j) => jobMatchesQuery(j, _query))
                    .toList()
                  ..sort((a, b) {
                    final ua = settings.isUrgent(a.lossType);
                    final ub = settings.isUrgent(b.lossType);
                    if (ua != ub) return ua ? -1 : 1;
                    return a.clientName
                        .toLowerCase()
                        .compareTo(b.clientName.toLowerCase());
                  });
                if (shown.isEmpty) {
                  return Center(
                    child: Text(list.isEmpty ? 'No jobs yet.' : 'No jobs match.'),
                  );
                }
                return ListView.separated(
                  itemCount: shown.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) {
                    final job = shown[i];
                    final urgent = settings.isUrgent(job.lossType);
                    final n = counts[job.id] ?? 0;
                    return ListTile(
                      tileColor: urgent
                          ? emergencyColor.withValues(alpha: 0.08)
                          : null,
                      leading: Icon(
                        urgent ? Icons.warning_amber_rounded : Icons.view_in_ar,
                        color: urgent ? emergencyColor : null,
                      ),
                      title: Text(job.clientName),
                      subtitle: Text(
                        '${job.propertyAddress}\n'
                        '${n == 0 ? 'No rooms yet' : '$n room${n == 1 ? '' : 's'}'}',
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => JobRoomsScreen(jobId: job.id),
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
