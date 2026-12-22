import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/backend_config.dart';
import '../../data/database/app_database.dart';
import '../jobs/job_weather.dart';

/// What came back when asking for today's weather.
class TodayWeather {
  const TodayWeather({this.reading, this.message});
  final WeatherReading? reading;

  /// Why there is no reading.
  final String? message;
}

/// Live weather for an address. Only for showing on screen: it never changes
/// the weather saved with the job. A reading is reused for 30 minutes.
final todayWeatherProvider = FutureProvider.autoDispose
    .family<TodayWeather, String>((ref, address) async {
  if (!backendConfigured) {
    return const TodayWeather(message: 'Weather needs a cloud connection.');
  }
  try {
    final reading = await fetchWeather(address);
    if (reading == null) {
      return const TodayWeather(
        message: "Couldn't find this address. "
            'Add the province or postal code to the job.',
      );
    }
    if (ref.mounted) {
      final link = ref.keepAlive();
      final timer = Timer(const Duration(minutes: 30), link.close);
      ref.onDispose(timer.cancel);
    }
    return TodayWeather(reading: reading);
  } catch (_) {
    return const TodayWeather(
      message: "Couldn't get today's weather. Check your connection.",
    );
  }
});

/// Today's outdoor conditions at one job. If they can't be loaded, shows the
/// weather saved when the job was created, clearly dated.
class TodayWeatherCard extends ConsumerWidget {
  const TodayWeatherCard({super.key, required this.job});

  final Job? job;

  WeatherReading? _saved(Job job) {
    final temp = job.weatherTempC;
    final humidity = job.weatherHumidity;
    final dew = job.weatherDewPointC;
    final at = job.weatherAt;
    if (temp == null || humidity == null || dew == null || at == null) {
      return null;
    }
    return WeatherReading(
      tempC: temp,
      humidity: humidity,
      dewPointC: dew,
      at: at,
      place: job.weatherPlace,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final onCard = theme.colorScheme.onPrimaryContainer;
    final job = this.job;

    Widget body;
    if (job == null) {
      body = Text(
        "Add a job to see today's weather there.",
        style: TextStyle(color: onCard),
      );
    } else {
      final provider = todayWeatherProvider(job.propertyAddress);
      final result = ref.watch(provider);
      final today = result.value;
      final live = today?.reading;
      final reading = live ?? (result.isLoading ? null : _saved(job));

      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      live != null || reading == null
                          ? "Today's weather"
                          : 'Weather when the job was created',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: onCard,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${job.clientName} • '
                      '${DateFormat('EEE, MMM d, h:mm a').format(reading?.at ?? DateTime.now())}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(color: onCard),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Refresh weather',
                icon: Icon(Icons.refresh, color: onCard),
                onPressed:
                    result.isLoading ? null : () => ref.invalidate(provider),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (result.isLoading && reading == null)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            ),
          if (reading != null)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Stat(
                  icon: Icons.thermostat,
                  label: 'Temperature',
                  value: '${reading.tempC.toStringAsFixed(1)} °C',
                  detail: _fahrenheit(reading.tempC),
                  color: onCard,
                ),
                _Stat(
                  icon: Icons.water_drop_outlined,
                  label: 'Humidity',
                  value: '${reading.humidity.round()}%',
                  detail: 'relative',
                  color: onCard,
                ),
                _Stat(
                  icon: Icons.dew_point,
                  label: 'Dew point',
                  value: '${reading.dewPointC.toStringAsFixed(1)} °C',
                  detail: _fahrenheit(reading.dewPointC),
                  color: onCard,
                ),
              ],
            ),
          if (live == null && today?.message != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                today!.message!,
                style: theme.textTheme.bodySmall?.copyWith(color: onCard),
              ),
            ),
          if (reading != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                [
                  if (reading.place != null) reading.place!,
                  'MET Norway (CC BY 4.0)',
                ].join(' • '),
                style: theme.textTheme.labelSmall?.copyWith(color: onCard),
              ),
            ),
        ],
      );
    }

    return Card(
      margin: EdgeInsets.zero,
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 12),
        child: SizedBox(width: double.infinity, child: body),
      ),
    );
  }
}

String _fahrenheit(double c) => '${(c * 9 / 5 + 32).round()} °F';

class _Stat extends StatelessWidget {
  const _Stat({
    required this.icon,
    required this.label,
    required this.value,
    required this.detail,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final String detail;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(detail,
              style: theme.textTheme.bodySmall?.copyWith(color: color)),
          Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
