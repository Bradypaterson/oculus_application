import 'dart:convert';

/// A drawn signature. Points are 0 to 1 across the pad, so it can be redrawn
/// at any size, on screen or in a PDF.
class SignatureStrokes {
  const SignatureStrokes(this.lines, {this.aspect = 3});

  final List<List<({double x, double y})>> lines;

  /// Width of the pad divided by its height.
  final double aspect;

  String toJson() => jsonEncode({
        'r': _round(aspect),
        's': [
          for (final line in lines)
            [
              for (final p in line) ...[_round(p.x), _round(p.y)],
            ],
        ],
      });

  /// Unreadable text gives an empty signature.
  factory SignatureStrokes.fromJson(String text) {
    try {
      final m = jsonDecode(text) as Map<String, dynamic>;
      return SignatureStrokes(
        [
          for (final s in m['s'] as List)
            [
              for (var i = 0; i + 1 < (s as List).length; i += 2)
                (
                  x: (s[i] as num).toDouble(),
                  y: (s[i + 1] as num).toDouble(),
                ),
            ],
        ],
        aspect: (m['r'] as num).toDouble(),
      );
    } catch (_) {
      return const SignatureStrokes([]);
    }
  }

  static double _round(double v) => (v * 10000).roundToDouble() / 10000;
}
