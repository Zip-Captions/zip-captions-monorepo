// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sherpa_model_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SherpaModelInfo _$SherpaModelInfoFromJson(Map<String, dynamic> json) =>
    _SherpaModelInfo(
      catalogEntry: SherpaModelCatalogEntry.fromJson(
        json['catalogEntry'] as Map<String, dynamic>,
      ),
      isDownloaded: json['isDownloaded'] as bool? ?? false,
      localPath: json['localPath'] as String?,
    );

Map<String, dynamic> _$SherpaModelInfoToJson(_SherpaModelInfo instance) =>
    <String, dynamic>{
      'catalogEntry': instance.catalogEntry,
      'isDownloaded': instance.isDownloaded,
      'localPath': instance.localPath,
    };
