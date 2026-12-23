import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/backend_config.dart';
import '../jobs/job_weather.dart';
import '../settings/preferences.dart';

/// What came back when asking for the weather here.
class TodayWeather {
  const TodayWeather({
    this.reading,
    this.city,
    this.message,
    this.needsSettings = false,
  });
  final WeatherReading? reading;

  /// The city the phone is in, or null if it couldn't be looked up.
  final String? city;

  /// Why there is no reading.
  final String? message;

  /// Location was refused for good: only the phone's settings can allow it.
  final bool needsSettings;
}

/// The city at a point, using the phone's own address lookup. Null when it is
/// unknown or takes too long: the weather is still worth showing without it.
Future<String?> _cityAt(double latitude, double longitude) async {
  try {
    final places = await Geocoding()
        .placemarkFromCoordinates(latitude, longitude)
        .timeout(const Duration(seconds: 8));
    for (final place in places) {
      // Rural spots may have no city, so fall back to the wider area.
      for (final name in [place.locality, place.subAdministrativeArea]) {
        if (name != null && name.trim().isNotEmpty) return name.trim();
      }
    }
  } catch (_) {
    // Fall through.
  }
  return null;
}

/// Live weather where the phone is now. Only for showing on screen: it never
/// changes the weather saved with a job. Asked again each time the page opens,
/// because the phone may have moved.
final todayWeatherProvider =
    FutureProvider.autoDispose<TodayWeather>((ref) async {
  if (!backendConfigured) {
    return const TodayWeather(message: 'Weather needs a cloud connection.');
  }

  final Position here;
  try {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return const TodayWeather(
        message: "Turn on Location Services to see today's weather.",
      );
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      return const TodayWeather(
        message: "Allow location for Oculus to see today's weather.",
        needsSettings: true,
      );
    }
    if (permission == LocationPermission.denied) {
      return const TodayWeather(
        message: "Allow location to see today's weather, then tap refresh.",
      );
    }
    // Weather only needs the area, which is also faster and saves battery.
    here = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.low,
        timeLimit: Duration(seconds: 20),
      ),
    );
  } catch (_) {
    return const TodayWeather(
      message: "Couldn't find where this phone is. Tap refresh to try again.",
    );
  }

  // Looked up at the same time as the weather, so it adds no waiting.
  final cityLookup = _cityAt(here.latitude, here.longitude);
  try {
    final reading = await fetchWeatherAt(here.latitude, here.longitude);
    return reading == null
        ? const TodayWeather(message: 'No weather available for this location.')
        : TodayWeather(reading: reading, city: await cityLookup);
  } catch (_) {
    return const TodayWeather(
      message: "Couldn't get today's weather. Tap refresh to try again.",
    );
  }
});

/// Today's outdoor conditions at the phone's current location.
class TodayWeatherCard extends ConsumerWidget {
  const TodayWeatherCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final onCard = theme.colorScheme.onPrimaryContainer;
    final result = ref.watch(todayWeatherProvider);
    final reading = result.value?.reading;
    final message = result.value?.message;

    return Card(
      margin: EdgeInsets.zero,
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Today's weather",
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: onCard,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${result.value?.city ?? 'Current location'} • '
                        '${DateFormat('EEE, MMM d, h:mm a').format(reading?.at ?? DateTime.now())}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style:
                            theme.textTheme.bodySmall?.copyWith(color: onCard),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Refresh weather',
                  icon: Icon(Icons.refresh, color: onCard),
                  onPressed: result.isLoading
                      ? null
                      : () => ref.invalidate(todayWeatherProvider),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (reading != null) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Stat(
                    icon: Icons.thermostat,
                    label: 'Temperature',
                    value: units.temp(reading.tempC),
                    detail: 'outdoors',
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
                    value: units.temp(reading.dewPointC),
                    detail: 'outdoors',
                    color: onCard,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // The license asks for the credit and a link to its terms.
              InkWell(
                onTap: () => launchUrl(
                  Uri.https('creativecommons.org', '/licenses/by/4.0/'),
                  mode: LaunchMode.externalApplication,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    'Weather data: MET Norway (CC BY 4.0)',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: onCard,
                      decoration: TextDecoration.underline,
                      decorationColor: onCard,
                    ),
                  ),
                ),
              ),
            ] else if (result.isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator()),
              )
            else ...[
              Text(
                message ?? "Couldn't get today's weather.",
                style: TextStyle(color: onCard),
              ),
              if (result.value?.needsSettings ?? false)
                TextButton(
                  onPressed: () => Geolocator.openAppSettings(),
                  child: const Text('Open settings'),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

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
