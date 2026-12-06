// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'turn_credentials.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TurnCredentials {

/// TURN REST username — the credential's unix-timestamp expiry, per
/// the TURN REST API shared-secret scheme.
 String get username;/// base64(HMAC-SHA1(sharedSecret, username)), computed server-side.
 String get credential;/// When this credential stops being valid (NFR Requirements Q5: 1
/// hour TTL). Proactive renewal before this is a hard Unit 5
/// requirement.
 DateTime get expiresAt;/// STUN/TURN server URLs this credential is valid for.
 List<String> get urls;
/// Create a copy of TurnCredentials
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnCredentialsCopyWith<TurnCredentials> get copyWith => _$TurnCredentialsCopyWithImpl<TurnCredentials>(this as TurnCredentials, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TurnCredentials;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnCredentials&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.credential, _this.credential) || other.credential == _this.credential)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&const DeepCollectionEquality().equals(other.urls, _this.urls));
}


@override
int get hashCode {
  final _this = this as TurnCredentials;
  return Object.hash(runtimeType,_this.username,_this.credential,_this.expiresAt,const DeepCollectionEquality().hash(_this.urls));
}

@override
String toString() {
  final _this = this as TurnCredentials;
  return 'TurnCredentials(username: ${_this.username}, credential: ${_this.credential}, expiresAt: ${_this.expiresAt}, urls: ${_this.urls})';
}


}

/// @nodoc
abstract mixin class $TurnCredentialsCopyWith<$Res>  {
  factory $TurnCredentialsCopyWith(TurnCredentials value, $Res Function(TurnCredentials) _then) = _$TurnCredentialsCopyWithImpl;
@useResult
$Res call({
 String username, String credential, DateTime expiresAt, List<String> urls
});




}
/// @nodoc
class _$TurnCredentialsCopyWithImpl<$Res>
    implements $TurnCredentialsCopyWith<$Res> {
  _$TurnCredentialsCopyWithImpl(this._self, this._then);

  final TurnCredentials _self;
  final $Res Function(TurnCredentials) _then;

/// Create a copy of TurnCredentials
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? credential = null,Object? expiresAt = null,Object? urls = null,}) {
  return _then(TurnCredentials(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,credential: null == credential ? _self.credential : credential // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,urls: null == urls ? _self.urls : urls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnCredentials].
extension TurnCredentialsPatterns on TurnCredentials {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnCredentials value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnCredentials() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnCredentials value)  $default,){
final _that = this;
switch (_that) {
case _TurnCredentials():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnCredentials value)?  $default,){
final _that = this;
switch (_that) {
case _TurnCredentials() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String username,  String credential,  DateTime expiresAt,  List<String> urls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnCredentials() when $default != null:
return $default(_that.username,_that.credential,_that.expiresAt,_that.urls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String username,  String credential,  DateTime expiresAt,  List<String> urls)  $default,) {final _that = this;
switch (_that) {
case _TurnCredentials():
return $default(_that.username,_that.credential,_that.expiresAt,_that.urls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String username,  String credential,  DateTime expiresAt,  List<String> urls)?  $default,) {final _that = this;
switch (_that) {
case _TurnCredentials() when $default != null:
return $default(_that.username,_that.credential,_that.expiresAt,_that.urls);case _:
  return null;

}
}

}

/// @nodoc


class _TurnCredentials implements TurnCredentials {
  const _TurnCredentials({required this.username, required this.credential, required this.expiresAt, required  List<String> urls}): _urls = urls;
  

/// TURN REST username — the credential's unix-timestamp expiry, per
/// the TURN REST API shared-secret scheme.
@override final  String username;
/// base64(HMAC-SHA1(sharedSecret, username)), computed server-side.
@override final  String credential;
/// When this credential stops being valid (NFR Requirements Q5: 1
/// hour TTL). Proactive renewal before this is a hard Unit 5
/// requirement.
@override final  DateTime expiresAt;
/// STUN/TURN server URLs this credential is valid for.
 final  List<String> _urls;
/// STUN/TURN server URLs this credential is valid for.
@override List<String> get urls {
  if (_urls is EqualUnmodifiableListView) return _urls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_urls);
}


/// Create a copy of TurnCredentials
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnCredentialsCopyWith<_TurnCredentials> get copyWith => __$TurnCredentialsCopyWithImpl<_TurnCredentials>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnCredentials&&(identical(other.username, username) || other.username == username)&&(identical(other.credential, credential) || other.credential == credential)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&const DeepCollectionEquality().equals(other.urls, _urls));
}


@override
int get hashCode {
    return Object.hash(runtimeType,username,credential,expiresAt,const DeepCollectionEquality().hash(_urls));
}

@override
String toString() {
    return 'TurnCredentials(username: $username, credential: $credential, expiresAt: $expiresAt, urls: $urls)';
}


}

/// @nodoc
abstract mixin class _$TurnCredentialsCopyWith<$Res> implements $TurnCredentialsCopyWith<$Res> {
  factory _$TurnCredentialsCopyWith(_TurnCredentials value, $Res Function(_TurnCredentials) _then) = __$TurnCredentialsCopyWithImpl;
@override @useResult
$Res call({
 String username, String credential, DateTime expiresAt, List<String> urls
});




}
/// @nodoc
class __$TurnCredentialsCopyWithImpl<$Res>
    implements _$TurnCredentialsCopyWith<$Res> {
  __$TurnCredentialsCopyWithImpl(this._self, this._then);

  final _TurnCredentials _self;
  final $Res Function(_TurnCredentials) _then;

/// Create a copy of TurnCredentials
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? credential = null,Object? expiresAt = null,Object? urls = null,}) {
  return _then(_TurnCredentials(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,credential: null == credential ? _self.credential : credential // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,urls: null == urls ? _self._urls : urls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
