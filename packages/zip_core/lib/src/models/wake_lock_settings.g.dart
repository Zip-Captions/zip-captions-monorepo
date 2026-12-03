// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wake_lock_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WakeLockSettings _$WakeLockSettingsFromJson(Map<String, dynamic> json) =>
    _WakeLockSettings(
      enabled: json['enabled'] as bool? ?? true,
      releaseOnPause: json['releaseOnPause'] as bool? ?? true,
    );

Map<String, dynamic> _$WakeLockSettingsToJson(_WakeLockSettings instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'releaseOnPause': instance.releaseOnPause,
    };
