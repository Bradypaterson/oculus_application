import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';

/// The logo: an M under a roof that sticks out past it, so it reads as a house.
/// The same drawing as the app icon.
class MendsteadMark extends StatelessWidget {
  const MendsteadMark({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    // The green nearly disappears on the dark background, so there it's white.
    final light = Theme.of(context).brightness == Brightness.light;
    return CustomPaint(
      size: Size(width, width * _MarkPainter.box.height / _MarkPainter.box.width),
      painter: _MarkPainter(
        light ? AppColors.brandGreen : Colors.white,
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter(this.color);

  final Color color;

  /// The drawing with room for its line, on a 100 by 100 grid.
  static const box = Rect.fromLTRB(0, 11, 100, 95);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / box.width);
    canvas.translate(-box.left, -box.top);
    final path = Path()
      // the roof, sticking out past the walls
      ..moveTo(5, 47)
      ..lineTo(50, 16)
      ..lineTo(95, 47)
      // the M under it
      ..moveTo(20, 90)
      ..lineTo(20, 50)
      ..lineTo(50, 73)
      ..lineTo(80, 50)
      ..lineTo(80, 90);
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_MarkPainter old) => old.color != color;
}
