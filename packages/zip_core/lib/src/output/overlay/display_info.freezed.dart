// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DisplayInfo {

/// Opaque, non-empty id. The only display fact persisted across launches.
 String get id;/// Human-readable name; may be empty. Never used as a key.
 String get label;/// Work-area rectangle in logical pixels, top-left origin.
 Rect get bounds;/// The display's scale factor. `0` or a missing value is treated as `1`
/// by the Windows frame conversion.
 double get scaleFactor;/// Whether this is the primary display. Exactly one entry of a non-empty
/// list is primary.
 bool get isPrimary;
/// Create a copy of DisplayInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplayInfoCopyWith<DisplayInfo> get copyWith => _$DisplayInfoCopyWithImpl<DisplayInfo>(this as DisplayInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DisplayInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.bounds, _this.bounds) || other.bounds == _this.bounds)&&(identical(other.scaleFactor, _this.scaleFactor) || other.scaleFactor == _this.scaleFactor)&&(identical(other.isPrimary, _this.isPrimary) || other.isPrimary == _this.isPrimary));
}


@override
int get hashCode {
  final _this = this as DisplayInfo;
  return Object.hash(runtimeType,_this.id,_this.label,_this.bounds,_this.scaleFactor,_this.isPrimary);
}

@override
String toString() {
  final _this = this as DisplayInfo;
  return 'DisplayInfo(id: ${_this.id}, label: ${_this.label}, bounds: ${_this.bounds}, scaleFactor: ${_this.scaleFactor}, isPrimary: ${_this.isPrimary})';
}


}

/// @nodoc
abstract mixin class $DisplayInfoCopyWith<$Res>  {
  factory $DisplayInfoCopyWith(DisplayInfo value, $Res Function(DisplayInfo) _then) = _$DisplayInfoCopyWithImpl;
@useResult
$Res call({
 String id, String label, Rect bounds, double scaleFactor, bool isPrimary
});




}
/// @nodoc
class _$DisplayInfoCopyWithImpl<$Res>
    implements $DisplayInfoCopyWith<$Res> {
  _$DisplayInfoCopyWithImpl(this._self, this._then);

  final DisplayInfo _self;
  final $Res Function(DisplayInfo) _then;

/// Create a copy of DisplayInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? bounds = null,Object? scaleFactor = null,Object? isPrimary = null,}) {
  return _then(DisplayInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,bounds: null == bounds ? _self.bounds : bounds // ignore: cast_nullable_to_non_nullable
as Rect,scaleFactor: null == scaleFactor ? _self.scaleFactor : scaleFactor // ignore: cast_nullable_to_non_nullable
as double,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DisplayInfo].
extension DisplayInfoPatterns on DisplayInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisplayInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisplayInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisplayInfo value)  $default,){
final _that = this;
switch (_that) {
case _DisplayInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisplayInfo value)?  $default,){
final _that = this;
switch (_that) {
case _DisplayInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  Rect bounds,  double scaleFactor,  bool isPrimary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisplayInfo() when $default != null:
return $default(_that.id,_that.label,_that.bounds,_that.scaleFactor,_that.isPrimary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  Rect bounds,  double scaleFactor,  bool isPrimary)  $default,) {final _that = this;
switch (_that) {
case _DisplayInfo():
return $default(_that.id,_that.label,_that.bounds,_that.scaleFactor,_that.isPrimary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  Rect bounds,  double scaleFactor,  bool isPrimary)?  $default,) {final _that = this;
switch (_that) {
case _DisplayInfo() when $default != null:
return $default(_that.id,_that.label,_that.bounds,_that.scaleFactor,_that.isPrimary);case _:
  return null;

}
}

}

/// @nodoc


class _DisplayInfo implements DisplayInfo {
  const _DisplayInfo({required this.id, required this.label, required this.bounds, required this.scaleFactor, required this.isPrimary});
  

/// Opaque, non-empty id. The only display fact persisted across launches.
@override final  String id;
/// Human-readable name; may be empty. Never used as a key.
@override final  String label;
/// Work-area rectangle in logical pixels, top-left origin.
@override final  Rect bounds;
/// The display's scale factor. `0` or a missing value is treated as `1`
/// by the Windows frame conversion.
@override final  double scaleFactor;
/// Whether this is the primary display. Exactly one entry of a non-empty
/// list is primary.
@override final  bool isPrimary;

/// Create a copy of DisplayInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisplayInfoCopyWith<_DisplayInfo> get copyWith => __$DisplayInfoCopyWithImpl<_DisplayInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisplayInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.bounds, bounds) || other.bounds == bounds)&&(identical(other.scaleFactor, scaleFactor) || other.scaleFactor == scaleFactor)&&(identical(other.isPrimary, isPrimary) || other.isPrimary == isPrimary));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,label,bounds,scaleFactor,isPrimary);
}

@override
String toString() {
    return 'DisplayInfo(id: $id, label: $label, bounds: $bounds, scaleFactor: $scaleFactor, isPrimary: $isPrimary)';
}


}

/// @nodoc
abstract mixin class _$DisplayInfoCopyWith<$Res> implements $DisplayInfoCopyWith<$Res> {
  factory _$DisplayInfoCopyWith(_DisplayInfo value, $Res Function(_DisplayInfo) _then) = __$DisplayInfoCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, Rect bounds, double scaleFactor, bool isPrimary
});




}
/// @nodoc
class __$DisplayInfoCopyWithImpl<$Res>
    implements _$DisplayInfoCopyWith<$Res> {
  __$DisplayInfoCopyWithImpl(this._self, this._then);

  final _DisplayInfo _self;
  final $Res Function(_DisplayInfo) _then;

/// Create a copy of DisplayInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? bounds = null,Object? scaleFactor = null,Object? isPrimary = null,}) {
  return _then(_DisplayInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,bounds: null == bounds ? _self.bounds : bounds // ignore: cast_nullable_to_non_nullable
as Rect,scaleFactor: null == scaleFactor ? _self.scaleFactor : scaleFactor // ignore: cast_nullable_to_non_nullable
as double,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
