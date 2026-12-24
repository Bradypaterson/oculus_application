import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show compute;
import 'package:image/image.dart' as img;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../data/database/app_database.dart';
import '../equipment/equipment_repository.dart';
import '../items/affected_item_repository.dart';
import '../jobs/job_address.dart';
import '../moisture/moisture_repository.dart';
import '../photos/photo_repository.dart';
import '../rooms/room_pdf.dart';
import '../selections/selection_repository.dart';
import '../signatures/signature_strokes.dart';
import 'pdf_text.dart';

/// Everything that goes into one report. An empty list leaves its section out.
class ReportContent {
  const ReportContent({
    required this.job,
    required this.companyName,
    required this.jobType,
    this.rooms = const [],
    this.items = const [],
    this.equipment = const [],
    this.moisture = const [],
    this.selections = const [],
    this.photos = const [],
    this.signatures = const [],
    this.includeNotes = false,
  });

  final Job job;
  final String companyName;

  /// "Residential, Restoration"
  final String jobType;
  final List<Room> rooms;
  final List<AffectedItem> items;
  final List<EquipmentLog> equipment;
  final List<MoistureReading> moisture;
  final List<CustomerSelection> selections;
  final List<Photo> photos;
  final List<Signature> signatures;

  /// The job's own notes. Room notes are never in a report.
  final bool includeNotes;
}

class ReportResult {
  const ReportResult(this.bytes, this.missingPhotos);
  final Uint8List bytes;

  /// Photos that couldn't be loaded, so aren't in the report.
  final int missingPhotos;
}

typedef _Pixels = ({Uint8List bytes, int width, int height});

Uint8List _encode(_Pixels p) => img.encodeJpg(
      img.Image.fromBytes(
        width: p.width,
        height: p.height,
        bytes: p.bytes.buffer,
        numChannels: 4,
      ),
      quality: 78,
    );

/// A smaller JPEG, turned the right way up. Full-size photos would make the
/// report too big to email.
Future<Uint8List> _shrink(String path) async {
  final codec = await ui.instantiateImageCodec(
    await File(path).readAsBytes(),
    targetWidth: 1000,
    allowUpscaling: false,
  );
  final frame = await codec.getNextFrame();
  final image = frame.image;
  try {
    final data = await image.toByteData();
    return await compute(_encode, (
      bytes: data!.buffer.asUint8List(),
      width: image.width,
      height: image.height,
    ));
  } finally {
    image.dispose();
    codec.dispose();
  }
}

final _day = DateFormat('MMM d, y');
final _dayTime = DateFormat('MMM d, y, h:mm a');

const _small = pw.TextStyle(fontSize: 9);
const _muted = pw.TextStyle(fontSize: 9, color: PdfColors.grey700);

/// [loadPhoto] gives the photo's file on this phone, downloading it if needed.
/// [onPhoto] is told how many photos are done.
Future<ReportResult> buildJobReport(
  ReportContent c, {
  required Future<String?> Function(Photo photo) loadPhoto,
  void Function(int done)? onPhoto,
}) async {
  final images = <String, pw.MemoryImage>{};
  var done = 0, missing = 0;
  for (final photo in c.photos) {
    try {
      final path = await loadPhoto(photo);
      if (path == null) throw const FormatException('no file');
      images[photo.id] = pw.MemoryImage(await _shrink(path));
    } catch (_) {
      missing++;
    }
    onPhoto?.call(++done);
  }

  final now = DateTime.now();
  final job = c.job;
  final company = c.companyName.isEmpty ? 'Mendstead' : c.companyName;
  final doc = pw.Document(
    title: 'Job report - ${pdfText(job.clientName)}',
    author: pdfText(company),
  );

  pw.Widget heading(String text) => pw.Padding(
        padding: const pw.EdgeInsets.only(top: 18, bottom: 6),
        child: pw.Text(text,
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
      );

  pw.Widget table(List<String> headers, List<List<String>> rows) =>
      pw.TableHelper.fromTextArray(
        headers: headers,
        data: [
          for (final r in rows) [for (final cell in r) pdfText(cell)],
        ],
        headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
        headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
        cellStyle: _small,
        cellAlignment: pw.Alignment.centerLeft,
        cellPadding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 4),
      );

  pw.Widget? fact(String label, String? value) =>
      value == null || value.trim().isEmpty
          ? null
          : pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 3),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.SizedBox(width: 130, child: pw.Text(label, style: _muted)),
                  pw.Expanded(
                    child: pw.Text(pdfText(value.trim()),
                        style: const pw.TextStyle(fontSize: 10)),
                  ),
                ],
              ),
            );

  /// Long text one paragraph at a time, so it can run over several pages.
  List<pw.Widget> paragraphs(String text) => [
        for (final line in pdfText(text).split('\n'))
          line.trim().isEmpty
              ? pw.SizedBox(height: 6)
              : pw.Paragraph(
                  text: line,
                  margin: const pw.EdgeInsets.only(bottom: 3),
                  style: const pw.TextStyle(fontSize: 10),
                ),
      ];

  // ---------------------------------------------------------------- photos
  final shown = [
    for (final p in c.photos)
      if (images.containsKey(p.id)) p,
  ];
  final itemNames = {for (final i in c.items) i.id: i};

  pw.Widget photoCell(Photo p) {
    final item = itemNames[p.itemId];
    final where = [
      if (p.roomName != null) p.roomName!,
      if (item != null)
        '${item.name} (${itemConditionLabel(item.condition).toLowerCase()})'
      else if (p.caption != null && p.caption!.trim().isNotEmpty)
        p.caption!.trim(),
    ].join(' - ');
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          height: 190,
          width: double.infinity,
          color: PdfColors.grey100,
          child: pw.Image(images[p.id]!, fit: pw.BoxFit.contain),
        ),
        pw.SizedBox(height: 3),
        if (where.isNotEmpty)
          pw.Text(pdfText(where), style: _small, maxLines: 2),
        pw.Text(_dayTime.format(p.takenAt.toLocal()), style: _muted),
      ],
    );
  }

  /// Two photos side by side. Each row stays on one page.
  List<pw.Widget> photoRows(List<Photo> list) => [
        for (var i = 0; i < list.length; i += 2)
          pw.Container(
            height: 236,
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(child: photoCell(list[i])),
                pw.SizedBox(width: 12),
                pw.Expanded(
                  child: i + 1 < list.length
                      ? photoCell(list[i + 1])
                      : pw.SizedBox(),
                ),
              ],
            ),
          ),
      ];

  final affected = [for (final p in shown) if (isAffectedPhoto(p)) p];
  final ordinary = [for (final p in shown) if (!isAffectedPhoto(p)) p];
  final categories = [
    ...photoCategories.keys,
    ...{for (final p in ordinary) p.category}
        .where((k) => !photoCategories.containsKey(k)),
  ];

  // ------------------------------------------------------------- main pages
  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.letter,
      margin: const pw.EdgeInsets.all(36),
      maxPages: 1000, // the default stops at 20
      header: (_) => pw.Container(
        margin: const pw.EdgeInsets.only(bottom: 12),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(pdfText(company),
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            pw.Text('Job report  ${_day.format(now)}', style: _small),
          ],
        ),
      ),
      footer: (ctx) => pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text('Page ${ctx.pageNumber} of ${ctx.pagesCount}',
            style: _small),
      ),
      build: (_) => [
        pw.Text(pdfText(job.clientName),
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 8),
        ...[
          for (final a in job.addresses) fact(a.label, a.address),
          fact('Claim number', job.claimNumber),
          fact('Insurance carrier', job.insuranceCarrier),
          fact('Adjuster', job.adjusterName),
          fact('Type of work', c.jobType),
          fact('Branch', job.branch),
          fact('Started',
              job.startAt == null ? null : _dayTime.format(job.startAt!)),
          if (job.weatherAt != null && job.weatherTempC != null)
            fact(
              'Weather at intake',
              '${job.weatherTempC!.toStringAsFixed(1)} \u00B0C'
              '${job.weatherHumidity == null ? '' : ', ${job.weatherHumidity!.round()}% humidity'}'
              ' (${_dayTime.format(job.weatherAt!)}). '
              'Weather data: MET Norway, CC BY 4.0 '
              '(creativecommons.org/licenses/by/4.0)',
            ),
          if (c.includeNotes) fact('Notes', job.notes),
        ].whereType<pw.Widget>(),
        if (c.rooms.isNotEmpty) ...[
          heading('Rooms'),
          ...roomPdfContent(c.rooms),
        ],
        if (c.items.isNotEmpty) ...[
          heading('Affected items'),
          table(
            ['Item', 'Qty', 'Condition', 'Category', 'Room', 'Notes'],
            [
              for (final i in c.items)
                [
                  i.name,
                  '${i.quantity}',
                  itemConditionLabel(i.condition),
                  itemCategoryLabel(i.category),
                  i.roomName ?? '',
                  i.notes ?? '',
                ],
            ],
          ),
        ],
        if (c.equipment.isNotEmpty) ...[
          heading('Equipment'),
          table(
            ['Type', 'Units', 'Total days'],
            [
              for (final t in equipmentTotals(c.equipment, now))
                [equipmentLabel(t.kind, t.units), '${t.units}', '${t.days}'],
            ],
          ),
          pw.SizedBox(height: 8),
          table(
            ['Type', 'Unit', 'Room', 'Placed', 'Picked up', 'Days'],
            [
              for (final e in c.equipment)
                [
                  equipmentLabel(e.kind),
                  e.label ?? '',
                  e.roomName ?? '',
                  _dayTime.format(e.placedAt.toLocal()),
                  e.removedAt == null
                      ? 'Still on site'
                      : _dayTime.format(e.removedAt!.toLocal()),
                  '${equipmentDays(e, now)}',
                ],
            ],
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'Each started 24 hours on site counts as one day. Days for '
            'equipment still on site run to ${_dayTime.format(now)}.',
            style: _muted,
          ),
        ],
        if (c.moisture.isNotEmpty) ...[
          heading('Moisture readings'),
          table(
            [
              'Room and spot',
              'Material',
              'Taken',
              'Reading',
              'Dry target',
              'Outside',
              'By',
              'Note',
            ],
            [
              // Each spot together, oldest first, so it reads as it dried.
              for (final s in moistureSpots(c.moisture))
                for (final r in s.readings.reversed)
                  [
                    [r.roomName, r.spot].whereType<String>().join(', '),
                    r.material ?? '',
                    _dayTime.format(r.takenAt.toLocal()),
                    moistureValue(r.value, r.unit),
                    r.dryTarget == null
                        ? ''
                        : moistureValue(r.dryTarget!, r.unit),
                    r.weatherAt == null
                        ? ''
                        : '${r.weatherTempC!.toStringAsFixed(1)} \u00B0C, '
                            '${r.weatherHumidity!.round()}%',
                    r.takenBy ?? '',
                    r.notes ?? '',
                  ],
            ],
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'Readings without a % are on the meter\'s own scale. Outside is the '
            'temperature and humidity at the property when it was read.'
            '${c.moisture.any((r) => r.weatherAt != null) ? ' Weather data: MET Norway, CC BY 4.0 (creativecommons.org/licenses/by/4.0).' : ''}',
            style: _muted,
          ),
        ],
        if (c.selections.isNotEmpty) ...[
          heading('Customer selections'),
          table(
            ['Type', 'Room', 'Product', 'Color', 'Finish', 'Quantity', 'Notes'],
            [
              for (final s in c.selections)
                [
                  selectionKindLabel(s.kind),
                  s.roomName ?? '',
                  [s.brand, s.product].whereType<String>().join(' '),
                  [s.colorName, s.colorCode].whereType<String>().join(' '),
                  s.finish ?? '',
                  s.quantity ?? '',
                  s.notes ?? '',
                ],
            ],
          ),
        ],
        if (shown.isNotEmpty) ...[
          pw.NewPage(),
          heading('Photos (${shown.length})'),
          for (final k in categories)
            if (ordinary.any((p) => p.category == k)) ...[
              pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 6),
                child: pw.Text(pdfText(photoCategoryLabel(k)),
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              ),
              ...photoRows([
                for (final p in ordinary)
                  if (p.category == k) p,
              ]),
            ],
          if (affected.isNotEmpty) ...[
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 6),
              child: pw.Text('Affected items',
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            ),
            ...photoRows(affected),
          ],
        ],
        for (final s in c.signatures) ...[
          pw.NewPage(),
          heading(pdfText(s.title)),
          ...paragraphs(s.body),
          pw.SizedBox(height: 14),
          _signature(SignatureStrokes.fromJson(s.strokes)),
          pw.SizedBox(height: 4),
          pw.Text(pdfText(s.signerName),
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          pw.Text(
            'Signed on a phone, ${_dayTime.format(s.signedAt.toLocal())}'
            '${s.witnessedBy == null ? '' : ', with ${pdfText(s.witnessedBy!)}'}',
            style: _muted,
          ),
        ],
      ],
    ),
  );

  return ReportResult(await doc.save(), missing);
}

pw.Widget _signature(SignatureStrokes s) {
  const width = 240.0;
  final height = (width / (s.aspect <= 0 ? 3 : s.aspect)).clamp(50.0, 160.0);
  return pw.Container(
    width: width,
    height: height,
    decoration: const pw.BoxDecoration(
      border: pw.Border(bottom: pw.BorderSide(color: PdfColors.grey600)),
    ),
    child: pw.CustomPaint(
      size: PdfPoint(width, height),
      painter: (PdfGraphics canvas, PdfPoint size) {
        canvas
          ..setStrokeColor(PdfColors.black)
          ..setLineWidth(1.4);
        for (final line in s.lines) {
          if (line.length < 2) continue;
          // PDF's y axis points up; the pad's points down.
          canvas.moveTo(
              line.first.x * size.x, size.y - line.first.y * size.y);
          for (final p in line.skip(1)) {
            canvas.lineTo(p.x * size.x, size.y - p.y * size.y);
          }
          canvas.strokePath();
        }
      },
    ),
  );
}
