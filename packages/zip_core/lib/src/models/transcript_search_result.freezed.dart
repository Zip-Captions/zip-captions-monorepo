// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transcript_search_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TranscriptSearchResult {

/// The matching session's metadata.
 TranscriptSession get session;/// Matching excerpt strings from FTS5 `snippet()`, up to 3 per session.
 List<String> get snippets;/// BM25 relevance score (lower = more relevant in SQLite FTS5).
 double get relevanceScore;
/// Create a copy of TranscriptSearchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TranscriptSearchResultCopyWith<TranscriptSearchResult> get copyWith => _$TranscriptSearchResultCopyWithImpl<TranscriptSearchResult>(this as TranscriptSearchResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TranscriptSearchResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TranscriptSearchResult&&(identical(other.session, _this.session) || other.session == _this.session)&&const DeepCollectionEquality().equals(other.snippets, _this.snippets)&&(identical(other.relevanceScore, _this.relevanceScore) || other.relevanceScore == _this.relevanceScore));
}


@override
int get hashCode {
  final _this = this as TranscriptSearchResult;
  return Object.hash(runtimeType,_this.session,const DeepCollectionEquality().hash(_this.snippets),_this.relevanceScore);
}



}

/// @nodoc
abstract mixin class $TranscriptSearchResultCopyWith<$Res>  {
  factory $TranscriptSearchResultCopyWith(TranscriptSearchResult value, $Res Function(TranscriptSearchResult) _then) = _$TranscriptSearchResultCopyWithImpl;
@useResult
$Res call({
 TranscriptSession session, List<String> snippets, double relevanceScore
});


$TranscriptSessionCopyWith<$Res> get session;

}
/// @nodoc
class _$TranscriptSearchResultCopyWithImpl<$Res>
    implements $TranscriptSearchResultCopyWith<$Res> {
  _$TranscriptSearchResultCopyWithImpl(this._self, this._then);

  final TranscriptSearchResult _self;
  final $Res Function(TranscriptSearchResult) _then;

/// Create a copy of TranscriptSearchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? session = null,Object? snippets = null,Object? relevanceScore = null,}) {
  return _then(TranscriptSearchResult(
session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as TranscriptSession,snippets: null == snippets ? _self.snippets : snippets // ignore: cast_nullable_to_non_nullable
as List<String>,relevanceScore: null == relevanceScore ? _self.relevanceScore : relevanceScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of TranscriptSearchResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TranscriptSessionCopyWith<$Res> get session {
  
  return $TranscriptSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}


/// Adds pattern-matching-related methods to [TranscriptSearchResult].
extension TranscriptSearchResultPatterns on TranscriptSearchResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TranscriptSearchResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TranscriptSearchResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TranscriptSearchResult value)  $default,){
final _that = this;
switch (_that) {
case _TranscriptSearchResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TranscriptSearchResult value)?  $default,){
final _that = this;
switch (_that) {
case _TranscriptSearchResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TranscriptSession session,  List<String> snippets,  double relevanceScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TranscriptSearchResult() when $default != null:
return $default(_that.session,_that.snippets,_that.relevanceScore);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TranscriptSession session,  List<String> snippets,  double relevanceScore)  $default,) {final _that = this;
switch (_that) {
case _TranscriptSearchResult():
return $default(_that.session,_that.snippets,_that.relevanceScore);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TranscriptSession session,  List<String> snippets,  double relevanceScore)?  $default,) {final _that = this;
switch (_that) {
case _TranscriptSearchResult() when $default != null:
return $default(_that.session,_that.snippets,_that.relevanceScore);case _:
  return null;

}
}

}

/// @nodoc


class _TranscriptSearchResult extends TranscriptSearchResult {
  const _TranscriptSearchResult({required this.session, required  List<String> snippets, required this.relevanceScore}): _snippets = snippets,super._();
  

/// The matching session's metadata.
@override final  TranscriptSession session;
/// Matching excerpt strings from FTS5 `snippet()`, up to 3 per session.
 final  List<String> _snippets;
/// Matching excerpt strings from FTS5 `snippet()`, up to 3 per session.
@override List<String> get snippets {
  if (_snippets is EqualUnmodifiableListView) return _snippets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_snippets);
}

/// BM25 relevance score (lower = more relevant in SQLite FTS5).
@override final  double relevanceScore;

/// Create a copy of TranscriptSearchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TranscriptSearchResultCopyWith<_TranscriptSearchResult> get copyWith => __$TranscriptSearchResultCopyWithImpl<_TranscriptSearchResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TranscriptSearchResult&&(identical(other.session, session) || other.session == session)&&const DeepCollectionEquality().equals(other.snippets, _snippets)&&(identical(other.relevanceScore, relevanceScore) || other.relevanceScore == relevanceScore));
}


@override
int get hashCode {
    return Object.hash(runtimeType,session,const DeepCollectionEquality().hash(_snippets),relevanceScore);
}



}

/// @nodoc
abstract mixin class _$TranscriptSearchResultCopyWith<$Res> implements $TranscriptSearchResultCopyWith<$Res> {
  factory _$TranscriptSearchResultCopyWith(_TranscriptSearchResult value, $Res Function(_TranscriptSearchResult) _then) = __$TranscriptSearchResultCopyWithImpl;
@override @useResult
$Res call({
 TranscriptSession session, List<String> snippets, double relevanceScore
});


@override $TranscriptSessionCopyWith<$Res> get session;

}
/// @nodoc
class __$TranscriptSearchResultCopyWithImpl<$Res>
    implements _$TranscriptSearchResultCopyWith<$Res> {
  __$TranscriptSearchResultCopyWithImpl(this._self, this._then);

  final _TranscriptSearchResult _self;
  final $Res Function(_TranscriptSearchResult) _then;

/// Create a copy of TranscriptSearchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? session = null,Object? snippets = null,Object? relevanceScore = null,}) {
  return _then(_TranscriptSearchResult(
session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as TranscriptSession,snippets: null == snippets ? _self._snippets : snippets // ignore: cast_nullable_to_non_nullable
as List<String>,relevanceScore: null == relevanceScore ? _self.relevanceScore : relevanceScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of TranscriptSearchResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TranscriptSessionCopyWith<$Res> get session {
  
  return $TranscriptSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}

// dart format on
