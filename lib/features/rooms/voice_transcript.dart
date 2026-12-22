/// Builds one piece of text from the live results of the phone's speech
/// recognition.
///
/// Each result normally repeats everything heard so far. After a pause,
/// though, iPhones can start again from nothing, which would throw away what
/// was said before the pause. This notices that and keeps the earlier part.
class VoiceTranscript {
  final List<String> _done = [];
  String _current = '';

  String get text => [..._done, _current].where((s) => s.isNotEmpty).join(' ');

  void add(String words) {
    final next = words.trim();
    if (next.isEmpty) return;

    if (_done.isNotEmpty && _startsWithAll(next)) {
      // The phone sent the whole thing again.
      _done.clear();
    } else if (_startedOver(_current, next)) {
      _done.add(_current);
    }
    _current = next;
  }

  static List<String> _words(String s) => s
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .map((w) => w.replaceAll(RegExp(r'[.,!?;:]'), ''))
      .where((w) => w.isNotEmpty)
      .toList();

  bool _startsWithAll(String next) {
    final before = _words(_done.join(' '));
    final now = _words(next);
    if (now.length < before.length) return false;
    for (var i = 0; i < before.length; i++) {
      if (now[i] != before[i]) return false;
    }
    return true;
  }

  /// Corrections keep roughly the same length. A result that is suddenly half
  /// as long, or shorter with no words in common, is a new start.
  static bool _startedOver(String old, String next) {
    final before = _words(old);
    final now = _words(next);
    if (now.length >= before.length) return false;
    if (now.length * 2 <= before.length) return true;
    return !now.any(before.contains);
  }
}
