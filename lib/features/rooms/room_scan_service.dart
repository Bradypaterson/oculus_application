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
  Future<RoomScanResult?> scan() async {
    final done = Completer<RoomScanResult?>();

    _plan.onRoomCaptureFinished(() async {
      try {
        final Object? json = await _plan.getJsonFilePath();
        final Object? usdz = await _plan.getUsdzFilePath();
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

    await _plan.startScan();
    return done.future.timeout(
      const Duration(minutes: 20),
      onTimeout: () => null,
    );
  }
}
