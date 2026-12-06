// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'obs_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ObsSettings {

/// OBS WebSocket host. Persisted to `SharedPreferences` key `obs.host`.
 String get host;/// OBS WebSocket port. Persisted to `SharedPreferences` key `obs.port`.
 int get port;/// OBS WebSocket password. Persisted to `flutter_secure_storage` key
/// `obs.password`. Never logged.
 String get password;/// Whether the user has successfully tested the OBS connection at least
/// once with the current credentials. Reset to false when host, port, or
/// password change. Persisted to `SharedPreferences` key
/// `obs.connectionVerified`.
 bool get connectionVerified;
/// Create a copy of ObsSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsSettingsCopyWith<ObsSettings> get copyWith => _$ObsSettingsCopyWithImpl<ObsSettings>(this as ObsSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ObsSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsSettings&&(identical(other.host, _this.host) || other.host == _this.host)&&(identical(other.port, _this.port) || other.port == _this.port)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.connectionVerified, _this.connectionVerified) || other.connectionVerified == _this.connectionVerified));
}


@override
int get hashCode {
  final _this = this as ObsSettings;
  return Object.hash(runtimeType,_this.host,_this.port,_this.password,_this.connectionVerified);
}

@override
String toString() {
  final _this = this as ObsSettings;
  return 'ObsSettings(host: ${_this.host}, port: ${_this.port}, password: ${_this.password}, connectionVerified: ${_this.connectionVerified})';
}


}

/// @nodoc
abstract mixin class $ObsSettingsCopyWith<$Res>  {
  factory $ObsSettingsCopyWith(ObsSettings value, $Res Function(ObsSettings) _then) = _$ObsSettingsCopyWithImpl;
@useResult
$Res call({
 String host, int port, String password, bool connectionVerified
});




}
/// @nodoc
class _$ObsSettingsCopyWithImpl<$Res>
    implements $ObsSettingsCopyWith<$Res> {
  _$ObsSettingsCopyWithImpl(this._self, this._then);

  final ObsSettings _self;
  final $Res Function(ObsSettings) _then;

/// Create a copy of ObsSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? host = null,Object? port = null,Object? password = null,Object? connectionVerified = null,}) {
  return _then(ObsSettings(
host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,connectionVerified: null == connectionVerified ? _self.connectionVerified : connectionVerified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ObsSettings].
extension ObsSettingsPatterns on ObsSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ObsSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ObsSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ObsSettings value)  $default,){
final _that = this;
switch (_that) {
case _ObsSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ObsSettings value)?  $default,){
final _that = this;
switch (_that) {
case _ObsSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String host,  int port,  String password,  bool connectionVerified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ObsSettings() when $default != null:
return $default(_that.host,_that.port,_that.password,_that.connectionVerified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String host,  int port,  String password,  bool connectionVerified)  $default,) {final _that = this;
switch (_that) {
case _ObsSettings():
return $default(_that.host,_that.port,_that.password,_that.connectionVerified);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String host,  int port,  String password,  bool connectionVerified)?  $default,) {final _that = this;
switch (_that) {
case _ObsSettings() when $default != null:
return $default(_that.host,_that.port,_that.password,_that.connectionVerified);case _:
  return null;

}
}

}

/// @nodoc


class _ObsSettings implements ObsSettings {
  const _ObsSettings({this.host = 'localhost', this.port = 4455, this.password = '', this.connectionVerified = false});
  

/// OBS WebSocket host. Persisted to `SharedPreferences` key `obs.host`.
@override@JsonKey() final  String host;
/// OBS WebSocket port. Persisted to `SharedPreferences` key `obs.port`.
@override@JsonKey() final  int port;
/// OBS WebSocket password. Persisted to `flutter_secure_storage` key
/// `obs.password`. Never logged.
@override@JsonKey() final  String password;
/// Whether the user has successfully tested the OBS connection at least
/// once with the current credentials. Reset to false when host, port, or
/// password change. Persisted to `SharedPreferences` key
/// `obs.connectionVerified`.
@override@JsonKey() final  bool connectionVerified;

/// Create a copy of ObsSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObsSettingsCopyWith<_ObsSettings> get copyWith => __$ObsSettingsCopyWithImpl<_ObsSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObsSettings&&(identical(other.host, host) || other.host == host)&&(identical(other.port, port) || other.port == port)&&(identical(other.password, password) || other.password == password)&&(identical(other.connectionVerified, connectionVerified) || other.connectionVerified == connectionVerified));
}


@override
int get hashCode {
    return Object.hash(runtimeType,host,port,password,connectionVerified);
}

@override
String toString() {
    return 'ObsSettings(host: $host, port: $port, password: $password, connectionVerified: $connectionVerified)';
}


}

/// @nodoc
abstract mixin class _$ObsSettingsCopyWith<$Res> implements $ObsSettingsCopyWith<$Res> {
  factory _$ObsSettingsCopyWith(_ObsSettings value, $Res Function(_ObsSettings) _then) = __$ObsSettingsCopyWithImpl;
@override @useResult
$Res call({
 String host, int port, String password, bool connectionVerified
});




}
/// @nodoc
class __$ObsSettingsCopyWithImpl<$Res>
    implements _$ObsSettingsCopyWith<$Res> {
  __$ObsSettingsCopyWithImpl(this._self, this._then);

  final _ObsSettings _self;
  final $Res Function(_ObsSettings) _then;

/// Create a copy of ObsSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? host = null,Object? port = null,Object? password = null,Object? connectionVerified = null,}) {
  return _then(_ObsSettings(
host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,connectionVerified: null == connectionVerified ? _self.connectionVerified : connectionVerified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
