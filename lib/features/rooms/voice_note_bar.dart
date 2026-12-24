import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../consent/homeowner_consent.dart';
import '../jobs/job_repository.dart';
import '../jobs/job_status.dart' show emergencyColor;
import 'room_repository.dart';
import 'voice_note_recorder.dart';

enum _Phase { idle, starting, recording, saving }

/// The hold-to-talk button at the bottom of a room. It only listens while it is
/// held, and adds the words to the room's notes when it is let go.
class VoiceNoteBar extends ConsumerStatefulWidget {
  const VoiceNoteBar({super.key, required this.room});

  final Room room;

  @override
  ConsumerState<VoiceNoteBar> createState() => _VoiceNoteBarState();
}

class _VoiceNoteBarState extends ConsumerState<VoiceNoteBar> {
  static const _longest = Duration(minutes: 3);

  late final VoiceNoteRecorder _recorder = ref.read(voiceNoteRecorderProvider);
  late final RoomRepository _rooms = ref.read(roomRepositoryProvider);
  late final AppLifecycleListener _lifecycle;
  _Phase _phase = _Phase.idle;
  int? _finger;
  String _live = '';
  Timer? _limit;

  @override
  void initState() {
    super.initState();
    _recorder.warmUp();
    _rooms; // Read now: it can't be looked up any more in dispose().
    // Never keep listening once the app is no longer in front.
    _lifecycle = AppLifecycleListener(onInactive: () {
      _finger = null;
      if (_phase == _Phase.recording) _finish();
    });
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _limit?.cancel();
    if (_phase == _Phase.recording) {
      final rooms = _rooms;
      final roomId = widget.room.id;
      _recorder.finish().then((text) => rooms.appendNotes(roomId, text));
    }
    super.dispose();
  }

  void _snack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _down(int finger, Job job) async {
    if (_phase != _Phase.idle || _finger != null) return;
    if (!hasHomeownerConsent(job)) {
      // They have to press again afterwards, on purpose.
      await ensureHomeownerConsent(context, ref, job);
      return;
    }

    _finger = finger;
    setState(() {
      _phase = _Phase.starting;
      _live = '';
    });

    if (!await _recorder.prepare()) {
      _finger = null;
      if (mounted) setState(() => _phase = _Phase.idle);
      _snack('Mendstead needs the microphone and speech recognition. Turn them '
          'on in Settings > Apps > Mendstead.');
      return;
    }
    if (!mounted) return;
    if (_finger == null) {
      setState(() => _phase = _Phase.idle);
      _snack('Hold the button while you talk.');
      return;
    }

    final started = await _recorder.start(
      onText: (t) {
        if (mounted) setState(() => _live = t);
      },
      onEnded: () {
        if (_phase == _Phase.recording) {
          _finish(note: 'The phone stopped listening. Hold again to add more.');
        }
      },
    );
    if (!mounted) {
      if (started) await _recorder.finish();
      return;
    }
    if (!started) {
      _finger = null;
      setState(() => _phase = _Phase.idle);
      _snack(_recorder.problem ?? 'Could not start listening. Try again.');
      return;
    }
    setState(() => _phase = _Phase.recording);
    if (_finger == null || _recorder.problem != null) {
      // Let go (or failed) before it had started.
      await _finish();
      return;
    }
    _limit = Timer(
      _longest,
      () => _finish(note: 'Stopped after 3 minutes. Hold again to add more.'),
    );
  }

  void _up(int finger) {
    if (_finger != finger) return;
    _finger = null;
    if (_phase == _Phase.recording) _finish();
  }

  Future<void> _finish({String? note}) async {
    if (_phase != _Phase.recording) return;
    _limit?.cancel();
    _phase = _Phase.saving;
    if (mounted) setState(() {});

    final roomId = widget.room.id;
    final text = await _recorder.finish();
    try {
      await _rooms.appendNotes(roomId, text);
      if (text.isEmpty) {
        _snack(_recorder.problem ?? "Didn't catch anything. Try again.");
      } else {
        _snack(note == null ? 'Added to room notes' : 'Notes saved. $note');
      }
    } catch (e) {
      _snack('Could not save the note: $e');
    }
    _phase = _Phase.idle;
    _live = '';
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final job = ref.watch(jobProvider(widget.room.jobId)).value;
    final recording = _phase == _Phase.recording;

    final label = switch (_phase) {
      _Phase.idle => 'Hold to talk',
      _Phase.starting => 'Getting ready...',
      _Phase.recording => 'Recording. Let go to stop',
      _Phase.saving => 'Saving...',
    };
    final background = recording ? emergencyColor : theme.colorScheme.primary;
    final foreground = recording ? Colors.white : theme.colorScheme.onPrimary;

    return Material(
      color: theme.colorScheme.surfaceContainer,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_live.isNotEmpty)
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 120),
                  child: SingleChildScrollView(
                    reverse: true, // Keeps the newest words in view.
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(_live),
                    ),
                  ),
                ),
              Semantics(
                button: true,
                label: label,
                excludeSemantics: true,
                child: Listener(
                  behavior: HitTestBehavior.opaque,
                  onPointerDown:
                      job == null ? null : (e) => _down(e.pointer, job),
                  onPointerUp: (e) => _up(e.pointer),
                  onPointerCancel: (e) => _up(e.pointer),
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: background,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(recording ? Icons.fiber_manual_record : Icons.mic,
                            color: foreground),
                        const SizedBox(width: 10),
                        Text(
                          label,
                          style: TextStyle(
                            color: foreground,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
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
