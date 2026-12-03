// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'language_pack_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LanguagePackInfo {

/// The model's state.
 LanguagePackStatus get status;/// The language's name in the app's language, from the platform (Flutter
/// has no locale display names). The locale tag when the platform gave
/// none.
 String get displayName;
/// Create a copy of LanguagePackInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguagePackInfoCopyWith<LanguagePackInfo> get copyWith => _$LanguagePackInfoCopyWithImpl<LanguagePackInfo>(this as LanguagePackInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LanguagePackInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguagePackInfo&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName));
}


@override
int get hashCode {
  final _this = this as LanguagePackInfo;
  return Object.hash(runtimeType,_this.status,_this.displayName);
}

@override
String toString() {
  final _this = this as LanguagePackInfo;
  return 'LanguagePackInfo(status: ${_this.status}, displayName: ${_this.displayName})';
}


}

/// @nodoc
abstract mixin class $LanguagePackInfoCopyWith<$Res>  {
  factory $LanguagePackInfoCopyWith(LanguagePackInfo value, $Res Function(LanguagePackInfo) _then) = _$LanguagePackInfoCopyWithImpl;
@useResult
$Res call({
 LanguagePackStatus status, String displayName
});




}
/// @nodoc
class _$LanguagePackInfoCopyWithImpl<$Res>
    implements $LanguagePackInfoCopyWith<$Res> {
  _$LanguagePackInfoCopyWithImpl(this._self, this._then);

  final LanguagePackInfo _self;
  final $Res Function(LanguagePackInfo) _then;

/// Create a copy of LanguagePackInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? displayName = null,}) {
  return _then(LanguagePackInfo(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LanguagePackStatus,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LanguagePackInfo].
extension LanguagePackInfoPatterns on LanguagePackInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LanguagePackInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LanguagePackInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LanguagePackInfo value)  $default,){
final _that = this;
switch (_that) {
case _LanguagePackInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LanguagePackInfo value)?  $default,){
final _that = this;
switch (_that) {
case _LanguagePackInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LanguagePackStatus status,  String displayName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LanguagePackInfo() when $default != null:
return $default(_that.status,_that.displayName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LanguagePackStatus status,  String displayName)  $default,) {final _that = this;
switch (_that) {
case _LanguagePackInfo():
return $default(_that.status,_that.displayName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LanguagePackStatus status,  String displayName)?  $default,) {final _that = this;
switch (_that) {
case _LanguagePackInfo() when $default != null:
return $default(_that.status,_that.displayName);case _:
  return null;

}
}

}

/// @nodoc


class _LanguagePackInfo implements LanguagePackInfo {
  const _LanguagePackInfo({required this.status, required this.displayName});
  

/// The model's state.
@override final  LanguagePackStatus status;
/// The language's name in the app's language, from the platform (Flutter
/// has no locale display names). The locale tag when the platform gave
/// none.
@override final  String displayName;

/// Create a copy of LanguagePackInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguagePackInfoCopyWith<_LanguagePackInfo> get copyWith => __$LanguagePackInfoCopyWithImpl<_LanguagePackInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LanguagePackInfo&&(identical(other.status, status) || other.status == status)&&(identical(other.displayName, displayName) || other.displayName == displayName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,displayName);
}

@override
String toString() {
    return 'LanguagePackInfo(status: $status, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class _$LanguagePackInfoCopyWith<$Res> implements $LanguagePackInfoCopyWith<$Res> {
  factory _$LanguagePackInfoCopyWith(_LanguagePackInfo value, $Res Function(_LanguagePackInfo) _then) = __$LanguagePackInfoCopyWithImpl;
@override @useResult
$Res call({
 LanguagePackStatus status, String displayName
});




}
/// @nodoc
class __$LanguagePackInfoCopyWithImpl<$Res>
    implements _$LanguagePackInfoCopyWith<$Res> {
  __$LanguagePackInfoCopyWithImpl(this._self, this._then);

  final _LanguagePackInfo _self;
  final $Res Function(_LanguagePackInfo) _then;

/// Create a copy of LanguagePackInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? displayName = null,}) {
  return _then(_LanguagePackInfo(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LanguagePackStatus,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
