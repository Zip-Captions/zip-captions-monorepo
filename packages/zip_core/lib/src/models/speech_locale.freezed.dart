// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'speech_locale.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SpeechLocale {

/// Locale identifier as reported by the STT engine. May be language-only
/// (e.g., `en`), language-region (e.g., `en-US`), or engine-specific.
 String get localeId;/// Human-readable name in the user's current display locale.
 String get displayName;
/// Create a copy of SpeechLocale
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeechLocaleCopyWith<SpeechLocale> get copyWith => _$SpeechLocaleCopyWithImpl<SpeechLocale>(this as SpeechLocale, _$identity);





@override
String toString() {
  final _this = this as SpeechLocale;
  return 'SpeechLocale(localeId: ${_this.localeId}, displayName: ${_this.displayName})';
}


}

/// @nodoc
abstract mixin class $SpeechLocaleCopyWith<$Res>  {
  factory $SpeechLocaleCopyWith(SpeechLocale value, $Res Function(SpeechLocale) _then) = _$SpeechLocaleCopyWithImpl;
@useResult
$Res call({
 String localeId, String displayName
});




}
/// @nodoc
class _$SpeechLocaleCopyWithImpl<$Res>
    implements $SpeechLocaleCopyWith<$Res> {
  _$SpeechLocaleCopyWithImpl(this._self, this._then);

  final SpeechLocale _self;
  final $Res Function(SpeechLocale) _then;

/// Create a copy of SpeechLocale
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localeId = null,Object? displayName = null,}) {
  return _then(SpeechLocale(
localeId: null == localeId ? _self.localeId : localeId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeechLocale].
extension SpeechLocalePatterns on SpeechLocale {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpeechLocale value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpeechLocale() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpeechLocale value)  $default,){
final _that = this;
switch (_that) {
case _SpeechLocale():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpeechLocale value)?  $default,){
final _that = this;
switch (_that) {
case _SpeechLocale() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String localeId,  String displayName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpeechLocale() when $default != null:
return $default(_that.localeId,_that.displayName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String localeId,  String displayName)  $default,) {final _that = this;
switch (_that) {
case _SpeechLocale():
return $default(_that.localeId,_that.displayName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String localeId,  String displayName)?  $default,) {final _that = this;
switch (_that) {
case _SpeechLocale() when $default != null:
return $default(_that.localeId,_that.displayName);case _:
  return null;

}
}

}

/// @nodoc


class _SpeechLocale extends SpeechLocale {
  const _SpeechLocale({required this.localeId, required this.displayName}): super._();
  

/// Locale identifier as reported by the STT engine. May be language-only
/// (e.g., `en`), language-region (e.g., `en-US`), or engine-specific.
@override final  String localeId;
/// Human-readable name in the user's current display locale.
@override final  String displayName;

/// Create a copy of SpeechLocale
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeechLocaleCopyWith<_SpeechLocale> get copyWith => __$SpeechLocaleCopyWithImpl<_SpeechLocale>(this, _$identity);





@override
String toString() {
    return 'SpeechLocale(localeId: $localeId, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class _$SpeechLocaleCopyWith<$Res> implements $SpeechLocaleCopyWith<$Res> {
  factory _$SpeechLocaleCopyWith(_SpeechLocale value, $Res Function(_SpeechLocale) _then) = __$SpeechLocaleCopyWithImpl;
@override @useResult
$Res call({
 String localeId, String displayName
});




}
/// @nodoc
class __$SpeechLocaleCopyWithImpl<$Res>
    implements _$SpeechLocaleCopyWith<$Res> {
  __$SpeechLocaleCopyWithImpl(this._self, this._then);

  final _SpeechLocale _self;
  final $Res Function(_SpeechLocale) _then;

/// Create a copy of SpeechLocale
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localeId = null,Object? displayName = null,}) {
  return _then(_SpeechLocale(
localeId: null == localeId ? _self.localeId : localeId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
