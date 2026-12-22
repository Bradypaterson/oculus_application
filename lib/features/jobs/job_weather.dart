import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import '../../core/backend_config.dart';
import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';

final jobWeatherProvider = Provider<JobWeather>(
  (ref) => JobWeather(ref.watch(databaseProvider)),
);

/// One outdoor weather reading.
class WeatherReading {
  const WeatherReading({
    required this.tempC,
    required this.humidity,
    required this.dewPointC,
    required this.at,
    this.place,
  });

  final double tempC;
  final double humidity;
  final double dewPointC;
  final DateTime at;
  final String? place;
}

/// The outdoor weather at [address] right now, or null if the place can't be
/// found. Throws when there is no connection or the service has a problem.
Future<WeatherReading?> fetchWeather(String address) =>
    _askWeather({'address': address});

/// The same for a point on the map. Rounded to about 1 km before it is sent,
/// which is all the weather needs.
Future<WeatherReading?> fetchWeatherAt(double latitude, double longitude) =>
    _askWeather({
      'lat': double.parse(latitude.toStringAsFixed(2)),
      'lon': double.parse(longitude.toStringAsFixed(2)),
    });

Future<WeatherReading?> _askWeather(Map<String, dynamic> body) async {
  final res = await sb.Supabase.instance.client.functions
      .invoke('job-weather', body: body)
      .timeout(const Duration(seconds: 25));
  final d = res.data;
  if (d is! Map || d['found'] != true) return null;
  return WeatherReading(
    tempC: (d['temp_c'] as num).toDouble(),
    humidity: (d['humidity'] as num).toDouble(),
    dewPointC: (d['dew_point_c'] as num).toDouble(),
    at: DateTime.parse(d['at'] as String).toLocal(),
    place: d['place'] as String?,
  );
}

/// Records the outdoor weather once, when a job is created.
///
/// The job-weather server function looks the place up and reads the weather.
/// If there is no connection or the place can't be found, the fields stay
/// empty: filling them in later would record the wrong moment.
class JobWeather {
  JobWeather(this._db);
  final AppDatabase _db;

  /// Never throws, so it can run in the background after the job is saved.
  Future<void> recordFor(String jobId, String address) async {
    if (!backendConfigured) return;
    try {
      final w = await fetchWeather(address);
      if (w == null) return;

      final job = await (_db.select(_db.jobs)
            ..where((j) => j.id.equals(jobId)))
          .getSingleOrNull();
      if (job == null || job.weatherAt != null) return;

      // Times are stored to the second. Make sure this one differs from the
      // job's, so a sync already in progress can't mistake it for uploaded.
      final now = DateTime.now();
      final floor = job.updatedAt.add(const Duration(seconds: 1));
      await (_db.update(_db.jobs)
            ..where((j) => j.id.equals(jobId) & j.weatherAt.isNull()))
          .write(
        JobsCompanion(
          weatherTempC: Value(w.tempC),
          weatherHumidity: Value(w.humidity),
          weatherDewPointC: Value(w.dewPointC),
          weatherAt: Value(w.at),
          weatherPlace: Value(w.place),
          updatedAt: Value(now.isAfter(floor) ? now : floor),
          syncStatus: const Value('pending'),
        ),
      );
    } catch (_) {
      // Leave it empty.
    }
  }
}

/// "4.2 °C (40 °F)"
String formatTemp(double c) =>
    '${c.toStringAsFixed(1)} °C (${(c * 9 / 5 + 32).round()} °F)';
