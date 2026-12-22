import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Rect;

import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'hours_repository.dart';
import 'pay_period.dart';

/// One spreadsheet cell. Quotes what needs it, and stops a name such as "=A1"
/// from being run as a formula when the file is opened.
String csvCell(Object? value) {
  if (value is num) return '$value';
  var s = '${value ?? ''}';
  if (s.isNotEmpty && '=+-@\t\r'.contains(s[0])) s = "'$s";
  return s.contains(RegExp('[",\n\r]')) ? '"${s.replaceAll('"', '""')}"' : s;
}

String toCsv(List<List<Object?>> rows) =>
    rows.map((r) => r.map(csvCell).join(',')).join('\r\n');

/// Hours as payroll wants them: 7h 30m is 7.5.
double decimalHours(int minutes) => (minutes / 60 * 100).round() / 100;

/// One row per person.
List<List<Object?>> summaryRows(List<PersonHours> people) => [
      ['Name', 'Role', 'Hours', 'Pay', 'Note'],
      for (final person in people)
        [
          person.name,
          person.role?.label ?? 'Account deleted',
          decimalHours(person.minutes),
          person.pay.amount.toStringAsFixed(2).asNumber,
          [
            if (person.pay.missingRate) 'Some hours have no rate',
            if (person.checkedIn) 'Still checked in, that shift is not counted',
          ].join('. '),
        ],
    ];

/// One row per shift.
List<List<Object?>> shiftRows(
  List<PersonHours> people,
  Map<String, String> jobNames,
) =>
    [
      [
        'Name', 'Date', 'Start', 'End', 'Hours', 'Job', 'Rate', 'Pay', 'Note', //
      ],
      for (final person in people)
        for (final s in person.shifts)
          [
            person.name,
            isoDate(s.day),
            DateFormat('HH:mm').format(s.start),
            s.end == null ? '' : DateFormat('HH:mm').format(s.end!),
            decimalHours(s.minutes),
            s.jobId == null ? '' : jobNames[s.jobId] ?? 'Unknown job',
            rateOn(person.rates, s.day) ?? '',
            rateOn(person.rates, s.day) == null
                ? ''
                : payFor([s], person.rates).amount,
            [
              if (s.end == null) 'Still checked in',
              if (s.endTyped) 'End time typed in later',
              if (s.edited) 'Changed by an owner',
            ].join('. '),
          ],
    ];

/// Makes both files and opens the share sheet. They open in Excel, Numbers and
/// Google Sheets.
Future<void> shareHours({
  required List<PersonHours> people,
  required Map<String, String> jobNames,
  required PayPeriod period,
  Rect? origin,
}) async {
  final dir = await getTemporaryDirectory();
  final span = '${isoDate(period.start)} to ${isoDate(period.lastDay)}';

  Future<XFile> write(String name, List<List<Object?>> rows) async {
    final file = File(p.join(dir.path, '$name $span.csv'));
    // The mark at the start tells Excel the file has accents in it.
    await file.writeAsString('\uFEFF${toCsv(rows)}', encoding: utf8);
    return XFile(file.path, mimeType: 'text/csv');
  }

  final files = [
    await write('Hours summary', summaryRows(people)),
    await write('Hours shifts', shiftRows(people, jobNames)),
  ];
  try {
    await SharePlus.instance.share(
      ShareParams(files: files, sharePositionOrigin: origin),
    );
  } finally {
    // They hold pay, so don't leave copies on the phone.
    for (final f in files) {
      try {
        await File(f.path).delete();
      } catch (_) {}
    }
  }
}

extension on String {
  /// Keeps "120.50" as a number in the sheet.
  num get asNumber => num.parse(this);
}
