// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_input_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioInputConfig _$AudioInputConfigFromJson(Map<String, dynamic> json) =>
    _AudioInputConfig(
      deviceId: json['deviceId'] as String,
      name: json['name'] as String,
      label: json['label'] as String? ?? '',
      colorIndex: (json['colorIndex'] as num?)?.toInt() ?? 0,
      captureDeviceId: json['captureDeviceId'] as String?,
    );

Map<String, dynamic> _$AudioInputConfigToJson(_AudioInputConfig instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'name': instance.name,
      'label': instance.label,
      'colorIndex': instance.colorIndex,
      'captureDeviceId': instance.captureDeviceId,
    };
