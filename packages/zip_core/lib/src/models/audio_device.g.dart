// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioDevice _$AudioDeviceFromJson(Map<String, dynamic> json) => _AudioDevice(
  deviceId: json['deviceId'] as String,
  name: json['name'] as String,
  isDefault: json['isDefault'] as bool? ?? false,
);

Map<String, dynamic> _$AudioDeviceToJson(_AudioDevice instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'name': instance.name,
      'isDefault': instance.isDefault,
    };
