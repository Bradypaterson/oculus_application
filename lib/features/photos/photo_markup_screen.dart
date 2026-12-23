import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show compute;
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import 'photo_repository.dart';

/// Opens [photo] to draw on. Saves the drawing as a new photo beside it, so the
/// original is never changed. Returns the new photo, or null if nothing was
/// saved.
Future<Photo?> drawOnPhoto(
  BuildContext context,
  PhotoRepository repo,
  Photo photo,
) async {
  final messenger = ScaffoldMessenger.of(context);
  // Covers the bottom bar, and turns off swiping back, which would get in the
  // way of drawing from the left edge.
  final navigator = Navigator.of(context, rootNavigator: true);
  final path = await repo.localFileFor(photo);
  if (path == null) {
    messenger.showSnackBar(const SnackBar(
      content: Text('This photo needs a connection to download first.'),
    ));
    return null;
  }
  return navigator.push<Photo>(
    MaterialPageRoute<Photo>(
      fullscreenDialog: true,
      builder: (_) => _MarkupScreen(photo: photo, path: path, repo: repo),
    ),
  );
}

enum _Tool {
  arrow('Arrow'),
  circle('Circle'),
  text('Text'),
  pen('Pen'),
  eraser('Eraser');

  const _Tool(this.label);
  final String label;
}

Offset _turn(Offset p, double angle) {
  final c = math.cos(angle), s = math.sin(angle);
  return Offset(p.dx * c - p.dy * s, p.dx * s + p.dy * c);
}

double _toLine(Offset p, Offset a, Offset b) {
  final along = b - a;
  final length2 = along.distanceSquared;
  if (length2 == 0) return (p - a).distance;
  final t = (((p - a).dx * along.dx + (p - a).dy * along.dy) / length2)
      .clamp(0.0, 1.0);
  return (p - (a + along * t)).distance;
}

/// One thing drawn. Everything is measured in "sides": 1 is the photo's shorter
/// side. So it looks the same on screen and in the saved picture, and turning
/// it never stretches it.
class _Mark {
  _Mark(
    this.tool,
    this.color, {
    this.points = const [],
    this.center = Offset.zero,
    this.half = Offset.zero,
    this.angle = 0,
    this.scale = 1,
    this.text = '',
  });

  final _Tool tool;
  Color color;

  /// Every point of a pen line, or an arrow's start and tip.
  List<Offset> points;

  /// For a circle or words: the middle, and how far it is turned.
  Offset center;
  double angle;

  /// A circle's half width and half height.
  Offset half;

  /// How much bigger or smaller the words are than usual.
  double scale;
  String text;

  _Mark copy() => _Mark(
        tool,
        color,
        points: [...points],
        center: center,
        half: half,
        angle: angle,
        scale: scale,
        text: text,
      );

  /// Pen lines are rubbed out instead of being picked up.
  bool get canSelect => tool != _Tool.pen;
  bool get isArrow => tool == _Tool.arrow;

  Offset get middle => isArrow ? (points.first + points.last) / 2 : center;

  /// Half the width and height of the box around it, before it is turned.
  Offset get box => tool == _Tool.text ? _wordsHalf(this) : half;

  void shift(Offset by) {
    points = [for (final p in points) p + by];
    center += by;
  }

  /// Moves, turns and resizes [base] the way two fingers did.
  void pinchFrom(_Mark base, Offset from, Offset to, double by, double turn) {
    Offset f(Offset p) => to + _turn((p - from) * by, turn);
    points = [for (final p in base.points) f(p)];
    center = f(base.center);
    half = Offset(
      math.max(0.02, base.half.dx * by),
      math.max(0.02, base.half.dy * by),
    );
    scale = (base.scale * by).clamp(0.4, 8.0);
    angle = base.angle + turn;
  }

  /// Whether a touch at [p] is on it. The inside of a circle only counts once
  /// it is selected ([solid]), so you can still draw inside one.
  bool hit(Offset p, double reach, {bool solid = false}) {
    if (isArrow) return _toLine(p, points.first, points.last) < reach;
    final at = _turn(p - center, -angle);
    if (tool == _Tool.text || solid) {
      return at.dx.abs() < box.dx + reach && at.dy.abs() < box.dy + reach;
    }
    for (var i = 0; i < 48; i++) {
      final a = i * math.pi / 24;
      final edge = Offset(half.dx * math.cos(a), half.dy * math.sin(a));
      if ((at - edge).distance < reach) return true;
    }
    return false;
  }
}

/// Words are laid out at a fixed size, then scaled. 1000 here is one side.
const _wordSize = 50.0, _wordPad = 15.0;

TextPainter _words(_Mark m) => TextPainter(
      text: TextSpan(
        text: m.text,
        style: TextStyle(
          color: m.color,
          fontSize: _wordSize,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: 800);

Offset _wordsHalf(_Mark m) {
  final words = _words(m);
  final half = Offset(words.width / 2 + _wordPad, words.height / 2 + _wordPad) *
      (m.scale / 1000);
  words.dispose();
  return half;
}

/// [side] is the photo's shorter side in pixels.
void _paintMarks(Canvas canvas, double side, List<_Mark> marks) {
  final width = side * 0.011;
  for (final m in marks) {
    canvas.save();
    if (m.tool == _Tool.text) {
      final words = _words(m);
      final size =
          Size(words.width + _wordPad * 2, words.height + _wordPad * 2);
      canvas
        ..translate(m.center.dx * side, m.center.dy * side)
        ..rotate(m.angle)
        ..scale(side * m.scale / 1000)
        ..translate(-size.width / 2, -size.height / 2)
        ..drawRRect(
          RRect.fromRectAndRadius(
            Offset.zero & size,
            const Radius.circular(_wordPad),
          ),
          Paint()..color = const Color(0xB3000000),
        );
      words.paint(canvas, const Offset(_wordPad, _wordPad));
      words.dispose();
      canvas.restore();
      continue;
    }

    final path = Path();
    if (m.tool == _Tool.circle) {
      canvas
        ..translate(m.center.dx * side, m.center.dy * side)
        ..rotate(m.angle);
      path.addOval(Rect.fromCenter(
        center: Offset.zero,
        width: m.half.dx * 2 * side,
        height: m.half.dy * 2 * side,
      ));
    } else {
      final at = [for (final p in m.points) p * side];
      if (at.length < 2) {
        canvas.restore();
        continue;
      }
      path.moveTo(at.first.dx, at.first.dy);
      for (final p in at.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      if (m.isArrow) {
        final tip = at.last, line = tip - at.first;
        // A short arrow gets a short head.
        final head = math.min(side * 0.07, line.distance * 0.5);
        for (final spread in [-0.5, 0.5]) {
          final end = tip - Offset.fromDirection(line.direction + spread, head);
          path
            ..moveTo(tip.dx, tip.dy)
            ..lineTo(end.dx, end.dy);
        }
      }
    }
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    // A dark edge first, so it shows on any photo.
    canvas.drawPath(
      path,
      paint
        ..color = const Color(0x99000000)
        ..strokeWidth = width * 1.7,
    );
    canvas.drawPath(
      path,
      paint
        ..color = m.color
        ..strokeWidth = width,
    );
    canvas.restore();
  }
}

/// The dots on whatever is selected.
enum _Grip { start, tip, corner, turn }

typedef _GripAt = ({_Grip grip, Offset at});

class _MarksPainter extends CustomPainter {
  _MarksPainter({
    required this.marks,
    required this.photo,
    required this.selected,
    required this.grips,
    required this.eraser,
    required this.eraserSize,
  });

  final List<_Mark> marks;

  /// Where the photo is, in the space being painted.
  final Rect photo;
  final _Mark? selected;
  final List<_GripAt> grips;

  /// Where the eraser is touching.
  final Offset? eraser;
  final double eraserSize;

  @override
  void paint(Canvas canvas, Size size) {
    final side = photo.shortestSide;
    canvas
      ..save()
      ..clipRect(photo)
      ..translate(photo.left, photo.top);
    _paintMarks(canvas, side, marks);
    canvas.restore();

    canvas.translate(photo.left, photo.top);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = const Color(0xFF38B6FF);
    if (eraser case final at?) {
      canvas.drawCircle(at * side, eraserSize * side,
          Paint()..color = const Color(0x55FFFFFF));
      canvas.drawCircle(at * side, eraserSize * side, line);
    }
    if (selected == null) return;
    final corners = [
      for (final g in grips)
        if (g.grip == _Grip.corner) g.at * side,
    ];
    if (corners.isNotEmpty) {
      canvas.drawPath(Path()..addPolygon(corners, true), line);
    }
    for (final g in grips) {
      final at = g.at * side;
      final turn = g.grip == _Grip.turn;
      if (turn) canvas.drawLine(selected!.center * side, at, line);
      canvas
        ..drawCircle(at, turn ? 12 : 9, Paint()..color = Colors.white)
        ..drawCircle(at, turn ? 12 : 9, line);
      if (turn) {
        // A little curved arrow, so it reads as "turn".
        canvas.drawArc(Rect.fromCircle(center: at, radius: 6), -2.4, 4.6, false,
            line);
        canvas.drawCircle(at + Offset.fromDirection(2.2, 6), 2.2,
            Paint()..color = const Color(0xFF38B6FF));
      }
    }
  }

  // The same marks are changed while drawing.
  @override
  bool shouldRepaint(_MarksPainter old) => true;
}

typedef _Pixels = ({Uint8List rgba, int width, int height});

Uint8List _toJpg(_Pixels p) => img.encodeJpg(
      img.Image.fromBytes(
        width: p.width,
        height: p.height,
        bytes: p.rgba.buffer,
        numChannels: 4,
      ),
      quality: 88,
    );

class _MarkupScreen extends StatefulWidget {
  const _MarkupScreen({
    required this.photo,
    required this.path,
    required this.repo,
  });

  final Photo photo;
  final String path;
  final PhotoRepository repo;

  @override
  State<_MarkupScreen> createState() => _MarkupScreenState();
}

/// What the finger that is down is doing.
enum _Doing { nothing, deciding, drawing, erasing, moving, gripping, pinching }

class _MarkupScreenState extends State<_MarkupScreen> {
  static const _colors = [
    (name: 'White', color: Colors.white),
    (name: 'Red', color: Color(0xFFFF3B30)),
    (name: 'Yellow', color: Color(0xFFFFD200)),
    (name: 'Blue', color: Color(0xFF38B6FF)),
  ];

  /// Longest side of the saved picture, so a huge photo can't run the phone
  /// out of memory.
  static const _maxSide = 2400;
  static const _eraserSize = 0.03;

  List<_Mark> _marks = [];

  /// How things were before each change, for Undo.
  final _before = <List<_Mark>>[];
  _Mark? _selected;
  _Tool _tool = _Tool.arrow;
  Color _color = _colors.first.color;
  ui.Image? _image;
  bool _failed = false;
  bool _saving = false;

  // The touch happening now. Positions are in sides, from the photo's corner.
  final _fingers = <int, Offset>{};
  _Doing _doing = _Doing.nothing;
  _Grip? _grip;
  Offset _start = Offset.zero;
  Offset _last = Offset.zero;
  bool _moved = false;
  bool _remembered = false;
  bool _wasSelected = false;
  double _turnFrom = 0;
  bool _turnBelow = false;
  ({_Mark mark, Offset a, Offset b})? _pinch;

  // Set each time the screen is laid out.
  Rect _photo = Rect.zero;
  Size _area = Size.zero;

  double get _side => _photo.shortestSide;

  /// [pixels] on screen, in sides.
  double _px(double pixels) => pixels / _side;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final codec =
          await ui.instantiateImageCodec(await File(widget.path).readAsBytes());
      final image = (await codec.getNextFrame()).image;
      codec.dispose();
      if (!mounted) {
        image.dispose();
        return;
      }
      setState(() => _image = image);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  void dispose() {
    _image?.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------- changing

  void _remember() => _before.add([for (final m in _marks) m.copy()]);

  /// Once per touch, just before it first changes something.
  void _rememberOnce() {
    if (_remembered) return;
    _remembered = true;
    // Saved as copies, so [_selected] stays the one being changed.
    _remember();
  }

  void _undo() {
    if (_before.isEmpty || _fingers.isNotEmpty) return;
    setState(() {
      _marks = _before.removeLast();
      _selected = null;
    });
  }

  void _delete() {
    final m = _selected;
    if (m == null || _fingers.isNotEmpty) return;
    _remember();
    setState(() {
      _marks.remove(m);
      _selected = null;
    });
  }

  void _pickColor(Color color) {
    final m = _selected;
    if (m != null && m.color != color) _remember();
    setState(() {
      _color = color;
      m?.color = color;
    });
  }

  Offset _inPhoto(Offset p) => Offset(
        p.dx.clamp(0.0, _photo.width / _side),
        p.dy.clamp(0.0, _photo.height / _side),
      );

  /// Its middle stays on the photo, so it can always be picked up again.
  void _keepOnPhoto(_Mark m) => m.shift(_inPhoto(m.middle) - m.middle);

  // ------------------------------------------------------------------- grips

  List<_GripAt> _grips(_Mark? m) {
    if (m == null) return const [];
    if (m.isArrow) {
      return [
        (grip: _Grip.start, at: m.points.first),
        (grip: _Grip.tip, at: m.points.last),
      ];
    }
    final gap = _px(8);
    final x = m.box.dx + gap, y = m.box.dy + gap;
    Offset at(double dx, double dy) => m.center + _turn(Offset(dx, dy), m.angle);
    final above = at(0, -y - _px(40)), below = at(0, y + _px(40));
    if (_grip != _Grip.turn) {
      // Below when there's no room above.
      final screen = Rect.fromLTWH(
        -_photo.left / _side,
        -_photo.top / _side,
        _area.width / _side,
        _area.height / _side,
      ).deflate(_px(12));
      _turnBelow = !screen.contains(above) && screen.contains(below);
    }
    return [
      (grip: _Grip.corner, at: at(-x, -y)),
      (grip: _Grip.corner, at: at(x, -y)),
      (grip: _Grip.corner, at: at(x, y)),
      (grip: _Grip.corner, at: at(-x, y)),
      (grip: _Grip.turn, at: _turnBelow ? below : above),
    ];
  }

  _Grip? _gripAt(Offset p) {
    final m = _selected;
    if (m == null) return null;
    // The middle always moves it, even when it is so small the dots crowd it.
    if (m.isArrow) {
      final length = (m.points.last - m.points.first).distance;
      if ((p - m.middle).distance < length * 0.2) return null;
    } else {
      final at = _turn(p - m.center, -m.angle);
      if (at.dx.abs() < m.box.dx * 0.5 && at.dy.abs() < m.box.dy * 0.5) {
        return null;
      }
    }
    _GripAt? best;
    for (final g in _grips(m)) {
      final d = (g.at - p).distance;
      if (d < _px(26) && (best == null || d < (best.at - p).distance)) best = g;
    }
    return best?.grip;
  }

  _Mark? _markAt(Offset p) {
    for (final m in _marks.reversed) {
      if (m.canSelect && m.hit(p, _px(16))) return m;
    }
    return null;
  }

  // ------------------------------------------------------------------ touches

  Offset _toSides(Offset local) => (local - _photo.topLeft) / _side;

  void _down(PointerDownEvent e) {
    if (_saving || _side == 0) return;
    final p = _toSides(e.localPosition);

    if (_fingers.isNotEmpty) {
      // A second finger resizes and turns what is selected. While drawing it is
      // only a resting palm.
      final m = _selected;
      if (_fingers.length == 1 &&
          m != null &&
          (_doing == _Doing.deciding ||
              _doing == _Doing.moving ||
              _doing == _Doing.gripping)) {
        final first = _fingers.values.first;
        _fingers[e.pointer] = p;
        _pinch = (mark: m.copy(), a: first, b: p);
        setState(() => _doing = _Doing.pinching);
      }
      return;
    }

    _fingers[e.pointer] = p;
    _start = _last = p;
    _moved = _remembered = false;
    _wasSelected = false;
    setState(() {
      _grip = _gripAt(p);
      final chosen = _selected;
      if (_grip != null) {
        _doing = _Doing.gripping;
        _turnFrom = chosen!.angle - (p - chosen.middle).direction;
      } else if (chosen != null && chosen.hit(p, _px(12), solid: true)) {
        _doing = _Doing.moving;
        _wasSelected = true;
      } else {
        // The pen and eraser work over the top of things. A tap still selects.
        final over = _tool == _Tool.pen || _tool == _Tool.eraser;
        final m = over ? null : _markAt(p);
        if (m != null) {
          _selected = m;
          _doing = _Doing.moving;
        } else {
          _doing = _Doing.deciding;
        }
      }
    });
  }

  void _move(PointerMoveEvent e) {
    if (!_fingers.containsKey(e.pointer)) return;
    final p = _toSides(e.localPosition);
    _fingers[e.pointer] = p;
    if (!_moved) {
      if ((p - _start).distance < _px(6) && _doing != _Doing.pinching) return;
      _moved = true;
    }
    setState(() {
      final m = _selected;
      switch (_doing) {
        case _Doing.nothing:
          break;
        case _Doing.deciding:
          _begin();
          _draw(p);
        case _Doing.drawing:
          _draw(p);
        case _Doing.erasing:
          _erase(_last, p);
        case _Doing.moving:
          _rememberOnce();
          m!.shift(p - _last);
          _keepOnPhoto(m);
        case _Doing.gripping:
          _rememberOnce();
          _pull(m!, p);
        case _Doing.pinching:
          final from = _pinch;
          if (from == null || _fingers.length < 2) break;
          final a = _fingers.values.first, b = _fingers.values.last;
          final was = from.b - from.a, now = b - a;
          if (was.distance < _px(4) || now.distance < _px(4)) break;
          _rememberOnce();
          m!.pinchFrom(from.mark, (from.a + from.b) / 2, (a + b) / 2,
              now.distance / was.distance, now.direction - was.direction);
          _keepOnPhoto(m);
      }
      _last = p;
    });
  }

  /// The finger moved on an empty spot: draw or rub out from where it started.
  void _begin() {
    _selected = null;
    switch (_tool) {
      case _Tool.text:
        _doing = _Doing.nothing; // Words are placed by tapping.
        return;
      case _Tool.eraser:
        _doing = _Doing.erasing;
        return;
      case _Tool.pen || _Tool.arrow || _Tool.circle:
        break;
    }
    _rememberOnce();
    final at = _inPhoto(_start);
    _marks.add(_Mark(_tool, _color, points: [at, at], center: at));
    _doing = _Doing.drawing;
  }

  void _draw(Offset to) {
    if (_doing == _Doing.erasing) return _erase(_last, to);
    if (_doing != _Doing.drawing) return;
    final m = _marks.last;
    final p = _inPhoto(to);
    switch (m.tool) {
      case _Tool.arrow:
        m.points = [m.points.first, p];
      case _Tool.circle:
        final from = _inPhoto(_start);
        m.center = (from + p) / 2;
        m.half = Offset((p.dx - from.dx).abs() / 2, (p.dy - from.dy).abs() / 2);
      case _Tool.pen:
        // Close together, so the eraser can take out any part of a fast line.
        final from = m.points.last;
        final steps = ((p - from).distance / 0.01).ceil();
        for (var i = 1; i <= steps; i++) {
          m.points.add(Offset.lerp(from, p, i / steps)!);
        }
      case _Tool.text || _Tool.eraser:
        break;
    }
  }

  /// Rubs out the parts of pen lines between two points, leaving the rest.
  void _erase(Offset a, Offset b) {
    bool gone(Offset p) => _toLine(p, a, b) < _eraserSize;
    if (!_marks.any((m) => m.tool == _Tool.pen && m.points.any(gone))) return;
    _rememberOnce();
    _marks = [
      for (final m in _marks)
        if (m.tool != _Tool.pen || !m.points.any(gone))
          m
        else
          ..._leftOf(m, gone),
    ];
  }

  List<_Mark> _leftOf(_Mark m, bool Function(Offset) gone) {
    final parts = <List<Offset>>[[]];
    for (final p in m.points) {
      if (!gone(p)) {
        parts.last.add(p);
      } else if (parts.last.isNotEmpty) {
        parts.add([]);
      }
    }
    return [
      for (final part in parts)
        if (part.length > 1) _Mark(_Tool.pen, m.color, points: part),
    ];
  }

  void _pull(_Mark m, Offset p) {
    switch (_grip) {
      case _Grip.start:
        m.points = [_inPhoto(p), m.points.last];
      case _Grip.tip:
        m.points = [m.points.first, _inPhoto(p)];
      case _Grip.corner:
        final at = _turn(p - m.center, -m.angle);
        final gap = _px(8);
        if (m.tool == _Tool.circle) {
          m.half = Offset(
            math.max(0.02, at.dx.abs() - gap),
            math.max(0.02, at.dy.abs() - gap),
          );
        } else {
          final was = (_last - m.center).distance;
          if (was > 0) {
            m.scale = (m.scale * (p - m.center).distance / was).clamp(0.4, 8.0);
          }
        }
      case _Grip.turn:
        var angle = _turnFrom + (p - m.center).direction;
        // Settles on straight when it's nearly there.
        final straight = (angle / (math.pi / 2)).round() * (math.pi / 2);
        if ((angle - straight).abs() < 0.06) angle = straight;
        m.angle = angle;
      case null:
        break;
    }
  }

  void _up(PointerEvent e) {
    if (_fingers.remove(e.pointer) == null) return;
    if (_fingers.isNotEmpty) {
      // One finger of a pinch lifted: wait for the other.
      setState(() {
        _doing = _Doing.nothing;
        _pinch = null;
      });
      return;
    }
    final tapped = !_moved && e is PointerUpEvent;
    final doing = _doing;
    Offset? words;
    _Mark? change;
    setState(() {
      _doing = _Doing.nothing;
      _grip = null;
      _pinch = null;
      if (doing == _Doing.drawing) {
        final m = _marks.last;
        final tiny = m.tool == _Tool.circle
            ? m.half.distance < 0.015
            : m.points.every((p) => (p - m.points.first).distance < 0.015);
        if (tiny) {
          _marks.removeLast();
          _before.removeLast();
        } else if (m.canSelect) {
          if (m.tool == _Tool.circle) {
            m.half =
                Offset(math.max(0.02, m.half.dx), math.max(0.02, m.half.dy));
          }
          _selected = m; // Ready to adjust.
        }
      } else if (doing == _Doing.deciding && tapped) {
        final m = _markAt(_start);
        if (m != null) {
          _selected = m;
        } else if (_selected != null) {
          _selected = null;
        } else if (_tool == _Tool.text) {
          words = _inPhoto(_start);
        }
      } else if (doing == _Doing.moving && tapped && _wasSelected) {
        // Tapping selected words again changes them.
        if (_selected?.tool == _Tool.text) change = _selected;
      }
    });
    if (words case final at?) _addText(at);
    if (change case final m?) _changeText(m);
  }

  Future<String?> _askWords([String initial = '']) async {
    final text = await showDialog<String>(
      context: context,
      builder: (_) => _TextDialog(initial: initial),
    );
    final t = text?.trim() ?? '';
    return t.isEmpty || !mounted ? null : t;
  }

  Future<void> _addText(Offset at) async {
    final text = await _askWords();
    if (text == null) return;
    _remember();
    final m = _Mark(_Tool.text, _color, center: at, text: text);
    // Nudged in from the edge so none of it is cut off, if it fits.
    double fit(double v, double half, double limit) => half * 2 >= limit
        ? limit / 2
        : v.clamp(half, limit - half);
    m.center = Offset(
      fit(at.dx, m.box.dx, _photo.width / _side),
      fit(at.dy, m.box.dy, _photo.height / _side),
    );
    setState(() {
      _marks.add(m);
      _selected = m;
    });
  }

  Future<void> _changeText(_Mark m) async {
    final text = await _askWords(m.text);
    if (text == null || text == m.text) return;
    _remember();
    setState(() => m.text = text);
  }

  Future<void> _save() async {
    final image = _image;
    if (image == null || _saving || _fingers.isNotEmpty) return;
    setState(() {
      _saving = true;
      _selected = null;
    });
    final messenger = ScaffoldMessenger.of(context);
    try {
      final longest = math.max(image.width, image.height);
      final scale = longest > _maxSide ? _maxSide / longest : 1.0;
      final width = (image.width * scale).round();
      final height = (image.height * scale).round();
      final size = Size(width.toDouble(), height.toDouble());

      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      canvas.drawImageRect(
        image,
        Offset.zero & Size(image.width.toDouble(), image.height.toDouble()),
        Offset.zero & size,
        Paint()..filterQuality = FilterQuality.medium,
      );
      _paintMarks(canvas, size.shortestSide, _marks);
      final picture = recorder.endRecording();
      final drawn = await picture.toImage(width, height);
      picture.dispose();
      final data = await drawn.toByteData();
      drawn.dispose();
      if (data == null) throw StateError('No picture');

      final jpg = await compute(_toJpg, (
        rgba: data.buffer.asUint8List(),
        width: width,
        height: height,
      ));
      final saved = await widget.repo.addDrawnCopy(widget.photo, jpg);
      if (mounted) Navigator.pop(context, saved);
      messenger.showSnackBar(
        const SnackBar(content: Text('Saved as a copy. The original is kept.')),
      );
    } catch (e) {
      if (mounted) setState(() => _saving = false);
      messenger.showSnackBar(
        SnackBar(content: Text('Could not save the drawing: $e')),
      );
    }
  }

  Future<void> _confirmLeave() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Discard your drawing?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Keep drawing'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Discard'),
          ),
        ],
      ),
    );
    if (leave == true && mounted) Navigator.pop(context);
  }

  Widget _canvas(ui.Image image) => LayoutBuilder(
        builder: (_, box) {
          _area = box.biggest;
          // A little room round the photo, so the dots can be reached at its
          // edges.
          final room = Rect.fromLTWH(0, 0, _area.width, _area.height).deflate(12);
          final fitted = applyBoxFit(
            BoxFit.contain,
            Size(image.width.toDouble(), image.height.toDouble()),
            room.size,
          ).destination;
          _photo = Alignment.center.inscribe(fitted, room);
          return Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: _down,
            onPointerMove: _move,
            onPointerUp: _up,
            onPointerCancel: _up,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fromRect(
                  rect: _photo,
                  child: RawImage(image: image, fit: BoxFit.fill),
                ),
                CustomPaint(
                  painter: _MarksPainter(
                    marks: _marks,
                    photo: _photo,
                    selected: _selected,
                    grips: _grips(_selected),
                    eraser: _doing == _Doing.erasing ? _last : null,
                    eraserSize: _eraserSize,
                  ),
                ),
              ],
            ),
          );
        },
      );

  String get _hint => switch (_selected?.tool) {
        _Tool.arrow => 'Drag to move. Drag either end to turn or stretch it.',
        _Tool.circle => 'Drag to move. Corners resize, the top dot turns.',
        _Tool.text =>
          'Drag to move. Corners resize, the top dot turns. Tap to reword.',
        _ => switch (_tool) {
            _Tool.arrow => 'Drag to draw an arrow.',
            _Tool.circle => 'Drag to draw a circle.',
            _Tool.text => 'Tap where the words should go.',
            _Tool.pen => 'Draw with your finger.',
            _Tool.eraser => 'Rub out pen lines. Tap anything else to select it.',
          },
      };

  @override
  Widget build(BuildContext context) {
    final image = _image;
    return PopScope(
      canPop: _marks.isEmpty && !_saving,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_saving) _confirmLeave();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        // The keyboard must not squash the photo while adding words.
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          title: const Text('Draw on photo'),
          actions: [
            IconButton(
              tooltip: 'Undo',
              icon: const Icon(Icons.undo),
              onPressed: _before.isEmpty || _saving ? null : _undo,
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilledButton(
                onPressed:
                    _marks.isEmpty || image == null || _saving ? null : _save,
                child: _saving
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Save'),
              ),
            ),
          ],
        ),
        body: _failed
            ? const Center(
                child: Text(
                  "This photo can't be opened.",
                  style: TextStyle(color: Colors.white),
                ),
              )
            : image == null
                ? const Center(child: CircularProgressIndicator())
                : _canvas(image),
        bottomNavigationBar: Material(
          color: Theme.of(context).colorScheme.surfaceContainer,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Always the same height, so the photo never jumps.
                  SizedBox(
                    height: 36,
                    child: Center(
                      child: Text(
                        _hint,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (final c in _colors)
                        IconButton(
                          tooltip: c.name,
                          isSelected: _color == c.color,
                          onPressed: _saving ? null : () => _pickColor(c.color),
                          icon: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: c.color,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                            ),
                            child: _color == c.color
                                ? const Icon(Icons.check,
                                    size: 20, color: Colors.black)
                                : null,
                          ),
                        ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: _selected == null || _saving ? null : _delete,
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SegmentedButton<_Tool>(
                    showSelectedIcon: false,
                    // Five have to fit across a phone.
                    style: SegmentedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      textStyle: const TextStyle(fontSize: 13),
                    ),
                    segments: [
                      for (final t in _Tool.values)
                        ButtonSegment(value: t, label: Text(t.label)),
                    ],
                    selected: {_tool},
                    onSelectionChanged: _saving
                        ? null
                        : (s) => setState(() {
                              _tool = s.first;
                              _selected = null;
                            }),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TextDialog extends StatefulWidget {
  const _TextDialog({this.initial = ''});

  final String initial;

  @override
  State<_TextDialog> createState() => _TextDialogState();
}

class _TextDialogState extends State<_TextDialog> {
  late final _text = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.initial.isEmpty ? 'Add words' : 'Change words'),
        content: TextField(
          controller: _text,
          autofocus: true,
          maxLength: 60,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            hintText: 'Water line, 14 in high',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (v) => Navigator.pop(context, v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, _text.text),
            child: Text(widget.initial.isEmpty ? 'Add' : 'Save'),
          ),
        ],
      );
}
