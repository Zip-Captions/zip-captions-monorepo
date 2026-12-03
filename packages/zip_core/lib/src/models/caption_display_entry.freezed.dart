// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'caption_display_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CaptionDisplayEntry {

/// Unique entry identifier (UUID).
 String get entryId;/// Session this entry belongs to.
 String get sessionId;/// Caption text. May be empty for interim results.
 String get text;/// Whether this is a committed utterance (`true`) or in-progress
/// interim (`false`).
 bool get isFinal;/// Input source identifier; the widget layer maps this to
/// [AudioInputVisualStyle] via the audio input settings provider.
 String get sourceId;/// When the result was recognized (UTC).
 DateTime get timestamp;
/// Create a copy of CaptionDisplayEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptionDisplayEntryCopyWith<CaptionDisplayEntry> get copyWith => _$CaptionDisplayEntryCopyWithImpl<CaptionDisplayEntry>(this as CaptionDisplayEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CaptionDisplayEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptionDisplayEntry&&(identical(other.entryId, _this.entryId) || other.entryId == _this.entryId)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.isFinal, _this.isFinal) || other.isFinal == _this.isFinal)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp));
}


@override
int get hashCode {
  final _this = this as CaptionDisplayEntry;
  return Object.hash(runtimeType,_this.entryId,_this.sessionId,_this.text,_this.isFinal,_this.sourceId,_this.timestamp);
}

@override
String toString() {
  final _this = this as CaptionDisplayEntry;
  return 'CaptionDisplayEntry(entryId: ${_this.entryId}, sessionId: ${_this.sessionId}, text: ${_this.text}, isFinal: ${_this.isFinal}, sourceId: ${_this.sourceId}, timestamp: ${_this.timestamp})';
}


}

/// @nodoc
abstract mixin class $CaptionDisplayEntryCopyWith<$Res>  {
  factory $CaptionDisplayEntryCopyWith(CaptionDisplayEntry value, $Res Function(CaptionDisplayEntry) _then) = _$CaptionDisplayEntryCopyWithImpl;
@useResult
$Res call({
 String entryId, String sessionId, String text, bool isFinal, String sourceId, DateTime timestamp
});




}
/// @nodoc
class _$CaptionDisplayEntryCopyWithImpl<$Res>
    implements $CaptionDisplayEntryCopyWith<$Res> {
  _$CaptionDisplayEntryCopyWithImpl(this._self, this._then);

  final CaptionDisplayEntry _self;
  final $Res Function(CaptionDisplayEntry) _then;

/// Create a copy of CaptionDisplayEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entryId = null,Object? sessionId = null,Object? text = null,Object? isFinal = null,Object? sourceId = null,Object? timestamp = null,}) {
  return _then(CaptionDisplayEntry(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isFinal: null == isFinal ? _self.isFinal : isFinal // ignore: cast_nullable_to_non_nullable
as bool,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CaptionDisplayEntry].
extension CaptionDisplayEntryPatterns on CaptionDisplayEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptionDisplayEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptionDisplayEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptionDisplayEntry value)  $default,){
final _that = this;
switch (_that) {
case _CaptionDisplayEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptionDisplayEntry value)?  $default,){
final _that = this;
switch (_that) {
case _CaptionDisplayEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String entryId,  String sessionId,  String text,  bool isFinal,  String sourceId,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptionDisplayEntry() when $default != null:
return $default(_that.entryId,_that.sessionId,_that.text,_that.isFinal,_that.sourceId,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String entryId,  String sessionId,  String text,  bool isFinal,  String sourceId,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _CaptionDisplayEntry():
return $default(_that.entryId,_that.sessionId,_that.text,_that.isFinal,_that.sourceId,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String entryId,  String sessionId,  String text,  bool isFinal,  String sourceId,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _CaptionDisplayEntry() when $default != null:
return $default(_that.entryId,_that.sessionId,_that.text,_that.isFinal,_that.sourceId,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _CaptionDisplayEntry implements CaptionDisplayEntry {
  const _CaptionDisplayEntry({required this.entryId, required this.sessionId, required this.text, required this.isFinal, required this.sourceId, required this.timestamp});
  

/// Unique entry identifier (UUID).
@override final  String entryId;
/// Session this entry belongs to.
@override final  String sessionId;
/// Caption text. May be empty for interim results.
@override final  String text;
/// Whether this is a committed utterance (`true`) or in-progress
/// interim (`false`).
@override final  bool isFinal;
/// Input source identifier; the widget layer maps this to
/// [AudioInputVisualStyle] via the audio input settings provider.
@override final  String sourceId;
/// When the result was recognized (UTC).
@override final  DateTime timestamp;

/// Create a copy of CaptionDisplayEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptionDisplayEntryCopyWith<_CaptionDisplayEntry> get copyWith => __$CaptionDisplayEntryCopyWithImpl<_CaptionDisplayEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptionDisplayEntry&&(identical(other.entryId, entryId) || other.entryId == entryId)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.text, text) || other.text == text)&&(identical(other.isFinal, isFinal) || other.isFinal == isFinal)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entryId,sessionId,text,isFinal,sourceId,timestamp);
}

@override
String toString() {
    return 'CaptionDisplayEntry(entryId: $entryId, sessionId: $sessionId, text: $text, isFinal: $isFinal, sourceId: $sourceId, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$CaptionDisplayEntryCopyWith<$Res> implements $CaptionDisplayEntryCopyWith<$Res> {
  factory _$CaptionDisplayEntryCopyWith(_CaptionDisplayEntry value, $Res Function(_CaptionDisplayEntry) _then) = __$CaptionDisplayEntryCopyWithImpl;
@override @useResult
$Res call({
 String entryId, String sessionId, String text, bool isFinal, String sourceId, DateTime timestamp
});




}
/// @nodoc
class __$CaptionDisplayEntryCopyWithImpl<$Res>
    implements _$CaptionDisplayEntryCopyWith<$Res> {
  __$CaptionDisplayEntryCopyWithImpl(this._self, this._then);

  final _CaptionDisplayEntry _self;
  final $Res Function(_CaptionDisplayEntry) _then;

/// Create a copy of CaptionDisplayEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entryId = null,Object? sessionId = null,Object? text = null,Object? isFinal = null,Object? sourceId = null,Object? timestamp = null,}) {
  return _then(_CaptionDisplayEntry(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isFinal: null == isFinal ? _self.isFinal : isFinal // ignore: cast_nullable_to_non_nullable
as bool,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
