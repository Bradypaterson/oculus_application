import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import 'job_status.dart';

enum _CalMode { month, week }

/// Whole calendar days between two dates (ignores time and daylight saving).
int _dayDiff(DateTime a, DateTime b) => DateTime.utc(b.year, b.month, b.day)
    .difference(DateTime.utc(a.year, a.month, a.day))
    .inDays;

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// Weeks start on Sunday (North American default).
DateTime _weekStartOf(DateTime d) =>
    DateTime(d.year, d.month, d.day - d.weekday % 7);

class JobCalendarView extends StatefulWidget {
  const JobCalendarView({
    super.key,
    required this.jobs,
    required this.onJobTap,
    required this.isUrgent,
  });

  final List<Job> jobs;
  final void Function(Job job) onJobTap;
  final bool Function(Job job) isUrgent;

  @override
  State<JobCalendarView> createState() => _JobCalendarViewState();
}

class _JobCalendarViewState extends State<JobCalendarView> {
  _CalMode _mode = _CalMode.month;
  DateTime _focused = DateTime.now();

  void _shift(int dir) {
    setState(() {
      _focused = _mode == _CalMode.month
          ? DateTime(_focused.year, _focused.month + dir, 1)
          : DateTime(_focused.year, _focused.month, _focused.day + 7 * dir);
    });
  }

  String get _title {
    if (_mode == _CalMode.month) {
      return DateFormat('MMMM y').format(_focused);
    }
    final start = _weekStartOf(_focused);
    final end = DateTime(start.year, start.month, start.day + 6);
    final sameMonth = start.month == end.month;
    return '${DateFormat('MMM d').format(start)} – '
        '${DateFormat(sameMonth ? 'd, y' : 'MMM d, y').format(end)}';
  }

  @override
  Widget build(BuildContext context) {
    final scheduled = widget.jobs
        .where((j) => j.startAt != null && j.endAt != null)
        .toList();
    final unscheduled = widget.jobs.length - scheduled.length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            children: [
              IconButton(
                tooltip: 'Previous',
                icon: const Icon(Icons.chevron_left),
                onPressed: () => _shift(-1),
              ),
              IconButton(
                tooltip: 'Next',
                icon: const Icon(Icons.chevron_right),
                onPressed: () => _shift(1),
              ),
              Expanded(
                child: Text(
                  _title,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              TextButton(
                onPressed: () => setState(() => _focused = DateTime.now()),
                child: const Text('Today'),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<_CalMode>(
              showSelectedIcon: false,
              style: const ButtonStyle(visualDensity: VisualDensity.compact),
              segments: const [
                ButtonSegment(value: _CalMode.month, label: Text('Month')),
                ButtonSegment(value: _CalMode.week, label: Text('Week')),
              ],
              selected: {_mode},
              onSelectionChanged: (s) => setState(() => _mode = s.first),
            ),
          ),
        ),
        if (unscheduled > 0)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
            child: Text(
              '$unscheduled job${unscheduled == 1 ? '' : 's'} without dates '
              '${unscheduled == 1 ? 'is' : 'are'} only shown in the list.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        Expanded(
          child: _mode == _CalMode.month
              ? _MonthView(
                  focused: _focused,
                  jobs: scheduled,
                  onJobTap: widget.onJobTap,
                  isUrgent: widget.isUrgent,
                  onDayTap: (day) => setState(() {
                    _focused = day;
                    _mode = _CalMode.week;
                  }),
                )
              : _WeekView(
                  focused: _focused,
                  jobs: scheduled,
                  onJobTap: widget.onJobTap,
                  isUrgent: widget.isUrgent,
                ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// MONTH VIEW: jobs are bars that stretch across the days they cover.
// ---------------------------------------------------------------------------

class _MonthView extends StatelessWidget {
  const _MonthView({
    required this.focused,
    required this.jobs,
    required this.onJobTap,
    required this.onDayTap,
    required this.isUrgent,
  });

  final DateTime focused;
  final List<Job> jobs;
  final void Function(Job) onJobTap;
  final void Function(DateTime) onDayTap;
  final bool Function(Job) isUrgent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final first = DateTime(focused.year, focused.month, 1);
    final offset = first.weekday % 7; // Sunday = 0
    final daysInMonth = DateTime(focused.year, focused.month + 1, 0).day;
    final rows = ((offset + daysInMonth) / 7).ceil();

    return Column(
      children: [
        Row(
          children: [
            for (final d in const ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'])
              Expanded(
                child: Center(
                  child: Text(d, style: theme.textTheme.labelSmall),
                ),
              ),
          ],
        ),
        Expanded(
          child: Column(
            children: [
              for (var i = 0; i < rows; i++)
                Expanded(
                  child: _MonthWeekRow(
                    weekStart:
                        DateTime(focused.year, focused.month, 1 - offset + 7 * i),
                    month: focused.month,
                    jobs: jobs,
                    onJobTap: onJobTap,
                    onDayTap: onDayTap,
                    isUrgent: isUrgent,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _WeekSeg {
  _WeekSeg(this.job, this.startCol, this.endCol, this.contLeft, this.contRight);
  final Job job;
  final int startCol;
  final int endCol;
  final bool contLeft;
  final bool contRight;
  int lane = 0;
}

class _MonthWeekRow extends StatelessWidget {
  const _MonthWeekRow({
    required this.weekStart,
    required this.month,
    required this.jobs,
    required this.onJobTap,
    required this.onDayTap,
    required this.isUrgent,
  });

  final DateTime weekStart;
  final int month;
  final List<Job> jobs;
  final void Function(Job) onJobTap;
  final void Function(DateTime) onDayTap;
  final bool Function(Job) isUrgent;

  static const double _dateH = 24;
  static const double _barH = 18;
  static const double _gap = 2;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final today = DateTime.now();

    return LayoutBuilder(builder: (context, c) {
      final cw = c.maxWidth / 7;
      final maxLanes =
          ((c.maxHeight - _dateH - 14) / (_barH + _gap)).floor().clamp(0, 8).toInt();

      // 1. Which jobs touch this week, and which columns do they cover?
      final segs = <_WeekSeg>[];
      for (final j in jobs) {
        final s = j.startAt!;
        final e = j.endAt!;
        final last = e.isAfter(s) ? e.subtract(const Duration(milliseconds: 1)) : s;
        final a = _dayDiff(weekStart, s);
        final b = _dayDiff(weekStart, last);
        if (b < 0 || a > 6) continue;
        segs.add(_WeekSeg(
          j,
          a.clamp(0, 6).toInt(),
          b.clamp(0, 6).toInt(),
          a < 0,
          b > 6,
        ));
      }

      // 2. Stack overlapping bars into lanes (rows).
      segs.sort((x, y) {
        final c1 = x.startCol.compareTo(y.startCol);
        return c1 != 0 ? c1 : y.endCol.compareTo(x.endCol);
      });
      final laneEnds = <int>[];
      for (final s in segs) {
        var lane = laneEnds.indexWhere((end) => end < s.startCol);
        if (lane == -1) {
          laneEnds.add(s.endCol);
          lane = laneEnds.length - 1;
        } else {
          laneEnds[lane] = s.endCol;
        }
        s.lane = lane;
      }

      // 3. Count bars that don't fit, per day, for the "+N more" label.
      final hidden = List<int>.filled(7, 0);
      for (final s in segs.where((s) => s.lane >= maxLanes)) {
        for (var col = s.startCol; col <= s.endCol; col++) {
          hidden[col]++;
        }
      }

      return SizedBox(
        width: c.maxWidth,
        height: c.maxHeight,
        child: Stack(
          children: [
            Positioned.fill(
              child: Row(
                children: [
                  for (var i = 0; i < 7; i++)
                    Expanded(
                      child: _dayCell(
                        theme,
                        DateTime(weekStart.year, weekStart.month,
                            weekStart.day + i),
                        today,
                      ),
                    ),
                ],
              ),
            ),
            for (final s in segs.where((s) => s.lane < maxLanes))
              Positioned(
                left: s.startCol * cw + 1,
                width: (s.endCol - s.startCol + 1) * cw - 2,
                top: _dateH + s.lane * (_barH + _gap),
                height: _barH,
                child: _Bar(
                  seg: s,
                  urgent: isUrgent(s.job),
                  onTap: () => onJobTap(s.job),
                ),
              ),
            for (var i = 0; i < 7; i++)
              if (hidden[i] > 0)
                Positioned(
                  left: i * cw + 4,
                  bottom: 1,
                  child: Text(
                    '+${hidden[i]} more',
                    style: theme.textTheme.labelSmall,
                  ),
                ),
          ],
        ),
      );
    });
  }

  Widget _dayCell(ThemeData theme, DateTime day, DateTime today) {
    final isToday = _sameDay(day, today);
    final inMonth = day.month == month;
    final line = BorderSide(color: theme.dividerColor, width: 0.5);

    return InkWell(
      onTap: () => onDayTap(day),
      child: Container(
        alignment: Alignment.topCenter,
        padding: const EdgeInsets.only(top: 2),
        decoration: BoxDecoration(border: Border(top: line, left: line)),
        child: Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: isToday
              ? BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                )
              : null,
          child: Text(
            '${day.day}',
            style: TextStyle(
              fontSize: 12,
              color: isToday
                  ? theme.colorScheme.onPrimary
                  : (inMonth ? null : theme.disabledColor),
            ),
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.seg, required this.urgent, required this.onTap});

  final _WeekSeg seg;
  final bool urgent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: urgent ? emergencyColor : seg.job.jobStatus.color,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.horizontal(
        left: Radius.circular(seg.contLeft ? 0 : 4),
        right: Radius.circular(seg.contRight ? 0 : 4),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              urgent ? '! ${seg.job.clientName}' : seg.job.clientName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// WEEK VIEW: a 24-hour grid. Jobs are blocks sized by their start/end time.
// A job that spans several days shows a block in each day's column.
// ---------------------------------------------------------------------------

class _WeekView extends StatefulWidget {
  const _WeekView({
    required this.focused,
    required this.jobs,
    required this.onJobTap,
    required this.isUrgent,
  });

  final DateTime focused;
  final List<Job> jobs;
  final void Function(Job) onJobTap;
  final bool Function(Job) isUrgent;

  @override
  State<_WeekView> createState() => _WeekViewState();
}

class _WeekViewState extends State<_WeekView> {
  static const double _hourH = 52;
  static const double _gutter = 48;

  // Open scrolled to 7 AM instead of midnight.
  late final ScrollController _scroll =
      ScrollController(initialScrollOffset: 7 * _hourH);

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final weekStart = _weekStartOf(widget.focused);
    final days = [
      for (var i = 0; i < 7; i++)
        DateTime(weekStart.year, weekStart.month, weekStart.day + i),
    ];
    final now = DateTime.now();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: _gutter),
          child: Row(
            children: [
              for (final d in days)
                Expanded(
                  child: Column(
                    children: [
                      Text(DateFormat('EEE').format(d),
                          style: theme.textTheme.labelSmall),
                      const SizedBox(height: 2),
                      Container(
                        width: 26,
                        height: 26,
                        alignment: Alignment.center,
                        decoration: _sameDay(d, now)
                            ? BoxDecoration(
                                color: theme.colorScheme.primary,
                                shape: BoxShape.circle,
                              )
                            : null,
                        child: Text(
                          '${d.day}',
                          style: TextStyle(
                            fontSize: 13,
                            color: _sameDay(d, now)
                                ? theme.colorScheme.onPrimary
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        const Divider(height: 1),
        Expanded(
          child: SingleChildScrollView(
            controller: _scroll,
            child: SizedBox(
              height: 24 * _hourH,
              child: Row(
                children: [
                  SizedBox(
                    width: _gutter,
                    child: Stack(
                      children: [
                        for (var h = 1; h < 24; h++)
                          Positioned(
                            top: h * _hourH - 7,
                            right: 6,
                            child: Text(
                              DateFormat('h a').format(DateTime(2000, 1, 1, h)),
                              style: theme.textTheme.labelSmall,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: LayoutBuilder(builder: (context, c) {
                      final colW = c.maxWidth / 7;
                      return Stack(
                        children: [
                          for (var h = 0; h < 24; h++)
                            Positioned(
                              top: h * _hourH,
                              left: 0,
                              right: 0,
                              child: const Divider(height: 1, thickness: 0.5),
                            ),
                          for (var i = 0; i < 7; i++)
                            Positioned(
                              left: i * colW,
                              width: colW,
                              top: 0,
                              bottom: 0,
                              child: _DayColumn(
                                day: days[i],
                                jobs: widget.jobs,
                                hourH: _hourH,
                                now: now,
                                onJobTap: widget.onJobTap,
                                isUrgent: widget.isUrgent,
                              ),
                            ),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DaySeg {
  _DaySeg(this.job, this.start, this.end, this.contLeft, this.contRight);
  final Job job;
  final DateTime start; // clipped to this day
  final DateTime end; // clipped to this day
  final bool contLeft; // job began on an earlier day
  final bool contRight; // job continues onto a later day
}

class _Placed {
  _Placed(this.seg, this.col);
  final _DaySeg seg;
  final int col;
  int cols = 1; // how many side-by-side columns its overlap group has
}

/// Puts overlapping blocks side by side instead of on top of each other.
List<_Placed> _layoutDay(List<_DaySeg> segs) {
  segs.sort((a, b) {
    final c = a.start.compareTo(b.start);
    return c != 0 ? c : b.end.compareTo(a.end);
  });

  final result = <_Placed>[];
  var cluster = <_Placed>[];
  final colEnds = <DateTime>[];
  DateTime? clusterEnd;

  void flush() {
    final cols =
        cluster.isEmpty ? 1 : cluster.map((p) => p.col).reduce(math.max) + 1;
    for (final p in cluster) {
      p.cols = cols;
    }
    result.addAll(cluster);
    cluster = [];
  }

  for (final s in segs) {
    if (clusterEnd != null && !s.start.isBefore(clusterEnd)) {
      flush();
      colEnds.clear();
      clusterEnd = null;
    }
    var col = colEnds.indexWhere((e) => !s.start.isBefore(e));
    if (col == -1) {
      colEnds.add(s.end);
      col = colEnds.length - 1;
    } else {
      colEnds[col] = s.end;
    }
    cluster.add(_Placed(s, col));
    if (clusterEnd == null || s.end.isAfter(clusterEnd)) clusterEnd = s.end;
  }
  flush();
  return result;
}

class _DayColumn extends StatelessWidget {
  const _DayColumn({
    required this.day,
    required this.jobs,
    required this.hourH,
    required this.now,
    required this.onJobTap,
    required this.isUrgent,
  });

  final DateTime day;
  final List<Job> jobs;
  final double hourH;
  final DateTime now;
  final void Function(Job) onJobTap;
  final bool Function(Job) isUrgent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dayStart = DateTime(day.year, day.month, day.day);
    final dayEnd = DateTime(day.year, day.month, day.day + 1);
    final time = DateFormat('h:mm a');

    final segs = <_DaySeg>[];
    for (final j in jobs) {
      final s = j.startAt!;
      var e = j.endAt!;
      if (!e.isAfter(s)) e = s.add(const Duration(minutes: 30));
      if (!s.isBefore(dayEnd) || !e.isAfter(dayStart)) continue;
      segs.add(_DaySeg(
        j,
        s.isBefore(dayStart) ? dayStart : s,
        e.isAfter(dayEnd) ? dayEnd : e,
        s.isBefore(dayStart),
        e.isAfter(dayEnd),
      ));
    }
    final placed = _layoutDay(segs);

    String timeLine(_DaySeg s) {
      if (s.contLeft && s.contRight) return 'All day';
      if (s.contLeft) return 'Until ${time.format(s.end)}';
      if (s.contRight) return 'From ${time.format(s.start)}';
      return '${time.format(s.start)} – ${time.format(s.end)}';
    }

    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth;
      return DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(color: theme.dividerColor, width: 0.5),
          ),
        ),
        child: Stack(
          children: [
            for (final p in placed)
              Positioned(
                top: p.seg.start.difference(dayStart).inMinutes / 60 * hourH,
                height: math.max(
                  p.seg.end.difference(p.seg.start).inMinutes / 60 * hourH,
                  22.0,
                ),
                left: w / p.cols * p.col,
                width: w / p.cols - 2,
                child: Material(
                  color: isUrgent(p.seg.job)
                      ? emergencyColor
                      : p.seg.job.jobStatus.color,
                  borderRadius: BorderRadius.circular(4),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => onJobTap(p.seg.job),
                    child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: Text(
                        '${isUrgent(p.seg.job) ? '! ' : ''}${p.seg.job.clientName}\n${timeLine(p.seg)}',
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            if (_sameDay(day, now))
              Positioned(
                top: (now.hour * 60 + now.minute) / 60 * hourH,
                left: 0,
                right: 0,
                height: 2,
                child: const ColoredBox(color: Colors.red),
              ),
          ],
        ),
      );
    });
  }
}
