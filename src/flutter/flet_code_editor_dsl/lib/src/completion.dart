/// Pure completion helpers shared by the editor and unit tests.
///
/// The trigger is deliberately separate from the command word. With a `$`
/// trigger, the cursor must be after at least one identifier character in a
/// word immediately preceded by `$`; a bare `$` never opens the list.
String completionPrefixAt(String line, int offset) {
  if (offset < 0 || offset > line.length) return '';
  return RegExp(r'[A-Za-z_][A-Za-z0-9_]*$')
          .firstMatch(line.substring(0, offset))
          ?.group(0) ??
      '';
}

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

final RegExp _autoBracketWordChar = RegExp(r'[\p{L}\p{N}_]', unicode: true);

const Map<String, String> _autoBracketPairs = <String, String>{
  '(': ')',
  '[': ']',
  '{': '}',
  '"': '"',
  "'": "'",
};

/// Return a closer only when exactly one supported opener was just typed.
///
/// A quote typed directly after a letter/digit (`don't`) is not an opener.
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
  final typed = currentText[index];
  if ((typed == '"' || typed == "'") &&
      index > 0 &&
      _autoBracketWordChar.hasMatch(currentText[index - 1])) return null;
  return _autoBracketPairs[typed];
}

/// True when a closing char was just typed and the same char already follows
/// the caret: the existing closer is kept and the caret just moves past it.
bool autoBracketShouldSkip({
  required String previousText,
  required String currentText,
  required int caret,
}) {
  if (currentText.length != previousText.length + 1 ||
      caret <= 0 ||
      caret >= currentText.length) return false;
  final index = caret - 1;
  if (previousText != currentText.replaceRange(index, caret, '')) return false;
  final typed = currentText[index];
  const closers = <String>{')', ']', '}', '"', "'"};
  return closers.contains(typed) && currentText[caret] == typed;
}

/// True when Backspace removed an opener whose matching closer now sits
/// directly after the caret, so the pair should disappear together.
bool autoBracketPairDeleted({
  required String previousText,
  required String currentText,
  required int caret,
}) {
  if (currentText.length != previousText.length - 1 ||
      caret < 0 ||
      caret >= currentText.length) return false;
  final opener = previousText[caret];
  final closer = _autoBracketPairs[opener];
  if (closer == null || currentText[caret] != closer) return false;
  return previousText ==
      currentText.substring(0, caret) + opener + currentText.substring(caret);
}
