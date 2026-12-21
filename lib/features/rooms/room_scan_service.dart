import 'dart:async';

import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter_roomplan/flutter_roomplan.dart';

class RoomScanResult {
  const RoomScanResult({this.jsonPath, this.usdzPath});
  final String? jsonPath;
  final String? usdzPath;
}

/// LiDAR room scanning through Apple's RoomPlan. iPhone and iPad with LiDAR only.
class RoomScanService {
  final FlutterRoomplan _plan = FlutterRoomplan();

  Future<bool> isSupported() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.iOS) return false;
    try {
      final Object? ok = await _plan.isSupported();
      return ok == true;
    } catch (_) {
      return false;
    }
  }

  /// Opens Apple's scanner. Completes when the person finishes the scan, or
  /// with null if nothing came back within 20 minutes.
  /// [onStatus] reports each step so a stuck scan can be diagnosed on screen.
  Future<RoomScanResult?> scan({void Function(String)? onStatus}) async {
    final done = Completer<RoomScanResult?>();
    void say(String t) => onStatus?.call(t);

    say('Checking support...');
    final ok = await isSupported();
    say('Supported: $ok');
    if (!ok) throw StateError('This device does not report RoomPlan support');

    _plan.onRoomCaptureFinished(() async {
      say('Scan finished, reading files...');
      try {
        final Object? json = await _plan.getJsonFilePath();
        final Object? usdz = await _plan.getUsdzFilePath();
        say('JSON: $json');
        if (!done.isCompleted) {
          done.complete(RoomScanResult(
            jsonPath: json?.toString(),
            usdzPath: usdz?.toString(),
          ));
        }
      } catch (e) {
        if (!done.isCompleted) done.completeError(e);
      }
    });

    say('Opening scanner...');
    try {
      await _plan
          .startScan(enableMultiRoom: false)
          .timeout(const Duration(seconds: 15));
      say('startScan returned. Waiting for the scan to finish...');
    } on TimeoutException {
      say('startScan did not return after 15 seconds (still waiting).');
    }
    return done.future.timeout(
      const Duration(minutes: 20),
      onTimeout: () => null,
    );
  }
}
