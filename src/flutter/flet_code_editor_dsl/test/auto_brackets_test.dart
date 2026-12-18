import 'package:flutter_test/flutter_test.dart';
import '../lib/src/completion.dart';

/// Pure-logic simulation of what _insertAutoBracket does for typing/Backspace.
(String, int) typeChar(String text, int pos, String ch) {
  final cur = text.substring(0, pos) + ch + text.substring(pos);
  final caret = pos + 1;
  if (autoBracketShouldSkip(
      previousText: text, currentText: cur, caret: caret)) {
    return (text, caret);
  }
  final closer =
      autoBracketCloser(previousText: text, currentText: cur, caret: caret);
  if (closer != null && !(caret < cur.length && cur[caret] == closer)) {
    return (cur.substring(0, caret) + closer + cur.substring(caret), caret);
  }
  return (cur, caret);
}

String typeAll(String s) {
  var text = '';
  var pos = 0;
  for (final ch in s.split('')) {
    final r = typeChar(text, pos, ch);
    text = r.$1;
    pos = r.$2;
  }
  return text;
}

void main() {
  test('opener inserts its closer', () {
    for (final p in ['()', '[]', '{}', '""', "''"]) {
      expect(typeChar('', 0, p[0]), (p, 1), reason: p);
    }
  });

  test('typing a closer overtypes the existing one', () {
    for (final s in [
      'foo()',
      'x=[1,2]',
      '{a}',
      'print("hi")',
      "'abc'",
      'f(g(x))',
      '""',
    ]) {
      expect(typeAll(s), s, reason: s);
    }
  });

  test('quote after a letter is an apostrophe, not an opener', () {
    expect(typeAll("don't"), "don't");
  });

  test('Backspace on an opener removes the empty pair', () {
    expect(
        autoBracketPairDeleted(previousText: '()', currentText: ')', caret: 0),
        isTrue);
    expect(
        autoBracketPairDeleted(
            previousText: 'a[]b', currentText: 'a]b', caret: 1),
        isTrue);
    expect(
        autoBracketPairDeleted(previousText: '(x)', currentText: 'x)', caret: 0),
        isFalse);
  });
}
