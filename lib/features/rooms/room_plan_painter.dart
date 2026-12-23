import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../core/units.dart';
import 'room_geometry.dart';

/// Draws a room's 2D plan with wall lengths, doors and windows.
class RoomPlanPainter extends CustomPainter {
  RoomPlanPainter(
    this.plan, {
    required this.lineColor,
    required this.textColor,
    this.units = const Units(),
  });

  final RoomPlanModel plan;
  final Color lineColor;
  final Color textColor;
  final Units units;

  @override
  void paint(Canvas canvas, Size size) {
    if (plan.points.length < 3) return;
    const pad = 36.0;

    final minX = plan.points.map((p) => p.x).reduce(math.min);
    final minY = plan.points.map((p) => p.y).reduce(math.min);
    final w = math.max(plan.maxX - minX, 0.1);
    final h = math.max(plan.maxY - minY, 0.1);
    final scale = math.min((size.width - pad * 2) / w, (size.height - pad * 2) / h);
    final offX = (size.width - w * scale) / 2;
    final offY = (size.height - h * scale) / 2;

    Offset o(Pt p) => Offset(offX + (p.x - minX) * scale, offY + (p.y - minY) * scale);

    final fill = Paint()..color = lineColor.withValues(alpha: 0.08);
    final wall = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeJoin = StrokeJoin.round;

    final path = Path()..moveTo(o(plan.points.first).dx, o(plan.points.first).dy);
    for (final p in plan.points.skip(1)) {
      path.lineTo(o(p).dx, o(p).dy);
    }
    path.close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, wall);

    // Openings
    for (final op in plan.openings) {
      final paint = Paint()
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.butt
        ..color = switch (op.type) {
          'window' => const Color(0xFF1E88E5),
          'door' => const Color(0xFF8D6E63),
          _ => const Color(0xFF9E9E9E),
        };
      canvas.drawLine(o(op.a), o(op.b), paint);
    }

    // Wall lengths, pushed a little outside the room.
    final cx = plan.points.map((p) => p.x).reduce((a, b) => a + b) / plan.points.length;
    final cy = plan.points.map((p) => p.y).reduce((a, b) => a + b) / plan.points.length;
    for (var i = 0; i < plan.points.length; i++) {
      final a = plan.points[i];
      final b = plan.points[(i + 1) % plan.points.length];
      final len = a.distanceTo(b);
      if (len < 1.0) continue;
      final mid = Pt((a.x + b.x) / 2, (a.y + b.y) / 2);
      var dx = mid.x - cx, dy = mid.y - cy;
      final dl = math.sqrt(dx * dx + dy * dy);
      if (dl > 0) {
        dx /= dl;
        dy /= dl;
      }
      final pos = o(mid) + Offset(dx, dy) * 16;
      final tp = TextPainter(
        text: TextSpan(
          text: units.length(len),
          style: TextStyle(fontSize: 11, color: textColor),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, pos - Offset(tp.width / 2, tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(RoomPlanPainter old) =>
      old.plan != plan ||
      old.lineColor != lineColor ||
      old.textColor != textColor ||
      old.units != units;
}
