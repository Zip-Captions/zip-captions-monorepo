// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_engine_providers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionEngineStatus {

/// The decision of the last start (BR1.7 to BR1.9).
 SelectionResult? get selection;/// The name of the engine in use.
 String? get engineName;/// Whether the model is loading (NFR-U15-PERF-03).
 bool get preparing;/// Whether captions are behind (BR11.5).
 bool get behind;/// Whether the system took the microphone (BR6.4).
 bool get interrupted;
/// Create a copy of SessionEngineStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionEngineStatusCopyWith<SessionEngineStatus> get copyWith => _$SessionEngineStatusCopyWithImpl<SessionEngineStatus>(this as SessionEngineStatus, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionEngineStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionEngineStatus&&(identical(other.selection, _this.selection) || other.selection == _this.selection)&&(identical(other.engineName, _this.engineName) || other.engineName == _this.engineName)&&(identical(other.preparing, _this.preparing) || other.preparing == _this.preparing)&&(identical(other.behind, _this.behind) || other.behind == _this.behind)&&(identical(other.interrupted, _this.interrupted) || other.interrupted == _this.interrupted));
}


@override
int get hashCode {
  final _this = this as SessionEngineStatus;
  return Object.hash(runtimeType,_this.selection,_this.engineName,_this.preparing,_this.behind,_this.interrupted);
}

@override
String toString() {
  final _this = this as SessionEngineStatus;
  return 'SessionEngineStatus(selection: ${_this.selection}, engineName: ${_this.engineName}, preparing: ${_this.preparing}, behind: ${_this.behind}, interrupted: ${_this.interrupted})';
}


}

/// @nodoc
abstract mixin class $SessionEngineStatusCopyWith<$Res>  {
  factory $SessionEngineStatusCopyWith(SessionEngineStatus value, $Res Function(SessionEngineStatus) _then) = _$SessionEngineStatusCopyWithImpl;
@useResult
$Res call({
 SelectionResult? selection, String? engineName, bool preparing, bool behind, bool interrupted
});


$SelectionResultCopyWith<$Res>? get selection;

}
/// @nodoc
class _$SessionEngineStatusCopyWithImpl<$Res>
    implements $SessionEngineStatusCopyWith<$Res> {
  _$SessionEngineStatusCopyWithImpl(this._self, this._then);

  final SessionEngineStatus _self;
  final $Res Function(SessionEngineStatus) _then;

/// Create a copy of SessionEngineStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selection = freezed,Object? engineName = freezed,Object? preparing = null,Object? behind = null,Object? interrupted = null,}) {
  return _then(SessionEngineStatus(
selection: freezed == selection ? _self.selection : selection // ignore: cast_nullable_to_non_nullable
as SelectionResult?,engineName: freezed == engineName ? _self.engineName : engineName // ignore: cast_nullable_to_non_nullable
as String?,preparing: null == preparing ? _self.preparing : preparing // ignore: cast_nullable_to_non_nullable
as bool,behind: null == behind ? _self.behind : behind // ignore: cast_nullable_to_non_nullable
as bool,interrupted: null == interrupted ? _self.interrupted : interrupted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SessionEngineStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SelectionResultCopyWith<$Res>? get selection {
    if (_self.selection == null) {
    return null;
  }

  return $SelectionResultCopyWith<$Res>(_self.selection!, (value) {
    return _then(_self.copyWith(selection: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionEngineStatus].
extension SessionEngineStatusPatterns on SessionEngineStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionEngineStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionEngineStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionEngineStatus value)  $default,){
final _that = this;
switch (_that) {
case _SessionEngineStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionEngineStatus value)?  $default,){
final _that = this;
switch (_that) {
case _SessionEngineStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SelectionResult? selection,  String? engineName,  bool preparing,  bool behind,  bool interrupted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionEngineStatus() when $default != null:
return $default(_that.selection,_that.engineName,_that.preparing,_that.behind,_that.interrupted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SelectionResult? selection,  String? engineName,  bool preparing,  bool behind,  bool interrupted)  $default,) {final _that = this;
switch (_that) {
case _SessionEngineStatus():
return $default(_that.selection,_that.engineName,_that.preparing,_that.behind,_that.interrupted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SelectionResult? selection,  String? engineName,  bool preparing,  bool behind,  bool interrupted)?  $default,) {final _that = this;
switch (_that) {
case _SessionEngineStatus() when $default != null:
return $default(_that.selection,_that.engineName,_that.preparing,_that.behind,_that.interrupted);case _:
  return null;

}
}

}

/// @nodoc


class _SessionEngineStatus implements SessionEngineStatus {
  const _SessionEngineStatus({this.selection, this.engineName, this.preparing = false, this.behind = false, this.interrupted = false});
  

/// The decision of the last start (BR1.7 to BR1.9).
@override final  SelectionResult? selection;
/// The name of the engine in use.
@override final  String? engineName;
/// Whether the model is loading (NFR-U15-PERF-03).
@override@JsonKey() final  bool preparing;
/// Whether captions are behind (BR11.5).
@override@JsonKey() final  bool behind;
/// Whether the system took the microphone (BR6.4).
@override@JsonKey() final  bool interrupted;

/// Create a copy of SessionEngineStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionEngineStatusCopyWith<_SessionEngineStatus> get copyWith => __$SessionEngineStatusCopyWithImpl<_SessionEngineStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionEngineStatus&&(identical(other.selection, selection) || other.selection == selection)&&(identical(other.engineName, engineName) || other.engineName == engineName)&&(identical(other.preparing, preparing) || other.preparing == preparing)&&(identical(other.behind, behind) || other.behind == behind)&&(identical(other.interrupted, interrupted) || other.interrupted == interrupted));
}


@override
int get hashCode {
    return Object.hash(runtimeType,selection,engineName,preparing,behind,interrupted);
}

@override
String toString() {
    return 'SessionEngineStatus(selection: $selection, engineName: $engineName, preparing: $preparing, behind: $behind, interrupted: $interrupted)';
}


}

/// @nodoc
abstract mixin class _$SessionEngineStatusCopyWith<$Res> implements $SessionEngineStatusCopyWith<$Res> {
  factory _$SessionEngineStatusCopyWith(_SessionEngineStatus value, $Res Function(_SessionEngineStatus) _then) = __$SessionEngineStatusCopyWithImpl;
@override @useResult
$Res call({
 SelectionResult? selection, String? engineName, bool preparing, bool behind, bool interrupted
});


@override $SelectionResultCopyWith<$Res>? get selection;

}
/// @nodoc
class __$SessionEngineStatusCopyWithImpl<$Res>
    implements _$SessionEngineStatusCopyWith<$Res> {
  __$SessionEngineStatusCopyWithImpl(this._self, this._then);

  final _SessionEngineStatus _self;
  final $Res Function(_SessionEngineStatus) _then;

/// Create a copy of SessionEngineStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selection = freezed,Object? engineName = freezed,Object? preparing = null,Object? behind = null,Object? interrupted = null,}) {
  return _then(_SessionEngineStatus(
selection: freezed == selection ? _self.selection : selection // ignore: cast_nullable_to_non_nullable
as SelectionResult?,engineName: freezed == engineName ? _self.engineName : engineName // ignore: cast_nullable_to_non_nullable
as String?,preparing: null == preparing ? _self.preparing : preparing // ignore: cast_nullable_to_non_nullable
as bool,behind: null == behind ? _self.behind : behind // ignore: cast_nullable_to_non_nullable
as bool,interrupted: null == interrupted ? _self.interrupted : interrupted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SessionEngineStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SelectionResultCopyWith<$Res>? get selection {
    if (_self.selection == null) {
    return null;
  }

  return $SelectionResultCopyWith<$Res>(_self.selection!, (value) {
    return _then(_self.copyWith(selection: value));
  });
}
}

// dart format on
