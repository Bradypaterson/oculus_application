import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../core/backend_config.dart';
import 'sync_controller.dart';

/// Shows whether this phone's changes have reached the cloud. Tap to sync now,
/// hold for details.
class SyncIndicator extends ConsumerWidget {
  const SyncIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!backendConfigured) return const SizedBox.shrink();
    final s = ref.watch(syncControllerProvider);

    final (IconData icon, String label, Color color, String tip) = s.syncing
        ? (Icons.sync, 'SYNCING', AppColors.teal, 'Syncing now')
        : s.error != null
            ? (
                Icons.cloud_off,
                'NOT SYNCED',
                AppColors.yellow,
                'Saved on this phone.\n${s.error}\nTap to retry',
              )
            : s.pending > 0
                ? (
                    Icons.cloud_upload_outlined,
                    '${s.pending} TO UPLOAD',
                    AppColors.yellow,
                    'Tap to sync',
                  )
                : s.lastSynced == null
                    ? (
                        Icons.cloud_outlined,
                        'SYNC',
                        AppColors.textMuted,
                        'Tap to sync',
                      )
                    : (
                        Icons.cloud_done_outlined,
                        'SYNCED',
                        AppColors.green,
                        'Synced ${DateFormat('h:mm a').format(s.lastSynced!)}\n'
                            'Tap to sync',
                      );

    return Tooltip(
      message: tip,
      child: Material(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: s.syncing
              ? null
              : () => ref.read(syncControllerProvider.notifier).syncNow(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 16, color: color),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
