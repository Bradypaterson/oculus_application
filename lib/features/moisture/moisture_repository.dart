import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/backend_config.dart';
import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../jobs/job_address.dart';
import '../jobs/job_weather.dart';

/// Offered while typing. Anything else can be typed too.
const moistureMaterials = [
  'Drywall',
  'Baseboard',
  'Wood framing',
  'Subfloor',
  'Hardwood',
  'Laminate',
  'Carpet',
  'Tile',
  'Concrete',
  'Plaster',
  'Insulation',
  'Cabinet',
];

/// How a meter counts: percent, or its own scale without a unit.
const Map<String, String> moistureUnits = {
  'percent': '%',
  'scale': 'Meter scale',
};

/// "14", "14.5"
String moistureNumber(double v) =>
    v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);

/// "14.5%", or "180" on a meter's own scale.
String moistureValue(double v, String unit) =>
    unit == 'percent' ? '${moistureNumber(v)}%' : moistureNumber(v);

/// Everything read at one place on a job, so it can be followed as it dries.
class MoistureSpot {
  /// [readings] is newest first and never empty.
  MoistureSpot(this.readings);
  final List<MoistureReading> readings;

  MoistureReading get latest => readings.first;
  String? get room => latest.roomName;

  /// "North wall • Drywall"
  String get title {
    final parts = [latest.spot, latest.material].whereType<String>();
    return parts.isEmpty ? 'Reading' : parts.join(' • ');
  }

  /// Null while there is no dry target to compare with.
  bool? get dry =>
      latest.dryTarget == null ? null : latest.value <= latest.dryTarget!;

  /// Up or down since the time before. Null for a first reading, or when the
  /// two were on different scales.
  double? get change {
    if (readings.length < 2 || readings[1].unit != latest.unit) return null;
    return latest.value - readings[1].value;
  }
}

/// Puts readings of the same room, spot and material together. Spots are in
/// room order, then by name.
List<MoistureSpot> moistureSpots(List<MoistureReading> readings) {
  String key(MoistureReading r) => [r.roomName, r.spot, r.material]
      .map((s) => (s ?? '').trim().toLowerCase())
      .join('|');
  final groups = <String, List<MoistureReading>>{};
  for (final r in readings) {
    groups.putIfAbsent(key(r), () => []).add(r);
  }
  final keys = groups.keys.toList()..sort();
  return [
    for (final k in keys)
      MoistureSpot(
        groups[k]!..sort((a, b) => b.takenAt.compareTo(a.takenAt)),
      ),
  ];
}

final moistureRepositoryProvider = Provider<MoistureRepository>(
  (ref) => MoistureRepository(ref.watch(databaseProvider)),
);

/// Every reading on one job, newest first.
final jobMoistureProvider =
    StreamProvider.family<List<MoistureReading>, String>((ref, jobId) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.moistureReadings)
    ..where((r) => r.jobId.equals(jobId) & r.deletedAt.isNull())
    ..orderBy([(r) => OrderingTerm.desc(r.takenAt)]);
  return query.watch();
});

/// The weather outside at an address right now. Null when it can't be had.
final weatherNowProvider = FutureProvider.autoDispose
    .family<WeatherReading?, String>((ref, address) async {
  if (!backendConfigured) return null;
  try {
    return await fetchWeather(address);
  } catch (_) {
    return null;
  }
});

class MoistureRepository {
  MoistureRepository(this._db);
  final AppDatabase _db;

  /// How long after a reading the weather still counts as the weather then.
  static const _weatherWindow = Duration(hours: 1);

  bool _filling = false;

  /// Jobs whose address the weather service doesn't know. Not asked again until
  /// the app restarts.
  final _unknown = <String>{};

  /// The date and time are always now: that is what makes a log worth trusting.
  Future<void> add({
    required String jobId,
    required double value,
    required String unit,
    String? roomName,
    String? spot,
    String? material,
    double? dryTarget,
    String? notes,
    String? takenBy,
    WeatherReading? weather,
  }) =>
      _db.into(_db.moistureReadings).insert(
            MoistureReadingsCompanion.insert(
              id: const Uuid().v4(),
              jobId: jobId,
              value: value,
              unit: Value(unit),
              roomName: Value(roomName),
              spot: Value(spot),
              material: Value(material),
              dryTarget: Value(dryTarget),
              notes: Value(notes),
              takenAt: DateTime.now(),
              takenBy: Value(takenBy),
              weatherTempC: Value(weather?.tempC),
              weatherHumidity: Value(weather?.humidity),
              weatherDewPointC: Value(weather?.dewPointC),
              weatherAt: Value(weather?.at),
            ),
          );

  /// Everything but when, who and the weather.
  Future<void> update(
    String id, {
    required double value,
    required String unit,
    String? roomName,
    String? spot,
    String? material,
    double? dryTarget,
    String? notes,
  }) =>
      _write(
        id,
        MoistureReadingsCompanion(
          value: Value(value),
          unit: Value(unit),
          roomName: Value(roomName),
          spot: Value(spot),
          material: Value(material),
          dryTarget: Value(dryTarget),
          notes: Value(notes),
        ),
      );

  Future<void> softDelete(String id) => _write(
        id,
        MoistureReadingsCompanion(deletedAt: Value(DateTime.now())),
      );

  Future<void> _write(String id, MoistureReadingsCompanion changes) =>
      (_db.update(_db.moistureReadings)..where((r) => r.id.equals(id))).write(
        changes.copyWith(
          updatedAt: Value(DateTime.now()),
          syncStatus: const Value('pending'),
        ),
      );

  /// Adds the weather to [takenBy]'s readings from the last hour that have none,
  /// like ones taken in a basement without signal. Older ones stay empty,
  /// because it would be the weather of another time. Never throws.
  Future<void> fillWeather(String? takenBy) async {
    if (_filling || takenBy == null || !backendConfigured) return;
    _filling = true;
    try {
      final since = DateTime.now().subtract(_weatherWindow);
      final waiting = await (_db.select(_db.moistureReadings)
            ..where((r) =>
                r.weatherAt.isNull() &
                r.deletedAt.isNull() &
                r.takenBy.equals(takenBy) &
                r.takenAt.isBiggerThanValue(since)))
          .get();
      for (final jobId in {for (final r in waiting) r.jobId}) {
        if (_unknown.contains(jobId)) continue;
        final job = await (_db.select(_db.jobs)
              ..where((j) => j.id.equals(jobId)))
            .getSingleOrNull();
        if (job == null || !mainJobAddress(job.addresses).hasTown) continue;
        final w = await fetchWeather(job.propertyAddress);
        if (w == null) {
          _unknown.add(jobId);
          continue;
        }
        for (final r in waiting.where((r) => r.jobId == jobId)) {
          await _db.transaction(() async {
            final now = await (_db.select(_db.moistureReadings)
                  ..where((t) => t.id.equals(r.id)))
                .getSingleOrNull();
            if (now == null || now.weatherAt != null) return;
            // Times are stored to the second. Make sure this one differs, so a
            // sync already in progress can't mistake it for uploaded.
            final floor = now.updatedAt.add(const Duration(seconds: 1));
            final stamp = DateTime.now();
            await (_db.update(_db.moistureReadings)
                  ..where((t) => t.id.equals(r.id)))
                .write(
              MoistureReadingsCompanion(
                weatherTempC: Value(w.tempC),
                weatherHumidity: Value(w.humidity),
                weatherDewPointC: Value(w.dewPointC),
                weatherAt: Value(w.at),
                updatedAt: Value(stamp.isAfter(floor) ? stamp : floor),
                syncStatus: const Value('pending'),
              ),
            );
          });
        }
      }
    } catch (_) {
      // No signal yet. Tried again after the next sync.
    } finally {
      _filling = false;
    }
  }
}
