import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/backend_config.dart';
import 'sync_controller.dart';

/// Small cloud button for the top bar. Tap to sync now.
class SyncIndicator extends ConsumerWidget {
  const SyncIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!backendConfigured) return const SizedBox.shrink();
    final s = ref.watch(syncControllerProvider);

    if (s.syncing) {
      return const Padding(
        padding: EdgeInsets.all(14),
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    final IconData icon;
    final String tip;
    if (s.error != null) {
      icon = Icons.cloud_off;
      tip = 'Not synced: ${s.error}\nTap to retry';
    } else if (s.pending > 0) {
      icon = Icons.cloud_upload_outlined;
      tip = '${s.pending} change${s.pending == 1 ? '' : 's'} waiting to upload\nTap to sync';
    } else {
      icon = Icons.cloud_done_outlined;
      tip = s.lastSynced == null
          ? 'Tap to sync'
          : 'Synced ${DateFormat('h:mm a').format(s.lastSynced!)}\nTap to sync';
    }

    return IconButton(
      tooltip: tip,
      icon: Icon(icon, color: s.error != null ? Colors.orange : null),
      onPressed: () => ref.read(syncControllerProvider.notifier).syncNow(),
    );
  }
}
