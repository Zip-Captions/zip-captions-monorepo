// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'broadcast_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BroadcastSettings {

/// The session name shown to viewers; validated by
/// [validateSessionName] before `goLive()` ever reads it.
 String get sessionName;/// Whether `goLive()` should start captioning automatically if it is
/// currently idle (`business-rules.md` Rule 3). Independent-by-default
/// (Application Design Q3).
 bool get autoStartCaptioning;
/// Create a copy of BroadcastSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BroadcastSettingsCopyWith<BroadcastSettings> get copyWith => _$BroadcastSettingsCopyWithImpl<BroadcastSettings>(this as BroadcastSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BroadcastSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BroadcastSettings&&(identical(other.sessionName, _this.sessionName) || other.sessionName == _this.sessionName)&&(identical(other.autoStartCaptioning, _this.autoStartCaptioning) || other.autoStartCaptioning == _this.autoStartCaptioning));
}


@override
int get hashCode {
  final _this = this as BroadcastSettings;
  return Object.hash(runtimeType,_this.sessionName,_this.autoStartCaptioning);
}

@override
String toString() {
  final _this = this as BroadcastSettings;
  return 'BroadcastSettings(sessionName: ${_this.sessionName}, autoStartCaptioning: ${_this.autoStartCaptioning})';
}


}

/// @nodoc
abstract mixin class $BroadcastSettingsCopyWith<$Res>  {
  factory $BroadcastSettingsCopyWith(BroadcastSettings value, $Res Function(BroadcastSettings) _then) = _$BroadcastSettingsCopyWithImpl;
@useResult
$Res call({
 String sessionName, bool autoStartCaptioning
});




}
/// @nodoc
class _$BroadcastSettingsCopyWithImpl<$Res>
    implements $BroadcastSettingsCopyWith<$Res> {
  _$BroadcastSettingsCopyWithImpl(this._self, this._then);

  final BroadcastSettings _self;
  final $Res Function(BroadcastSettings) _then;

/// Create a copy of BroadcastSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionName = null,Object? autoStartCaptioning = null,}) {
  return _then(BroadcastSettings(
sessionName: null == sessionName ? _self.sessionName : sessionName // ignore: cast_nullable_to_non_nullable
as String,autoStartCaptioning: null == autoStartCaptioning ? _self.autoStartCaptioning : autoStartCaptioning // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BroadcastSettings].
extension BroadcastSettingsPatterns on BroadcastSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BroadcastSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BroadcastSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BroadcastSettings value)  $default,){
final _that = this;
switch (_that) {
case _BroadcastSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BroadcastSettings value)?  $default,){
final _that = this;
switch (_that) {
case _BroadcastSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionName,  bool autoStartCaptioning)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BroadcastSettings() when $default != null:
return $default(_that.sessionName,_that.autoStartCaptioning);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionName,  bool autoStartCaptioning)  $default,) {final _that = this;
switch (_that) {
case _BroadcastSettings():
return $default(_that.sessionName,_that.autoStartCaptioning);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionName,  bool autoStartCaptioning)?  $default,) {final _that = this;
switch (_that) {
case _BroadcastSettings() when $default != null:
return $default(_that.sessionName,_that.autoStartCaptioning);case _:
  return null;

}
}

}

/// @nodoc


class _BroadcastSettings extends BroadcastSettings {
  const _BroadcastSettings({this.sessionName = '', this.autoStartCaptioning = false}): super._();
  

/// The session name shown to viewers; validated by
/// [validateSessionName] before `goLive()` ever reads it.
@override@JsonKey() final  String sessionName;
/// Whether `goLive()` should start captioning automatically if it is
/// currently idle (`business-rules.md` Rule 3). Independent-by-default
/// (Application Design Q3).
@override@JsonKey() final  bool autoStartCaptioning;

/// Create a copy of BroadcastSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BroadcastSettingsCopyWith<_BroadcastSettings> get copyWith => __$BroadcastSettingsCopyWithImpl<_BroadcastSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BroadcastSettings&&(identical(other.sessionName, sessionName) || other.sessionName == sessionName)&&(identical(other.autoStartCaptioning, autoStartCaptioning) || other.autoStartCaptioning == autoStartCaptioning));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionName,autoStartCaptioning);
}

@override
String toString() {
    return 'BroadcastSettings(sessionName: $sessionName, autoStartCaptioning: $autoStartCaptioning)';
}


}

/// @nodoc
abstract mixin class _$BroadcastSettingsCopyWith<$Res> implements $BroadcastSettingsCopyWith<$Res> {
  factory _$BroadcastSettingsCopyWith(_BroadcastSettings value, $Res Function(_BroadcastSettings) _then) = __$BroadcastSettingsCopyWithImpl;
@override @useResult
$Res call({
 String sessionName, bool autoStartCaptioning
});




}
/// @nodoc
class __$BroadcastSettingsCopyWithImpl<$Res>
    implements _$BroadcastSettingsCopyWith<$Res> {
  __$BroadcastSettingsCopyWithImpl(this._self, this._then);

  final _BroadcastSettings _self;
  final $Res Function(_BroadcastSettings) _then;

/// Create a copy of BroadcastSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionName = null,Object? autoStartCaptioning = null,}) {
  return _then(_BroadcastSettings(
sessionName: null == sessionName ? _self.sessionName : sessionName // ignore: cast_nullable_to_non_nullable
as String,autoStartCaptioning: null == autoStartCaptioning ? _self.autoStartCaptioning : autoStartCaptioning // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
