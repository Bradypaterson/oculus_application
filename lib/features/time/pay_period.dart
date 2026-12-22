/// Pay periods and hours math. No screens or database in here.
library;

enum PayFrequency {
  weekly('weekly', 'Every week'),
  biweekly('biweekly', 'Every 2 weeks'),
  semimonthly('semimonthly', 'Twice a month (1st and 16th)'),
  monthly('monthly', 'Every month (1st)');

  const PayFrequency(this.dbValue, this.label);
  final String dbValue;
  final String label;

  /// Weekly ones count from a chosen start date.
  bool get needsStartDate => this == weekly || this == biweekly;

  static PayFrequency fromDb(Object? v) => PayFrequency.values.firstWhere(
        (f) => f.dbValue == v,
        orElse: () => PayFrequency.biweekly,
      );
}

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Calendar days, so days with a clock change (23 or 25 hours) stay right.
DateTime addDays(DateTime d, int days) =>
    DateTime(d.year, d.month, d.day + days);

int daysBetween(DateTime a, DateTime b) =>
    DateTime.utc(b.year, b.month, b.day)
        .difference(DateTime.utc(a.year, a.month, a.day))
        .inDays;

/// From [start] up to, but not including, [end]. Both are midnight, local time.
class PayPeriod {
  const PayPeriod(this.start, this.end);
  final DateTime start;
  final DateTime end;

  DateTime get lastDay => addDays(end, -1);

  bool contains(DateTime t) => !t.isBefore(start) && t.isBefore(end);

  @override
  bool operator ==(Object other) =>
      other is PayPeriod && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);
}

/// How a company pays, set by the owner in Settings.
class PaySchedule {
  PaySchedule({
    this.frequency = PayFrequency.biweekly,
    DateTime? startDate,
    this.checkoutMinutes = 16 * 60,
  }) : startDate = dateOnly(startDate ?? DateTime(2026, 1, 5));

  final PayFrequency frequency;

  /// The first day of any one pay period. Weekly schedules count from it.
  final DateTime startDate;

  /// When to remind people who are still checked in, in minutes after midnight.
  final int checkoutMinutes;

  PaySchedule copyWith({
    PayFrequency? frequency,
    DateTime? startDate,
    int? checkoutMinutes,
  }) =>
      PaySchedule(
        frequency: frequency ?? this.frequency,
        startDate: startDate ?? this.startDate,
        checkoutMinutes: checkoutMinutes ?? this.checkoutMinutes,
      );

  Map<String, dynamic> toJson() => {
        'frequency': frequency.dbValue,
        'start_date': isoDate(startDate),
        'checkout_minutes': checkoutMinutes,
      };

  factory PaySchedule.fromJson(Object? j) {
    if (j is! Map) return PaySchedule();
    final minutes = j['checkout_minutes'];
    return PaySchedule(
      frequency: PayFrequency.fromDb(j['frequency']),
      startDate: DateTime.tryParse('${j['start_date']}'),
      checkoutMinutes:
          minutes is int && minutes >= 0 && minutes < 1440 ? minutes : 16 * 60,
    );
  }

  PayPeriod periodFor(DateTime day) {
    switch (frequency) {
      case PayFrequency.weekly:
      case PayFrequency.biweekly:
        final length = frequency == PayFrequency.weekly ? 7 : 14;
        final n = (daysBetween(startDate, day) / length).floor();
        final start = addDays(startDate, n * length);
        return PayPeriod(start, addDays(start, length));
      case PayFrequency.semimonthly:
        return day.day <= 15
            ? PayPeriod(
                DateTime(day.year, day.month, 1),
                DateTime(day.year, day.month, 16),
              )
            : PayPeriod(
                DateTime(day.year, day.month, 16),
                DateTime(day.year, day.month + 1, 1),
              );
      case PayFrequency.monthly:
        return PayPeriod(
          DateTime(day.year, day.month, 1),
          DateTime(day.year, day.month + 1, 1),
        );
    }
  }

  PayPeriod before(PayPeriod p) => periodFor(addDays(p.start, -1));
  PayPeriod after(PayPeriod p) => periodFor(p.end);

  /// The first day of each week that touches [p]. Weeks start on the same
  /// weekday as the pay period, or on Monday when periods follow the month.
  List<DateTime> weeksOf(PayPeriod p) {
    final weekday =
        frequency.needsStartDate ? startDate.weekday : DateTime.monday;
    var week = addDays(p.start, -((p.start.weekday - weekday + 7) % 7));
    final out = <DateTime>[];
    while (week.isBefore(p.end)) {
      out.add(week);
      week = addDays(week, 7);
    }
    return out;
  }
}

/// "2026-12-22"
String isoDate(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// One check in and check out. Belongs to the day it started.
class Shift {
  const Shift({
    required this.id,
    required this.userId,
    required this.start,
    this.end,
    this.endTyped = false,
    this.edited = false,
    this.sentAt,
    this.jobId,
  });

  final String id;
  final String userId;

  /// Local time.
  final DateTime start;

  /// Null while still checked in.
  final DateTime? end;

  /// They forgot to check out and typed the time later.
  final bool endTyped;

  /// An owner corrected it.
  final bool edited;

  /// When the check-in reached the server, if known.
  final DateTime? sentAt;

  /// The job they were on. Null for shop time, driving and so on.
  final String? jobId;

  DateTime get day => dateOnly(start);

  /// Whole minutes. 0 while still checked in.
  int get minutes => end == null ? 0 : end!.difference(start).inMinutes;

  /// The check-in arrived much later than it says, usually from no signal.
  bool get sentLate =>
      !edited &&
      sentAt != null &&
      sentAt!.difference(start) > const Duration(minutes: 15);

  bool overlaps(Shift other) {
    if (id == other.id) return false;
    final aEnd = end, bEnd = other.end;
    return (bEnd == null || start.isBefore(bEnd)) &&
        (aEnd == null || other.start.isBefore(aEnd));
  }
}

/// An hourly rate and the first day it counts.
class PayRate {
  const PayRate(this.hourly, this.from);
  final double hourly;
  final DateTime from;
}

/// The rate that applied on [day], or null if none was set yet.
double? rateOn(List<PayRate> rates, DateTime day) {
  PayRate? best;
  for (final r in rates) {
    if (r.from.isAfter(day)) continue;
    if (best == null || r.from.isAfter(best.from)) best = r;
  }
  return best?.hourly;
}

int totalMinutes(Iterable<Shift> shifts) =>
    shifts.fold(0, (sum, s) => sum + s.minutes);

/// Hours times rate. [missingRate] is true if some hours had no rate.
/// No overtime, holiday pay, breaks or deductions.
({double amount, bool missingRate}) payFor(
  Iterable<Shift> shifts,
  List<PayRate> rates,
) {
  var amount = 0.0;
  var missing = false;
  for (final s in shifts) {
    if (s.minutes == 0) continue;
    final rate = rateOn(rates, s.day);
    if (rate == null) {
      missing = true;
    } else {
      amount += s.minutes / 60 * rate;
    }
  }
  // To the cent, so totals match the amounts shown.
  return (amount: (amount * 100).round() / 100, missingRate: missing);
}

/// "7h 30m"
String formatMinutes(int m) => '${m ~/ 60}h ${(m % 60).toString().padLeft(2, '0')}m';

/// "7:30", for the hours sheet.
String formatMinutesShort(int m) =>
    '${m ~/ 60}:${(m % 60).toString().padLeft(2, '0')}';
