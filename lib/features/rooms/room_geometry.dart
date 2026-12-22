import 'dart:convert';
import 'dart:math' as math;

const _mToFt = 3.28084;

String formatFeetInches(double ft) {
  var inches = (ft * 12).round();
  final feet = inches ~/ 12;
  inches = inches % 12;
  return "$feet' $inches\"";
}

class Pt {
  const Pt(this.x, this.y);
  final double x;
  final double y;
  double distanceTo(Pt o) => math.sqrt(math.pow(x - o.x, 2) + math.pow(y - o.y, 2));
}

/// A door, window or open doorway drawn on a wall.
class PlanOpening {
  const PlanOpening({
    required this.type,
    required this.a,
    required this.b,
    required this.widthFt,
    required this.heightFt,
    this.sillFt = 0,
  });

  /// door | window | opening
  final String type;
  final Pt a;
  final Pt b;
  final double widthFt;
  final double heightFt;

  /// Height of the bottom edge above the floor (windows sit above 0).
  final double sillFt;

  /// All four sides of the opening.
  double get perimeterFt => 2 * (widthFt + heightFt);

  /// Casing length: doors and open doorways have no bottom edge.
  double get trimFt =>
      type == 'window' ? perimeterFt : 2 * heightFt + widthFt;

  Map<String, dynamic> toJson() => {
        't': type,
        'a': [a.x, a.y],
        'b': [b.x, b.y],
        'w': widthFt,
        'h': heightFt,
        's': sillFt,
      };

  factory PlanOpening.fromJson(Map<String, dynamic> m) {
    Pt p(Object? v) {
      final l = (v as List).map((e) => (e as num).toDouble()).toList();
      return Pt(l[0], l[1]);
    }

    return PlanOpening(
      type: m['t'] as String,
      a: p(m['a']),
      b: p(m['b']),
      widthFt: (m['w'] as num).toDouble(),
      heightFt: (m['h'] as num).toDouble(),
      sillFt: (m['s'] as num?)?.toDouble() ?? (m['t'] == 'window' ? 3.0 : 0.0),
    );
  }
}

/// A room as a 2D outline plus openings. Everything is in feet, with the
/// outline moved so its lowest corner is at 0,0.
class RoomPlanModel {
  const RoomPlanModel({
    required this.points,
    required this.openings,
    required this.heightFt,
    this.approximate = false,
  });

  final List<Pt> points;
  final List<PlanOpening> openings;
  final double heightFt;

  /// True when the walls didn't form a closed loop and a box was used instead.
  final bool approximate;

  double get floorAreaSqFt {
    var sum = 0.0;
    for (var i = 0; i < points.length; i++) {
      final a = points[i];
      final b = points[(i + 1) % points.length];
      sum += a.x * b.y - b.x * a.y;
    }
    return sum.abs() / 2;
  }

  /// Every opening with a name: doors, then windows, then open doorways,
  /// numbered in scan order. The screen and the PDF use the same names.
  List<({String name, PlanOpening opening})> get namedOpenings {
    const titles = {'door': 'Door', 'window': 'Window', 'opening': 'Opening'};
    return [
      for (final t in titles.entries)
        for (final (i, o) in openings.where((o) => o.type == t.key).indexed)
          (name: '${t.value} ${i + 1}', opening: o),
    ];
  }

  double get perimeterFt {
    var sum = 0.0;
    for (var i = 0; i < points.length; i++) {
      sum += points[i].distanceTo(points[(i + 1) % points.length]);
    }
    return sum;
  }

  double get maxX => points.map((p) => p.x).reduce(math.max);
  double get maxY => points.map((p) => p.y).reduce(math.max);

  /// Overall length and width, measured along the longest wall.
  ({double length, double width}) get extents {
    var best = 0.0;
    var angle = 0.0;
    for (var i = 0; i < points.length; i++) {
      final a = points[i];
      final b = points[(i + 1) % points.length];
      final d = a.distanceTo(b);
      if (d > best) {
        best = d;
        angle = math.atan2(b.y - a.y, b.x - a.x);
      }
    }
    final c = math.cos(-angle), s = math.sin(-angle);
    final xs = <double>[], ys = <double>[];
    for (final p in points) {
      xs.add(p.x * c - p.y * s);
      ys.add(p.x * s + p.y * c);
    }
    final l = xs.reduce(math.max) - xs.reduce(math.min);
    final w = ys.reduce(math.max) - ys.reduce(math.min);
    return (length: math.max(l, w), width: math.min(l, w));
  }

  String toJsonString() => jsonEncode({
        'v': 1,
        'height': heightFt,
        'approx': approximate,
        'pts': [for (final p in points) [p.x, p.y]],
        'openings': [for (final o in openings) o.toJson()],
      });

  static RoomPlanModel? fromJsonString(String? text) {
    if (text == null || text.isEmpty) return null;
    try {
      final m = jsonDecode(text) as Map<String, dynamic>;
      return RoomPlanModel(
        heightFt: (m['height'] as num).toDouble(),
        approximate: m['approx'] == true,
        points: [
          for (final p in m['pts'] as List)
            Pt((p[0] as num).toDouble(), (p[1] as num).toDouble()),
        ],
        openings: [
          for (final o in (m['openings'] as List? ?? []))
            PlanOpening.fromJson(o as Map<String, dynamic>),
        ],
      );
    } catch (_) {
      return null;
    }
  }

  /// A plain rectangle from typed-in measurements.
  factory RoomPlanModel.rectangle({
    required double lengthFt,
    required double widthFt,
    required double heightFt,
  }) =>
      RoomPlanModel(
        points: [
          const Pt(0, 0),
          Pt(lengthFt, 0),
          Pt(lengthFt, widthFt),
          Pt(0, widthFt),
        ],
        openings: const [],
        heightFt: heightFt,
      );
}

/// Material quantities for one room. Square feet and linear feet.
class RoomQuantities {
  const RoomQuantities({
    required this.floorSf,
    required this.ceilingSf,
    required this.perimeterLf,
    required this.grossWallSf,
    required this.openingsSf,
    required this.netWallSf,
    required this.baseboardLf,
    required this.doors,
    required this.windows,
    required this.floodCutLf,
    required this.floodCutSf,
    required this.doorCasingLf,
    required this.windowCasingLf,
    required this.openingCasingLf,
    required this.casingEstimated,
  });

  final double floorSf;
  final double ceilingSf;
  final double perimeterLf;
  final double grossWallSf;
  final double openingsSf;
  final double netWallSf;
  final double baseboardLf;
  final int doors;
  final int windows;
  final double floodCutLf;
  final double floodCutSf;

  /// Casing on this room's side of the wall. Doors: both sides and the top.
  /// Windows: all four sides.
  final double doorCasingLf;
  final double windowCasingLf;

  /// Open doorways, kept apart because many have no casing.
  final double openingCasingLf;

  /// True when typical door and window sizes were used (a typed-in room).
  final bool casingEstimated;

  /// Doors and windows together, without open doorways.
  double get casingLf => doorCasingLf + windowCasingLf;

  /// [doorCount] and [windowCount] are used when the plan has no openings
  /// drawn (a room typed in by hand). Typical sizes are assumed for those.
  factory RoomQuantities.from(
    RoomPlanModel plan, {
    int doorCount = 0,
    int windowCount = 0,
    double? cutHeightFt,
  }) {
    final floor = plan.floorAreaSqFt;
    final perimeter = plan.perimeterFt;
    final gross = perimeter * plan.heightFt;

    double openingsSf = 0;
    double passageWidth = 0; // doors and open doorways: no baseboard there
    int doors = 0, windows = 0;
    double doorCasing = 0, windowCasing = 0, openingCasing = 0;

    if (plan.openings.isNotEmpty) {
      for (final o in plan.openings) {
        openingsSf += o.widthFt * o.heightFt;
        if (o.type == 'window') {
          windows++;
          windowCasing += o.trimFt;
        } else {
          passageWidth += o.widthFt;
          if (o.type == 'door') {
            doors++;
            doorCasing += o.trimFt;
          } else {
            openingCasing += o.trimFt;
          }
        }
      }
    } else {
      doors = doorCount;
      windows = windowCount;
      openingsSf = doorCount * (2.67 * 6.67) + windowCount * (3.0 * 4.0);
      passageWidth = doorCount * 2.67;
      doorCasing = doorCount * (2 * 6.67 + 2.67);
      windowCasing = windowCount * 2 * (3.0 + 4.0);
    }

    final base = math.max(0.0, perimeter - passageWidth);
    final cut = cutHeightFt ?? 0;
    return RoomQuantities(
      floorSf: floor,
      ceilingSf: floor,
      perimeterLf: perimeter,
      grossWallSf: gross,
      openingsSf: openingsSf,
      netWallSf: math.max(0.0, gross - openingsSf),
      baseboardLf: base,
      doors: doors,
      windows: windows,
      floodCutLf: cut > 0 ? base : 0,
      floodCutSf: cut > 0 ? base * cut : 0,
      doorCasingLf: doorCasing,
      windowCasingLf: windowCasing,
      openingCasingLf: openingCasing,
      casingEstimated: plan.openings.isEmpty && doors + windows > 0,
    );
  }
}

// ----------------------------------------------------------------------------
// Reading a RoomPlan scan
// ----------------------------------------------------------------------------

List<double> _flatten(Object? v) {
  final out = <double>[];
  void walk(Object? x) {
    if (x is num) {
      out.add(x.toDouble());
    } else if (x is List) {
      x.forEach(walk);
    }
  }

  walk(v);
  return out;
}

class _Surface {
  _Surface(this.center, this.axis, this.width, this.height, this.cy);
  final Pt center;
  final Pt axis; // unit direction along the surface, in the floor plane
  final double width; // metres
  final double height; // metres
  final double cy; // centre height above the scan origin, metres
}

_Surface? _surface(Object? raw) {
  if (raw is! Map) return null;
  final dims = _flatten(raw['dimensions']);
  final t = _flatten(raw['transform']);
  if (dims.length < 2 || t.length < 16) return null;

  // 4x4 matrix, column-major: column 0 is the surface's own x direction and
  // column 3 is its position. The floor plane is x (across) and z (depth).
  var ax = t[0], az = t[2];
  final len = math.sqrt(ax * ax + az * az);
  if (len < 1e-6) return null;
  ax /= len;
  az /= len;
  return _Surface(Pt(t[12], t[14]), Pt(ax, az), dims[0], dims[1], t[13]);
}

List<_Surface> _surfaces(Map root, String key) {
  final list = root[key];
  if (list is! List) return const [];
  final out = <_Surface>[];
  for (final e in list) {
    final s = _surface(e);
    if (s != null) out.add(s);
  }
  return out;
}

/// Turns the JSON that Apple's RoomPlan produced into a plan.
/// Returns null if it doesn't contain usable walls.
RoomPlanModel? roomPlanFromScanJson(String jsonText) {
  Object? root;
  try {
    root = jsonDecode(jsonText);
  } catch (_) {
    return null;
  }
  if (root is! Map) return null;

  final walls = _surfaces(root, 'walls');
  if (walls.length < 3) return null;

  // Wall centre lines, metres.
  final segs = <(Pt, Pt)>[
    for (final w in walls)
      (
        Pt(w.center.x - w.axis.x * w.width / 2, w.center.y - w.axis.y * w.width / 2),
        Pt(w.center.x + w.axis.x * w.width / 2, w.center.y + w.axis.y * w.width / 2),
      ),
  ];

  var approximate = false;
  var pts = _chain(segs, 0.4);
  if (pts == null) {
    // The walls did not form a closed loop. Fall back to a box around them.
    approximate = true;
    final all = [for (final s in segs) ...[s.$1, s.$2]];
    pts = _boundingBox(all, segs);
  }

  final floorY = walls.map((w) => w.cy - w.height / 2).reduce(math.min);
  final heights = walls.map((w) => w.height).toList();
  final heightFt = heights.reduce((a, b) => a + b) / heights.length * _mToFt;

  // Move to feet, with the lowest corner at 0,0.
  final minX = pts.map((p) => p.x).reduce(math.min);
  final minY = pts.map((p) => p.y).reduce(math.min);
  Pt toFt(Pt p) => Pt((p.x - minX) * _mToFt, (p.y - minY) * _mToFt);

  final openings = <PlanOpening>[];
  void addOpenings(String key, String type) {
    for (final s in _surfaces(root as Map, key)) {
      final a = Pt(s.center.x - s.axis.x * s.width / 2, s.center.y - s.axis.y * s.width / 2);
      final b = Pt(s.center.x + s.axis.x * s.width / 2, s.center.y + s.axis.y * s.width / 2);
      openings.add(PlanOpening(
        type: type,
        a: toFt(a),
        b: toFt(b),
        widthFt: s.width * _mToFt,
        heightFt: s.height * _mToFt,
        sillFt: math.max(0.0, (s.cy - s.height / 2 - floorY) * _mToFt),
      ));
    }
  }

  addOpenings('doors', 'door');
  addOpenings('windows', 'window');
  addOpenings('openings', 'opening');

  return RoomPlanModel(
    points: [for (final p in pts) toFt(p)],
    openings: openings,
    heightFt: heightFt,
    approximate: approximate,
  );
}

/// Joins wall centre lines end to end into a closed outline.
List<Pt>? _chain(List<(Pt, Pt)> segs, double tol) {
  final remaining = [...segs];
  final first = remaining.removeAt(0);
  final pts = <Pt>[first.$1, first.$2];

  while (remaining.isNotEmpty) {
    final end = pts.last;
    var best = -1;
    var flip = false;
    var bestD = double.infinity;
    for (var i = 0; i < remaining.length; i++) {
      final d1 = end.distanceTo(remaining[i].$1);
      final d2 = end.distanceTo(remaining[i].$2);
      if (d1 < bestD) {
        bestD = d1;
        best = i;
        flip = false;
      }
      if (d2 < bestD) {
        bestD = d2;
        best = i;
        flip = true;
      }
    }
    if (best < 0 || bestD > tol) return null;
    final s = remaining.removeAt(best);
    pts.add(flip ? s.$1 : s.$2);
  }

  if (pts.last.distanceTo(pts.first) > tol) return null;
  pts.removeLast();
  return pts.length >= 3 ? pts : null;
}

/// A rectangle lined up with the longest wall that covers all the points.
List<Pt> _boundingBox(List<Pt> all, List<(Pt, Pt)> segs) {
  var best = 0.0;
  var angle = 0.0;
  for (final s in segs) {
    final d = s.$1.distanceTo(s.$2);
    if (d > best) {
      best = d;
      angle = math.atan2(s.$2.y - s.$1.y, s.$2.x - s.$1.x);
    }
  }
  final c = math.cos(angle), s = math.sin(angle);
  double u(Pt p) => p.x * c + p.y * s;
  double v(Pt p) => -p.x * s + p.y * c;
  final minU = all.map(u).reduce(math.min), maxU = all.map(u).reduce(math.max);
  final minV = all.map(v).reduce(math.min), maxV = all.map(v).reduce(math.max);
  Pt back(double uu, double vv) => Pt(uu * c - vv * s, uu * s + vv * c);
  return [back(minU, minV), back(maxU, minV), back(maxU, maxV), back(minU, maxV)];
}
