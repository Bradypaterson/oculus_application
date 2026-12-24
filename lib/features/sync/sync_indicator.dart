import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../core/backend_config.dart';
import 'sync_controller.dart';

/// A ring around the profile picture that shows whether this phone's changes
/// have reached the cloud. It spins while syncing and closes into a full green
/// circle when done. Orange means something is still only on this phone. Hold
/// for details.
class SyncRing extends ConsumerStatefulWidget {
  const SyncRing({super.key, required this.child, required this.onTap});

  /// A circle, [size] less the ring and its gap on each side.
  final Widget child;
  final VoidCallback onTap;

  static const double size = 48;

  @override
  ConsumerState<SyncRing> createState() => _SyncRingState();
}

class _SyncRingState extends ConsumerState<SyncRing>
    with TickerProviderStateMixin {
  static const _orange = Color(0xFFFF9F43);
  static const _shortArc = 0.3;

  late final AnimationController _spin;

  /// How much of the circle is drawn. 1 is all of it.
  late final AnimationController _arc;

  @override
  void initState() {
    super.initState();
    _spin =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _arc = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
      value: 1,
    );
    if (ref.read(syncControllerProvider).syncing) _start();
  }

  @override
  void dispose() {
    _spin.dispose();
    _arc.dispose();
    super.dispose();
  }

  void _start() {
    _spin.repeat();
    _arc.animateTo(_shortArc);
  }

  void _finish() {
    _arc.animateTo(1).whenComplete(() {
      if (mounted && !ref.read(syncControllerProvider).syncing) _spin.stop();
    });
  }

  String _details(SyncState s) {
    if (s.syncing) return 'Syncing now';
    final waiting = s.pending == 1
        ? '1 change is'
        : '${s.pending == 0 ? 'Your' : s.pending} changes are';
    if (s.error != null) {
      return 'Not synced. $waiting saved on this phone.\n${s.error}';
    }
    if (s.pending > 0) return '$waiting waiting to upload';
    final at = s.lastSynced;
    return at == null
        ? 'Not synced yet'
        : 'Synced ${DateFormat('h:mm a').format(at)}';
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(syncControllerProvider.select((s) => s.syncing), (_, syncing) {
      syncing ? _start() : _finish();
    });
    final s = ref.watch(syncControllerProvider);
    final colors = AppColors.of(context);
    final stuck = !s.syncing && (s.error != null || s.pending > 0);
    final color = stuck
        ? _orange
        : s.syncing || s.lastSynced != null
            ? colors.green
            : colors.border;

    return Tooltip(
      message: backendConfigured ? 'Profile\n${_details(s)}' : 'Profile',
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: widget.onTap,
        child: SizedBox.square(
          dimension: SyncRing.size,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              if (backendConfigured)
                Positioned.fill(
                  child: RepaintBoundary(
                    child: CustomPaint(
                      painter: _RingPainter(
                        spin: _spin,
                        arc: _arc,
                        color: color,
                        track: colors.border,
                        broken: stuck,
                      ),
                    ),
                  ),
                ),
              widget.child,
              if (backendConfigured && stuck)
                Positioned(
                  right: -4,
                  bottom: -4,
                  child: Container(
                    height: 20,
                    constraints: const BoxConstraints(minWidth: 20),
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _orange,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: colors.background, width: 2),
                    ),
                    child: Text(
                      s.pending == 0
                          ? '!'
                          : s.pending > 99
                              ? '99+'
                              : '${s.pending}',
                      style: const TextStyle(
                        color: Color(0xFF2A1600),
                        fontSize: 11,
                        height: 1,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.spin,
    required this.arc,
    required this.color,
    required this.track,
    required this.broken,
  }) : super(repaint: Listenable.merge([spin, arc]));

  final Animation<double> spin;
  final Animation<double> arc;
  final Color color;
  final Color track;

  /// Drawn in dashes, so it doesn't rely on color alone.
  final bool broken;

  @override
  void paint(Canvas canvas, Size size) {
    const width = 3.0;
    const turn = 2 * math.pi;
    final box = (Offset.zero & size).deflate(width / 2);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;

    canvas.drawOval(box, line..color = track);
    line.color = color;
    if (broken) {
      const dashes = 10;
      for (var i = 0; i < dashes; i++) {
        canvas.drawArc(box, turn * i / dashes, turn / dashes * 0.5, false, line);
      }
    } else if (arc.value >= 1) {
      canvas.drawOval(box, line);
    } else {
      final start = turn * spin.value - math.pi / 2;
      canvas.drawArc(box, start, turn * arc.value, false, line);
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.color != color || old.track != track || old.broken != broken;
}
