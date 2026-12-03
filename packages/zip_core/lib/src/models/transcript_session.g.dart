// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transcript_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TranscriptSession _$TranscriptSessionFromJson(Map<String, dynamic> json) =>
    _TranscriptSession(
      sessionId: json['sessionId'] as String,
      date: DateTime.parse(json['date'] as String),
      durationMs: (json['durationMs'] as num).toInt(),
      segmentCount: (json['segmentCount'] as num).toInt(),
      title: json['title'] as String?,
    );

Map<String, dynamic> _$TranscriptSessionToJson(_TranscriptSession instance) =>
    <String, dynamic>{
      'sessionId': instance.sessionId,
      'date': instance.date.toIso8601String(),
      'durationMs': instance.durationMs,
      'segmentCount': instance.segmentCount,
      'title': instance.title,
    };
