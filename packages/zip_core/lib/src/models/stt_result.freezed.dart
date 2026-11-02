// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stt_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SttResult {

/// Recognized speech text.
 String get text;/// Whether this is a final (committed) result or interim/partial.
 bool get isFinal;/// Recognition confidence (0.0-1.0).
/// Engines that don't report confidence should use 1.0.
 double get confidence;/// When the utterance was recognized (UTC).
 DateTime get timestamp;/// Identifies the input source for multi-input disambiguation.
/// Single-input apps use 'default'.
 String get sourceId;/// Optional speaker tag for future diarization.
 String? get speakerTag;
/// Create a copy of SttResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SttResultCopyWith<SttResult> get copyWith => _$SttResultCopyWithImpl<SttResult>(this as SttResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SttResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SttResult&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.isFinal, _this.isFinal) || other.isFinal == _this.isFinal)&&(identical(other.confidence, _this.confidence) || other.confidence == _this.confidence)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.speakerTag, _this.speakerTag) || other.speakerTag == _this.speakerTag));
}


@override
int get hashCode {
  final _this = this as SttResult;
  return Object.hash(runtimeType,_this.text,_this.isFinal,_this.confidence,_this.timestamp,_this.sourceId,_this.speakerTag);
}

@override
String toString() {
  final _this = this as SttResult;
  return 'SttResult(text: ${_this.text}, isFinal: ${_this.isFinal}, confidence: ${_this.confidence}, timestamp: ${_this.timestamp}, sourceId: ${_this.sourceId}, speakerTag: ${_this.speakerTag})';
}


}

/// @nodoc
abstract mixin class $SttResultCopyWith<$Res>  {
  factory $SttResultCopyWith(SttResult value, $Res Function(SttResult) _then) = _$SttResultCopyWithImpl;
@useResult
$Res call({
 String text, bool isFinal, double confidence, DateTime timestamp, String sourceId, String? speakerTag
});




}
/// @nodoc
class _$SttResultCopyWithImpl<$Res>
    implements $SttResultCopyWith<$Res> {
  _$SttResultCopyWithImpl(this._self, this._then);

  final SttResult _self;
  final $Res Function(SttResult) _then;

/// Create a copy of SttResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? isFinal = null,Object? confidence = null,Object? timestamp = null,Object? sourceId = null,Object? speakerTag = freezed,}) {
  return _then(SttResult(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isFinal: null == isFinal ? _self.isFinal : isFinal // ignore: cast_nullable_to_non_nullable
as bool,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,speakerTag: freezed == speakerTag ? _self.speakerTag : speakerTag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SttResult].
extension SttResultPatterns on SttResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SttResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SttResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SttResult value)  $default,){
final _that = this;
switch (_that) {
case _SttResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SttResult value)?  $default,){
final _that = this;
switch (_that) {
case _SttResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  bool isFinal,  double confidence,  DateTime timestamp,  String sourceId,  String? speakerTag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SttResult() when $default != null:
return $default(_that.text,_that.isFinal,_that.confidence,_that.timestamp,_that.sourceId,_that.speakerTag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  bool isFinal,  double confidence,  DateTime timestamp,  String sourceId,  String? speakerTag)  $default,) {final _that = this;
switch (_that) {
case _SttResult():
return $default(_that.text,_that.isFinal,_that.confidence,_that.timestamp,_that.sourceId,_that.speakerTag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  bool isFinal,  double confidence,  DateTime timestamp,  String sourceId,  String? speakerTag)?  $default,) {final _that = this;
switch (_that) {
case _SttResult() when $default != null:
return $default(_that.text,_that.isFinal,_that.confidence,_that.timestamp,_that.sourceId,_that.speakerTag);case _:
  return null;

}
}

}

/// @nodoc


class _SttResult implements SttResult {
  const _SttResult({required this.text, required this.isFinal, required this.confidence, required this.timestamp, required this.sourceId, this.speakerTag});
  

/// Recognized speech text.
@override final  String text;
/// Whether this is a final (committed) result or interim/partial.
@override final  bool isFinal;
/// Recognition confidence (0.0-1.0).
/// Engines that don't report confidence should use 1.0.
@override final  double confidence;
/// When the utterance was recognized (UTC).
@override final  DateTime timestamp;
/// Identifies the input source for multi-input disambiguation.
/// Single-input apps use 'default'.
@override final  String sourceId;
/// Optional speaker tag for future diarization.
@override final  String? speakerTag;

/// Create a copy of SttResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SttResultCopyWith<_SttResult> get copyWith => __$SttResultCopyWithImpl<_SttResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SttResult&&(identical(other.text, text) || other.text == text)&&(identical(other.isFinal, isFinal) || other.isFinal == isFinal)&&(identical(other.confidence, confidence) || other.confidence == confidence)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.speakerTag, speakerTag) || other.speakerTag == speakerTag));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,isFinal,confidence,timestamp,sourceId,speakerTag);
}

@override
String toString() {
    return 'SttResult(text: $text, isFinal: $isFinal, confidence: $confidence, timestamp: $timestamp, sourceId: $sourceId, speakerTag: $speakerTag)';
}


}

/// @nodoc
abstract mixin class _$SttResultCopyWith<$Res> implements $SttResultCopyWith<$Res> {
  factory _$SttResultCopyWith(_SttResult value, $Res Function(_SttResult) _then) = __$SttResultCopyWithImpl;
@override @useResult
$Res call({
 String text, bool isFinal, double confidence, DateTime timestamp, String sourceId, String? speakerTag
});




}
/// @nodoc
class __$SttResultCopyWithImpl<$Res>
    implements _$SttResultCopyWith<$Res> {
  __$SttResultCopyWithImpl(this._self, this._then);

  final _SttResult _self;
  final $Res Function(_SttResult) _then;

/// Create a copy of SttResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? isFinal = null,Object? confidence = null,Object? timestamp = null,Object? sourceId = null,Object? speakerTag = freezed,}) {
  return _then(_SttResult(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isFinal: null == isFinal ? _self.isFinal : isFinal // ignore: cast_nullable_to_non_nullable
as bool,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,speakerTag: freezed == speakerTag ? _self.speakerTag : speakerTag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
