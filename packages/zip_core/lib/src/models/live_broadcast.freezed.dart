// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live_broadcast.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LiveBroadcast {

/// The broadcaster's permanent broadcast id — identical across all of
/// this broadcaster's broadcasts.
 BroadcastId get broadcastId;/// The stable, shareable broadcast URL — always consistent with
/// [broadcastId] (`BroadcastLink.toUrl`).
 Uri get url;/// A fresh id per `goLive()` — never an account identifier.
 String get sessionId;/// The validated name from `BroadcastSettings` (Rule 7).
 String get sessionName;/// This broadcast's current caption activity — drives the
/// captions-inactive banner (FR-6.7).
 CaptionActivity get captionActivity;/// An exact mirror of `BroadcastTransport.viewers` — ack-confirmed
/// viewers only (`business-rules.md` Rule 11).
 List<ViewerConnectionInfo> get viewers;/// This broadcast's viewer capacity ceiling
/// (`defaultBroadcastLimits.maxViewers`).
 int get maxViewers;/// When this broadcast went live — stamped once, at `goLive()`'s F2-9
/// step, never reused across sessions (Functional Design Q3, approved
/// deviation from the fixed 7-field shape).
 DateTime get startedAt;
/// Create a copy of LiveBroadcast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveBroadcastCopyWith<LiveBroadcast> get copyWith => _$LiveBroadcastCopyWithImpl<LiveBroadcast>(this as LiveBroadcast, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LiveBroadcast;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveBroadcast&&(identical(other.broadcastId, _this.broadcastId) || other.broadcastId == _this.broadcastId)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.sessionName, _this.sessionName) || other.sessionName == _this.sessionName)&&(identical(other.captionActivity, _this.captionActivity) || other.captionActivity == _this.captionActivity)&&const DeepCollectionEquality().equals(other.viewers, _this.viewers)&&(identical(other.maxViewers, _this.maxViewers) || other.maxViewers == _this.maxViewers)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt));
}


@override
int get hashCode {
  final _this = this as LiveBroadcast;
  return Object.hash(runtimeType,_this.broadcastId,_this.url,_this.sessionId,_this.sessionName,_this.captionActivity,const DeepCollectionEquality().hash(_this.viewers),_this.maxViewers,_this.startedAt);
}

@override
String toString() {
  final _this = this as LiveBroadcast;
  return 'LiveBroadcast(broadcastId: ${_this.broadcastId}, url: ${_this.url}, sessionId: ${_this.sessionId}, sessionName: ${_this.sessionName}, captionActivity: ${_this.captionActivity}, viewers: ${_this.viewers}, maxViewers: ${_this.maxViewers}, startedAt: ${_this.startedAt})';
}


}

/// @nodoc
abstract mixin class $LiveBroadcastCopyWith<$Res>  {
  factory $LiveBroadcastCopyWith(LiveBroadcast value, $Res Function(LiveBroadcast) _then) = _$LiveBroadcastCopyWithImpl;
@useResult
$Res call({
 BroadcastId broadcastId, Uri url, String sessionId, String sessionName, CaptionActivity captionActivity, List<ViewerConnectionInfo> viewers, int maxViewers, DateTime startedAt
});




}
/// @nodoc
class _$LiveBroadcastCopyWithImpl<$Res>
    implements $LiveBroadcastCopyWith<$Res> {
  _$LiveBroadcastCopyWithImpl(this._self, this._then);

  final LiveBroadcast _self;
  final $Res Function(LiveBroadcast) _then;

/// Create a copy of LiveBroadcast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? broadcastId = null,Object? url = null,Object? sessionId = null,Object? sessionName = null,Object? captionActivity = null,Object? viewers = null,Object? maxViewers = null,Object? startedAt = null,}) {
  return _then(LiveBroadcast(
broadcastId: null == broadcastId ? _self.broadcastId : broadcastId // ignore: cast_nullable_to_non_nullable
as BroadcastId,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as Uri,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,sessionName: null == sessionName ? _self.sessionName : sessionName // ignore: cast_nullable_to_non_nullable
as String,captionActivity: null == captionActivity ? _self.captionActivity : captionActivity // ignore: cast_nullable_to_non_nullable
as CaptionActivity,viewers: null == viewers ? _self.viewers : viewers // ignore: cast_nullable_to_non_nullable
as List<ViewerConnectionInfo>,maxViewers: null == maxViewers ? _self.maxViewers : maxViewers // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LiveBroadcast].
extension LiveBroadcastPatterns on LiveBroadcast {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveBroadcast value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveBroadcast() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveBroadcast value)  $default,){
final _that = this;
switch (_that) {
case _LiveBroadcast():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveBroadcast value)?  $default,){
final _that = this;
switch (_that) {
case _LiveBroadcast() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BroadcastId broadcastId,  Uri url,  String sessionId,  String sessionName,  CaptionActivity captionActivity,  List<ViewerConnectionInfo> viewers,  int maxViewers,  DateTime startedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveBroadcast() when $default != null:
return $default(_that.broadcastId,_that.url,_that.sessionId,_that.sessionName,_that.captionActivity,_that.viewers,_that.maxViewers,_that.startedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BroadcastId broadcastId,  Uri url,  String sessionId,  String sessionName,  CaptionActivity captionActivity,  List<ViewerConnectionInfo> viewers,  int maxViewers,  DateTime startedAt)  $default,) {final _that = this;
switch (_that) {
case _LiveBroadcast():
return $default(_that.broadcastId,_that.url,_that.sessionId,_that.sessionName,_that.captionActivity,_that.viewers,_that.maxViewers,_that.startedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BroadcastId broadcastId,  Uri url,  String sessionId,  String sessionName,  CaptionActivity captionActivity,  List<ViewerConnectionInfo> viewers,  int maxViewers,  DateTime startedAt)?  $default,) {final _that = this;
switch (_that) {
case _LiveBroadcast() when $default != null:
return $default(_that.broadcastId,_that.url,_that.sessionId,_that.sessionName,_that.captionActivity,_that.viewers,_that.maxViewers,_that.startedAt);case _:
  return null;

}
}

}

/// @nodoc


class _LiveBroadcast implements LiveBroadcast {
  const _LiveBroadcast({required this.broadcastId, required this.url, required this.sessionId, required this.sessionName, required this.captionActivity, required  List<ViewerConnectionInfo> viewers, required this.maxViewers, required this.startedAt}): _viewers = viewers;
  

/// The broadcaster's permanent broadcast id — identical across all of
/// this broadcaster's broadcasts.
@override final  BroadcastId broadcastId;
/// The stable, shareable broadcast URL — always consistent with
/// [broadcastId] (`BroadcastLink.toUrl`).
@override final  Uri url;
/// A fresh id per `goLive()` — never an account identifier.
@override final  String sessionId;
/// The validated name from `BroadcastSettings` (Rule 7).
@override final  String sessionName;
/// This broadcast's current caption activity — drives the
/// captions-inactive banner (FR-6.7).
@override final  CaptionActivity captionActivity;
/// An exact mirror of `BroadcastTransport.viewers` — ack-confirmed
/// viewers only (`business-rules.md` Rule 11).
 final  List<ViewerConnectionInfo> _viewers;
/// An exact mirror of `BroadcastTransport.viewers` — ack-confirmed
/// viewers only (`business-rules.md` Rule 11).
@override List<ViewerConnectionInfo> get viewers {
  if (_viewers is EqualUnmodifiableListView) return _viewers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_viewers);
}

/// This broadcast's viewer capacity ceiling
/// (`defaultBroadcastLimits.maxViewers`).
@override final  int maxViewers;
/// When this broadcast went live — stamped once, at `goLive()`'s F2-9
/// step, never reused across sessions (Functional Design Q3, approved
/// deviation from the fixed 7-field shape).
@override final  DateTime startedAt;

/// Create a copy of LiveBroadcast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveBroadcastCopyWith<_LiveBroadcast> get copyWith => __$LiveBroadcastCopyWithImpl<_LiveBroadcast>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveBroadcast&&(identical(other.broadcastId, broadcastId) || other.broadcastId == broadcastId)&&(identical(other.url, url) || other.url == url)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.sessionName, sessionName) || other.sessionName == sessionName)&&(identical(other.captionActivity, captionActivity) || other.captionActivity == captionActivity)&&const DeepCollectionEquality().equals(other.viewers, _viewers)&&(identical(other.maxViewers, maxViewers) || other.maxViewers == maxViewers)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,broadcastId,url,sessionId,sessionName,captionActivity,const DeepCollectionEquality().hash(_viewers),maxViewers,startedAt);
}

@override
String toString() {
    return 'LiveBroadcast(broadcastId: $broadcastId, url: $url, sessionId: $sessionId, sessionName: $sessionName, captionActivity: $captionActivity, viewers: $viewers, maxViewers: $maxViewers, startedAt: $startedAt)';
}


}

/// @nodoc
abstract mixin class _$LiveBroadcastCopyWith<$Res> implements $LiveBroadcastCopyWith<$Res> {
  factory _$LiveBroadcastCopyWith(_LiveBroadcast value, $Res Function(_LiveBroadcast) _then) = __$LiveBroadcastCopyWithImpl;
@override @useResult
$Res call({
 BroadcastId broadcastId, Uri url, String sessionId, String sessionName, CaptionActivity captionActivity, List<ViewerConnectionInfo> viewers, int maxViewers, DateTime startedAt
});




}
/// @nodoc
class __$LiveBroadcastCopyWithImpl<$Res>
    implements _$LiveBroadcastCopyWith<$Res> {
  __$LiveBroadcastCopyWithImpl(this._self, this._then);

  final _LiveBroadcast _self;
  final $Res Function(_LiveBroadcast) _then;

/// Create a copy of LiveBroadcast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? broadcastId = null,Object? url = null,Object? sessionId = null,Object? sessionName = null,Object? captionActivity = null,Object? viewers = null,Object? maxViewers = null,Object? startedAt = null,}) {
  return _then(_LiveBroadcast(
broadcastId: null == broadcastId ? _self.broadcastId : broadcastId // ignore: cast_nullable_to_non_nullable
as BroadcastId,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as Uri,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,sessionName: null == sessionName ? _self.sessionName : sessionName // ignore: cast_nullable_to_non_nullable
as String,captionActivity: null == captionActivity ? _self.captionActivity : captionActivity // ignore: cast_nullable_to_non_nullable
as CaptionActivity,viewers: null == viewers ? _self._viewers : viewers // ignore: cast_nullable_to_non_nullable
as List<ViewerConnectionInfo>,maxViewers: null == maxViewers ? _self.maxViewers : maxViewers // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
