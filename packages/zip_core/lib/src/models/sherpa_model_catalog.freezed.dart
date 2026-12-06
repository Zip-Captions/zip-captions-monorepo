// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sherpa_model_catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SherpaModelCatalogResponse {

/// Schema version for forward compatibility.
 int get schemaVersion;/// Available models in the catalog.
 List<SherpaModelCatalogEntry> get models;
/// Create a copy of SherpaModelCatalogResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SherpaModelCatalogResponseCopyWith<SherpaModelCatalogResponse> get copyWith => _$SherpaModelCatalogResponseCopyWithImpl<SherpaModelCatalogResponse>(this as SherpaModelCatalogResponse, _$identity);

  /// Serializes this SherpaModelCatalogResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SherpaModelCatalogResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SherpaModelCatalogResponse&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&const DeepCollectionEquality().equals(other.models, _this.models));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SherpaModelCatalogResponse;
  return Object.hash(runtimeType,_this.schemaVersion,const DeepCollectionEquality().hash(_this.models));
}

@override
String toString() {
  final _this = this as SherpaModelCatalogResponse;
  return 'SherpaModelCatalogResponse(schemaVersion: ${_this.schemaVersion}, models: ${_this.models})';
}


}

/// @nodoc
abstract mixin class $SherpaModelCatalogResponseCopyWith<$Res>  {
  factory $SherpaModelCatalogResponseCopyWith(SherpaModelCatalogResponse value, $Res Function(SherpaModelCatalogResponse) _then) = _$SherpaModelCatalogResponseCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, List<SherpaModelCatalogEntry> models
});




}
/// @nodoc
class _$SherpaModelCatalogResponseCopyWithImpl<$Res>
    implements $SherpaModelCatalogResponseCopyWith<$Res> {
  _$SherpaModelCatalogResponseCopyWithImpl(this._self, this._then);

  final SherpaModelCatalogResponse _self;
  final $Res Function(SherpaModelCatalogResponse) _then;

/// Create a copy of SherpaModelCatalogResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? models = null,}) {
  return _then(SherpaModelCatalogResponse(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,models: null == models ? _self.models : models // ignore: cast_nullable_to_non_nullable
as List<SherpaModelCatalogEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [SherpaModelCatalogResponse].
extension SherpaModelCatalogResponsePatterns on SherpaModelCatalogResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SherpaModelCatalogResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SherpaModelCatalogResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SherpaModelCatalogResponse value)  $default,){
final _that = this;
switch (_that) {
case _SherpaModelCatalogResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SherpaModelCatalogResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SherpaModelCatalogResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  List<SherpaModelCatalogEntry> models)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SherpaModelCatalogResponse() when $default != null:
return $default(_that.schemaVersion,_that.models);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  List<SherpaModelCatalogEntry> models)  $default,) {final _that = this;
switch (_that) {
case _SherpaModelCatalogResponse():
return $default(_that.schemaVersion,_that.models);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  List<SherpaModelCatalogEntry> models)?  $default,) {final _that = this;
switch (_that) {
case _SherpaModelCatalogResponse() when $default != null:
return $default(_that.schemaVersion,_that.models);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SherpaModelCatalogResponse implements SherpaModelCatalogResponse {
  const _SherpaModelCatalogResponse({this.schemaVersion = 1,  List<SherpaModelCatalogEntry> models = const []}): _models = models;
  factory _SherpaModelCatalogResponse.fromJson(Map<String, dynamic> json) => _$SherpaModelCatalogResponseFromJson(json);

/// Schema version for forward compatibility.
@override@JsonKey() final  int schemaVersion;
/// Available models in the catalog.
 final  List<SherpaModelCatalogEntry> _models;
/// Available models in the catalog.
@override@JsonKey() List<SherpaModelCatalogEntry> get models {
  if (_models is EqualUnmodifiableListView) return _models;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_models);
}


/// Create a copy of SherpaModelCatalogResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SherpaModelCatalogResponseCopyWith<_SherpaModelCatalogResponse> get copyWith => __$SherpaModelCatalogResponseCopyWithImpl<_SherpaModelCatalogResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SherpaModelCatalogResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SherpaModelCatalogResponse&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&const DeepCollectionEquality().equals(other.models, _models));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,const DeepCollectionEquality().hash(_models));
}

@override
String toString() {
    return 'SherpaModelCatalogResponse(schemaVersion: $schemaVersion, models: $models)';
}


}

/// @nodoc
abstract mixin class _$SherpaModelCatalogResponseCopyWith<$Res> implements $SherpaModelCatalogResponseCopyWith<$Res> {
  factory _$SherpaModelCatalogResponseCopyWith(_SherpaModelCatalogResponse value, $Res Function(_SherpaModelCatalogResponse) _then) = __$SherpaModelCatalogResponseCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, List<SherpaModelCatalogEntry> models
});




}
/// @nodoc
class __$SherpaModelCatalogResponseCopyWithImpl<$Res>
    implements _$SherpaModelCatalogResponseCopyWith<$Res> {
  __$SherpaModelCatalogResponseCopyWithImpl(this._self, this._then);

  final _SherpaModelCatalogResponse _self;
  final $Res Function(_SherpaModelCatalogResponse) _then;

/// Create a copy of SherpaModelCatalogResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? models = null,}) {
  return _then(_SherpaModelCatalogResponse(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,models: null == models ? _self._models : models // ignore: cast_nullable_to_non_nullable
as List<SherpaModelCatalogEntry>,
  ));
}


}


/// @nodoc
mixin _$SherpaModelCatalogEntry {

/// Unique model identifier.
 String get modelId;/// Human-readable model name for UI display.
 String get displayName;/// BCP-47 locale that this model primarily supports.
 String get primaryLocaleId;/// Size of the model archive in bytes.
 int get downloadSizeBytes;/// HTTPS URL for the model archive download.
 String get downloadUrl;/// Expected SHA-256 hex digest of the downloaded archive.
 String get sha256Checksum;
/// Create a copy of SherpaModelCatalogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SherpaModelCatalogEntryCopyWith<SherpaModelCatalogEntry> get copyWith => _$SherpaModelCatalogEntryCopyWithImpl<SherpaModelCatalogEntry>(this as SherpaModelCatalogEntry, _$identity);

  /// Serializes this SherpaModelCatalogEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SherpaModelCatalogEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SherpaModelCatalogEntry&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.primaryLocaleId, _this.primaryLocaleId) || other.primaryLocaleId == _this.primaryLocaleId)&&(identical(other.downloadSizeBytes, _this.downloadSizeBytes) || other.downloadSizeBytes == _this.downloadSizeBytes)&&(identical(other.downloadUrl, _this.downloadUrl) || other.downloadUrl == _this.downloadUrl)&&(identical(other.sha256Checksum, _this.sha256Checksum) || other.sha256Checksum == _this.sha256Checksum));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SherpaModelCatalogEntry;
  return Object.hash(runtimeType,_this.modelId,_this.displayName,_this.primaryLocaleId,_this.downloadSizeBytes,_this.downloadUrl,_this.sha256Checksum);
}

@override
String toString() {
  final _this = this as SherpaModelCatalogEntry;
  return 'SherpaModelCatalogEntry(modelId: ${_this.modelId}, displayName: ${_this.displayName}, primaryLocaleId: ${_this.primaryLocaleId}, downloadSizeBytes: ${_this.downloadSizeBytes}, downloadUrl: ${_this.downloadUrl}, sha256Checksum: ${_this.sha256Checksum})';
}


}

/// @nodoc
abstract mixin class $SherpaModelCatalogEntryCopyWith<$Res>  {
  factory $SherpaModelCatalogEntryCopyWith(SherpaModelCatalogEntry value, $Res Function(SherpaModelCatalogEntry) _then) = _$SherpaModelCatalogEntryCopyWithImpl;
@useResult
$Res call({
 String modelId, String displayName, String primaryLocaleId, int downloadSizeBytes, String downloadUrl, String sha256Checksum
});




}
/// @nodoc
class _$SherpaModelCatalogEntryCopyWithImpl<$Res>
    implements $SherpaModelCatalogEntryCopyWith<$Res> {
  _$SherpaModelCatalogEntryCopyWithImpl(this._self, this._then);

  final SherpaModelCatalogEntry _self;
  final $Res Function(SherpaModelCatalogEntry) _then;

/// Create a copy of SherpaModelCatalogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? modelId = null,Object? displayName = null,Object? primaryLocaleId = null,Object? downloadSizeBytes = null,Object? downloadUrl = null,Object? sha256Checksum = null,}) {
  return _then(SherpaModelCatalogEntry(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,primaryLocaleId: null == primaryLocaleId ? _self.primaryLocaleId : primaryLocaleId // ignore: cast_nullable_to_non_nullable
as String,downloadSizeBytes: null == downloadSizeBytes ? _self.downloadSizeBytes : downloadSizeBytes // ignore: cast_nullable_to_non_nullable
as int,downloadUrl: null == downloadUrl ? _self.downloadUrl : downloadUrl // ignore: cast_nullable_to_non_nullable
as String,sha256Checksum: null == sha256Checksum ? _self.sha256Checksum : sha256Checksum // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SherpaModelCatalogEntry].
extension SherpaModelCatalogEntryPatterns on SherpaModelCatalogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SherpaModelCatalogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SherpaModelCatalogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SherpaModelCatalogEntry value)  $default,){
final _that = this;
switch (_that) {
case _SherpaModelCatalogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SherpaModelCatalogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _SherpaModelCatalogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String modelId,  String displayName,  String primaryLocaleId,  int downloadSizeBytes,  String downloadUrl,  String sha256Checksum)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SherpaModelCatalogEntry() when $default != null:
return $default(_that.modelId,_that.displayName,_that.primaryLocaleId,_that.downloadSizeBytes,_that.downloadUrl,_that.sha256Checksum);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String modelId,  String displayName,  String primaryLocaleId,  int downloadSizeBytes,  String downloadUrl,  String sha256Checksum)  $default,) {final _that = this;
switch (_that) {
case _SherpaModelCatalogEntry():
return $default(_that.modelId,_that.displayName,_that.primaryLocaleId,_that.downloadSizeBytes,_that.downloadUrl,_that.sha256Checksum);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String modelId,  String displayName,  String primaryLocaleId,  int downloadSizeBytes,  String downloadUrl,  String sha256Checksum)?  $default,) {final _that = this;
switch (_that) {
case _SherpaModelCatalogEntry() when $default != null:
return $default(_that.modelId,_that.displayName,_that.primaryLocaleId,_that.downloadSizeBytes,_that.downloadUrl,_that.sha256Checksum);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SherpaModelCatalogEntry implements SherpaModelCatalogEntry {
  const _SherpaModelCatalogEntry({required this.modelId, required this.displayName, required this.primaryLocaleId, required this.downloadSizeBytes, required this.downloadUrl, required this.sha256Checksum});
  factory _SherpaModelCatalogEntry.fromJson(Map<String, dynamic> json) => _$SherpaModelCatalogEntryFromJson(json);

/// Unique model identifier.
@override final  String modelId;
/// Human-readable model name for UI display.
@override final  String displayName;
/// BCP-47 locale that this model primarily supports.
@override final  String primaryLocaleId;
/// Size of the model archive in bytes.
@override final  int downloadSizeBytes;
/// HTTPS URL for the model archive download.
@override final  String downloadUrl;
/// Expected SHA-256 hex digest of the downloaded archive.
@override final  String sha256Checksum;

/// Create a copy of SherpaModelCatalogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SherpaModelCatalogEntryCopyWith<_SherpaModelCatalogEntry> get copyWith => __$SherpaModelCatalogEntryCopyWithImpl<_SherpaModelCatalogEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SherpaModelCatalogEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SherpaModelCatalogEntry&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.primaryLocaleId, primaryLocaleId) || other.primaryLocaleId == primaryLocaleId)&&(identical(other.downloadSizeBytes, downloadSizeBytes) || other.downloadSizeBytes == downloadSizeBytes)&&(identical(other.downloadUrl, downloadUrl) || other.downloadUrl == downloadUrl)&&(identical(other.sha256Checksum, sha256Checksum) || other.sha256Checksum == sha256Checksum));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,modelId,displayName,primaryLocaleId,downloadSizeBytes,downloadUrl,sha256Checksum);
}

@override
String toString() {
    return 'SherpaModelCatalogEntry(modelId: $modelId, displayName: $displayName, primaryLocaleId: $primaryLocaleId, downloadSizeBytes: $downloadSizeBytes, downloadUrl: $downloadUrl, sha256Checksum: $sha256Checksum)';
}


}

/// @nodoc
abstract mixin class _$SherpaModelCatalogEntryCopyWith<$Res> implements $SherpaModelCatalogEntryCopyWith<$Res> {
  factory _$SherpaModelCatalogEntryCopyWith(_SherpaModelCatalogEntry value, $Res Function(_SherpaModelCatalogEntry) _then) = __$SherpaModelCatalogEntryCopyWithImpl;
@override @useResult
$Res call({
 String modelId, String displayName, String primaryLocaleId, int downloadSizeBytes, String downloadUrl, String sha256Checksum
});




}
/// @nodoc
class __$SherpaModelCatalogEntryCopyWithImpl<$Res>
    implements _$SherpaModelCatalogEntryCopyWith<$Res> {
  __$SherpaModelCatalogEntryCopyWithImpl(this._self, this._then);

  final _SherpaModelCatalogEntry _self;
  final $Res Function(_SherpaModelCatalogEntry) _then;

/// Create a copy of SherpaModelCatalogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? modelId = null,Object? displayName = null,Object? primaryLocaleId = null,Object? downloadSizeBytes = null,Object? downloadUrl = null,Object? sha256Checksum = null,}) {
  return _then(_SherpaModelCatalogEntry(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,primaryLocaleId: null == primaryLocaleId ? _self.primaryLocaleId : primaryLocaleId // ignore: cast_nullable_to_non_nullable
as String,downloadSizeBytes: null == downloadSizeBytes ? _self.downloadSizeBytes : downloadSizeBytes // ignore: cast_nullable_to_non_nullable
as int,downloadUrl: null == downloadUrl ? _self.downloadUrl : downloadUrl // ignore: cast_nullable_to_non_nullable
as String,sha256Checksum: null == sha256Checksum ? _self.sha256Checksum : sha256Checksum // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
