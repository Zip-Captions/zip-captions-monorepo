// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'model_catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogDocument {

 int get schemaVersion; String get catalogVersion; List<ModelEntry> get models;
/// Create a copy of CatalogDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogDocumentCopyWith<CatalogDocument> get copyWith => _$CatalogDocumentCopyWithImpl<CatalogDocument>(this as CatalogDocument, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogDocument;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogDocument&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.catalogVersion, _this.catalogVersion) || other.catalogVersion == _this.catalogVersion)&&const DeepCollectionEquality().equals(other.models, _this.models));
}


@override
int get hashCode {
  final _this = this as CatalogDocument;
  return Object.hash(runtimeType,_this.schemaVersion,_this.catalogVersion,const DeepCollectionEquality().hash(_this.models));
}

@override
String toString() {
  final _this = this as CatalogDocument;
  return 'CatalogDocument(schemaVersion: ${_this.schemaVersion}, catalogVersion: ${_this.catalogVersion}, models: ${_this.models})';
}


}

/// @nodoc
abstract mixin class $CatalogDocumentCopyWith<$Res>  {
  factory $CatalogDocumentCopyWith(CatalogDocument value, $Res Function(CatalogDocument) _then) = _$CatalogDocumentCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, String catalogVersion, List<ModelEntry> models
});




}
/// @nodoc
class _$CatalogDocumentCopyWithImpl<$Res>
    implements $CatalogDocumentCopyWith<$Res> {
  _$CatalogDocumentCopyWithImpl(this._self, this._then);

  final CatalogDocument _self;
  final $Res Function(CatalogDocument) _then;

/// Create a copy of CatalogDocument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? catalogVersion = null,Object? models = null,}) {
  return _then(CatalogDocument(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,catalogVersion: null == catalogVersion ? _self.catalogVersion : catalogVersion // ignore: cast_nullable_to_non_nullable
as String,models: null == models ? _self.models : models // ignore: cast_nullable_to_non_nullable
as List<ModelEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogDocument].
extension CatalogDocumentPatterns on CatalogDocument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogDocument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogDocument() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogDocument value)  $default,){
final _that = this;
switch (_that) {
case _CatalogDocument():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogDocument value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogDocument() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  String catalogVersion,  List<ModelEntry> models)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogDocument() when $default != null:
return $default(_that.schemaVersion,_that.catalogVersion,_that.models);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  String catalogVersion,  List<ModelEntry> models)  $default,) {final _that = this;
switch (_that) {
case _CatalogDocument():
return $default(_that.schemaVersion,_that.catalogVersion,_that.models);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  String catalogVersion,  List<ModelEntry> models)?  $default,) {final _that = this;
switch (_that) {
case _CatalogDocument() when $default != null:
return $default(_that.schemaVersion,_that.catalogVersion,_that.models);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogDocument implements CatalogDocument {
  const _CatalogDocument({required this.schemaVersion, required this.catalogVersion, required  List<ModelEntry> models}): _models = models;
  

@override final  int schemaVersion;
@override final  String catalogVersion;
 final  List<ModelEntry> _models;
@override List<ModelEntry> get models {
  if (_models is EqualUnmodifiableListView) return _models;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_models);
}


/// Create a copy of CatalogDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogDocumentCopyWith<_CatalogDocument> get copyWith => __$CatalogDocumentCopyWithImpl<_CatalogDocument>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogDocument&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.catalogVersion, catalogVersion) || other.catalogVersion == catalogVersion)&&const DeepCollectionEquality().equals(other.models, _models));
}


@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,catalogVersion,const DeepCollectionEquality().hash(_models));
}

@override
String toString() {
    return 'CatalogDocument(schemaVersion: $schemaVersion, catalogVersion: $catalogVersion, models: $models)';
}


}

/// @nodoc
abstract mixin class _$CatalogDocumentCopyWith<$Res> implements $CatalogDocumentCopyWith<$Res> {
  factory _$CatalogDocumentCopyWith(_CatalogDocument value, $Res Function(_CatalogDocument) _then) = __$CatalogDocumentCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, String catalogVersion, List<ModelEntry> models
});




}
/// @nodoc
class __$CatalogDocumentCopyWithImpl<$Res>
    implements _$CatalogDocumentCopyWith<$Res> {
  __$CatalogDocumentCopyWithImpl(this._self, this._then);

  final _CatalogDocument _self;
  final $Res Function(_CatalogDocument) _then;

/// Create a copy of CatalogDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? catalogVersion = null,Object? models = null,}) {
  return _then(_CatalogDocument(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,catalogVersion: null == catalogVersion ? _self.catalogVersion : catalogVersion // ignore: cast_nullable_to_non_nullable
as String,models: null == models ? _self._models : models // ignore: cast_nullable_to_non_nullable
as List<ModelEntry>,
  ));
}


}

/// @nodoc
mixin _$ModelEntry {

 String get modelId; String get displayName; ModelRuntime get runtime; String get modelVersion; String get licenceName; String get licenceUrl; ModelDelivery get delivery; List<String> get downloadUrls; List<String> get downloadRedirectHosts; int get downloadSizeBytes; int get unpackedSizeBytes; ModelFiles get files; HardLimits get hardLimits; List<LanguageCoverage> get languages; List<Measurement> get measurements; String? get archiveSha256;
/// Create a copy of ModelEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelEntryCopyWith<ModelEntry> get copyWith => _$ModelEntryCopyWithImpl<ModelEntry>(this as ModelEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ModelEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelEntry&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.runtime, _this.runtime) || other.runtime == _this.runtime)&&(identical(other.modelVersion, _this.modelVersion) || other.modelVersion == _this.modelVersion)&&(identical(other.licenceName, _this.licenceName) || other.licenceName == _this.licenceName)&&(identical(other.licenceUrl, _this.licenceUrl) || other.licenceUrl == _this.licenceUrl)&&(identical(other.delivery, _this.delivery) || other.delivery == _this.delivery)&&const DeepCollectionEquality().equals(other.downloadUrls, _this.downloadUrls)&&const DeepCollectionEquality().equals(other.downloadRedirectHosts, _this.downloadRedirectHosts)&&(identical(other.downloadSizeBytes, _this.downloadSizeBytes) || other.downloadSizeBytes == _this.downloadSizeBytes)&&(identical(other.unpackedSizeBytes, _this.unpackedSizeBytes) || other.unpackedSizeBytes == _this.unpackedSizeBytes)&&(identical(other.files, _this.files) || other.files == _this.files)&&(identical(other.hardLimits, _this.hardLimits) || other.hardLimits == _this.hardLimits)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&const DeepCollectionEquality().equals(other.measurements, _this.measurements)&&(identical(other.archiveSha256, _this.archiveSha256) || other.archiveSha256 == _this.archiveSha256));
}


@override
int get hashCode {
  final _this = this as ModelEntry;
  return Object.hash(runtimeType,_this.modelId,_this.displayName,_this.runtime,_this.modelVersion,_this.licenceName,_this.licenceUrl,_this.delivery,const DeepCollectionEquality().hash(_this.downloadUrls),const DeepCollectionEquality().hash(_this.downloadRedirectHosts),_this.downloadSizeBytes,_this.unpackedSizeBytes,_this.files,_this.hardLimits,const DeepCollectionEquality().hash(_this.languages),const DeepCollectionEquality().hash(_this.measurements),_this.archiveSha256);
}

@override
String toString() {
  final _this = this as ModelEntry;
  return 'ModelEntry(modelId: ${_this.modelId}, displayName: ${_this.displayName}, runtime: ${_this.runtime}, modelVersion: ${_this.modelVersion}, licenceName: ${_this.licenceName}, licenceUrl: ${_this.licenceUrl}, delivery: ${_this.delivery}, downloadUrls: ${_this.downloadUrls}, downloadRedirectHosts: ${_this.downloadRedirectHosts}, downloadSizeBytes: ${_this.downloadSizeBytes}, unpackedSizeBytes: ${_this.unpackedSizeBytes}, files: ${_this.files}, hardLimits: ${_this.hardLimits}, languages: ${_this.languages}, measurements: ${_this.measurements}, archiveSha256: ${_this.archiveSha256})';
}


}

/// @nodoc
abstract mixin class $ModelEntryCopyWith<$Res>  {
  factory $ModelEntryCopyWith(ModelEntry value, $Res Function(ModelEntry) _then) = _$ModelEntryCopyWithImpl;
@useResult
$Res call({
 String modelId, String displayName, ModelRuntime runtime, String modelVersion, String licenceName, String licenceUrl, ModelDelivery delivery, List<String> downloadUrls, List<String> downloadRedirectHosts, int downloadSizeBytes, int unpackedSizeBytes, ModelFiles files, HardLimits hardLimits, List<LanguageCoverage> languages, List<Measurement> measurements, String? archiveSha256
});


$ModelFilesCopyWith<$Res> get files;$HardLimitsCopyWith<$Res> get hardLimits;

}
/// @nodoc
class _$ModelEntryCopyWithImpl<$Res>
    implements $ModelEntryCopyWith<$Res> {
  _$ModelEntryCopyWithImpl(this._self, this._then);

  final ModelEntry _self;
  final $Res Function(ModelEntry) _then;

/// Create a copy of ModelEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? modelId = null,Object? displayName = null,Object? runtime = null,Object? modelVersion = null,Object? licenceName = null,Object? licenceUrl = null,Object? delivery = null,Object? downloadUrls = null,Object? downloadRedirectHosts = null,Object? downloadSizeBytes = null,Object? unpackedSizeBytes = null,Object? files = null,Object? hardLimits = null,Object? languages = null,Object? measurements = null,Object? archiveSha256 = freezed,}) {
  return _then(ModelEntry(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,runtime: null == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as ModelRuntime,modelVersion: null == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String,licenceName: null == licenceName ? _self.licenceName : licenceName // ignore: cast_nullable_to_non_nullable
as String,licenceUrl: null == licenceUrl ? _self.licenceUrl : licenceUrl // ignore: cast_nullable_to_non_nullable
as String,delivery: null == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as ModelDelivery,downloadUrls: null == downloadUrls ? _self.downloadUrls : downloadUrls // ignore: cast_nullable_to_non_nullable
as List<String>,downloadRedirectHosts: null == downloadRedirectHosts ? _self.downloadRedirectHosts : downloadRedirectHosts // ignore: cast_nullable_to_non_nullable
as List<String>,downloadSizeBytes: null == downloadSizeBytes ? _self.downloadSizeBytes : downloadSizeBytes // ignore: cast_nullable_to_non_nullable
as int,unpackedSizeBytes: null == unpackedSizeBytes ? _self.unpackedSizeBytes : unpackedSizeBytes // ignore: cast_nullable_to_non_nullable
as int,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as ModelFiles,hardLimits: null == hardLimits ? _self.hardLimits : hardLimits // ignore: cast_nullable_to_non_nullable
as HardLimits,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<LanguageCoverage>,measurements: null == measurements ? _self.measurements : measurements // ignore: cast_nullable_to_non_nullable
as List<Measurement>,archiveSha256: freezed == archiveSha256 ? _self.archiveSha256 : archiveSha256 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ModelEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModelFilesCopyWith<$Res> get files {
  
  return $ModelFilesCopyWith<$Res>(_self.files, (value) {
    return _then(_self.copyWith(files: value));
  });
}/// Create a copy of ModelEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HardLimitsCopyWith<$Res> get hardLimits {
  
  return $HardLimitsCopyWith<$Res>(_self.hardLimits, (value) {
    return _then(_self.copyWith(hardLimits: value));
  });
}
}


/// Adds pattern-matching-related methods to [ModelEntry].
extension ModelEntryPatterns on ModelEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ModelEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ModelEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ModelEntry value)  $default,){
final _that = this;
switch (_that) {
case _ModelEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ModelEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ModelEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String modelId,  String displayName,  ModelRuntime runtime,  String modelVersion,  String licenceName,  String licenceUrl,  ModelDelivery delivery,  List<String> downloadUrls,  List<String> downloadRedirectHosts,  int downloadSizeBytes,  int unpackedSizeBytes,  ModelFiles files,  HardLimits hardLimits,  List<LanguageCoverage> languages,  List<Measurement> measurements,  String? archiveSha256)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ModelEntry() when $default != null:
return $default(_that.modelId,_that.displayName,_that.runtime,_that.modelVersion,_that.licenceName,_that.licenceUrl,_that.delivery,_that.downloadUrls,_that.downloadRedirectHosts,_that.downloadSizeBytes,_that.unpackedSizeBytes,_that.files,_that.hardLimits,_that.languages,_that.measurements,_that.archiveSha256);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String modelId,  String displayName,  ModelRuntime runtime,  String modelVersion,  String licenceName,  String licenceUrl,  ModelDelivery delivery,  List<String> downloadUrls,  List<String> downloadRedirectHosts,  int downloadSizeBytes,  int unpackedSizeBytes,  ModelFiles files,  HardLimits hardLimits,  List<LanguageCoverage> languages,  List<Measurement> measurements,  String? archiveSha256)  $default,) {final _that = this;
switch (_that) {
case _ModelEntry():
return $default(_that.modelId,_that.displayName,_that.runtime,_that.modelVersion,_that.licenceName,_that.licenceUrl,_that.delivery,_that.downloadUrls,_that.downloadRedirectHosts,_that.downloadSizeBytes,_that.unpackedSizeBytes,_that.files,_that.hardLimits,_that.languages,_that.measurements,_that.archiveSha256);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String modelId,  String displayName,  ModelRuntime runtime,  String modelVersion,  String licenceName,  String licenceUrl,  ModelDelivery delivery,  List<String> downloadUrls,  List<String> downloadRedirectHosts,  int downloadSizeBytes,  int unpackedSizeBytes,  ModelFiles files,  HardLimits hardLimits,  List<LanguageCoverage> languages,  List<Measurement> measurements,  String? archiveSha256)?  $default,) {final _that = this;
switch (_that) {
case _ModelEntry() when $default != null:
return $default(_that.modelId,_that.displayName,_that.runtime,_that.modelVersion,_that.licenceName,_that.licenceUrl,_that.delivery,_that.downloadUrls,_that.downloadRedirectHosts,_that.downloadSizeBytes,_that.unpackedSizeBytes,_that.files,_that.hardLimits,_that.languages,_that.measurements,_that.archiveSha256);case _:
  return null;

}
}

}

/// @nodoc


class _ModelEntry extends ModelEntry {
  const _ModelEntry({required this.modelId, required this.displayName, required this.runtime, required this.modelVersion, required this.licenceName, required this.licenceUrl, required this.delivery, required  List<String> downloadUrls, required  List<String> downloadRedirectHosts, required this.downloadSizeBytes, required this.unpackedSizeBytes, required this.files, required this.hardLimits, required  List<LanguageCoverage> languages, required  List<Measurement> measurements, this.archiveSha256}): _downloadUrls = downloadUrls,_downloadRedirectHosts = downloadRedirectHosts,_languages = languages,_measurements = measurements,super._();
  

@override final  String modelId;
@override final  String displayName;
@override final  ModelRuntime runtime;
@override final  String modelVersion;
@override final  String licenceName;
@override final  String licenceUrl;
@override final  ModelDelivery delivery;
 final  List<String> _downloadUrls;
@override List<String> get downloadUrls {
  if (_downloadUrls is EqualUnmodifiableListView) return _downloadUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_downloadUrls);
}

 final  List<String> _downloadRedirectHosts;
@override List<String> get downloadRedirectHosts {
  if (_downloadRedirectHosts is EqualUnmodifiableListView) return _downloadRedirectHosts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_downloadRedirectHosts);
}

@override final  int downloadSizeBytes;
@override final  int unpackedSizeBytes;
@override final  ModelFiles files;
@override final  HardLimits hardLimits;
 final  List<LanguageCoverage> _languages;
@override List<LanguageCoverage> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

 final  List<Measurement> _measurements;
@override List<Measurement> get measurements {
  if (_measurements is EqualUnmodifiableListView) return _measurements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_measurements);
}

@override final  String? archiveSha256;

/// Create a copy of ModelEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModelEntryCopyWith<_ModelEntry> get copyWith => __$ModelEntryCopyWithImpl<_ModelEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModelEntry&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.runtime, runtime) || other.runtime == runtime)&&(identical(other.modelVersion, modelVersion) || other.modelVersion == modelVersion)&&(identical(other.licenceName, licenceName) || other.licenceName == licenceName)&&(identical(other.licenceUrl, licenceUrl) || other.licenceUrl == licenceUrl)&&(identical(other.delivery, delivery) || other.delivery == delivery)&&const DeepCollectionEquality().equals(other.downloadUrls, _downloadUrls)&&const DeepCollectionEquality().equals(other.downloadRedirectHosts, _downloadRedirectHosts)&&(identical(other.downloadSizeBytes, downloadSizeBytes) || other.downloadSizeBytes == downloadSizeBytes)&&(identical(other.unpackedSizeBytes, unpackedSizeBytes) || other.unpackedSizeBytes == unpackedSizeBytes)&&(identical(other.files, files) || other.files == files)&&(identical(other.hardLimits, hardLimits) || other.hardLimits == hardLimits)&&const DeepCollectionEquality().equals(other.languages, _languages)&&const DeepCollectionEquality().equals(other.measurements, _measurements)&&(identical(other.archiveSha256, archiveSha256) || other.archiveSha256 == archiveSha256));
}


@override
int get hashCode {
    return Object.hash(runtimeType,modelId,displayName,runtime,modelVersion,licenceName,licenceUrl,delivery,const DeepCollectionEquality().hash(_downloadUrls),const DeepCollectionEquality().hash(_downloadRedirectHosts),downloadSizeBytes,unpackedSizeBytes,files,hardLimits,const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_measurements),archiveSha256);
}

@override
String toString() {
    return 'ModelEntry(modelId: $modelId, displayName: $displayName, runtime: $runtime, modelVersion: $modelVersion, licenceName: $licenceName, licenceUrl: $licenceUrl, delivery: $delivery, downloadUrls: $downloadUrls, downloadRedirectHosts: $downloadRedirectHosts, downloadSizeBytes: $downloadSizeBytes, unpackedSizeBytes: $unpackedSizeBytes, files: $files, hardLimits: $hardLimits, languages: $languages, measurements: $measurements, archiveSha256: $archiveSha256)';
}


}

/// @nodoc
abstract mixin class _$ModelEntryCopyWith<$Res> implements $ModelEntryCopyWith<$Res> {
  factory _$ModelEntryCopyWith(_ModelEntry value, $Res Function(_ModelEntry) _then) = __$ModelEntryCopyWithImpl;
@override @useResult
$Res call({
 String modelId, String displayName, ModelRuntime runtime, String modelVersion, String licenceName, String licenceUrl, ModelDelivery delivery, List<String> downloadUrls, List<String> downloadRedirectHosts, int downloadSizeBytes, int unpackedSizeBytes, ModelFiles files, HardLimits hardLimits, List<LanguageCoverage> languages, List<Measurement> measurements, String? archiveSha256
});


@override $ModelFilesCopyWith<$Res> get files;@override $HardLimitsCopyWith<$Res> get hardLimits;

}
/// @nodoc
class __$ModelEntryCopyWithImpl<$Res>
    implements _$ModelEntryCopyWith<$Res> {
  __$ModelEntryCopyWithImpl(this._self, this._then);

  final _ModelEntry _self;
  final $Res Function(_ModelEntry) _then;

/// Create a copy of ModelEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? modelId = null,Object? displayName = null,Object? runtime = null,Object? modelVersion = null,Object? licenceName = null,Object? licenceUrl = null,Object? delivery = null,Object? downloadUrls = null,Object? downloadRedirectHosts = null,Object? downloadSizeBytes = null,Object? unpackedSizeBytes = null,Object? files = null,Object? hardLimits = null,Object? languages = null,Object? measurements = null,Object? archiveSha256 = freezed,}) {
  return _then(_ModelEntry(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,runtime: null == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as ModelRuntime,modelVersion: null == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String,licenceName: null == licenceName ? _self.licenceName : licenceName // ignore: cast_nullable_to_non_nullable
as String,licenceUrl: null == licenceUrl ? _self.licenceUrl : licenceUrl // ignore: cast_nullable_to_non_nullable
as String,delivery: null == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as ModelDelivery,downloadUrls: null == downloadUrls ? _self._downloadUrls : downloadUrls // ignore: cast_nullable_to_non_nullable
as List<String>,downloadRedirectHosts: null == downloadRedirectHosts ? _self._downloadRedirectHosts : downloadRedirectHosts // ignore: cast_nullable_to_non_nullable
as List<String>,downloadSizeBytes: null == downloadSizeBytes ? _self.downloadSizeBytes : downloadSizeBytes // ignore: cast_nullable_to_non_nullable
as int,unpackedSizeBytes: null == unpackedSizeBytes ? _self.unpackedSizeBytes : unpackedSizeBytes // ignore: cast_nullable_to_non_nullable
as int,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as ModelFiles,hardLimits: null == hardLimits ? _self.hardLimits : hardLimits // ignore: cast_nullable_to_non_nullable
as HardLimits,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<LanguageCoverage>,measurements: null == measurements ? _self._measurements : measurements // ignore: cast_nullable_to_non_nullable
as List<Measurement>,archiveSha256: freezed == archiveSha256 ? _self.archiveSha256 : archiveSha256 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ModelEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModelFilesCopyWith<$Res> get files {
  
  return $ModelFilesCopyWith<$Res>(_self.files, (value) {
    return _then(_self.copyWith(files: value));
  });
}/// Create a copy of ModelEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HardLimitsCopyWith<$Res> get hardLimits {
  
  return $HardLimitsCopyWith<$Res>(_self.hardLimits, (value) {
    return _then(_self.copyWith(hardLimits: value));
  });
}
}

/// @nodoc
mixin _$ModelFiles {

 String get encoder; String get decoder; String get joiner; String get tokens;
/// Create a copy of ModelFiles
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelFilesCopyWith<ModelFiles> get copyWith => _$ModelFilesCopyWithImpl<ModelFiles>(this as ModelFiles, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ModelFiles;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelFiles&&(identical(other.encoder, _this.encoder) || other.encoder == _this.encoder)&&(identical(other.decoder, _this.decoder) || other.decoder == _this.decoder)&&(identical(other.joiner, _this.joiner) || other.joiner == _this.joiner)&&(identical(other.tokens, _this.tokens) || other.tokens == _this.tokens));
}


@override
int get hashCode {
  final _this = this as ModelFiles;
  return Object.hash(runtimeType,_this.encoder,_this.decoder,_this.joiner,_this.tokens);
}

@override
String toString() {
  final _this = this as ModelFiles;
  return 'ModelFiles(encoder: ${_this.encoder}, decoder: ${_this.decoder}, joiner: ${_this.joiner}, tokens: ${_this.tokens})';
}


}

/// @nodoc
abstract mixin class $ModelFilesCopyWith<$Res>  {
  factory $ModelFilesCopyWith(ModelFiles value, $Res Function(ModelFiles) _then) = _$ModelFilesCopyWithImpl;
@useResult
$Res call({
 String encoder, String decoder, String joiner, String tokens
});




}
/// @nodoc
class _$ModelFilesCopyWithImpl<$Res>
    implements $ModelFilesCopyWith<$Res> {
  _$ModelFilesCopyWithImpl(this._self, this._then);

  final ModelFiles _self;
  final $Res Function(ModelFiles) _then;

/// Create a copy of ModelFiles
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? encoder = null,Object? decoder = null,Object? joiner = null,Object? tokens = null,}) {
  return _then(ModelFiles(
encoder: null == encoder ? _self.encoder : encoder // ignore: cast_nullable_to_non_nullable
as String,decoder: null == decoder ? _self.decoder : decoder // ignore: cast_nullable_to_non_nullable
as String,joiner: null == joiner ? _self.joiner : joiner // ignore: cast_nullable_to_non_nullable
as String,tokens: null == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ModelFiles].
extension ModelFilesPatterns on ModelFiles {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ModelFiles value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ModelFiles() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ModelFiles value)  $default,){
final _that = this;
switch (_that) {
case _ModelFiles():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ModelFiles value)?  $default,){
final _that = this;
switch (_that) {
case _ModelFiles() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String encoder,  String decoder,  String joiner,  String tokens)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ModelFiles() when $default != null:
return $default(_that.encoder,_that.decoder,_that.joiner,_that.tokens);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String encoder,  String decoder,  String joiner,  String tokens)  $default,) {final _that = this;
switch (_that) {
case _ModelFiles():
return $default(_that.encoder,_that.decoder,_that.joiner,_that.tokens);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String encoder,  String decoder,  String joiner,  String tokens)?  $default,) {final _that = this;
switch (_that) {
case _ModelFiles() when $default != null:
return $default(_that.encoder,_that.decoder,_that.joiner,_that.tokens);case _:
  return null;

}
}

}

/// @nodoc


class _ModelFiles implements ModelFiles {
  const _ModelFiles({required this.encoder, required this.decoder, required this.joiner, required this.tokens});
  

@override final  String encoder;
@override final  String decoder;
@override final  String joiner;
@override final  String tokens;

/// Create a copy of ModelFiles
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModelFilesCopyWith<_ModelFiles> get copyWith => __$ModelFilesCopyWithImpl<_ModelFiles>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModelFiles&&(identical(other.encoder, encoder) || other.encoder == encoder)&&(identical(other.decoder, decoder) || other.decoder == decoder)&&(identical(other.joiner, joiner) || other.joiner == joiner)&&(identical(other.tokens, tokens) || other.tokens == tokens));
}


@override
int get hashCode {
    return Object.hash(runtimeType,encoder,decoder,joiner,tokens);
}

@override
String toString() {
    return 'ModelFiles(encoder: $encoder, decoder: $decoder, joiner: $joiner, tokens: $tokens)';
}


}

/// @nodoc
abstract mixin class _$ModelFilesCopyWith<$Res> implements $ModelFilesCopyWith<$Res> {
  factory _$ModelFilesCopyWith(_ModelFiles value, $Res Function(_ModelFiles) _then) = __$ModelFilesCopyWithImpl;
@override @useResult
$Res call({
 String encoder, String decoder, String joiner, String tokens
});




}
/// @nodoc
class __$ModelFilesCopyWithImpl<$Res>
    implements _$ModelFilesCopyWith<$Res> {
  __$ModelFilesCopyWithImpl(this._self, this._then);

  final _ModelFiles _self;
  final $Res Function(_ModelFiles) _then;

/// Create a copy of ModelFiles
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? encoder = null,Object? decoder = null,Object? joiner = null,Object? tokens = null,}) {
  return _then(_ModelFiles(
encoder: null == encoder ? _self.encoder : encoder // ignore: cast_nullable_to_non_nullable
as String,decoder: null == decoder ? _self.decoder : decoder // ignore: cast_nullable_to_non_nullable
as String,joiner: null == joiner ? _self.joiner : joiner // ignore: cast_nullable_to_non_nullable
as String,tokens: null == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HardLimits {

 Set<DevicePlatform> get platforms; Set<CpuArchitecture> get architectures; Map<DevicePlatform, String> get minOsByPlatform; int get minPhysicalMemoryBytes; int get storageNeededBytes;
/// Create a copy of HardLimits
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HardLimitsCopyWith<HardLimits> get copyWith => _$HardLimitsCopyWithImpl<HardLimits>(this as HardLimits, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HardLimits;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HardLimits&&const DeepCollectionEquality().equals(other.platforms, _this.platforms)&&const DeepCollectionEquality().equals(other.architectures, _this.architectures)&&const DeepCollectionEquality().equals(other.minOsByPlatform, _this.minOsByPlatform)&&(identical(other.minPhysicalMemoryBytes, _this.minPhysicalMemoryBytes) || other.minPhysicalMemoryBytes == _this.minPhysicalMemoryBytes)&&(identical(other.storageNeededBytes, _this.storageNeededBytes) || other.storageNeededBytes == _this.storageNeededBytes));
}


@override
int get hashCode {
  final _this = this as HardLimits;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.platforms),const DeepCollectionEquality().hash(_this.architectures),const DeepCollectionEquality().hash(_this.minOsByPlatform),_this.minPhysicalMemoryBytes,_this.storageNeededBytes);
}

@override
String toString() {
  final _this = this as HardLimits;
  return 'HardLimits(platforms: ${_this.platforms}, architectures: ${_this.architectures}, minOsByPlatform: ${_this.minOsByPlatform}, minPhysicalMemoryBytes: ${_this.minPhysicalMemoryBytes}, storageNeededBytes: ${_this.storageNeededBytes})';
}


}

/// @nodoc
abstract mixin class $HardLimitsCopyWith<$Res>  {
  factory $HardLimitsCopyWith(HardLimits value, $Res Function(HardLimits) _then) = _$HardLimitsCopyWithImpl;
@useResult
$Res call({
 Set<DevicePlatform> platforms, Set<CpuArchitecture> architectures, Map<DevicePlatform, String> minOsByPlatform, int minPhysicalMemoryBytes, int storageNeededBytes
});




}
/// @nodoc
class _$HardLimitsCopyWithImpl<$Res>
    implements $HardLimitsCopyWith<$Res> {
  _$HardLimitsCopyWithImpl(this._self, this._then);

  final HardLimits _self;
  final $Res Function(HardLimits) _then;

/// Create a copy of HardLimits
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platforms = null,Object? architectures = null,Object? minOsByPlatform = null,Object? minPhysicalMemoryBytes = null,Object? storageNeededBytes = null,}) {
  return _then(HardLimits(
platforms: null == platforms ? _self.platforms : platforms // ignore: cast_nullable_to_non_nullable
as Set<DevicePlatform>,architectures: null == architectures ? _self.architectures : architectures // ignore: cast_nullable_to_non_nullable
as Set<CpuArchitecture>,minOsByPlatform: null == minOsByPlatform ? _self.minOsByPlatform : minOsByPlatform // ignore: cast_nullable_to_non_nullable
as Map<DevicePlatform, String>,minPhysicalMemoryBytes: null == minPhysicalMemoryBytes ? _self.minPhysicalMemoryBytes : minPhysicalMemoryBytes // ignore: cast_nullable_to_non_nullable
as int,storageNeededBytes: null == storageNeededBytes ? _self.storageNeededBytes : storageNeededBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HardLimits].
extension HardLimitsPatterns on HardLimits {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HardLimits value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HardLimits() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HardLimits value)  $default,){
final _that = this;
switch (_that) {
case _HardLimits():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HardLimits value)?  $default,){
final _that = this;
switch (_that) {
case _HardLimits() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<DevicePlatform> platforms,  Set<CpuArchitecture> architectures,  Map<DevicePlatform, String> minOsByPlatform,  int minPhysicalMemoryBytes,  int storageNeededBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HardLimits() when $default != null:
return $default(_that.platforms,_that.architectures,_that.minOsByPlatform,_that.minPhysicalMemoryBytes,_that.storageNeededBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<DevicePlatform> platforms,  Set<CpuArchitecture> architectures,  Map<DevicePlatform, String> minOsByPlatform,  int minPhysicalMemoryBytes,  int storageNeededBytes)  $default,) {final _that = this;
switch (_that) {
case _HardLimits():
return $default(_that.platforms,_that.architectures,_that.minOsByPlatform,_that.minPhysicalMemoryBytes,_that.storageNeededBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<DevicePlatform> platforms,  Set<CpuArchitecture> architectures,  Map<DevicePlatform, String> minOsByPlatform,  int minPhysicalMemoryBytes,  int storageNeededBytes)?  $default,) {final _that = this;
switch (_that) {
case _HardLimits() when $default != null:
return $default(_that.platforms,_that.architectures,_that.minOsByPlatform,_that.minPhysicalMemoryBytes,_that.storageNeededBytes);case _:
  return null;

}
}

}

/// @nodoc


class _HardLimits implements HardLimits {
  const _HardLimits({required  Set<DevicePlatform> platforms, required  Set<CpuArchitecture> architectures, required  Map<DevicePlatform, String> minOsByPlatform, required this.minPhysicalMemoryBytes, required this.storageNeededBytes}): _platforms = platforms,_architectures = architectures,_minOsByPlatform = minOsByPlatform;
  

 final  Set<DevicePlatform> _platforms;
@override Set<DevicePlatform> get platforms {
  if (_platforms is EqualUnmodifiableSetView) return _platforms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_platforms);
}

 final  Set<CpuArchitecture> _architectures;
@override Set<CpuArchitecture> get architectures {
  if (_architectures is EqualUnmodifiableSetView) return _architectures;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_architectures);
}

 final  Map<DevicePlatform, String> _minOsByPlatform;
@override Map<DevicePlatform, String> get minOsByPlatform {
  if (_minOsByPlatform is EqualUnmodifiableMapView) return _minOsByPlatform;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_minOsByPlatform);
}

@override final  int minPhysicalMemoryBytes;
@override final  int storageNeededBytes;

/// Create a copy of HardLimits
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HardLimitsCopyWith<_HardLimits> get copyWith => __$HardLimitsCopyWithImpl<_HardLimits>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HardLimits&&const DeepCollectionEquality().equals(other.platforms, _platforms)&&const DeepCollectionEquality().equals(other.architectures, _architectures)&&const DeepCollectionEquality().equals(other.minOsByPlatform, _minOsByPlatform)&&(identical(other.minPhysicalMemoryBytes, minPhysicalMemoryBytes) || other.minPhysicalMemoryBytes == minPhysicalMemoryBytes)&&(identical(other.storageNeededBytes, storageNeededBytes) || other.storageNeededBytes == storageNeededBytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_platforms),const DeepCollectionEquality().hash(_architectures),const DeepCollectionEquality().hash(_minOsByPlatform),minPhysicalMemoryBytes,storageNeededBytes);
}

@override
String toString() {
    return 'HardLimits(platforms: $platforms, architectures: $architectures, minOsByPlatform: $minOsByPlatform, minPhysicalMemoryBytes: $minPhysicalMemoryBytes, storageNeededBytes: $storageNeededBytes)';
}


}

/// @nodoc
abstract mixin class _$HardLimitsCopyWith<$Res> implements $HardLimitsCopyWith<$Res> {
  factory _$HardLimitsCopyWith(_HardLimits value, $Res Function(_HardLimits) _then) = __$HardLimitsCopyWithImpl;
@override @useResult
$Res call({
 Set<DevicePlatform> platforms, Set<CpuArchitecture> architectures, Map<DevicePlatform, String> minOsByPlatform, int minPhysicalMemoryBytes, int storageNeededBytes
});




}
/// @nodoc
class __$HardLimitsCopyWithImpl<$Res>
    implements _$HardLimitsCopyWith<$Res> {
  __$HardLimitsCopyWithImpl(this._self, this._then);

  final _HardLimits _self;
  final $Res Function(_HardLimits) _then;

/// Create a copy of HardLimits
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platforms = null,Object? architectures = null,Object? minOsByPlatform = null,Object? minPhysicalMemoryBytes = null,Object? storageNeededBytes = null,}) {
  return _then(_HardLimits(
platforms: null == platforms ? _self._platforms : platforms // ignore: cast_nullable_to_non_nullable
as Set<DevicePlatform>,architectures: null == architectures ? _self._architectures : architectures // ignore: cast_nullable_to_non_nullable
as Set<CpuArchitecture>,minOsByPlatform: null == minOsByPlatform ? _self._minOsByPlatform : minOsByPlatform // ignore: cast_nullable_to_non_nullable
as Map<DevicePlatform, String>,minPhysicalMemoryBytes: null == minPhysicalMemoryBytes ? _self.minPhysicalMemoryBytes : minPhysicalMemoryBytes // ignore: cast_nullable_to_non_nullable
as int,storageNeededBytes: null == storageNeededBytes ? _self.storageNeededBytes : storageNeededBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LanguageCoverage {

 String get languageCode; String get defaultModelTag; List<LocaleMapping> get locales;
/// Create a copy of LanguageCoverage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageCoverageCopyWith<LanguageCoverage> get copyWith => _$LanguageCoverageCopyWithImpl<LanguageCoverage>(this as LanguageCoverage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LanguageCoverage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguageCoverage&&(identical(other.languageCode, _this.languageCode) || other.languageCode == _this.languageCode)&&(identical(other.defaultModelTag, _this.defaultModelTag) || other.defaultModelTag == _this.defaultModelTag)&&const DeepCollectionEquality().equals(other.locales, _this.locales));
}


@override
int get hashCode {
  final _this = this as LanguageCoverage;
  return Object.hash(runtimeType,_this.languageCode,_this.defaultModelTag,const DeepCollectionEquality().hash(_this.locales));
}

@override
String toString() {
  final _this = this as LanguageCoverage;
  return 'LanguageCoverage(languageCode: ${_this.languageCode}, defaultModelTag: ${_this.defaultModelTag}, locales: ${_this.locales})';
}


}

/// @nodoc
abstract mixin class $LanguageCoverageCopyWith<$Res>  {
  factory $LanguageCoverageCopyWith(LanguageCoverage value, $Res Function(LanguageCoverage) _then) = _$LanguageCoverageCopyWithImpl;
@useResult
$Res call({
 String languageCode, String defaultModelTag, List<LocaleMapping> locales
});




}
/// @nodoc
class _$LanguageCoverageCopyWithImpl<$Res>
    implements $LanguageCoverageCopyWith<$Res> {
  _$LanguageCoverageCopyWithImpl(this._self, this._then);

  final LanguageCoverage _self;
  final $Res Function(LanguageCoverage) _then;

/// Create a copy of LanguageCoverage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? languageCode = null,Object? defaultModelTag = null,Object? locales = null,}) {
  return _then(LanguageCoverage(
languageCode: null == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String,defaultModelTag: null == defaultModelTag ? _self.defaultModelTag : defaultModelTag // ignore: cast_nullable_to_non_nullable
as String,locales: null == locales ? _self.locales : locales // ignore: cast_nullable_to_non_nullable
as List<LocaleMapping>,
  ));
}

}


/// Adds pattern-matching-related methods to [LanguageCoverage].
extension LanguageCoveragePatterns on LanguageCoverage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LanguageCoverage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LanguageCoverage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LanguageCoverage value)  $default,){
final _that = this;
switch (_that) {
case _LanguageCoverage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LanguageCoverage value)?  $default,){
final _that = this;
switch (_that) {
case _LanguageCoverage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String languageCode,  String defaultModelTag,  List<LocaleMapping> locales)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LanguageCoverage() when $default != null:
return $default(_that.languageCode,_that.defaultModelTag,_that.locales);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String languageCode,  String defaultModelTag,  List<LocaleMapping> locales)  $default,) {final _that = this;
switch (_that) {
case _LanguageCoverage():
return $default(_that.languageCode,_that.defaultModelTag,_that.locales);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String languageCode,  String defaultModelTag,  List<LocaleMapping> locales)?  $default,) {final _that = this;
switch (_that) {
case _LanguageCoverage() when $default != null:
return $default(_that.languageCode,_that.defaultModelTag,_that.locales);case _:
  return null;

}
}

}

/// @nodoc


class _LanguageCoverage implements LanguageCoverage {
  const _LanguageCoverage({required this.languageCode, required this.defaultModelTag, required  List<LocaleMapping> locales}): _locales = locales;
  

@override final  String languageCode;
@override final  String defaultModelTag;
 final  List<LocaleMapping> _locales;
@override List<LocaleMapping> get locales {
  if (_locales is EqualUnmodifiableListView) return _locales;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locales);
}


/// Create a copy of LanguageCoverage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageCoverageCopyWith<_LanguageCoverage> get copyWith => __$LanguageCoverageCopyWithImpl<_LanguageCoverage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LanguageCoverage&&(identical(other.languageCode, languageCode) || other.languageCode == languageCode)&&(identical(other.defaultModelTag, defaultModelTag) || other.defaultModelTag == defaultModelTag)&&const DeepCollectionEquality().equals(other.locales, _locales));
}


@override
int get hashCode {
    return Object.hash(runtimeType,languageCode,defaultModelTag,const DeepCollectionEquality().hash(_locales));
}

@override
String toString() {
    return 'LanguageCoverage(languageCode: $languageCode, defaultModelTag: $defaultModelTag, locales: $locales)';
}


}

/// @nodoc
abstract mixin class _$LanguageCoverageCopyWith<$Res> implements $LanguageCoverageCopyWith<$Res> {
  factory _$LanguageCoverageCopyWith(_LanguageCoverage value, $Res Function(_LanguageCoverage) _then) = __$LanguageCoverageCopyWithImpl;
@override @useResult
$Res call({
 String languageCode, String defaultModelTag, List<LocaleMapping> locales
});




}
/// @nodoc
class __$LanguageCoverageCopyWithImpl<$Res>
    implements _$LanguageCoverageCopyWith<$Res> {
  __$LanguageCoverageCopyWithImpl(this._self, this._then);

  final _LanguageCoverage _self;
  final $Res Function(_LanguageCoverage) _then;

/// Create a copy of LanguageCoverage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? languageCode = null,Object? defaultModelTag = null,Object? locales = null,}) {
  return _then(_LanguageCoverage(
languageCode: null == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String,defaultModelTag: null == defaultModelTag ? _self.defaultModelTag : defaultModelTag // ignore: cast_nullable_to_non_nullable
as String,locales: null == locales ? _self._locales : locales // ignore: cast_nullable_to_non_nullable
as List<LocaleMapping>,
  ));
}


}

/// @nodoc
mixin _$LocaleMapping {

 String get appLocaleId; String get modelTag;
/// Create a copy of LocaleMapping
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocaleMappingCopyWith<LocaleMapping> get copyWith => _$LocaleMappingCopyWithImpl<LocaleMapping>(this as LocaleMapping, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocaleMapping;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocaleMapping&&(identical(other.appLocaleId, _this.appLocaleId) || other.appLocaleId == _this.appLocaleId)&&(identical(other.modelTag, _this.modelTag) || other.modelTag == _this.modelTag));
}


@override
int get hashCode {
  final _this = this as LocaleMapping;
  return Object.hash(runtimeType,_this.appLocaleId,_this.modelTag);
}

@override
String toString() {
  final _this = this as LocaleMapping;
  return 'LocaleMapping(appLocaleId: ${_this.appLocaleId}, modelTag: ${_this.modelTag})';
}


}

/// @nodoc
abstract mixin class $LocaleMappingCopyWith<$Res>  {
  factory $LocaleMappingCopyWith(LocaleMapping value, $Res Function(LocaleMapping) _then) = _$LocaleMappingCopyWithImpl;
@useResult
$Res call({
 String appLocaleId, String modelTag
});




}
/// @nodoc
class _$LocaleMappingCopyWithImpl<$Res>
    implements $LocaleMappingCopyWith<$Res> {
  _$LocaleMappingCopyWithImpl(this._self, this._then);

  final LocaleMapping _self;
  final $Res Function(LocaleMapping) _then;

/// Create a copy of LocaleMapping
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appLocaleId = null,Object? modelTag = null,}) {
  return _then(LocaleMapping(
appLocaleId: null == appLocaleId ? _self.appLocaleId : appLocaleId // ignore: cast_nullable_to_non_nullable
as String,modelTag: null == modelTag ? _self.modelTag : modelTag // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LocaleMapping].
extension LocaleMappingPatterns on LocaleMapping {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocaleMapping value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocaleMapping() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocaleMapping value)  $default,){
final _that = this;
switch (_that) {
case _LocaleMapping():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocaleMapping value)?  $default,){
final _that = this;
switch (_that) {
case _LocaleMapping() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String appLocaleId,  String modelTag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocaleMapping() when $default != null:
return $default(_that.appLocaleId,_that.modelTag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String appLocaleId,  String modelTag)  $default,) {final _that = this;
switch (_that) {
case _LocaleMapping():
return $default(_that.appLocaleId,_that.modelTag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String appLocaleId,  String modelTag)?  $default,) {final _that = this;
switch (_that) {
case _LocaleMapping() when $default != null:
return $default(_that.appLocaleId,_that.modelTag);case _:
  return null;

}
}

}

/// @nodoc


class _LocaleMapping implements LocaleMapping {
  const _LocaleMapping({required this.appLocaleId, required this.modelTag});
  

@override final  String appLocaleId;
@override final  String modelTag;

/// Create a copy of LocaleMapping
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocaleMappingCopyWith<_LocaleMapping> get copyWith => __$LocaleMappingCopyWithImpl<_LocaleMapping>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocaleMapping&&(identical(other.appLocaleId, appLocaleId) || other.appLocaleId == appLocaleId)&&(identical(other.modelTag, modelTag) || other.modelTag == modelTag));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appLocaleId,modelTag);
}

@override
String toString() {
    return 'LocaleMapping(appLocaleId: $appLocaleId, modelTag: $modelTag)';
}


}

/// @nodoc
abstract mixin class _$LocaleMappingCopyWith<$Res> implements $LocaleMappingCopyWith<$Res> {
  factory _$LocaleMappingCopyWith(_LocaleMapping value, $Res Function(_LocaleMapping) _then) = __$LocaleMappingCopyWithImpl;
@override @useResult
$Res call({
 String appLocaleId, String modelTag
});




}
/// @nodoc
class __$LocaleMappingCopyWithImpl<$Res>
    implements _$LocaleMappingCopyWith<$Res> {
  __$LocaleMappingCopyWithImpl(this._self, this._then);

  final _LocaleMapping _self;
  final $Res Function(_LocaleMapping) _then;

/// Create a copy of LocaleMapping
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appLocaleId = null,Object? modelTag = null,}) {
  return _then(_LocaleMapping(
appLocaleId: null == appLocaleId ? _self.appLocaleId : appLocaleId // ignore: cast_nullable_to_non_nullable
as String,modelTag: null == modelTag ? _self.modelTag : modelTag // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Measurement {

 String get languageCode; String get deviceClass; double get wordErrorRate; int get captionDelayP90Ms; double get realTimeFactor; int get peakMemoryBytes; String get measuredOn; String get testSet; String? get deviceNote;
/// Create a copy of Measurement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeasurementCopyWith<Measurement> get copyWith => _$MeasurementCopyWithImpl<Measurement>(this as Measurement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Measurement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Measurement&&(identical(other.languageCode, _this.languageCode) || other.languageCode == _this.languageCode)&&(identical(other.deviceClass, _this.deviceClass) || other.deviceClass == _this.deviceClass)&&(identical(other.wordErrorRate, _this.wordErrorRate) || other.wordErrorRate == _this.wordErrorRate)&&(identical(other.captionDelayP90Ms, _this.captionDelayP90Ms) || other.captionDelayP90Ms == _this.captionDelayP90Ms)&&(identical(other.realTimeFactor, _this.realTimeFactor) || other.realTimeFactor == _this.realTimeFactor)&&(identical(other.peakMemoryBytes, _this.peakMemoryBytes) || other.peakMemoryBytes == _this.peakMemoryBytes)&&(identical(other.measuredOn, _this.measuredOn) || other.measuredOn == _this.measuredOn)&&(identical(other.testSet, _this.testSet) || other.testSet == _this.testSet)&&(identical(other.deviceNote, _this.deviceNote) || other.deviceNote == _this.deviceNote));
}


@override
int get hashCode {
  final _this = this as Measurement;
  return Object.hash(runtimeType,_this.languageCode,_this.deviceClass,_this.wordErrorRate,_this.captionDelayP90Ms,_this.realTimeFactor,_this.peakMemoryBytes,_this.measuredOn,_this.testSet,_this.deviceNote);
}

@override
String toString() {
  final _this = this as Measurement;
  return 'Measurement(languageCode: ${_this.languageCode}, deviceClass: ${_this.deviceClass}, wordErrorRate: ${_this.wordErrorRate}, captionDelayP90Ms: ${_this.captionDelayP90Ms}, realTimeFactor: ${_this.realTimeFactor}, peakMemoryBytes: ${_this.peakMemoryBytes}, measuredOn: ${_this.measuredOn}, testSet: ${_this.testSet}, deviceNote: ${_this.deviceNote})';
}


}

/// @nodoc
abstract mixin class $MeasurementCopyWith<$Res>  {
  factory $MeasurementCopyWith(Measurement value, $Res Function(Measurement) _then) = _$MeasurementCopyWithImpl;
@useResult
$Res call({
 String languageCode, String deviceClass, double wordErrorRate, int captionDelayP90Ms, double realTimeFactor, int peakMemoryBytes, String measuredOn, String testSet, String? deviceNote
});




}
/// @nodoc
class _$MeasurementCopyWithImpl<$Res>
    implements $MeasurementCopyWith<$Res> {
  _$MeasurementCopyWithImpl(this._self, this._then);

  final Measurement _self;
  final $Res Function(Measurement) _then;

/// Create a copy of Measurement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? languageCode = null,Object? deviceClass = null,Object? wordErrorRate = null,Object? captionDelayP90Ms = null,Object? realTimeFactor = null,Object? peakMemoryBytes = null,Object? measuredOn = null,Object? testSet = null,Object? deviceNote = freezed,}) {
  return _then(Measurement(
languageCode: null == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String,deviceClass: null == deviceClass ? _self.deviceClass : deviceClass // ignore: cast_nullable_to_non_nullable
as String,wordErrorRate: null == wordErrorRate ? _self.wordErrorRate : wordErrorRate // ignore: cast_nullable_to_non_nullable
as double,captionDelayP90Ms: null == captionDelayP90Ms ? _self.captionDelayP90Ms : captionDelayP90Ms // ignore: cast_nullable_to_non_nullable
as int,realTimeFactor: null == realTimeFactor ? _self.realTimeFactor : realTimeFactor // ignore: cast_nullable_to_non_nullable
as double,peakMemoryBytes: null == peakMemoryBytes ? _self.peakMemoryBytes : peakMemoryBytes // ignore: cast_nullable_to_non_nullable
as int,measuredOn: null == measuredOn ? _self.measuredOn : measuredOn // ignore: cast_nullable_to_non_nullable
as String,testSet: null == testSet ? _self.testSet : testSet // ignore: cast_nullable_to_non_nullable
as String,deviceNote: freezed == deviceNote ? _self.deviceNote : deviceNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Measurement].
extension MeasurementPatterns on Measurement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Measurement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Measurement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Measurement value)  $default,){
final _that = this;
switch (_that) {
case _Measurement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Measurement value)?  $default,){
final _that = this;
switch (_that) {
case _Measurement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String languageCode,  String deviceClass,  double wordErrorRate,  int captionDelayP90Ms,  double realTimeFactor,  int peakMemoryBytes,  String measuredOn,  String testSet,  String? deviceNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Measurement() when $default != null:
return $default(_that.languageCode,_that.deviceClass,_that.wordErrorRate,_that.captionDelayP90Ms,_that.realTimeFactor,_that.peakMemoryBytes,_that.measuredOn,_that.testSet,_that.deviceNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String languageCode,  String deviceClass,  double wordErrorRate,  int captionDelayP90Ms,  double realTimeFactor,  int peakMemoryBytes,  String measuredOn,  String testSet,  String? deviceNote)  $default,) {final _that = this;
switch (_that) {
case _Measurement():
return $default(_that.languageCode,_that.deviceClass,_that.wordErrorRate,_that.captionDelayP90Ms,_that.realTimeFactor,_that.peakMemoryBytes,_that.measuredOn,_that.testSet,_that.deviceNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String languageCode,  String deviceClass,  double wordErrorRate,  int captionDelayP90Ms,  double realTimeFactor,  int peakMemoryBytes,  String measuredOn,  String testSet,  String? deviceNote)?  $default,) {final _that = this;
switch (_that) {
case _Measurement() when $default != null:
return $default(_that.languageCode,_that.deviceClass,_that.wordErrorRate,_that.captionDelayP90Ms,_that.realTimeFactor,_that.peakMemoryBytes,_that.measuredOn,_that.testSet,_that.deviceNote);case _:
  return null;

}
}

}

/// @nodoc


class _Measurement implements Measurement {
  const _Measurement({required this.languageCode, required this.deviceClass, required this.wordErrorRate, required this.captionDelayP90Ms, required this.realTimeFactor, required this.peakMemoryBytes, required this.measuredOn, required this.testSet, this.deviceNote});
  

@override final  String languageCode;
@override final  String deviceClass;
@override final  double wordErrorRate;
@override final  int captionDelayP90Ms;
@override final  double realTimeFactor;
@override final  int peakMemoryBytes;
@override final  String measuredOn;
@override final  String testSet;
@override final  String? deviceNote;

/// Create a copy of Measurement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeasurementCopyWith<_Measurement> get copyWith => __$MeasurementCopyWithImpl<_Measurement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Measurement&&(identical(other.languageCode, languageCode) || other.languageCode == languageCode)&&(identical(other.deviceClass, deviceClass) || other.deviceClass == deviceClass)&&(identical(other.wordErrorRate, wordErrorRate) || other.wordErrorRate == wordErrorRate)&&(identical(other.captionDelayP90Ms, captionDelayP90Ms) || other.captionDelayP90Ms == captionDelayP90Ms)&&(identical(other.realTimeFactor, realTimeFactor) || other.realTimeFactor == realTimeFactor)&&(identical(other.peakMemoryBytes, peakMemoryBytes) || other.peakMemoryBytes == peakMemoryBytes)&&(identical(other.measuredOn, measuredOn) || other.measuredOn == measuredOn)&&(identical(other.testSet, testSet) || other.testSet == testSet)&&(identical(other.deviceNote, deviceNote) || other.deviceNote == deviceNote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,languageCode,deviceClass,wordErrorRate,captionDelayP90Ms,realTimeFactor,peakMemoryBytes,measuredOn,testSet,deviceNote);
}

@override
String toString() {
    return 'Measurement(languageCode: $languageCode, deviceClass: $deviceClass, wordErrorRate: $wordErrorRate, captionDelayP90Ms: $captionDelayP90Ms, realTimeFactor: $realTimeFactor, peakMemoryBytes: $peakMemoryBytes, measuredOn: $measuredOn, testSet: $testSet, deviceNote: $deviceNote)';
}


}

/// @nodoc
abstract mixin class _$MeasurementCopyWith<$Res> implements $MeasurementCopyWith<$Res> {
  factory _$MeasurementCopyWith(_Measurement value, $Res Function(_Measurement) _then) = __$MeasurementCopyWithImpl;
@override @useResult
$Res call({
 String languageCode, String deviceClass, double wordErrorRate, int captionDelayP90Ms, double realTimeFactor, int peakMemoryBytes, String measuredOn, String testSet, String? deviceNote
});




}
/// @nodoc
class __$MeasurementCopyWithImpl<$Res>
    implements _$MeasurementCopyWith<$Res> {
  __$MeasurementCopyWithImpl(this._self, this._then);

  final _Measurement _self;
  final $Res Function(_Measurement) _then;

/// Create a copy of Measurement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? languageCode = null,Object? deviceClass = null,Object? wordErrorRate = null,Object? captionDelayP90Ms = null,Object? realTimeFactor = null,Object? peakMemoryBytes = null,Object? measuredOn = null,Object? testSet = null,Object? deviceNote = freezed,}) {
  return _then(_Measurement(
languageCode: null == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String,deviceClass: null == deviceClass ? _self.deviceClass : deviceClass // ignore: cast_nullable_to_non_nullable
as String,wordErrorRate: null == wordErrorRate ? _self.wordErrorRate : wordErrorRate // ignore: cast_nullable_to_non_nullable
as double,captionDelayP90Ms: null == captionDelayP90Ms ? _self.captionDelayP90Ms : captionDelayP90Ms // ignore: cast_nullable_to_non_nullable
as int,realTimeFactor: null == realTimeFactor ? _self.realTimeFactor : realTimeFactor // ignore: cast_nullable_to_non_nullable
as double,peakMemoryBytes: null == peakMemoryBytes ? _self.peakMemoryBytes : peakMemoryBytes // ignore: cast_nullable_to_non_nullable
as int,measuredOn: null == measuredOn ? _self.measuredOn : measuredOn // ignore: cast_nullable_to_non_nullable
as String,testSet: null == testSet ? _self.testSet : testSet // ignore: cast_nullable_to_non_nullable
as String,deviceNote: freezed == deviceNote ? _self.deviceNote : deviceNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
