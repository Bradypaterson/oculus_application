import 'dart:ui' show Color;

import 'package:intl/intl.dart';

import '../../data/database/app_database.dart';

/// Used for emergency jobs everywhere jobs are shown.
const Color emergencyColor = Color(0xFFD32F2F);

enum JobStatus {
  notStarted('not_started', 'Not started', Color(0xFF607D8B)),
  pending('pending', 'Pending', Color(0xFFF59E0B)),
  completed('completed', 'Completed', Color(0xFF16A34A));

  const JobStatus(this.dbValue, this.label, this.color);

  /// What is stored in the database.
  final String dbValue;
  final String label;
  final Color color;

  /// Unknown or old values fall back to "Not started".
  static JobStatus fromDb(String? value) => JobStatus.values.firstWhere(
        (s) => s.dbValue == value,
        orElse: () => JobStatus.notStarted,
      );
}

extension JobX on Job {
  JobStatus get jobStatus => JobStatus.fromDb(status);
}

String formatJobRange(DateTime? start, DateTime? end) {
  if (start == null || end == null) return 'Not scheduled';
  final day = DateFormat('EEE, MMM d');
  final time = DateFormat('h:mm a');
  final sameDay = start.year == end.year &&
      start.month == end.month &&
      start.day == end.day;
  if (sameDay) {
    return '${day.format(start)} • ${time.format(start)} – ${time.format(end)}';
  }
  return '${day.format(start)}, ${time.format(start)}  →  '
      '${day.format(end)}, ${time.format(end)}';
}
