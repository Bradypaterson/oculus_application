import 'dart:async';

import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speech_to_text/speech_to_text.dart';

import 'voice_transcript.dart';

final voiceNoteRecorderProvider =
    Provider<VoiceNoteRecorder>((ref) => VoiceNoteRecorder());

/// Turns speech into text ON THE PHONE.
///
/// The audio is never saved to a file and never sent anywhere: `onDevice: true`
/// makes iOS refuse to listen rather than use a server. Android only treats
/// that as a preference, so voice notes are iPhone and iPad only.
class VoiceNoteRecorder {
  final SpeechToText _speech = SpeechToText();

  bool _ready = false;
  bool _active = false;
  bool _stopping = false;
  int _session = 0;
  String? _problem;
  VoiceTranscript _transcript = VoiceTranscript();
  Completer<void> _finished = Completer<void>();
  void Function()? _onEnded;

  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  /// Gets ready without asking for anything, if permission was given before.
  Future<void> warmUp() async {
    if (!isSupported || _ready) return;
    try {
      if (await _speech.hasPermission) await prepare();
    } catch (_) {}
  }

  /// Asks for the microphone and speech permissions the first time.
  Future<bool> prepare() async {
    if (_ready) return true;
    try {
      _ready = await _speech.initialize(
        onStatus: _handleStatus,
        onError: (e) => _handleError(e.errorMsg),
      );
    } catch (_) {
      _ready = false;
    }
    return _ready;
  }

  /// Starts listening. [onText] gets the text so far. [onEnded] is called if
  /// the phone stops listening by itself.
  Future<bool> start({
    required void Function(String text) onText,
    required void Function() onEnded,
  }) async {
    final session = ++_session;
    _problem = null;
    _stopping = false;
    _transcript = VoiceTranscript();
    _finished = Completer<void>();
    _onEnded = onEnded;
    _active = true;
    try {
      await _speech.listen(
        onResult: (result) {
          if (session != _session) return;
          _transcript.add(result.recognizedWords);
          onText(_transcript.text);
          if (result.finalResult && _stopping) _complete();
        },
        listenOptions: SpeechListenOptions(
          onDevice: true,
          partialResults: true,
          cancelOnError: true,
          autoPunctuation: true,
          listenMode: ListenMode.dictation,
        ),
      );
      return true;
    } catch (e) {
      _active = false;
      _problem = '$e';
      await _cancel();
      return false;
    }
  }

  /// Stops the microphone and returns what was said ('' if nothing).
  Future<String> finish() async {
    _stopping = true;
    try {
      await _speech.stop();
      // The last words can arrive a moment after stopping.
      await _finished.future.timeout(const Duration(milliseconds: 2500));
    } catch (_) {
      // Keep whatever was heard.
    }
    _active = false;
    final text = _transcript.text;
    _session++; // Ignore anything that still arrives late.
    return text;
  }

  /// Why the last recording failed, in plain words. Null if it didn't.
  String? get problem {
    final p = _problem;
    if (p == null) return null;
    if (p.contains('no_match') || p.contains('speech_timeout')) return null;
    return "This phone couldn't turn speech into text. Check that Dictation "
        'is on in Settings > General > Keyboard. ($p)';
  }

  void _handleStatus(String status) {
    if (_active && status == SpeechToText.doneStatus) _ended();
  }

  void _handleError(String message) {
    if (!_active) return;
    _problem = message;
    _cancel();
    _ended();
  }

  void _ended() {
    _complete();
    if (!_stopping) {
      _stopping = true;
      _onEnded?.call();
    }
  }

  void _complete() {
    if (!_finished.isCompleted) _finished.complete();
  }

  Future<void> _cancel() async {
    try {
      await _speech.cancel();
    } catch (_) {}
  }
}
