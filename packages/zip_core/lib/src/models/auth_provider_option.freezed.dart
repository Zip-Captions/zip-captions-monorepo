// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_provider_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthProviderOption {

/// Stable identifier passed to `AuthNotifier.signIn`/`AuthService.signIn`.
 String get id;/// Label rendered on the provider's sign-in button (not localized in
/// Phase 2 — provider brand names are shown as-is).
 String get displayLabel;/// The GoTrue provider this option resolves to.
 OAuthProvider get provider;
/// Create a copy of AuthProviderOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthProviderOptionCopyWith<AuthProviderOption> get copyWith => _$AuthProviderOptionCopyWithImpl<AuthProviderOption>(this as AuthProviderOption, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AuthProviderOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthProviderOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.displayLabel, _this.displayLabel) || other.displayLabel == _this.displayLabel)&&(identical(other.provider, _this.provider) || other.provider == _this.provider));
}


@override
int get hashCode {
  final _this = this as AuthProviderOption;
  return Object.hash(runtimeType,_this.id,_this.displayLabel,_this.provider);
}

@override
String toString() {
  final _this = this as AuthProviderOption;
  return 'AuthProviderOption(id: ${_this.id}, displayLabel: ${_this.displayLabel}, provider: ${_this.provider})';
}


}

/// @nodoc
abstract mixin class $AuthProviderOptionCopyWith<$Res>  {
  factory $AuthProviderOptionCopyWith(AuthProviderOption value, $Res Function(AuthProviderOption) _then) = _$AuthProviderOptionCopyWithImpl;
@useResult
$Res call({
 String id, String displayLabel, OAuthProvider provider
});




}
/// @nodoc
class _$AuthProviderOptionCopyWithImpl<$Res>
    implements $AuthProviderOptionCopyWith<$Res> {
  _$AuthProviderOptionCopyWithImpl(this._self, this._then);

  final AuthProviderOption _self;
  final $Res Function(AuthProviderOption) _then;

/// Create a copy of AuthProviderOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? displayLabel = null,Object? provider = null,}) {
  return _then(AuthProviderOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayLabel: null == displayLabel ? _self.displayLabel : displayLabel // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as OAuthProvider,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthProviderOption].
extension AuthProviderOptionPatterns on AuthProviderOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthProviderOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthProviderOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthProviderOption value)  $default,){
final _that = this;
switch (_that) {
case _AuthProviderOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthProviderOption value)?  $default,){
final _that = this;
switch (_that) {
case _AuthProviderOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String displayLabel,  OAuthProvider provider)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthProviderOption() when $default != null:
return $default(_that.id,_that.displayLabel,_that.provider);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String displayLabel,  OAuthProvider provider)  $default,) {final _that = this;
switch (_that) {
case _AuthProviderOption():
return $default(_that.id,_that.displayLabel,_that.provider);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String displayLabel,  OAuthProvider provider)?  $default,) {final _that = this;
switch (_that) {
case _AuthProviderOption() when $default != null:
return $default(_that.id,_that.displayLabel,_that.provider);case _:
  return null;

}
}

}

/// @nodoc


class _AuthProviderOption implements AuthProviderOption {
  const _AuthProviderOption({required this.id, required this.displayLabel, required this.provider});
  

/// Stable identifier passed to `AuthNotifier.signIn`/`AuthService.signIn`.
@override final  String id;
/// Label rendered on the provider's sign-in button (not localized in
/// Phase 2 — provider brand names are shown as-is).
@override final  String displayLabel;
/// The GoTrue provider this option resolves to.
@override final  OAuthProvider provider;

/// Create a copy of AuthProviderOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthProviderOptionCopyWith<_AuthProviderOption> get copyWith => __$AuthProviderOptionCopyWithImpl<_AuthProviderOption>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthProviderOption&&(identical(other.id, id) || other.id == id)&&(identical(other.displayLabel, displayLabel) || other.displayLabel == displayLabel)&&(identical(other.provider, provider) || other.provider == provider));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,displayLabel,provider);
}

@override
String toString() {
    return 'AuthProviderOption(id: $id, displayLabel: $displayLabel, provider: $provider)';
}


}

/// @nodoc
abstract mixin class _$AuthProviderOptionCopyWith<$Res> implements $AuthProviderOptionCopyWith<$Res> {
  factory _$AuthProviderOptionCopyWith(_AuthProviderOption value, $Res Function(_AuthProviderOption) _then) = __$AuthProviderOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String displayLabel, OAuthProvider provider
});




}
/// @nodoc
class __$AuthProviderOptionCopyWithImpl<$Res>
    implements _$AuthProviderOptionCopyWith<$Res> {
  __$AuthProviderOptionCopyWithImpl(this._self, this._then);

  final _AuthProviderOption _self;
  final $Res Function(_AuthProviderOption) _then;

/// Create a copy of AuthProviderOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? displayLabel = null,Object? provider = null,}) {
  return _then(_AuthProviderOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayLabel: null == displayLabel ? _self.displayLabel : displayLabel // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as OAuthProvider,
  ));
}


}

/// @nodoc
mixin _$AuthProviderConfig {

/// The enabled providers, in display order.
 List<AuthProviderOption> get providers;
/// Create a copy of AuthProviderConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthProviderConfigCopyWith<AuthProviderConfig> get copyWith => _$AuthProviderConfigCopyWithImpl<AuthProviderConfig>(this as AuthProviderConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AuthProviderConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthProviderConfig&&const DeepCollectionEquality().equals(other.providers, _this.providers));
}


@override
int get hashCode {
  final _this = this as AuthProviderConfig;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.providers));
}

@override
String toString() {
  final _this = this as AuthProviderConfig;
  return 'AuthProviderConfig(providers: ${_this.providers})';
}


}

/// @nodoc
abstract mixin class $AuthProviderConfigCopyWith<$Res>  {
  factory $AuthProviderConfigCopyWith(AuthProviderConfig value, $Res Function(AuthProviderConfig) _then) = _$AuthProviderConfigCopyWithImpl;
@useResult
$Res call({
 List<AuthProviderOption> providers
});




}
/// @nodoc
class _$AuthProviderConfigCopyWithImpl<$Res>
    implements $AuthProviderConfigCopyWith<$Res> {
  _$AuthProviderConfigCopyWithImpl(this._self, this._then);

  final AuthProviderConfig _self;
  final $Res Function(AuthProviderConfig) _then;

/// Create a copy of AuthProviderConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? providers = null,}) {
  return _then(AuthProviderConfig(
providers: null == providers ? _self.providers : providers // ignore: cast_nullable_to_non_nullable
as List<AuthProviderOption>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthProviderConfig].
extension AuthProviderConfigPatterns on AuthProviderConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthProviderConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthProviderConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthProviderConfig value)  $default,){
final _that = this;
switch (_that) {
case _AuthProviderConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthProviderConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AuthProviderConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AuthProviderOption> providers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthProviderConfig() when $default != null:
return $default(_that.providers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AuthProviderOption> providers)  $default,) {final _that = this;
switch (_that) {
case _AuthProviderConfig():
return $default(_that.providers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AuthProviderOption> providers)?  $default,) {final _that = this;
switch (_that) {
case _AuthProviderConfig() when $default != null:
return $default(_that.providers);case _:
  return null;

}
}

}

/// @nodoc


class _AuthProviderConfig implements AuthProviderConfig {
  const _AuthProviderConfig({required  List<AuthProviderOption> providers}): _providers = providers;
  

/// The enabled providers, in display order.
 final  List<AuthProviderOption> _providers;
/// The enabled providers, in display order.
@override List<AuthProviderOption> get providers {
  if (_providers is EqualUnmodifiableListView) return _providers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_providers);
}


/// Create a copy of AuthProviderConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthProviderConfigCopyWith<_AuthProviderConfig> get copyWith => __$AuthProviderConfigCopyWithImpl<_AuthProviderConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthProviderConfig&&const DeepCollectionEquality().equals(other.providers, _providers));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_providers));
}

@override
String toString() {
    return 'AuthProviderConfig(providers: $providers)';
}


}

/// @nodoc
abstract mixin class _$AuthProviderConfigCopyWith<$Res> implements $AuthProviderConfigCopyWith<$Res> {
  factory _$AuthProviderConfigCopyWith(_AuthProviderConfig value, $Res Function(_AuthProviderConfig) _then) = __$AuthProviderConfigCopyWithImpl;
@override @useResult
$Res call({
 List<AuthProviderOption> providers
});




}
/// @nodoc
class __$AuthProviderConfigCopyWithImpl<$Res>
    implements _$AuthProviderConfigCopyWith<$Res> {
  __$AuthProviderConfigCopyWithImpl(this._self, this._then);

  final _AuthProviderConfig _self;
  final $Res Function(_AuthProviderConfig) _then;

/// Create a copy of AuthProviderConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? providers = null,}) {
  return _then(_AuthProviderConfig(
providers: null == providers ? _self._providers : providers // ignore: cast_nullable_to_non_nullable
as List<AuthProviderOption>,
  ));
}


}

// dart format on
