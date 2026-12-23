import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/units.dart';
import 'room_geometry.dart';

/// A 3D model of a scanned room that can be turned with one finger and
/// zoomed with two. Walls, floor, doors and windows come from the scan.
class Room3DView extends StatefulWidget {
  const Room3DView({super.key, required this.plan, this.units = const Units()});

  final RoomPlanModel plan;
  final Units units;

  @override
  State<Room3DView> createState() => _Room3DViewState();
}

class _Room3DViewState extends State<Room3DView> {
  double _yaw = 0.4;
  double _pitch = 0.6;
  double _zoom = 1;
  double _startZoom = 1;
  bool _labels = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onScaleStart: (_) => _startZoom = _zoom,
            onScaleUpdate: (d) => setState(() {
              _yaw -= d.focalPointDelta.dx * 0.01;
              _pitch = (_pitch + d.focalPointDelta.dy * 0.01).clamp(0.0, 1.5);
              if (d.pointerCount > 1) {
                _zoom = (_startZoom * d.scale).clamp(0.4, 4.0);
              }
            }),
            child: CustomPaint(
              size: Size.infinite,
              painter: _Room3DPainter(
                widget.plan,
                yaw: _yaw,
                pitch: _pitch,
                zoom: _zoom,
                labels: _labels,
                units: widget.units,
                lineColor: theme.colorScheme.onSurface,
                textColor: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                'Drag to turn. Pinch to zoom.',
                style: theme.textTheme.bodySmall,
              ),
            ),
            FilterChip(
              label: const Text('Sizes'),
              selected: _labels,
              onSelected: (v) => setState(() => _labels = v),
            ),
            IconButton(
              tooltip: 'Reset view',
              icon: const Icon(Icons.refresh),
              onPressed: () => setState(() {
                _yaw = 0.4;
                _pitch = 0.6;
                _zoom = 1;
              }),
            ),
          ],
        ),
      ],
    );
  }
}

/// Full screen version.
class Room3DScreen extends StatelessWidget {
  const Room3DScreen({
    super.key,
    required this.plan,
    required this.title,
    this.units = const Units(),
  });

  final RoomPlanModel plan;
  final Units units;
  final String title;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Room3DView(plan: plan, units: units),
          ),
        ),
      );
}

class _Face {
  _Face(this.pts, this.depth, this.fill, this.stroke, {this.strokeWidth = 1});
  final List<Offset> pts;
  final double depth;
  final Color fill;
  final Color stroke;
  final double strokeWidth;
}

class _Label {
  _Label(this.at, this.text, this.depth);
  final Offset at;
  final String text;
  final double depth;
}

class _Room3DPainter extends CustomPainter {
  _Room3DPainter(
    this.plan, {
    required this.yaw,
    required this.pitch,
    required this.zoom,
    required this.labels,
    required this.units,
    required this.lineColor,
    required this.textColor,
  });

  final RoomPlanModel plan;
  final Units units;
  final double yaw;
  final double pitch;
  final double zoom;
  final bool labels;
  final Color lineColor;
  final Color textColor;

  static const _doorColor = Color(0xFF8D6E63);
  static const _windowColor = Color(0xFF1E88E5);
  static const _openingColor = Color(0xFF9E9E9E);

  @override
  void paint(Canvas canvas, Size size) {
    final pts = plan.points;
    if (pts.length < 3) return;
    final h = plan.heightFt;

    final cx = (pts.map((p) => p.x).reduce(math.min) +
            pts.map((p) => p.x).reduce(math.max)) /
        2;
    final cy = (pts.map((p) => p.y).reduce(math.min) +
            pts.map((p) => p.y).reduce(math.max)) /
        2;
    final cz = h / 2;

    final cosY = math.cos(yaw), sinY = math.sin(yaw);
    final cosP = math.cos(pitch), sinP = math.sin(pitch);

    // x, y in plan feet, z up in feet. Returns screen x, screen y, depth.
    (double, double, double) proj(double x, double y, double z) {
      final dx = x - cx, dy = y - cy, dz = z - cz;
      final x1 = dx * cosY - dy * sinY;
      final y1 = dx * sinY + dy * cosY;
      final sx = x1;
      // The camera stands on the +y side looking down, so +y (the bottom of the
      // 2D plan) is nearest and lowest on screen. Using the other side would
      // show the room mirrored.
      final sy = y1 * sinP - dz * cosP;
      final depth = -y1 * cosP - dz * sinP;
      return (sx, sy, depth);
    }

    // Find a scale that fits the model on screen, for any angle.
    final radius = math.sqrt(
      math.pow(plan.maxX - (pts.map((p) => p.x).reduce(math.min)), 2) +
          math.pow(plan.maxY - (pts.map((p) => p.y).reduce(math.min)), 2) +
          h * h,
    );
    final scale = math.min(size.width, size.height) / (radius * 1.15) * zoom;
    final mid = Offset(size.width / 2, size.height / 2);

    Offset toScreen((double, double, double) p) =>
        Offset(mid.dx + p.$1 * scale, mid.dy + p.$2 * scale);

    final faces = <_Face>[];
    final tags = <_Label>[];

    // Floor
    final floorPts = [for (final p in pts) proj(p.x, p.y, 0)];
    faces.add(_Face(
      [for (final p in floorPts) toScreen(p)],
      double.infinity, // always drawn first
      lineColor.withValues(alpha: 0.10),
      lineColor.withValues(alpha: 0.5),
    ));

    // Walls
    for (var i = 0; i < pts.length; i++) {
      final a = pts[i];
      final b = pts[(i + 1) % pts.length];
      final q = [
        proj(a.x, a.y, 0),
        proj(b.x, b.y, 0),
        proj(b.x, b.y, h),
        proj(a.x, a.y, h),
      ];
      faces.add(_Face(
        [for (final p in q) toScreen(p)],
        q.map((p) => p.$3).reduce((x, y) => x + y) / 4,
        lineColor.withValues(alpha: 0.07),
        lineColor.withValues(alpha: 0.85),
        strokeWidth: 2,
      ));
    }

    // Doors, windows and openings, sitting on top of their wall.
    for (final o in plan.openings) {
      final z0 = o.sillFt;
      final z1 = math.min(h, o.sillFt + o.heightFt);
      final q = [
        proj(o.a.x, o.a.y, z0),
        proj(o.b.x, o.b.y, z0),
        proj(o.b.x, o.b.y, z1),
        proj(o.a.x, o.a.y, z1),
      ];
      final color = switch (o.type) {
        'window' => _windowColor,
        'door' => _doorColor,
        _ => _openingColor,
      };
      final depth = q.map((p) => p.$3).reduce((x, y) => x + y) / 4 - 0.5;
      faces.add(_Face(
        [for (final p in q) toScreen(p)],
        depth,
        color.withValues(alpha: 0.45),
        color,
        strokeWidth: 2.5,
      ));
      final m = proj(
        (o.a.x + o.b.x) / 2,
        (o.a.y + o.b.y) / 2,
        (z0 + z1) / 2,
      );
      tags.add(_Label(
        toScreen(m),
        '${units.length(o.widthFt)} x ${units.length(o.heightFt)}',
        depth,
      ));
    }

    // Far faces first.
    faces.sort((a, b) => b.depth.compareTo(a.depth));
    for (final f in faces) {
      final path = Path()..moveTo(f.pts.first.dx, f.pts.first.dy);
      for (final p in f.pts.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      path.close();
      canvas.drawPath(path, Paint()..color = f.fill);
      canvas.drawPath(
        path,
        Paint()
          ..color = f.stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = f.strokeWidth
          ..strokeJoin = StrokeJoin.round,
      );
    }

    if (labels) {
      for (final t in tags) {
        final tp = TextPainter(
          text: TextSpan(
            text: t.text,
            style: const TextStyle(
              color: Color(0xFF222222),
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        final r = Rect.fromCenter(
          center: t.at,
          width: tp.width + 6,
          height: tp.height + 2,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(r, const Radius.circular(4)),
          Paint()..color = const Color(0xCCFFFFFF),
        );
        tp.paint(canvas, Offset(r.left + 3, r.top + 1));
      }

      // Ceiling height next to the first wall corner.
      final top = toScreen(proj(pts.first.x, pts.first.y, h));
      final tp = TextPainter(
        text: TextSpan(
          text: 'Ceiling ${units.length(h)}',
          style: TextStyle(color: textColor, fontSize: 11),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, top + const Offset(6, -16));
    }
  }

  @override
  bool shouldRepaint(_Room3DPainter old) =>
      old.yaw != yaw ||
      old.pitch != pitch ||
      old.zoom != zoom ||
      old.labels != labels ||
      old.lineColor != lineColor ||
      old.textColor != textColor ||
      old.units != units ||
      old.plan != plan;
}
