import 'package:flutter_test/flutter_test.dart';
import 'package:zip_core/src/local_stt/host/segment_break.dart';
import 'package:zip_core/src/local_stt/local_stt_constants.dart';

void main() {
  /// The first part [text] would be cut into, or null while it stays live.
  String? cut(String text) {
    final end = segmentBreak(text);
    return end == null ? null : text.substring(0, end);
  }

  test('a sentence is ready once the next one starts', () {
    expect(cut('We are done.'), isNull);
    expect(cut('We are done. Now'), 'We are done.');
    expect(cut('Is it? Yes'), 'Is it?');
    expect(cut('« Voilà. » Ensuite'), '« Voilà. »');
    expect(cut('終わりました。次'), '終わりました。');
    expect(cut('यह ठीक है। अब'), 'यह ठीक है।');
    expect(cut('هل هذا صحيح؟ نعم'), 'هل هذا صحيح؟');
  });

  test('closing punctuation stays with its sentence', () {
    for (final text in ['他说「好。」', '本当！？', '終わり。。']) {
      expect(cut(text), isNull, reason: text);
    }
  });

  test('a full stop inside a sentence does not break it', () {
    for (final text in [
      'It costs 3.5 dollars',
      'We met Dr. Smith',
      'It was J. Doe',
      'See p. five',
      'Fruit, e.g. apples',
      'the U.S. Government said',
      'J.F. Kennedy',
      'e.g. The thing',
      'see No. 5 today',
      'about approx. 20 people',
      'at 5 p.m. Monday',
      'Ask Mt. Fuji',
      'Am 3. Oktober kommen',
    ]) {
      expect(cut(text), isNull, reason: text);
    }
  });

  test('a long run breaks after a clause', () {
    final head = '${'word ' * 12}word,';
    final text = '$head ${'more ' * 20}';

    expect(cut(text), head);
  });

  test('a long run with no punctuation breaks between words', () {
    final text = 'word ' * 60;
    final part = cut(text)!;

    expect(part.length, lessThanOrEqualTo(segmentMaxLength));
    expect(part, endsWith('word'));
    expect(text.substring(part.length), startsWith(' '));
  });

  test('text with no spaces breaks without splitting a character', () {
    final text = '${'あ' * (segmentMaxLength - 1)}\u{20000}ああ';
    final part = cut(text)!;

    expect(part, 'あ' * (segmentMaxLength - 1));
  });
}
