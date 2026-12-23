import 'package:material_ui/material_ui.dart';

import 'signature_strokes.dart';

/// White box to sign in with a finger.
class SignaturePad extends StatefulWidget {
  const SignaturePad({super.key, required this.onChanged, this.height = 160});

  /// Null while there is nothing drawn.
  final ValueChanged<SignatureStrokes?> onChanged;
  final double height;

  @override
  State<SignaturePad> createState() => SignaturePadState();
}

class SignaturePadState extends State<SignaturePad> {
  final List<List<({double x, double y})>> _lines = [];
  int? _finger;

  void clear() {
    setState(_lines.clear);
    widget.onChanged(null);
  }

  void _add(Offset at, Size size, {required bool start}) {
    final p = (
      x: (at.dx / size.width).clamp(0.0, 1.0),
      y: (at.dy / size.height).clamp(0.0, 1.0),
    );
    setState(() {
      if (start) {
        _lines.add([p]);
      } else {
        _lines.last.add(p);
      }
    });
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, box) {
          final size = Size(box.maxWidth, widget.height);
          void end(int finger) {
            if (_finger != finger) return;
            _finger = null;
            // A single dot is not a signature.
            final drawn = _lines.any((l) => l.length > 3);
            widget.onChanged(drawn
                ? SignatureStrokes(
                    [for (final l in _lines) List.of(l)],
                    aspect: size.width / size.height,
                  )
                : null);
          }

          return Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: (e) {
              if (_finger != null) return; // ignore a resting palm
              _finger = e.pointer;
              _add(e.localPosition, size, start: true);
            },
            onPointerMove: (e) {
              if (_finger == e.pointer) {
                _add(e.localPosition, size, start: false);
              }
            },
            onPointerUp: (e) => end(e.pointer),
            onPointerCancel: (e) => end(e.pointer),
            child: SignatureView(
              strokes: SignatureStrokes(_lines),
              height: widget.height,
              hint: _lines.isEmpty ? 'Sign here' : null,
            ),
          );
        },
      );
}

/// Shows a signature in black on white.
class SignatureView extends StatelessWidget {
  const SignatureView({
    super.key,
    required this.strokes,
    required this.height,
    this.hint,
  });

  final SignatureStrokes strokes;
  final double height;
  final String? hint;

  @override
  Widget build(BuildContext context) => Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          // So the white box still has an edge in light mode.
          border: Border.all(color: Theme.of(context).colorScheme.outline),
        ),
        clipBehavior: Clip.antiAlias,
        child: CustomPaint(
          painter: _StrokesPainter(strokes),
          child: hint == null
              ? null
              : Center(
                  child: Text(hint!,
                      style: const TextStyle(color: Color(0xFF9AA4B2))),
                ),
        ),
      );
}

class _StrokesPainter extends CustomPainter {
  _StrokesPainter(this.strokes);
  final SignatureStrokes strokes;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    for (final line in strokes.lines) {
      if (line.isEmpty) continue;
      final path = Path()
        ..moveTo(line.first.x * size.width, line.first.y * size.height);
      for (final p in line.skip(1)) {
        path.lineTo(p.x * size.width, p.y * size.height);
      }
      canvas.drawPath(path, paint);
    }
  }

  // The pad adds to the same lists while drawing.
  @override
  bool shouldRepaint(_StrokesPainter old) => true;
}
