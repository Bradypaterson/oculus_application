import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/backend_config.dart';
import '../announcements/announcements.dart';
import '../auth/auth_controller.dart';
import '../feedback/feedback_repository.dart';
import '../moisture/moisture_repository.dart';
import '../notifications/job_alerts.dart';
import 'sync_service.dart';

class SyncState {
  const SyncState({
    this.syncing = false,
    this.lastSynced,
    this.error,
    this.pending = 0,
  });

  final bool syncing;
  final DateTime? lastSynced;
  final String? error;

  /// Local changes not yet uploaded.
  final int pending;
}

final syncControllerProvider =
    NotifierProvider<SyncController, SyncState>(SyncController.new);

/// Runs a sync when someone signs in, every 45 seconds after that, and on demand.
/// Do nothing without a backend or a signed-in person.
class SyncController extends Notifier<SyncState> {
  Timer? _timer;
  int _generation = 0;

  @override
  SyncState build() {
    final user = ref.watch(authControllerProvider).user;
    final gen = ++_generation;
    ref.onDispose(() => _timer?.cancel());

    if (!backendConfigured || user == null || user.companyId.isEmpty) {
      return const SyncState();
    }
    _timer = Timer.periodic(const Duration(seconds: 45), (_) => syncNow());
    Future.microtask(() {
      if (gen == _generation) syncNow();
    });
    return const SyncState();
  }

  Future<void> syncNow() async {
    final user = ref.read(authControllerProvider).user;
    if (!backendConfigured || user == null || user.companyId.isEmpty) return;
    if (state.syncing) return;
    final gen = _generation;

    state = SyncState(
      syncing: true,
      lastSynced: state.lastSynced,
      pending: state.pending,
    );

    final service = ref.read(syncServiceProvider);
    String? error;
    try {
      await service.run(
        companyId: user.companyId,
        userId: user.id,
        canManage: user.role.canManageJobs,
      );
    } catch (e) {
      error = e.toString();
    }
    final pending = await service.pendingCount();
    final news = service.takeNews();

    if (gen != _generation) return; // signed out or switched while syncing
    unawaited(ref.read(jobAlertsProvider).afterSync(user, news));
    // Even if the sync had a problem, since this doesn't depend on it.
    unawaited(ref.read(announcementsProvider.notifier).afterSync());
    unawaited(ref.read(feedbackInboxProvider.notifier).afterSync());
    // Back in signal: readings from a basement get their weather.
    if (error == null) {
      unawaited(
        ref.read(moistureRepositoryProvider).fillWeather(user.displayName),
      );
    }
    state = SyncState(
      lastSynced: error == null ? DateTime.now() : state.lastSynced,
      error: error,
      pending: pending,
    );
  }
}
