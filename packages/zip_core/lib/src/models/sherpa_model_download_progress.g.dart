// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sherpa_model_download_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SherpaModelDownloadProgress _$SherpaModelDownloadProgressFromJson(
  Map<String, dynamic> json,
) => _SherpaModelDownloadProgress(
  modelId: json['modelId'] as String,
  downloadedBytes: (json['downloadedBytes'] as num).toInt(),
  totalBytes: (json['totalBytes'] as num).toInt(),
);

Map<String, dynamic> _$SherpaModelDownloadProgressToJson(
  _SherpaModelDownloadProgress instance,
) => <String, dynamic>{
  'modelId': instance.modelId,
  'downloadedBytes': instance.downloadedBytes,
  'totalBytes': instance.totalBytes,
};
