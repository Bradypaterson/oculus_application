import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../jobs/job_search.dart';
import '../jobs/job_status.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import 'job_photos_screen.dart';
import 'photo_image.dart';
import 'photo_repository.dart';

enum _HubSort {
  client('Client A-Z'),
  recent('Latest photo'),
  most('Most photos');

  const _HubSort(this.label);
  final String label;
}

/// Home tile "Photos": pick a job to see its photos.
class PhotosHubScreen extends ConsumerStatefulWidget {
  const PhotosHubScreen({super.key});

  @override
  ConsumerState<PhotosHubScreen> createState() => _PhotosHubScreenState();
}

class _PhotosHubScreenState extends ConsumerState<PhotosHubScreen> {
  String _query = '';
  _HubSort _sort = _HubSort.client;
  bool _withPhotosOnly = false;

  @override
  Widget build(BuildContext context) {
    final jobs = ref.watch(jobsProvider);
    final stats = ref.watch(photoStatsProvider).value ?? const {};
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();
    final theme = Theme.of(context);

    int compare(Job a, Job b) {
      // Emergencies always first.
      final ua = settings.isUrgent(a.lossType);
      final ub = settings.isUrgent(b.lossType);
      if (ua != ub) return ua ? -1 : 1;
      final sa = stats[a.id], sb = stats[b.id];
      switch (_sort) {
        case _HubSort.client:
          return a.clientName.toLowerCase().compareTo(b.clientName.toLowerCase());
        case _HubSort.recent:
          final ta = sa?.latest?.takenAt, tb = sb?.latest?.takenAt;
          if (ta == null && tb == null) return 0;
          if (ta == null) return 1;
          if (tb == null) return -1;
          return tb.compareTo(ta);
        case _HubSort.most:
          return (sb?.total ?? 0).compareTo(sa?.total ?? 0);
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Photos')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: JobSearchField(onChanged: (v) => setState(() => _query = v)),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const Text('Sort'),
                const SizedBox(width: 8),
                for (final s in _HubSort.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(s.label),
                      selected: _sort == s,
                      onSelected: (_) => setState(() => _sort = s),
                    ),
                  ),
                FilterChip(
                  label: const Text('With photos'),
                  selected: _withPhotosOnly,
                  onSelected: (v) => setState(() => _withPhotosOnly = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: jobs.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Database error: $e')),
              data: (list) {
                final shown = list
                    .where((j) =>
                        jobMatchesQuery(j, _query) &&
                        (!_withPhotosOnly || (stats[j.id]?.total ?? 0) > 0))
                    .toList()
                  ..sort(compare);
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
                    final s = stats[job.id];
                    final urgent = settings.isUrgent(job.lossType);
                    final total = s?.total ?? 0;
                    final unlabeled = s?.unlabeled ?? 0;
                    return ListTile(
                      tileColor: urgent
                          ? emergencyColor.withValues(alpha: 0.08)
                          : null,
                      leading: SizedBox(
                        width: 56,
                        height: 56,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: s?.latest == null
                              ? Container(
                                  color:
                                      theme.colorScheme.surfaceContainerHighest,
                                  child: Icon(
                                    urgent
                                        ? Icons.warning_amber_rounded
                                        : Icons.photo_outlined,
                                    color: urgent ? emergencyColor : null,
                                  ),
                                )
                              : PhotoImage(
                                  key: ValueKey(s!.latest!.id),
                                  photo: s.latest!,
                                  cacheWidth: 150,
                                ),
                        ),
                      ),
                      title: Row(
                        children: [
                          if (urgent) ...[
                            const Icon(Icons.warning_amber_rounded,
                                size: 18, color: emergencyColor),
                            const SizedBox(width: 4),
                          ],
                          Expanded(child: Text(job.clientName)),
                        ],
                      ),
                      subtitle: Text(
                        '${job.propertyAddress}\n'
                        '${total == 0 ? 'No photos' : '$total photo${total == 1 ? '' : 's'}'}'
                        '${unlabeled > 0 ? ' • $unlabeled unlabeled' : ''}',
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => JobPhotosScreen(jobId: job.id),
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
