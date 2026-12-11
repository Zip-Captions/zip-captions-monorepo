/// Where to end a live caption segment early, from its text alone (BR11.9).
library;

import 'package:zip_core/src/local_stt/local_stt_constants.dart';

/// A sentence end: the mark, and any closing quote or bracket. Latin, Indic and
/// Arabic marks need a following word that does not start in lower case; CJK
/// marks need only something that is not more punctuation.
final _sentenceEnd = RegExp(
  r'(?:[.!?…।॥؟۔]+(?:\s?»|["”’)\]])*(?=\s+[^\s\p{Ll}»])'
  r'|[。！？]+[」』”’)]*(?=\s*[^\s。！？」』”’)]))',
  unicode: true,
);

final _clauseEnd = RegExp(r'(?:[,;:،؛](?=\s)|[，、；：])');

/// A full stop that does not end a sentence: after a title or short form, an
/// initial, dotted initials, or a day or other small number.
final _notAnEnd = RegExp(
  r'(?:^|\s)(?:(?:Mr|Mrs|Ms|Dr|Prof|St|Mt|Mme|Mlle|Me|Sr|Jr|vs|No|Nr|approx)'
  r'|\p{Lu}|(?:\p{L}\.)+\p{L}|\d{1,2})\.$',
  unicode: true,
);

/// The length of the first part of [text] that is ready to be final, or `null`
/// while the segment should stay live.
///
/// A finished sentence is ready as soon as the next one has started. A longer
/// run without one breaks after a clause, and past [segmentMaxLength] before
/// the last word, which may still be growing.
int? segmentBreak(String text) {
  for (final match in _sentenceEnd.allMatches(text)) {
    if (!_notAnEnd.hasMatch(text.substring(0, match.end))) return match.end;
  }
  if (text.length <= segmentSoftLength) return null;

  int? clause;
  for (final match in _clauseEnd.allMatches(text)) {
    if (match.end > segmentMaxLength) break;
    if (match.end >= segmentMinClauseLength) clause = match.end;
  }
  if (clause != null) return clause;
  if (text.length <= segmentMaxLength) return null;

  final space = text.lastIndexOf(' ', segmentMaxLength);
  if (space > 0) return space;
  // No spaces to break at; keep a surrogate pair whole.
  final unit = text.codeUnitAt(segmentMaxLength - 1);
  final splitsPair = unit >= 0xD800 && unit <= 0xDBFF;
  return splitsPair ? segmentMaxLength - 1 : segmentMaxLength;
}
