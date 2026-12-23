import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart' show MethodChannel, StandardMessageCodec;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/database/app_database.dart';
import 'job_address.dart';
import 'job_form_screen.dart';

bool get _isIPhone => !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

typedef _Spot = ({double latitude, double longitude});

/// Where an address is, from Apple's own lookup (see AppDelegate.swift). Null
/// if it can't be found to the street, because a pin in the wrong place is
/// worse than no map. Kept only while the app is open, as Apple asks.
final _spotProvider =
    FutureProvider.autoDispose.family<_Spot?, String>((ref, address) async {
  if (!_isIPhone || address.trim().isEmpty) return null;
  try {
    final found = await const MethodChannel('oculus/maps')
        .invokeListMethod<double>('locate', address)
        .timeout(const Duration(seconds: 15));
    if (found == null || found.length != 2) return null;
    ref.keepAlive(); // Found: no need to ask again for this job.
    return (latitude: found[0], longitude: found[1]);
  } catch (_) {
    return null; // No signal. Tried again next time the job is opened.
  }
});

/// The first phone number in [text], ready to dial. Leaves out extensions.
String? dialable(String? text) {
  final match = RegExp(r'[+(]?\d[\d\s().\-]{5,}\d').firstMatch(text ?? '');
  if (match == null) return null;
  return match.group(0)!.replaceAll(RegExp(r'[^\d+]'), '');
}

/// Turn-by-turn directions in Apple Maps on an iPhone, Google Maps elsewhere.
Uri directionsTo(String address) => _isIPhone
    ? Uri.https('maps.apple.com', '/', {'daddr': address})
    : Uri.https('www.google.com', '/maps/dir/', {
        'api': '1',
        'destination': address,
      });

Future<void> _launch(BuildContext context, Uri uri, String problem) async {
  final messenger = ScaffoldMessenger.of(context);
  var opened = false;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    // Fall through.
  }
  if (!opened) messenger.showSnackBar(SnackBar(content: Text(problem)));
}

/// On a job: a small map, and buttons to call the client and get directions.
class JobContactCard extends ConsumerWidget {
  const JobContactCard({super.key, required this.job, required this.canManage});

  final Job job;
  final bool canManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final address = job.propertyAddress.trim();
    final phone = dialable(job.clientPhone);
    if (address.isEmpty && phone == null) return const SizedBox.shrink();
    // Without a town, the pin could land on the same street somewhere else.
    final hasTown = mainJobAddress(job.addresses).hasTown;
    final spot = hasTown ? ref.watch(_spotProvider(address)).value : null;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (spot != null)
            SizedBox(
              height: 150,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Only a picture here, so scrolling the page never gets
                  // caught in it. Tap for one that moves.
                  IgnorePointer(child: _AppleMap(spot: spot)),
                  Material(
                    type: MaterialType.transparency,
                    child: Semantics(
                      button: true,
                      label: 'Open the map',
                      child: InkWell(
                        onTap: () =>
                            Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                _MapScreen(address: address, spot: spot),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (!hasTown && canManage)
            TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      JobFormScreen(job: job, section: JobSection.property),
                ),
              ),
              child: const Text('Add the city to this address'),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                if (phone != null)
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () => _launch(
                        context,
                        Uri(scheme: 'tel', path: phone),
                        "This device can't make calls. "
                        'The number is ${job.clientPhone}.',
                      ),
                      icon: const Icon(Icons.phone_outlined),
                      label: const Text('Call'),
                    ),
                  ),
                if (phone != null && address.isNotEmpty)
                  const SizedBox(width: 12),
                if (address.isNotEmpty)
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () => _launch(
                        context,
                        directionsTo(address),
                        "Couldn't open maps.",
                      ),
                      icon: const Icon(Icons.directions_outlined),
                      label: const Text('Directions'),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Apple's map with a pin. Its logo and Legal link must stay visible.
class _AppleMap extends StatelessWidget {
  const _AppleMap({required this.spot, this.moves = false});

  final _Spot spot;

  /// Can be dragged and zoomed.
  final bool moves;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return UiKitView(
      // Its settings are only read once, so a change needs a new one.
      key: ValueKey((spot, dark)),
      viewType: 'oculus/map',
      creationParams: <String, Object>{
        'latitude': spot.latitude,
        'longitude': spot.longitude,
        'dark': dark,
        'moves': moves,
      },
      creationParamsCodec: const StandardMessageCodec(),
    );
  }
}

class _MapScreen extends StatelessWidget {
  const _MapScreen({required this.address, required this.spot});

  final String address;
  final _Spot spot;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Map')),
        body: Column(
          children: [
            Expanded(child: _AppleMap(spot: spot, moves: true)),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(address),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: () => _launch(
                        context,
                        directionsTo(address),
                        "Couldn't open maps.",
                      ),
                      icon: const Icon(Icons.directions_outlined),
                      label: const Text('Directions'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}
