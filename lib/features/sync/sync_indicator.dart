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
    final colors = AppColors.of(context);

    final (String label, Color color, String tip) = s.syncing
        ? ('SYNCING', colors.teal, 'Syncing now')
        : s.error != null
            ? (
                'NOT SYNCED',
                colors.accent,
                'Saved on this phone.\n${s.error}\nTap to retry',
              )
            : s.pending > 0
                ? (
                    '${s.pending} TO UPLOAD',
                    colors.accent,
                    'Tap to sync',
                  )
                : s.lastSynced == null
                    ? (
                        'SYNC',
                        colors.textMuted,
                        'Tap to sync',
                      )
                    : (
                        'SYNCED',
                        colors.green,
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
            child: Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
