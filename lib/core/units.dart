import '../features/rooms/room_geometry.dart' show formatFeetInches;

/// Turns stored values (always feet and °C) into what this person wants to see.
/// Nothing is ever saved in other units.
class Units {
  const Units({this.metric = false, this.fahrenheit = false});

  /// Metres instead of feet and inches.
  final bool metric;
  final bool fahrenheit;

  static const _metresPerFoot = 0.3048;

  String get lengthLabel => metric ? 'm' : 'ft';
  String get lengthName => metric ? 'metres' : 'feet';
  String get areaLabel => metric ? 'm²' : 'sq ft';

  /// A size, like a wall or a door: 12' 6" or 3.81 m.
  String length(double feet) => metric
      ? '${(feet * _metresPerFoot).toStringAsFixed(2)} m'
      : formatFeetInches(feet);

  /// A running total, like baseboard: 40.0 lin ft or 12.2 m.
  String run(double feet) => metric
      ? '${(feet * _metresPerFoot).toStringAsFixed(1)} m'
      : '${feet.toStringAsFixed(1)} lin ft';

  double areaValue(double sqFt) =>
      metric ? sqFt * _metresPerFoot * _metresPerFoot : sqFt;

  String area(double sqFt, {int decimals = 1}) =>
      '${areaValue(sqFt).toStringAsFixed(decimals)} $areaLabel';

  String temp(double c) => fahrenheit
      ? '${(c * 9 / 5 + 32).round()} °F'
      : '${c.toStringAsFixed(1)} °C';

  /// What someone typed, as feet. Null if it isn't a number.
  double? parseLength(String text) {
    // Some keyboards type a comma for the decimal point.
    final v = double.tryParse(text.trim().replaceAll(',', '.'));
    if (v == null) return null;
    return metric ? v / _metresPerFoot : v;
  }

  /// [feet] as a plain number to put in a text box.
  String lengthInput(double feet) =>
      metric ? (feet * _metresPerFoot).toStringAsFixed(2) : feet.toString();

  @override
  bool operator ==(Object other) =>
      other is Units &&
      other.metric == metric &&
      other.fahrenheit == fahrenheit;

  @override
  int get hashCode => Object.hash(metric, fahrenheit);
}
