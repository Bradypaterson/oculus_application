import 'dart:math' as math;

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../data/database/app_database.dart';
import '../report/pdf_text.dart';
import 'room_geometry.dart';

String _n(double v) => v.toStringAsFixed(1);

pw.Widget _planDrawing(RoomPlanModel plan) {
  const w = 300.0, h = 200.0;
  return pw.Container(
    width: w,
    height: h,
    decoration: pw.BoxDecoration(border: pw.Border.all(color: PdfColors.grey400)),
    child: pw.CustomPaint(
      size: const PdfPoint(w, h),
      painter: (PdfGraphics canvas, PdfPoint size) {
        if (plan.points.length < 3) return;
        const pad = 14.0;
        final minX = plan.points.map((p) => p.x).reduce(math.min);
        final minY = plan.points.map((p) => p.y).reduce(math.min);
        final pw0 = math.max(plan.maxX - minX, 0.1);
        final ph0 = math.max(plan.maxY - minY, 0.1);
        final scale =
            math.min((size.x - pad * 2) / pw0, (size.y - pad * 2) / ph0);
        final offX = (size.x - pw0 * scale) / 2;
        final offY = (size.y - ph0 * scale) / 2;
        // PDF's y axis points up; the plan's points down.
        double x(Pt p) => offX + (p.x - minX) * scale;
        double y(Pt p) => size.y - (offY + (p.y - minY) * scale);

        canvas
          ..setStrokeColor(PdfColors.black)
          ..setLineWidth(1.6)
          ..moveTo(x(plan.points.first), y(plan.points.first));
        for (final p in plan.points.skip(1)) {
          canvas.lineTo(x(p), y(p));
        }
        canvas
          ..closePath()
          ..strokePath();

        for (final o in plan.openings) {
          canvas
            ..setStrokeColor(switch (o.type) {
              'window' => PdfColors.blue,
              'door' => PdfColors.brown,
              _ => PdfColors.grey,
            })
            ..setLineWidth(3.2)
            ..moveTo(x(o.a), y(o.a))
            ..lineTo(x(o.b), y(o.b))
            ..strokePath();
        }
      },
    ),
  );
}

/// Every room with its plan and quantities, after a table of totals. Room notes
/// are for staff only, so they are deliberately left out. Shared by the rooms
/// PDF and the job report.
List<pw.Widget> roomPdfContent(List<Room> rooms) {
  var totalFloor = 0.0, totalWall = 0.0, totalBase = 0.0, totalCut = 0.0;
  var totalCasing = 0.0;
  final blocks = <pw.Widget>[];
  final summaryRows = <List<String>>[];

  for (final r in rooms) {
    final plan = RoomPlanModel.fromJsonString(r.planJson);
    pw.Widget body;
    if (plan == null) {
      body = pw.Text('No plan available for this room.');
    } else {
      final q = RoomQuantities.from(
        plan,
        doorCount: r.doorCount,
        windowCount: r.windowCount,
        cutHeightFt: r.cutHeightFt,
      );
      totalFloor += q.floorSf;
      totalWall += q.netWallSf;
      totalBase += q.baseboardLf;
      totalCut += q.floodCutLf;
      totalCasing += q.casingLf;
      summaryRows.add([
        pdfText(r.name),
        _n(q.floorSf),
        _n(q.netWallSf),
        _n(q.baseboardLf),
        q.casingLf > 0 ? _n(q.casingLf) : '-',
        q.floodCutLf > 0 ? _n(q.floodCutLf) : '-',
      ]);
      final ext = plan.extents;
      body = pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          _planDrawing(plan),
          pw.SizedBox(width: 16),
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                for (final line in [
                  'Size: ${formatFeetInches(ext.length)} x ${formatFeetInches(ext.width)}',
                  'Ceiling height: ${formatFeetInches(plan.heightFt)}',
                  'Floor / ceiling: ${_n(q.floorSf)} sq ft',
                  'Wall area (net): ${_n(q.netWallSf)} sq ft',
                  'Wall area (gross): ${_n(q.grossWallSf)} sq ft',
                  'Openings: ${_n(q.openingsSf)} sq ft',
                  'Perimeter: ${_n(q.perimeterLf)} lin ft',
                  'Baseboard: ${_n(q.baseboardLf)} lin ft',
                  'Doors: ${q.doors}   Windows: ${q.windows}',
                  if (q.doorCasingLf > 0)
                    'Door casing: ${_n(q.doorCasingLf)} lin ft',
                  if (q.windowCasingLf > 0)
                    'Window casing: ${_n(q.windowCasingLf)} lin ft',
                  if (q.casingEstimated)
                    'Casing uses typical door and window sizes.',
                  if (q.openingCasingLf > 0)
                    'Open doorways, if cased: ${_n(q.openingCasingLf)} lin ft',
                  if (q.floodCutLf > 0)
                    'Flood cut at ${formatFeetInches(r.cutHeightFt ?? 0)}: '
                        '${_n(q.floodCutLf)} lin ft, ${_n(q.floodCutSf)} sq ft',
                  if (plan.approximate)
                    'Note: outline is approximate (walls did not close).',
                ])
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 3),
                    child: pw.Text(line, style: const pw.TextStyle(fontSize: 10)),
                  ),
              ],
            ),
          ),
        ],
      );
    }

    blocks.add(
      pw.Container(
        margin: const pw.EdgeInsets.only(bottom: 16),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              '${pdfText(r.name)}  (${r.scanSource == 'lidar' ? 'LiDAR scan' : 'typed in'})',
              style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 6),
            body,
            if (plan != null && plan.openings.isNotEmpty) ...[
              pw.SizedBox(height: 4),
              pw.Wrap(
                spacing: 14,
                runSpacing: 2,
                children: [
                  for (final (:name, opening: o) in plan.namedOpenings)
                    pw.Text(
                      '$name: ${formatFeetInches(o.widthFt)} x '
                      '${formatFeetInches(o.heightFt)}, '
                      'casing ${_n(o.trimFt)} lin ft',
                      style: const pw.TextStyle(fontSize: 9),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  return [
    if (summaryRows.isNotEmpty) ...[
      pw.Text('Summary',
          style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 6),
      pw.TableHelper.fromTextArray(
        headers: [
          'Room',
          'Floor sq ft',
          'Wall sq ft',
          'Baseboard lin ft',
          'Casing lin ft',
          'Flood cut lin ft',
        ],
        data: [
          ...summaryRows,
          [
            'TOTAL',
            _n(totalFloor),
            _n(totalWall),
            _n(totalBase),
            totalCasing > 0 ? _n(totalCasing) : '-',
            totalCut > 0 ? _n(totalCut) : '-',
          ],
        ],
        headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10),
        cellStyle: const pw.TextStyle(fontSize: 10),
      ),
      pw.SizedBox(height: 18),
    ],
    ...blocks,
    if (totalCasing > 0)
      pw.Text(
        "Casing is for each room's side of the wall. Doors: both sides and "
        'the top. Windows: all four sides. Open doorways are not in the '
        'total.',
        style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700),
      ),
    pw.Text(
      'Measurements come from a phone scan or typed-in sizes and should be '
      'checked on site before use in a final estimate.',
      style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700),
    ),
  ];
}

/// A scope sheet for one job: just the rooms.
Future<void> shareJobRoomsPdf({
  required Job job,
  required List<Room> rooms,
  required String companyName,
}) async {
  final doc = pw.Document();
  final dateText = DateTime.now().toString().substring(0, 10);

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.letter,
      maxPages: 500, // the default stops at 20
      margin: const pw.EdgeInsets.all(36),
      header: (_) => pw.Container(
        margin: const pw.EdgeInsets.only(bottom: 12),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(companyName.isEmpty ? 'Mendstead' : pdfText(companyName),
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            pw.Text('Room measurements  $dateText',
                style: const pw.TextStyle(fontSize: 10)),
          ],
        ),
      ),
      footer: (ctx) => pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text('Page ${ctx.pageNumber} of ${ctx.pagesCount}',
            style: const pw.TextStyle(fontSize: 9)),
      ),
      build: (_) => [
        pw.Text(pdfText(job.clientName),
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
        pw.Text(pdfText(job.propertyAddress)),
        if (job.claimNumber != null && job.claimNumber!.isNotEmpty)
          pw.Text('Claim: ${pdfText(job.claimNumber!)}'),
        pw.SizedBox(height: 14),
        ...roomPdfContent(rooms),
      ],
    ),
  );

  final bytes = await doc.save();
  final safe = job.clientName.replaceAll(RegExp(r'[^A-Za-z0-9 ]'), '').trim();
  await Printing.sharePdf(
    bytes: bytes,
    filename: 'Room measurements ${safe.isEmpty ? 'job' : safe}.pdf',
  );
}
