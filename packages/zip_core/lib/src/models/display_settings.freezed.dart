// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DisplaySettings {

 ScrollDirection get scrollDirection; CaptionTextSize get captionTextSize; CaptionFont get captionFont; ThemeModeSetting get themeModeSetting; int get maxVisibleLines;
/// Create a copy of DisplaySettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplaySettingsCopyWith<DisplaySettings> get copyWith => _$DisplaySettingsCopyWithImpl<DisplaySettings>(this as DisplaySettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DisplaySettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettings&&(identical(other.scrollDirection, _this.scrollDirection) || other.scrollDirection == _this.scrollDirection)&&(identical(other.captionTextSize, _this.captionTextSize) || other.captionTextSize == _this.captionTextSize)&&(identical(other.captionFont, _this.captionFont) || other.captionFont == _this.captionFont)&&(identical(other.themeModeSetting, _this.themeModeSetting) || other.themeModeSetting == _this.themeModeSetting)&&(identical(other.maxVisibleLines, _this.maxVisibleLines) || other.maxVisibleLines == _this.maxVisibleLines));
}


@override
int get hashCode {
  final _this = this as DisplaySettings;
  return Object.hash(runtimeType,_this.scrollDirection,_this.captionTextSize,_this.captionFont,_this.themeModeSetting,_this.maxVisibleLines);
}

@override
String toString() {
  final _this = this as DisplaySettings;
  return 'DisplaySettings(scrollDirection: ${_this.scrollDirection}, captionTextSize: ${_this.captionTextSize}, captionFont: ${_this.captionFont}, themeModeSetting: ${_this.themeModeSetting}, maxVisibleLines: ${_this.maxVisibleLines})';
}


}

/// @nodoc
abstract mixin class $DisplaySettingsCopyWith<$Res>  {
  factory $DisplaySettingsCopyWith(DisplaySettings value, $Res Function(DisplaySettings) _then) = _$DisplaySettingsCopyWithImpl;
@useResult
$Res call({
 ScrollDirection scrollDirection, CaptionTextSize captionTextSize, CaptionFont captionFont, ThemeModeSetting themeModeSetting, int maxVisibleLines
});




}
/// @nodoc
class _$DisplaySettingsCopyWithImpl<$Res>
    implements $DisplaySettingsCopyWith<$Res> {
  _$DisplaySettingsCopyWithImpl(this._self, this._then);

  final DisplaySettings _self;
  final $Res Function(DisplaySettings) _then;

/// Create a copy of DisplaySettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scrollDirection = null,Object? captionTextSize = null,Object? captionFont = null,Object? themeModeSetting = null,Object? maxVisibleLines = null,}) {
  return _then(DisplaySettings(
scrollDirection: null == scrollDirection ? _self.scrollDirection : scrollDirection // ignore: cast_nullable_to_non_nullable
as ScrollDirection,captionTextSize: null == captionTextSize ? _self.captionTextSize : captionTextSize // ignore: cast_nullable_to_non_nullable
as CaptionTextSize,captionFont: null == captionFont ? _self.captionFont : captionFont // ignore: cast_nullable_to_non_nullable
as CaptionFont,themeModeSetting: null == themeModeSetting ? _self.themeModeSetting : themeModeSetting // ignore: cast_nullable_to_non_nullable
as ThemeModeSetting,maxVisibleLines: null == maxVisibleLines ? _self.maxVisibleLines : maxVisibleLines // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DisplaySettings].
extension DisplaySettingsPatterns on DisplaySettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisplaySettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisplaySettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisplaySettings value)  $default,){
final _that = this;
switch (_that) {
case _DisplaySettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisplaySettings value)?  $default,){
final _that = this;
switch (_that) {
case _DisplaySettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ScrollDirection scrollDirection,  CaptionTextSize captionTextSize,  CaptionFont captionFont,  ThemeModeSetting themeModeSetting,  int maxVisibleLines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisplaySettings() when $default != null:
return $default(_that.scrollDirection,_that.captionTextSize,_that.captionFont,_that.themeModeSetting,_that.maxVisibleLines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ScrollDirection scrollDirection,  CaptionTextSize captionTextSize,  CaptionFont captionFont,  ThemeModeSetting themeModeSetting,  int maxVisibleLines)  $default,) {final _that = this;
switch (_that) {
case _DisplaySettings():
return $default(_that.scrollDirection,_that.captionTextSize,_that.captionFont,_that.themeModeSetting,_that.maxVisibleLines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ScrollDirection scrollDirection,  CaptionTextSize captionTextSize,  CaptionFont captionFont,  ThemeModeSetting themeModeSetting,  int maxVisibleLines)?  $default,) {final _that = this;
switch (_that) {
case _DisplaySettings() when $default != null:
return $default(_that.scrollDirection,_that.captionTextSize,_that.captionFont,_that.themeModeSetting,_that.maxVisibleLines);case _:
  return null;

}
}

}

/// @nodoc


class _DisplaySettings implements DisplaySettings {
  const _DisplaySettings({required this.scrollDirection, required this.captionTextSize, required this.captionFont, required this.themeModeSetting, required this.maxVisibleLines});
  

@override final  ScrollDirection scrollDirection;
@override final  CaptionTextSize captionTextSize;
@override final  CaptionFont captionFont;
@override final  ThemeModeSetting themeModeSetting;
@override final  int maxVisibleLines;

/// Create a copy of DisplaySettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisplaySettingsCopyWith<_DisplaySettings> get copyWith => __$DisplaySettingsCopyWithImpl<_DisplaySettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisplaySettings&&(identical(other.scrollDirection, scrollDirection) || other.scrollDirection == scrollDirection)&&(identical(other.captionTextSize, captionTextSize) || other.captionTextSize == captionTextSize)&&(identical(other.captionFont, captionFont) || other.captionFont == captionFont)&&(identical(other.themeModeSetting, themeModeSetting) || other.themeModeSetting == themeModeSetting)&&(identical(other.maxVisibleLines, maxVisibleLines) || other.maxVisibleLines == maxVisibleLines));
}


@override
int get hashCode {
    return Object.hash(runtimeType,scrollDirection,captionTextSize,captionFont,themeModeSetting,maxVisibleLines);
}

@override
String toString() {
    return 'DisplaySettings(scrollDirection: $scrollDirection, captionTextSize: $captionTextSize, captionFont: $captionFont, themeModeSetting: $themeModeSetting, maxVisibleLines: $maxVisibleLines)';
}


}

/// @nodoc
abstract mixin class _$DisplaySettingsCopyWith<$Res> implements $DisplaySettingsCopyWith<$Res> {
  factory _$DisplaySettingsCopyWith(_DisplaySettings value, $Res Function(_DisplaySettings) _then) = __$DisplaySettingsCopyWithImpl;
@override @useResult
$Res call({
 ScrollDirection scrollDirection, CaptionTextSize captionTextSize, CaptionFont captionFont, ThemeModeSetting themeModeSetting, int maxVisibleLines
});




}
/// @nodoc
class __$DisplaySettingsCopyWithImpl<$Res>
    implements _$DisplaySettingsCopyWith<$Res> {
  __$DisplaySettingsCopyWithImpl(this._self, this._then);

  final _DisplaySettings _self;
  final $Res Function(_DisplaySettings) _then;

/// Create a copy of DisplaySettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scrollDirection = null,Object? captionTextSize = null,Object? captionFont = null,Object? themeModeSetting = null,Object? maxVisibleLines = null,}) {
  return _then(_DisplaySettings(
scrollDirection: null == scrollDirection ? _self.scrollDirection : scrollDirection // ignore: cast_nullable_to_non_nullable
as ScrollDirection,captionTextSize: null == captionTextSize ? _self.captionTextSize : captionTextSize // ignore: cast_nullable_to_non_nullable
as CaptionTextSize,captionFont: null == captionFont ? _self.captionFont : captionFont // ignore: cast_nullable_to_non_nullable
as CaptionFont,themeModeSetting: null == themeModeSetting ? _self.themeModeSetting : themeModeSetting // ignore: cast_nullable_to_non_nullable
as ThemeModeSetting,maxVisibleLines: null == maxVisibleLines ? _self.maxVisibleLines : maxVisibleLines // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
