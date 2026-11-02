// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'viewer_connection_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ViewerConnectionInfo {

/// The viewer's ephemeral signaling-layer peer id.
 String get peerId;/// How this viewer's connection is currently routed.
 ConnectionType get connectionType;/// When this viewer was confirmed joined (ack-timer success).
 DateTime get connectedAt;
/// Create a copy of ViewerConnectionInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ViewerConnectionInfoCopyWith<ViewerConnectionInfo> get copyWith => _$ViewerConnectionInfoCopyWithImpl<ViewerConnectionInfo>(this as ViewerConnectionInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ViewerConnectionInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ViewerConnectionInfo&&(identical(other.peerId, _this.peerId) || other.peerId == _this.peerId)&&(identical(other.connectionType, _this.connectionType) || other.connectionType == _this.connectionType)&&(identical(other.connectedAt, _this.connectedAt) || other.connectedAt == _this.connectedAt));
}


@override
int get hashCode {
  final _this = this as ViewerConnectionInfo;
  return Object.hash(runtimeType,_this.peerId,_this.connectionType,_this.connectedAt);
}

@override
String toString() {
  final _this = this as ViewerConnectionInfo;
  return 'ViewerConnectionInfo(peerId: ${_this.peerId}, connectionType: ${_this.connectionType}, connectedAt: ${_this.connectedAt})';
}


}

/// @nodoc
abstract mixin class $ViewerConnectionInfoCopyWith<$Res>  {
  factory $ViewerConnectionInfoCopyWith(ViewerConnectionInfo value, $Res Function(ViewerConnectionInfo) _then) = _$ViewerConnectionInfoCopyWithImpl;
@useResult
$Res call({
 String peerId, ConnectionType connectionType, DateTime connectedAt
});




}
/// @nodoc
class _$ViewerConnectionInfoCopyWithImpl<$Res>
    implements $ViewerConnectionInfoCopyWith<$Res> {
  _$ViewerConnectionInfoCopyWithImpl(this._self, this._then);

  final ViewerConnectionInfo _self;
  final $Res Function(ViewerConnectionInfo) _then;

/// Create a copy of ViewerConnectionInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? peerId = null,Object? connectionType = null,Object? connectedAt = null,}) {
  return _then(ViewerConnectionInfo(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,connectionType: null == connectionType ? _self.connectionType : connectionType // ignore: cast_nullable_to_non_nullable
as ConnectionType,connectedAt: null == connectedAt ? _self.connectedAt : connectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ViewerConnectionInfo].
extension ViewerConnectionInfoPatterns on ViewerConnectionInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ViewerConnectionInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ViewerConnectionInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ViewerConnectionInfo value)  $default,){
final _that = this;
switch (_that) {
case _ViewerConnectionInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ViewerConnectionInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ViewerConnectionInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String peerId,  ConnectionType connectionType,  DateTime connectedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ViewerConnectionInfo() when $default != null:
return $default(_that.peerId,_that.connectionType,_that.connectedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String peerId,  ConnectionType connectionType,  DateTime connectedAt)  $default,) {final _that = this;
switch (_that) {
case _ViewerConnectionInfo():
return $default(_that.peerId,_that.connectionType,_that.connectedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String peerId,  ConnectionType connectionType,  DateTime connectedAt)?  $default,) {final _that = this;
switch (_that) {
case _ViewerConnectionInfo() when $default != null:
return $default(_that.peerId,_that.connectionType,_that.connectedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ViewerConnectionInfo implements ViewerConnectionInfo {
  const _ViewerConnectionInfo({required this.peerId, required this.connectionType, required this.connectedAt});
  

/// The viewer's ephemeral signaling-layer peer id.
@override final  String peerId;
/// How this viewer's connection is currently routed.
@override final  ConnectionType connectionType;
/// When this viewer was confirmed joined (ack-timer success).
@override final  DateTime connectedAt;

/// Create a copy of ViewerConnectionInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ViewerConnectionInfoCopyWith<_ViewerConnectionInfo> get copyWith => __$ViewerConnectionInfoCopyWithImpl<_ViewerConnectionInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ViewerConnectionInfo&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.connectionType, connectionType) || other.connectionType == connectionType)&&(identical(other.connectedAt, connectedAt) || other.connectedAt == connectedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,connectionType,connectedAt);
}

@override
String toString() {
    return 'ViewerConnectionInfo(peerId: $peerId, connectionType: $connectionType, connectedAt: $connectedAt)';
}


}

/// @nodoc
abstract mixin class _$ViewerConnectionInfoCopyWith<$Res> implements $ViewerConnectionInfoCopyWith<$Res> {
  factory _$ViewerConnectionInfoCopyWith(_ViewerConnectionInfo value, $Res Function(_ViewerConnectionInfo) _then) = __$ViewerConnectionInfoCopyWithImpl;
@override @useResult
$Res call({
 String peerId, ConnectionType connectionType, DateTime connectedAt
});




}
/// @nodoc
class __$ViewerConnectionInfoCopyWithImpl<$Res>
    implements _$ViewerConnectionInfoCopyWith<$Res> {
  __$ViewerConnectionInfoCopyWithImpl(this._self, this._then);

  final _ViewerConnectionInfo _self;
  final $Res Function(_ViewerConnectionInfo) _then;

/// Create a copy of ViewerConnectionInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? connectionType = null,Object? connectedAt = null,}) {
  return _then(_ViewerConnectionInfo(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,connectionType: null == connectionType ? _self.connectionType : connectionType // ignore: cast_nullable_to_non_nullable
as ConnectionType,connectedAt: null == connectedAt ? _self.connectedAt : connectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
