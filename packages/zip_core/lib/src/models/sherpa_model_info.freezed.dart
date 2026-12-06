// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sherpa_model_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SherpaModelInfo {

/// The catalog entry for this model.
 SherpaModelCatalogEntry get catalogEntry;/// Whether the model archive has been downloaded and extracted.
 bool get isDownloaded;/// Local filesystem path to the extracted model directory.
/// Non-null only when [isDownloaded] is true.
 String? get localPath;
/// Create a copy of SherpaModelInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SherpaModelInfoCopyWith<SherpaModelInfo> get copyWith => _$SherpaModelInfoCopyWithImpl<SherpaModelInfo>(this as SherpaModelInfo, _$identity);

  /// Serializes this SherpaModelInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SherpaModelInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SherpaModelInfo&&(identical(other.catalogEntry, _this.catalogEntry) || other.catalogEntry == _this.catalogEntry)&&(identical(other.isDownloaded, _this.isDownloaded) || other.isDownloaded == _this.isDownloaded)&&(identical(other.localPath, _this.localPath) || other.localPath == _this.localPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SherpaModelInfo;
  return Object.hash(runtimeType,_this.catalogEntry,_this.isDownloaded,_this.localPath);
}

@override
String toString() {
  final _this = this as SherpaModelInfo;
  return 'SherpaModelInfo(catalogEntry: ${_this.catalogEntry}, isDownloaded: ${_this.isDownloaded}, localPath: ${_this.localPath})';
}


}

/// @nodoc
abstract mixin class $SherpaModelInfoCopyWith<$Res>  {
  factory $SherpaModelInfoCopyWith(SherpaModelInfo value, $Res Function(SherpaModelInfo) _then) = _$SherpaModelInfoCopyWithImpl;
@useResult
$Res call({
 SherpaModelCatalogEntry catalogEntry, bool isDownloaded, String? localPath
});


$SherpaModelCatalogEntryCopyWith<$Res> get catalogEntry;

}
/// @nodoc
class _$SherpaModelInfoCopyWithImpl<$Res>
    implements $SherpaModelInfoCopyWith<$Res> {
  _$SherpaModelInfoCopyWithImpl(this._self, this._then);

  final SherpaModelInfo _self;
  final $Res Function(SherpaModelInfo) _then;

/// Create a copy of SherpaModelInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? catalogEntry = null,Object? isDownloaded = null,Object? localPath = freezed,}) {
  return _then(SherpaModelInfo(
catalogEntry: null == catalogEntry ? _self.catalogEntry : catalogEntry // ignore: cast_nullable_to_non_nullable
as SherpaModelCatalogEntry,isDownloaded: null == isDownloaded ? _self.isDownloaded : isDownloaded // ignore: cast_nullable_to_non_nullable
as bool,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SherpaModelInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SherpaModelCatalogEntryCopyWith<$Res> get catalogEntry {
  
  return $SherpaModelCatalogEntryCopyWith<$Res>(_self.catalogEntry, (value) {
    return _then(_self.copyWith(catalogEntry: value));
  });
}
}


/// Adds pattern-matching-related methods to [SherpaModelInfo].
extension SherpaModelInfoPatterns on SherpaModelInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SherpaModelInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SherpaModelInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SherpaModelInfo value)  $default,){
final _that = this;
switch (_that) {
case _SherpaModelInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SherpaModelInfo value)?  $default,){
final _that = this;
switch (_that) {
case _SherpaModelInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SherpaModelCatalogEntry catalogEntry,  bool isDownloaded,  String? localPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SherpaModelInfo() when $default != null:
return $default(_that.catalogEntry,_that.isDownloaded,_that.localPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SherpaModelCatalogEntry catalogEntry,  bool isDownloaded,  String? localPath)  $default,) {final _that = this;
switch (_that) {
case _SherpaModelInfo():
return $default(_that.catalogEntry,_that.isDownloaded,_that.localPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SherpaModelCatalogEntry catalogEntry,  bool isDownloaded,  String? localPath)?  $default,) {final _that = this;
switch (_that) {
case _SherpaModelInfo() when $default != null:
return $default(_that.catalogEntry,_that.isDownloaded,_that.localPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SherpaModelInfo implements SherpaModelInfo {
  const _SherpaModelInfo({required this.catalogEntry, this.isDownloaded = false, this.localPath});
  factory _SherpaModelInfo.fromJson(Map<String, dynamic> json) => _$SherpaModelInfoFromJson(json);

/// The catalog entry for this model.
@override final  SherpaModelCatalogEntry catalogEntry;
/// Whether the model archive has been downloaded and extracted.
@override@JsonKey() final  bool isDownloaded;
/// Local filesystem path to the extracted model directory.
/// Non-null only when [isDownloaded] is true.
@override final  String? localPath;

/// Create a copy of SherpaModelInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SherpaModelInfoCopyWith<_SherpaModelInfo> get copyWith => __$SherpaModelInfoCopyWithImpl<_SherpaModelInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SherpaModelInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SherpaModelInfo&&(identical(other.catalogEntry, catalogEntry) || other.catalogEntry == catalogEntry)&&(identical(other.isDownloaded, isDownloaded) || other.isDownloaded == isDownloaded)&&(identical(other.localPath, localPath) || other.localPath == localPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,catalogEntry,isDownloaded,localPath);
}

@override
String toString() {
    return 'SherpaModelInfo(catalogEntry: $catalogEntry, isDownloaded: $isDownloaded, localPath: $localPath)';
}


}

/// @nodoc
abstract mixin class _$SherpaModelInfoCopyWith<$Res> implements $SherpaModelInfoCopyWith<$Res> {
  factory _$SherpaModelInfoCopyWith(_SherpaModelInfo value, $Res Function(_SherpaModelInfo) _then) = __$SherpaModelInfoCopyWithImpl;
@override @useResult
$Res call({
 SherpaModelCatalogEntry catalogEntry, bool isDownloaded, String? localPath
});


@override $SherpaModelCatalogEntryCopyWith<$Res> get catalogEntry;

}
/// @nodoc
class __$SherpaModelInfoCopyWithImpl<$Res>
    implements _$SherpaModelInfoCopyWith<$Res> {
  __$SherpaModelInfoCopyWithImpl(this._self, this._then);

  final _SherpaModelInfo _self;
  final $Res Function(_SherpaModelInfo) _then;

/// Create a copy of SherpaModelInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? catalogEntry = null,Object? isDownloaded = null,Object? localPath = freezed,}) {
  return _then(_SherpaModelInfo(
catalogEntry: null == catalogEntry ? _self.catalogEntry : catalogEntry // ignore: cast_nullable_to_non_nullable
as SherpaModelCatalogEntry,isDownloaded: null == isDownloaded ? _self.isDownloaded : isDownloaded // ignore: cast_nullable_to_non_nullable
as bool,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SherpaModelInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SherpaModelCatalogEntryCopyWith<$Res> get catalogEntry {
  
  return $SherpaModelCatalogEntryCopyWith<$Res>(_self.catalogEntry, (value) {
    return _then(_self.copyWith(catalogEntry: value));
  });
}
}

// dart format on
