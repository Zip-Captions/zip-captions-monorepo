// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sherpa_model_download_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SherpaModelDownloadProgress {

/// The model being downloaded.
 String get modelId;/// Bytes downloaded so far (including any resumed bytes).
 int get downloadedBytes;/// Total bytes expected for the complete download.
 int get totalBytes;
/// Create a copy of SherpaModelDownloadProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SherpaModelDownloadProgressCopyWith<SherpaModelDownloadProgress> get copyWith => _$SherpaModelDownloadProgressCopyWithImpl<SherpaModelDownloadProgress>(this as SherpaModelDownloadProgress, _$identity);

  /// Serializes this SherpaModelDownloadProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SherpaModelDownloadProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SherpaModelDownloadProgress&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.downloadedBytes, _this.downloadedBytes) || other.downloadedBytes == _this.downloadedBytes)&&(identical(other.totalBytes, _this.totalBytes) || other.totalBytes == _this.totalBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SherpaModelDownloadProgress;
  return Object.hash(runtimeType,_this.modelId,_this.downloadedBytes,_this.totalBytes);
}

@override
String toString() {
  final _this = this as SherpaModelDownloadProgress;
  return 'SherpaModelDownloadProgress(modelId: ${_this.modelId}, downloadedBytes: ${_this.downloadedBytes}, totalBytes: ${_this.totalBytes})';
}


}

/// @nodoc
abstract mixin class $SherpaModelDownloadProgressCopyWith<$Res>  {
  factory $SherpaModelDownloadProgressCopyWith(SherpaModelDownloadProgress value, $Res Function(SherpaModelDownloadProgress) _then) = _$SherpaModelDownloadProgressCopyWithImpl;
@useResult
$Res call({
 String modelId, int downloadedBytes, int totalBytes
});




}
/// @nodoc
class _$SherpaModelDownloadProgressCopyWithImpl<$Res>
    implements $SherpaModelDownloadProgressCopyWith<$Res> {
  _$SherpaModelDownloadProgressCopyWithImpl(this._self, this._then);

  final SherpaModelDownloadProgress _self;
  final $Res Function(SherpaModelDownloadProgress) _then;

/// Create a copy of SherpaModelDownloadProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? modelId = null,Object? downloadedBytes = null,Object? totalBytes = null,}) {
  return _then(SherpaModelDownloadProgress(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String,downloadedBytes: null == downloadedBytes ? _self.downloadedBytes : downloadedBytes // ignore: cast_nullable_to_non_nullable
as int,totalBytes: null == totalBytes ? _self.totalBytes : totalBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SherpaModelDownloadProgress].
extension SherpaModelDownloadProgressPatterns on SherpaModelDownloadProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SherpaModelDownloadProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SherpaModelDownloadProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SherpaModelDownloadProgress value)  $default,){
final _that = this;
switch (_that) {
case _SherpaModelDownloadProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SherpaModelDownloadProgress value)?  $default,){
final _that = this;
switch (_that) {
case _SherpaModelDownloadProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String modelId,  int downloadedBytes,  int totalBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SherpaModelDownloadProgress() when $default != null:
return $default(_that.modelId,_that.downloadedBytes,_that.totalBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String modelId,  int downloadedBytes,  int totalBytes)  $default,) {final _that = this;
switch (_that) {
case _SherpaModelDownloadProgress():
return $default(_that.modelId,_that.downloadedBytes,_that.totalBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String modelId,  int downloadedBytes,  int totalBytes)?  $default,) {final _that = this;
switch (_that) {
case _SherpaModelDownloadProgress() when $default != null:
return $default(_that.modelId,_that.downloadedBytes,_that.totalBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SherpaModelDownloadProgress implements SherpaModelDownloadProgress {
  const _SherpaModelDownloadProgress({required this.modelId, required this.downloadedBytes, required this.totalBytes});
  factory _SherpaModelDownloadProgress.fromJson(Map<String, dynamic> json) => _$SherpaModelDownloadProgressFromJson(json);

/// The model being downloaded.
@override final  String modelId;
/// Bytes downloaded so far (including any resumed bytes).
@override final  int downloadedBytes;
/// Total bytes expected for the complete download.
@override final  int totalBytes;

/// Create a copy of SherpaModelDownloadProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SherpaModelDownloadProgressCopyWith<_SherpaModelDownloadProgress> get copyWith => __$SherpaModelDownloadProgressCopyWithImpl<_SherpaModelDownloadProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SherpaModelDownloadProgressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SherpaModelDownloadProgress&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.downloadedBytes, downloadedBytes) || other.downloadedBytes == downloadedBytes)&&(identical(other.totalBytes, totalBytes) || other.totalBytes == totalBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,modelId,downloadedBytes,totalBytes);
}

@override
String toString() {
    return 'SherpaModelDownloadProgress(modelId: $modelId, downloadedBytes: $downloadedBytes, totalBytes: $totalBytes)';
}


}

/// @nodoc
abstract mixin class _$SherpaModelDownloadProgressCopyWith<$Res> implements $SherpaModelDownloadProgressCopyWith<$Res> {
  factory _$SherpaModelDownloadProgressCopyWith(_SherpaModelDownloadProgress value, $Res Function(_SherpaModelDownloadProgress) _then) = __$SherpaModelDownloadProgressCopyWithImpl;
@override @useResult
$Res call({
 String modelId, int downloadedBytes, int totalBytes
});




}
/// @nodoc
class __$SherpaModelDownloadProgressCopyWithImpl<$Res>
    implements _$SherpaModelDownloadProgressCopyWith<$Res> {
  __$SherpaModelDownloadProgressCopyWithImpl(this._self, this._then);

  final _SherpaModelDownloadProgress _self;
  final $Res Function(_SherpaModelDownloadProgress) _then;

/// Create a copy of SherpaModelDownloadProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? modelId = null,Object? downloadedBytes = null,Object? totalBytes = null,}) {
  return _then(_SherpaModelDownloadProgress(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String,downloadedBytes: null == downloadedBytes ? _self.downloadedBytes : downloadedBytes // ignore: cast_nullable_to_non_nullable
as int,totalBytes: null == totalBytes ? _self.totalBytes : totalBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
