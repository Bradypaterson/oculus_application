import 'package:material_ui/material_ui.dart';

/// The logo: an M and a house in one line, with a diamond like an open eye.
/// The same drawing as the app icon.
class MendsteadMark extends StatelessWidget {
  const MendsteadMark({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    // The bright yellow is hard to see on white, so light mode's is deeper.
    final light = Theme.of(context).brightness == Brightness.light;
    return CustomPaint(
      size: Size(width, width * _MarkPainter.box.height / _MarkPainter.box.width),
      painter: _MarkPainter(
        light ? const Color(0xFFF5B400) : const Color(0xFFFFD200),
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter(this.color);

  final Color color;

  /// The drawing with room for its line, on a 100 by 100 grid.
  static const box = Rect.fromLTRB(8, 16, 92, 94);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / box.width);
    canvas.translate(-box.left, -box.top);
    final path = Path()
      ..moveTo(12, 90)
      ..lineTo(12, 44)
      ..lineTo(50, 20)
      ..lineTo(88, 44)
      ..lineTo(88, 90)
      ..moveTo(12, 44)
      ..lineTo(50, 74)
      ..lineTo(88, 44);
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_MarkPainter old) => old.color != color;
}
