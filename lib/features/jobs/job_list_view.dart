import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../data/database/app_database.dart';
import 'job_status.dart';

enum _SortBy {
  start('Start date'),
  end('End date'),
  status('Status');

  const _SortBy(this.label);
  final String label;
}

class JobListView extends StatefulWidget {
  const JobListView({
    super.key,
    required this.jobs,
    required this.onJobTap,
    required this.isUrgent,
    required this.typeLabel,
    required this.progress,
    this.myJobIds = const {},
    this.emergencyOnly = false,
  });

  final List<Job> jobs;
  final void Function(Job job) onJobTap;
  final bool Function(Job job) isUrgent;
  final String Function(Job job) typeLabel;
  final Map<String, ({int done, int total})> progress;
  final Set<String> myJobIds;
  final bool emergencyOnly;

  @override
  State<JobListView> createState() => _JobListViewState();
}

class _JobListViewState extends State<JobListView> {
  _SortBy _sort = _SortBy.start;
  bool _ascending = true;
  JobStatus? _filter; // null = all
  late bool _emergencyOnly = widget.emergencyOnly;
  bool _mineOnly = false;

  /// Jobs with a missing date always sink to the bottom.
  int _compareDates(DateTime? a, DateTime? b) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return _ascending ? a.compareTo(b) : b.compareTo(a);
  }

  int _compare(Job a, Job b) {
    // Emergencies are always pinned to the top.
    final ua = widget.isUrgent(a);
    final ub = widget.isUrgent(b);
    if (ua != ub) return ua ? -1 : 1;

    // Then jobs assigned to the signed-in person.
    final ma = widget.myJobIds.contains(a.id);
    final mb = widget.myJobIds.contains(b.id);
    if (ma != mb) return ma ? -1 : 1;

    final c = switch (_sort) {
      _SortBy.start => _compareDates(a.startAt, b.startAt),
      _SortBy.end => _compareDates(a.endAt, b.endAt),
      _SortBy.status => _ascending
          ? a.jobStatus.index.compareTo(b.jobStatus.index)
          : b.jobStatus.index.compareTo(a.jobStatus.index),
    };
    if (c != 0) return c;
    final aS = a.startAt, bS = b.startAt;
    if (aS == null || bS == null) return 0;
    return aS.compareTo(bS);
  }

  @override
  Widget build(BuildContext context) {
    final emergencyCount = widget.jobs
        .where((j) =>
            widget.isUrgent(j) && j.jobStatus != JobStatus.completed)
        .length;

    final filtered = widget.jobs
        .where((j) =>
            (_filter == null || j.jobStatus == _filter) &&
            (!_emergencyOnly || widget.isUrgent(j)) &&
            (!_mineOnly || widget.myJobIds.contains(j.id)))
        .toList()
      ..sort(_compare);

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              const Text('Sort by'),
              const SizedBox(width: 8),
              for (final s in _SortBy.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(s.label),
                    selected: _sort == s,
                    onSelected: (_) => setState(() => _sort = s),
                  ),
                ),
              IconButton(
                tooltip: _ascending ? 'Ascending' : 'Descending',
                icon: Icon(
                  _ascending ? Icons.arrow_upward : Icons.arrow_downward,
                ),
                onPressed: () => setState(() => _ascending = !_ascending),
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text('All (${widget.jobs.length})'),
                  selected: _filter == null && !_emergencyOnly && !_mineOnly,
                  onSelected: (_) => setState(() {
                    _filter = null;
                    _emergencyOnly = false;
                    _mineOnly = false;
                  }),
                ),
              ),
              if (widget.myJobIds.isNotEmpty || _mineOnly)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    avatar: const Icon(Icons.person, size: 18),
                    label: Text(
                      'My jobs (${widget.jobs.where((j) => widget.myJobIds.contains(j.id)).length})',
                    ),
                    selected: _mineOnly,
                    onSelected: (v) => setState(() => _mineOnly = v),
                  ),
                ),
              if (emergencyCount > 0 || _emergencyOnly)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    avatar: Icon(
                      Icons.warning_amber_rounded,
                      size: 18,
                      color: _emergencyOnly ? Colors.white : emergencyColor,
                    ),
                    label: Text(
                      'Emergencies ($emergencyCount)',
                      style: TextStyle(
                        color: _emergencyOnly ? Colors.white : emergencyColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    selected: _emergencyOnly,
                    selectedColor: emergencyColor,
                    showCheckmark: false,
                    side: const BorderSide(color: emergencyColor),
                    onSelected: (v) => setState(() => _emergencyOnly = v),
                  ),
                ),
              for (final s in JobStatus.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(
                      '${s.label} '
                      '(${widget.jobs.where((j) => j.jobStatus == s).length})',
                    ),
                    selected: _filter == s,
                    onSelected: (_) => setState(() => _filter = s),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Expanded(
          child: filtered.isEmpty
              ? const Center(child: Text('No jobs to show.'))
              : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 88),
                  itemCount: filtered.length,
                  itemBuilder: (context, i) {
                    final job = filtered[i];
                    return _JobCard(
                      job: job,
                      urgent: widget.isUrgent(job),
                      typeLabel: widget.typeLabel(job),
                      mine: widget.myJobIds.contains(job.id),
                      progress: widget.progress[job.id],
                      onTap: () => widget.onJobTap(job),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _JobCard extends StatelessWidget {
  const _JobCard({
    required this.job,
    required this.urgent,
    required this.typeLabel,
    required this.progress,
    required this.onTap,
    this.mine = false,
  });

  final Job job;
  final bool urgent;
  final String typeLabel;
  final bool mine;
  final ({int done, int total})? progress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final status = job.jobStatus;
    final theme = Theme.of(context);
    final barColor = urgent ? emergencyColor : status.color;
    final p = progress;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      clipBehavior: Clip.antiAlias,
      color: urgent ? emergencyColor.withValues(alpha: 0.08) : null,
      shape: urgent
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: emergencyColor, width: 1.5),
            )
          : null,
      child: InkWell(
        onTap: onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: urgent ? 8 : 6, color: barColor),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (urgent) ...[
                            const Icon(Icons.warning_amber_rounded,
                                size: 20, color: emergencyColor),
                            const SizedBox(width: 4),
                          ],
                          Expanded(
                            child: Text(
                              job.clientName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: status.color.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              status.label,
                              style: TextStyle(
                                color: readableOn(context, status.color),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(job.propertyAddress,
                          style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 4),
                      Text(
                        typeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: urgent ? FontWeight.w700 : FontWeight.w500,
                          color: urgent ? emergencyColor : null,
                        ),
                      ),
                      if (mine) ...[
                        const SizedBox(height: 4),
                        const Row(
                          children: [
                            Icon(Icons.person, size: 14),
                            SizedBox(width: 4),
                            Text(
                              'Assigned to you',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.schedule, size: 14),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              formatJobRange(job.startAt, job.endAt),
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      if (p != null && p.total > 0) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: LinearProgressIndicator(
                                value: p.done / p.total,
                                minHeight: 6,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text('${p.done}/${p.total}',
                                style: theme.textTheme.bodySmall),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
