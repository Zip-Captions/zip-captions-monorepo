// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transcript_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TranscriptSettings {

/// Whether transcript capture is active.
 bool get captureEnabled;
/// Create a copy of TranscriptSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TranscriptSettingsCopyWith<TranscriptSettings> get copyWith => _$TranscriptSettingsCopyWithImpl<TranscriptSettings>(this as TranscriptSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TranscriptSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TranscriptSettings&&(identical(other.captureEnabled, _this.captureEnabled) || other.captureEnabled == _this.captureEnabled));
}


@override
int get hashCode {
  final _this = this as TranscriptSettings;
  return Object.hash(runtimeType,_this.captureEnabled);
}

@override
String toString() {
  final _this = this as TranscriptSettings;
  return 'TranscriptSettings(captureEnabled: ${_this.captureEnabled})';
}


}

/// @nodoc
abstract mixin class $TranscriptSettingsCopyWith<$Res>  {
  factory $TranscriptSettingsCopyWith(TranscriptSettings value, $Res Function(TranscriptSettings) _then) = _$TranscriptSettingsCopyWithImpl;
@useResult
$Res call({
 bool captureEnabled
});




}
/// @nodoc
class _$TranscriptSettingsCopyWithImpl<$Res>
    implements $TranscriptSettingsCopyWith<$Res> {
  _$TranscriptSettingsCopyWithImpl(this._self, this._then);

  final TranscriptSettings _self;
  final $Res Function(TranscriptSettings) _then;

/// Create a copy of TranscriptSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? captureEnabled = null,}) {
  return _then(TranscriptSettings(
captureEnabled: null == captureEnabled ? _self.captureEnabled : captureEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TranscriptSettings].
extension TranscriptSettingsPatterns on TranscriptSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TranscriptSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TranscriptSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TranscriptSettings value)  $default,){
final _that = this;
switch (_that) {
case _TranscriptSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TranscriptSettings value)?  $default,){
final _that = this;
switch (_that) {
case _TranscriptSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool captureEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TranscriptSettings() when $default != null:
return $default(_that.captureEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool captureEnabled)  $default,) {final _that = this;
switch (_that) {
case _TranscriptSettings():
return $default(_that.captureEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool captureEnabled)?  $default,) {final _that = this;
switch (_that) {
case _TranscriptSettings() when $default != null:
return $default(_that.captureEnabled);case _:
  return null;

}
}

}

/// @nodoc


class _TranscriptSettings implements TranscriptSettings {
  const _TranscriptSettings({this.captureEnabled = true});
  

/// Whether transcript capture is active.
@override@JsonKey() final  bool captureEnabled;

/// Create a copy of TranscriptSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TranscriptSettingsCopyWith<_TranscriptSettings> get copyWith => __$TranscriptSettingsCopyWithImpl<_TranscriptSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TranscriptSettings&&(identical(other.captureEnabled, captureEnabled) || other.captureEnabled == captureEnabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,captureEnabled);
}

@override
String toString() {
    return 'TranscriptSettings(captureEnabled: $captureEnabled)';
}


}

/// @nodoc
abstract mixin class _$TranscriptSettingsCopyWith<$Res> implements $TranscriptSettingsCopyWith<$Res> {
  factory _$TranscriptSettingsCopyWith(_TranscriptSettings value, $Res Function(_TranscriptSettings) _then) = __$TranscriptSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool captureEnabled
});




}
/// @nodoc
class __$TranscriptSettingsCopyWithImpl<$Res>
    implements _$TranscriptSettingsCopyWith<$Res> {
  __$TranscriptSettingsCopyWithImpl(this._self, this._then);

  final _TranscriptSettings _self;
  final $Res Function(_TranscriptSettings) _then;

/// Create a copy of TranscriptSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? captureEnabled = null,}) {
  return _then(_TranscriptSettings(
captureEnabled: null == captureEnabled ? _self.captureEnabled : captureEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
