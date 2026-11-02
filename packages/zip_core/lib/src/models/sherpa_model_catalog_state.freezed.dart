// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sherpa_model_catalog_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SherpaModelCatalogState {

/// Full catalog: downloaded + available to download.
 List<SherpaModelInfo> get models;/// In-progress downloads keyed by modelId.
 Map<String, SherpaModelDownloadProgress> get activeDownloads;/// Model ID of the last download that failed, if any.
 String? get lastFailedDownloadId;/// Model ID awaiting user confirmation before download (> 100MB).
 String? get pendingConfirmationModelId;
/// Create a copy of SherpaModelCatalogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SherpaModelCatalogStateCopyWith<SherpaModelCatalogState> get copyWith => _$SherpaModelCatalogStateCopyWithImpl<SherpaModelCatalogState>(this as SherpaModelCatalogState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SherpaModelCatalogState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SherpaModelCatalogState&&const DeepCollectionEquality().equals(other.models, _this.models)&&const DeepCollectionEquality().equals(other.activeDownloads, _this.activeDownloads)&&(identical(other.lastFailedDownloadId, _this.lastFailedDownloadId) || other.lastFailedDownloadId == _this.lastFailedDownloadId)&&(identical(other.pendingConfirmationModelId, _this.pendingConfirmationModelId) || other.pendingConfirmationModelId == _this.pendingConfirmationModelId));
}


@override
int get hashCode {
  final _this = this as SherpaModelCatalogState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.models),const DeepCollectionEquality().hash(_this.activeDownloads),_this.lastFailedDownloadId,_this.pendingConfirmationModelId);
}

@override
String toString() {
  final _this = this as SherpaModelCatalogState;
  return 'SherpaModelCatalogState(models: ${_this.models}, activeDownloads: ${_this.activeDownloads}, lastFailedDownloadId: ${_this.lastFailedDownloadId}, pendingConfirmationModelId: ${_this.pendingConfirmationModelId})';
}


}

/// @nodoc
abstract mixin class $SherpaModelCatalogStateCopyWith<$Res>  {
  factory $SherpaModelCatalogStateCopyWith(SherpaModelCatalogState value, $Res Function(SherpaModelCatalogState) _then) = _$SherpaModelCatalogStateCopyWithImpl;
@useResult
$Res call({
 List<SherpaModelInfo> models, Map<String, SherpaModelDownloadProgress> activeDownloads, String? lastFailedDownloadId, String? pendingConfirmationModelId
});




}
/// @nodoc
class _$SherpaModelCatalogStateCopyWithImpl<$Res>
    implements $SherpaModelCatalogStateCopyWith<$Res> {
  _$SherpaModelCatalogStateCopyWithImpl(this._self, this._then);

  final SherpaModelCatalogState _self;
  final $Res Function(SherpaModelCatalogState) _then;

/// Create a copy of SherpaModelCatalogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? models = null,Object? activeDownloads = null,Object? lastFailedDownloadId = freezed,Object? pendingConfirmationModelId = freezed,}) {
  return _then(SherpaModelCatalogState(
models: null == models ? _self.models : models // ignore: cast_nullable_to_non_nullable
as List<SherpaModelInfo>,activeDownloads: null == activeDownloads ? _self.activeDownloads : activeDownloads // ignore: cast_nullable_to_non_nullable
as Map<String, SherpaModelDownloadProgress>,lastFailedDownloadId: freezed == lastFailedDownloadId ? _self.lastFailedDownloadId : lastFailedDownloadId // ignore: cast_nullable_to_non_nullable
as String?,pendingConfirmationModelId: freezed == pendingConfirmationModelId ? _self.pendingConfirmationModelId : pendingConfirmationModelId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SherpaModelCatalogState].
extension SherpaModelCatalogStatePatterns on SherpaModelCatalogState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SherpaModelCatalogState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SherpaModelCatalogState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SherpaModelCatalogState value)  $default,){
final _that = this;
switch (_that) {
case _SherpaModelCatalogState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SherpaModelCatalogState value)?  $default,){
final _that = this;
switch (_that) {
case _SherpaModelCatalogState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SherpaModelInfo> models,  Map<String, SherpaModelDownloadProgress> activeDownloads,  String? lastFailedDownloadId,  String? pendingConfirmationModelId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SherpaModelCatalogState() when $default != null:
return $default(_that.models,_that.activeDownloads,_that.lastFailedDownloadId,_that.pendingConfirmationModelId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SherpaModelInfo> models,  Map<String, SherpaModelDownloadProgress> activeDownloads,  String? lastFailedDownloadId,  String? pendingConfirmationModelId)  $default,) {final _that = this;
switch (_that) {
case _SherpaModelCatalogState():
return $default(_that.models,_that.activeDownloads,_that.lastFailedDownloadId,_that.pendingConfirmationModelId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SherpaModelInfo> models,  Map<String, SherpaModelDownloadProgress> activeDownloads,  String? lastFailedDownloadId,  String? pendingConfirmationModelId)?  $default,) {final _that = this;
switch (_that) {
case _SherpaModelCatalogState() when $default != null:
return $default(_that.models,_that.activeDownloads,_that.lastFailedDownloadId,_that.pendingConfirmationModelId);case _:
  return null;

}
}

}

/// @nodoc


class _SherpaModelCatalogState implements SherpaModelCatalogState {
  const _SherpaModelCatalogState({ List<SherpaModelInfo> models = const [],  Map<String, SherpaModelDownloadProgress> activeDownloads = const {}, this.lastFailedDownloadId, this.pendingConfirmationModelId}): _models = models,_activeDownloads = activeDownloads;
  

/// Full catalog: downloaded + available to download.
 final  List<SherpaModelInfo> _models;
/// Full catalog: downloaded + available to download.
@override@JsonKey() List<SherpaModelInfo> get models {
  if (_models is EqualUnmodifiableListView) return _models;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_models);
}

/// In-progress downloads keyed by modelId.
 final  Map<String, SherpaModelDownloadProgress> _activeDownloads;
/// In-progress downloads keyed by modelId.
@override@JsonKey() Map<String, SherpaModelDownloadProgress> get activeDownloads {
  if (_activeDownloads is EqualUnmodifiableMapView) return _activeDownloads;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_activeDownloads);
}

/// Model ID of the last download that failed, if any.
@override final  String? lastFailedDownloadId;
/// Model ID awaiting user confirmation before download (> 100MB).
@override final  String? pendingConfirmationModelId;

/// Create a copy of SherpaModelCatalogState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SherpaModelCatalogStateCopyWith<_SherpaModelCatalogState> get copyWith => __$SherpaModelCatalogStateCopyWithImpl<_SherpaModelCatalogState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SherpaModelCatalogState&&const DeepCollectionEquality().equals(other.models, _models)&&const DeepCollectionEquality().equals(other.activeDownloads, _activeDownloads)&&(identical(other.lastFailedDownloadId, lastFailedDownloadId) || other.lastFailedDownloadId == lastFailedDownloadId)&&(identical(other.pendingConfirmationModelId, pendingConfirmationModelId) || other.pendingConfirmationModelId == pendingConfirmationModelId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_models),const DeepCollectionEquality().hash(_activeDownloads),lastFailedDownloadId,pendingConfirmationModelId);
}

@override
String toString() {
    return 'SherpaModelCatalogState(models: $models, activeDownloads: $activeDownloads, lastFailedDownloadId: $lastFailedDownloadId, pendingConfirmationModelId: $pendingConfirmationModelId)';
}


}

/// @nodoc
abstract mixin class _$SherpaModelCatalogStateCopyWith<$Res> implements $SherpaModelCatalogStateCopyWith<$Res> {
  factory _$SherpaModelCatalogStateCopyWith(_SherpaModelCatalogState value, $Res Function(_SherpaModelCatalogState) _then) = __$SherpaModelCatalogStateCopyWithImpl;
@override @useResult
$Res call({
 List<SherpaModelInfo> models, Map<String, SherpaModelDownloadProgress> activeDownloads, String? lastFailedDownloadId, String? pendingConfirmationModelId
});




}
/// @nodoc
class __$SherpaModelCatalogStateCopyWithImpl<$Res>
    implements _$SherpaModelCatalogStateCopyWith<$Res> {
  __$SherpaModelCatalogStateCopyWithImpl(this._self, this._then);

  final _SherpaModelCatalogState _self;
  final $Res Function(_SherpaModelCatalogState) _then;

/// Create a copy of SherpaModelCatalogState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? models = null,Object? activeDownloads = null,Object? lastFailedDownloadId = freezed,Object? pendingConfirmationModelId = freezed,}) {
  return _then(_SherpaModelCatalogState(
models: null == models ? _self._models : models // ignore: cast_nullable_to_non_nullable
as List<SherpaModelInfo>,activeDownloads: null == activeDownloads ? _self._activeDownloads : activeDownloads // ignore: cast_nullable_to_non_nullable
as Map<String, SherpaModelDownloadProgress>,lastFailedDownloadId: freezed == lastFailedDownloadId ? _self.lastFailedDownloadId : lastFailedDownloadId // ignore: cast_nullable_to_non_nullable
as String?,pendingConfirmationModelId: freezed == pendingConfirmationModelId ? _self.pendingConfirmationModelId : pendingConfirmationModelId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
