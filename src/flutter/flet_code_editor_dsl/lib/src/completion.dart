/// Pure completion helpers shared by the editor and unit tests.
///
/// The trigger is deliberately separate from the command word. With a `$`
/// trigger, the cursor must be after at least one identifier character in a
/// word immediately preceded by `$`; a bare `$` never opens the list.
/// Letters of any script (Arabic included) count. [extra] holds the language's
/// `identifier_extra` characters.
String completionPrefixAt(String line, int offset, {String extra = ''}) {
  if (offset < 0 || offset > line.length) return '';
  final more = extra.split('').map(_escapeInClass).join();
  return RegExp(
        '[\\p{L}_$more][\\p{L}\\p{M}\\p{N}_$more]*\$',
        unicode: true,
      ).firstMatch(line.substring(0, offset))?.group(0) ??
      '';
}

// In unicode mode only syntax characters may be backslash-escaped.
String _escapeInClass(String c) =>
    r'\^$.*+?()[]{}|/-'.contains(c) ? '\\$c' : c;

final RegExp _wordChar = RegExp(r'[\p{L}\p{M}\p{N}_]', unicode: true);

/// True for characters that may be typed over an auto-inserted closer.
bool isAutoCloser(String char) => const {')', ']', '}', '"', "'"}.contains(char);

bool completionHasTriggerAt({
  required String line,
  required int offset,
  required String prefix,
  required String trigger,
}) {
  if (trigger.isEmpty || prefix.isEmpty || offset < 0 || offset > line.length) {
    return false;
  }
  final start = offset - prefix.length;
  return start >= trigger.length &&
      line.substring(start - trigger.length, start) == trigger;
}

List<String> completionCandidates({
  required String prefix,
  required Iterable<String> words,
  required String trigger,
  Map<String, int> recent = const {},
  int? limit,
}) {
  if (prefix.isEmpty || (limit != null && limit <= 0)) return const [];
  final triggered = trigger.isNotEmpty;
  final normalized = <String>{};
  for (final raw in words) {
    final word = triggered && raw.startsWith(trigger)
        ? raw.substring(trigger.length)
        : raw;
    if (word.isNotEmpty &&
        word.toLowerCase() != prefix.toLowerCase() &&
        word.toLowerCase().startsWith(prefix.toLowerCase())) {
      normalized.add(word);
    }
  }
  final matches = normalized.toList()
    ..sort((a, b) {
      final recentOrder = (recent[b] ?? 0).compareTo(recent[a] ?? 0);
      return recentOrder != 0 ? recentOrder : a.compareTo(b);
    });
  final Iterable<String> results =
      limit == null ? matches : matches.take(limit);
  return triggered
      ? [for (final word in results) '$trigger$word']
      : results.toList();
}

/// The typed trigger remains in the source; replace only the command name.
String completionInsertion({
  required String suggestion,
  required String trigger,
  required bool hasTrigger,
}) {
  return hasTrigger && suggestion.startsWith(trigger)
      ? suggestion.substring(trigger.length)
      : suggestion;
}

/// A completion can present a short label while inserting a longer snippet.
class CompletionEntry {
  final String label;
  final String insertText;
  const CompletionEntry(this.label, this.insertText);
}

/// Return a closer only when exactly one supported opener was just typed.
String? autoBracketCloser({
  required String previousText,
  required String currentText,
  required int caret,
}) {
  if (currentText.length != previousText.length + 1 ||
      caret <= 0 ||
      caret > currentText.length) return null;
  final index = caret - 1;
  if (previousText != currentText.replaceRange(index, caret, '')) return null;
  const pairs = <String, String>{
    '(': ')',
    '[': ']',
    '{': '}',
    '"': '"',
    "'": "'"
  };
  final typed = currentText[index];
  // An apostrophe inside a word (don't) is not an opening quote.
  if ((typed == '"' || typed == "'") &&
      index > 0 &&
      _wordChar.hasMatch(currentText[index - 1])) {
    return null;
  }
  return pairs[typed];
}
