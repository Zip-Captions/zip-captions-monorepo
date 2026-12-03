// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_input_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AudioInputVisualStyle {

/// Caption text color for this source (ARGB int).
 int get colorValue;/// Optional display label shown alongside captions.
 String? get label;
/// Create a copy of AudioInputVisualStyle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioInputVisualStyleCopyWith<AudioInputVisualStyle> get copyWith => _$AudioInputVisualStyleCopyWithImpl<AudioInputVisualStyle>(this as AudioInputVisualStyle, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AudioInputVisualStyle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioInputVisualStyle&&(identical(other.colorValue, _this.colorValue) || other.colorValue == _this.colorValue)&&(identical(other.label, _this.label) || other.label == _this.label));
}


@override
int get hashCode {
  final _this = this as AudioInputVisualStyle;
  return Object.hash(runtimeType,_this.colorValue,_this.label);
}

@override
String toString() {
  final _this = this as AudioInputVisualStyle;
  return 'AudioInputVisualStyle(colorValue: ${_this.colorValue}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $AudioInputVisualStyleCopyWith<$Res>  {
  factory $AudioInputVisualStyleCopyWith(AudioInputVisualStyle value, $Res Function(AudioInputVisualStyle) _then) = _$AudioInputVisualStyleCopyWithImpl;
@useResult
$Res call({
 int colorValue, String? label
});




}
/// @nodoc
class _$AudioInputVisualStyleCopyWithImpl<$Res>
    implements $AudioInputVisualStyleCopyWith<$Res> {
  _$AudioInputVisualStyleCopyWithImpl(this._self, this._then);

  final AudioInputVisualStyle _self;
  final $Res Function(AudioInputVisualStyle) _then;

/// Create a copy of AudioInputVisualStyle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? colorValue = null,Object? label = freezed,}) {
  return _then(AudioInputVisualStyle(
colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioInputVisualStyle].
extension AudioInputVisualStylePatterns on AudioInputVisualStyle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioInputVisualStyle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioInputVisualStyle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioInputVisualStyle value)  $default,){
final _that = this;
switch (_that) {
case _AudioInputVisualStyle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioInputVisualStyle value)?  $default,){
final _that = this;
switch (_that) {
case _AudioInputVisualStyle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int colorValue,  String? label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioInputVisualStyle() when $default != null:
return $default(_that.colorValue,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int colorValue,  String? label)  $default,) {final _that = this;
switch (_that) {
case _AudioInputVisualStyle():
return $default(_that.colorValue,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int colorValue,  String? label)?  $default,) {final _that = this;
switch (_that) {
case _AudioInputVisualStyle() when $default != null:
return $default(_that.colorValue,_that.label);case _:
  return null;

}
}

}

/// @nodoc


class _AudioInputVisualStyle implements AudioInputVisualStyle {
  const _AudioInputVisualStyle({required this.colorValue, this.label});
  

/// Caption text color for this source (ARGB int).
@override final  int colorValue;
/// Optional display label shown alongside captions.
@override final  String? label;

/// Create a copy of AudioInputVisualStyle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioInputVisualStyleCopyWith<_AudioInputVisualStyle> get copyWith => __$AudioInputVisualStyleCopyWithImpl<_AudioInputVisualStyle>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioInputVisualStyle&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.label, label) || other.label == label));
}


@override
int get hashCode {
    return Object.hash(runtimeType,colorValue,label);
}

@override
String toString() {
    return 'AudioInputVisualStyle(colorValue: $colorValue, label: $label)';
}


}

/// @nodoc
abstract mixin class _$AudioInputVisualStyleCopyWith<$Res> implements $AudioInputVisualStyleCopyWith<$Res> {
  factory _$AudioInputVisualStyleCopyWith(_AudioInputVisualStyle value, $Res Function(_AudioInputVisualStyle) _then) = __$AudioInputVisualStyleCopyWithImpl;
@override @useResult
$Res call({
 int colorValue, String? label
});




}
/// @nodoc
class __$AudioInputVisualStyleCopyWithImpl<$Res>
    implements _$AudioInputVisualStyleCopyWith<$Res> {
  __$AudioInputVisualStyleCopyWithImpl(this._self, this._then);

  final _AudioInputVisualStyle _self;
  final $Res Function(_AudioInputVisualStyle) _then;

/// Create a copy of AudioInputVisualStyle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? colorValue = null,Object? label = freezed,}) {
  return _then(_AudioInputVisualStyle(
colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$AudioInputConfig {

/// Unique identifier for this input.
 String get inputId;/// User-assigned label (e.g., "Teacher", "Student Mic").
 String get speakerLabel;/// Color/indicator for rendering this source's captions.
 AudioInputVisualStyle get visualStyle;/// Platform audio device identifier (null = default mic).
 String? get sourceDeviceId;/// Whether this input is currently capturing.
 bool get isActive;
/// Create a copy of AudioInputConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioInputConfigCopyWith<AudioInputConfig> get copyWith => _$AudioInputConfigCopyWithImpl<AudioInputConfig>(this as AudioInputConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AudioInputConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioInputConfig&&(identical(other.inputId, _this.inputId) || other.inputId == _this.inputId)&&(identical(other.speakerLabel, _this.speakerLabel) || other.speakerLabel == _this.speakerLabel)&&(identical(other.visualStyle, _this.visualStyle) || other.visualStyle == _this.visualStyle)&&(identical(other.sourceDeviceId, _this.sourceDeviceId) || other.sourceDeviceId == _this.sourceDeviceId)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}


@override
int get hashCode {
  final _this = this as AudioInputConfig;
  return Object.hash(runtimeType,_this.inputId,_this.speakerLabel,_this.visualStyle,_this.sourceDeviceId,_this.isActive);
}

@override
String toString() {
  final _this = this as AudioInputConfig;
  return 'AudioInputConfig(inputId: ${_this.inputId}, speakerLabel: ${_this.speakerLabel}, visualStyle: ${_this.visualStyle}, sourceDeviceId: ${_this.sourceDeviceId}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $AudioInputConfigCopyWith<$Res>  {
  factory $AudioInputConfigCopyWith(AudioInputConfig value, $Res Function(AudioInputConfig) _then) = _$AudioInputConfigCopyWithImpl;
@useResult
$Res call({
 String inputId, String speakerLabel, AudioInputVisualStyle visualStyle, String? sourceDeviceId, bool isActive
});


$AudioInputVisualStyleCopyWith<$Res> get visualStyle;

}
/// @nodoc
class _$AudioInputConfigCopyWithImpl<$Res>
    implements $AudioInputConfigCopyWith<$Res> {
  _$AudioInputConfigCopyWithImpl(this._self, this._then);

  final AudioInputConfig _self;
  final $Res Function(AudioInputConfig) _then;

/// Create a copy of AudioInputConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inputId = null,Object? speakerLabel = null,Object? visualStyle = null,Object? sourceDeviceId = freezed,Object? isActive = null,}) {
  return _then(AudioInputConfig(
inputId: null == inputId ? _self.inputId : inputId // ignore: cast_nullable_to_non_nullable
as String,speakerLabel: null == speakerLabel ? _self.speakerLabel : speakerLabel // ignore: cast_nullable_to_non_nullable
as String,visualStyle: null == visualStyle ? _self.visualStyle : visualStyle // ignore: cast_nullable_to_non_nullable
as AudioInputVisualStyle,sourceDeviceId: freezed == sourceDeviceId ? _self.sourceDeviceId : sourceDeviceId // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AudioInputConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioInputVisualStyleCopyWith<$Res> get visualStyle {
  
  return $AudioInputVisualStyleCopyWith<$Res>(_self.visualStyle, (value) {
    return _then(_self.copyWith(visualStyle: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioInputConfig].
extension AudioInputConfigPatterns on AudioInputConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioInputConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioInputConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioInputConfig value)  $default,){
final _that = this;
switch (_that) {
case _AudioInputConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioInputConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AudioInputConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String inputId,  String speakerLabel,  AudioInputVisualStyle visualStyle,  String? sourceDeviceId,  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioInputConfig() when $default != null:
return $default(_that.inputId,_that.speakerLabel,_that.visualStyle,_that.sourceDeviceId,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String inputId,  String speakerLabel,  AudioInputVisualStyle visualStyle,  String? sourceDeviceId,  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _AudioInputConfig():
return $default(_that.inputId,_that.speakerLabel,_that.visualStyle,_that.sourceDeviceId,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String inputId,  String speakerLabel,  AudioInputVisualStyle visualStyle,  String? sourceDeviceId,  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _AudioInputConfig() when $default != null:
return $default(_that.inputId,_that.speakerLabel,_that.visualStyle,_that.sourceDeviceId,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc


class _AudioInputConfig implements AudioInputConfig {
  const _AudioInputConfig({required this.inputId, required this.speakerLabel, required this.visualStyle, this.sourceDeviceId, this.isActive = true});
  

/// Unique identifier for this input.
@override final  String inputId;
/// User-assigned label (e.g., "Teacher", "Student Mic").
@override final  String speakerLabel;
/// Color/indicator for rendering this source's captions.
@override final  AudioInputVisualStyle visualStyle;
/// Platform audio device identifier (null = default mic).
@override final  String? sourceDeviceId;
/// Whether this input is currently capturing.
@override@JsonKey() final  bool isActive;

/// Create a copy of AudioInputConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioInputConfigCopyWith<_AudioInputConfig> get copyWith => __$AudioInputConfigCopyWithImpl<_AudioInputConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioInputConfig&&(identical(other.inputId, inputId) || other.inputId == inputId)&&(identical(other.speakerLabel, speakerLabel) || other.speakerLabel == speakerLabel)&&(identical(other.visualStyle, visualStyle) || other.visualStyle == visualStyle)&&(identical(other.sourceDeviceId, sourceDeviceId) || other.sourceDeviceId == sourceDeviceId)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode {
    return Object.hash(runtimeType,inputId,speakerLabel,visualStyle,sourceDeviceId,isActive);
}

@override
String toString() {
    return 'AudioInputConfig(inputId: $inputId, speakerLabel: $speakerLabel, visualStyle: $visualStyle, sourceDeviceId: $sourceDeviceId, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$AudioInputConfigCopyWith<$Res> implements $AudioInputConfigCopyWith<$Res> {
  factory _$AudioInputConfigCopyWith(_AudioInputConfig value, $Res Function(_AudioInputConfig) _then) = __$AudioInputConfigCopyWithImpl;
@override @useResult
$Res call({
 String inputId, String speakerLabel, AudioInputVisualStyle visualStyle, String? sourceDeviceId, bool isActive
});


@override $AudioInputVisualStyleCopyWith<$Res> get visualStyle;

}
/// @nodoc
class __$AudioInputConfigCopyWithImpl<$Res>
    implements _$AudioInputConfigCopyWith<$Res> {
  __$AudioInputConfigCopyWithImpl(this._self, this._then);

  final _AudioInputConfig _self;
  final $Res Function(_AudioInputConfig) _then;

/// Create a copy of AudioInputConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inputId = null,Object? speakerLabel = null,Object? visualStyle = null,Object? sourceDeviceId = freezed,Object? isActive = null,}) {
  return _then(_AudioInputConfig(
inputId: null == inputId ? _self.inputId : inputId // ignore: cast_nullable_to_non_nullable
as String,speakerLabel: null == speakerLabel ? _self.speakerLabel : speakerLabel // ignore: cast_nullable_to_non_nullable
as String,visualStyle: null == visualStyle ? _self.visualStyle : visualStyle // ignore: cast_nullable_to_non_nullable
as AudioInputVisualStyle,sourceDeviceId: freezed == sourceDeviceId ? _self.sourceDeviceId : sourceDeviceId // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AudioInputConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioInputVisualStyleCopyWith<$Res> get visualStyle {
  
  return $AudioInputVisualStyleCopyWith<$Res>(_self.visualStyle, (value) {
    return _then(_self.copyWith(visualStyle: value));
  });
}
}

// dart format on
