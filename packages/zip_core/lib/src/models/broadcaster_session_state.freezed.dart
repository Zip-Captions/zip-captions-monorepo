// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'broadcaster_session_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BroadcasterSessionState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BroadcasterSessionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BroadcasterSessionState()';
}


}

/// @nodoc
class $BroadcasterSessionStateCopyWith<$Res>  {
$BroadcasterSessionStateCopyWith(BroadcasterSessionState _, $Res Function(BroadcasterSessionState) __);
}


/// Adds pattern-matching-related methods to [BroadcasterSessionState].
extension BroadcasterSessionStatePatterns on BroadcasterSessionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OfflineState value)?  offline,TResult Function( StartingState value)?  starting,TResult Function( LiveState value)?  live,TResult Function( EndingState value)?  ending,TResult Function( BroadcastFailedState value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OfflineState() when offline != null:
return offline(_that);case StartingState() when starting != null:
return starting(_that);case LiveState() when live != null:
return live(_that);case EndingState() when ending != null:
return ending(_that);case BroadcastFailedState() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OfflineState value)  offline,required TResult Function( StartingState value)  starting,required TResult Function( LiveState value)  live,required TResult Function( EndingState value)  ending,required TResult Function( BroadcastFailedState value)  failed,}){
final _that = this;
switch (_that) {
case OfflineState():
return offline(_that);case StartingState():
return starting(_that);case LiveState():
return live(_that);case EndingState():
return ending(_that);case BroadcastFailedState():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OfflineState value)?  offline,TResult? Function( StartingState value)?  starting,TResult? Function( LiveState value)?  live,TResult? Function( EndingState value)?  ending,TResult? Function( BroadcastFailedState value)?  failed,}){
final _that = this;
switch (_that) {
case OfflineState() when offline != null:
return offline(_that);case StartingState() when starting != null:
return starting(_that);case LiveState() when live != null:
return live(_that);case EndingState() when ending != null:
return ending(_that);case BroadcastFailedState() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  offline,TResult Function()?  starting,TResult Function( LiveBroadcast broadcast)?  live,TResult Function()?  ending,TResult Function( BroadcastFailure reason)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OfflineState() when offline != null:
return offline();case StartingState() when starting != null:
return starting();case LiveState() when live != null:
return live(_that.broadcast);case EndingState() when ending != null:
return ending();case BroadcastFailedState() when failed != null:
return failed(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  offline,required TResult Function()  starting,required TResult Function( LiveBroadcast broadcast)  live,required TResult Function()  ending,required TResult Function( BroadcastFailure reason)  failed,}) {final _that = this;
switch (_that) {
case OfflineState():
return offline();case StartingState():
return starting();case LiveState():
return live(_that.broadcast);case EndingState():
return ending();case BroadcastFailedState():
return failed(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  offline,TResult? Function()?  starting,TResult? Function( LiveBroadcast broadcast)?  live,TResult? Function()?  ending,TResult? Function( BroadcastFailure reason)?  failed,}) {final _that = this;
switch (_that) {
case OfflineState() when offline != null:
return offline();case StartingState() when starting != null:
return starting();case LiveState() when live != null:
return live(_that.broadcast);case EndingState() when ending != null:
return ending();case BroadcastFailedState() when failed != null:
return failed(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class OfflineState implements BroadcasterSessionState {
  const OfflineState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BroadcasterSessionState.offline()';
}


}




/// @nodoc


class StartingState implements BroadcasterSessionState {
  const StartingState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BroadcasterSessionState.starting()';
}


}




/// @nodoc


class LiveState implements BroadcasterSessionState {
  const LiveState(this.broadcast);
  

 final  LiveBroadcast broadcast;

/// Create a copy of BroadcasterSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveStateCopyWith<LiveState> get copyWith => _$LiveStateCopyWithImpl<LiveState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveState&&(identical(other.broadcast, broadcast) || other.broadcast == broadcast));
}


@override
int get hashCode {
    return Object.hash(runtimeType,broadcast);
}

@override
String toString() {
    return 'BroadcasterSessionState.live(broadcast: $broadcast)';
}


}

/// @nodoc
abstract mixin class $LiveStateCopyWith<$Res> implements $BroadcasterSessionStateCopyWith<$Res> {
  factory $LiveStateCopyWith(LiveState value, $Res Function(LiveState) _then) = _$LiveStateCopyWithImpl;
@useResult
$Res call({
 LiveBroadcast broadcast
});


$LiveBroadcastCopyWith<$Res> get broadcast;

}
/// @nodoc
class _$LiveStateCopyWithImpl<$Res>
    implements $LiveStateCopyWith<$Res> {
  _$LiveStateCopyWithImpl(this._self, this._then);

  final LiveState _self;
  final $Res Function(LiveState) _then;

/// Create a copy of BroadcasterSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? broadcast = null,}) {
  return _then(LiveState(
null == broadcast ? _self.broadcast : broadcast // ignore: cast_nullable_to_non_nullable
as LiveBroadcast,
  ));
}

/// Create a copy of BroadcasterSessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LiveBroadcastCopyWith<$Res> get broadcast {
  
  return $LiveBroadcastCopyWith<$Res>(_self.broadcast, (value) {
    return _then(_self.copyWith(broadcast: value));
  });
}
}

/// @nodoc


class EndingState implements BroadcasterSessionState {
  const EndingState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EndingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BroadcasterSessionState.ending()';
}


}




/// @nodoc


class BroadcastFailedState implements BroadcasterSessionState {
  const BroadcastFailedState(this.reason);
  

 final  BroadcastFailure reason;

/// Create a copy of BroadcasterSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BroadcastFailedStateCopyWith<BroadcastFailedState> get copyWith => _$BroadcastFailedStateCopyWithImpl<BroadcastFailedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BroadcastFailedState&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'BroadcasterSessionState.failed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $BroadcastFailedStateCopyWith<$Res> implements $BroadcasterSessionStateCopyWith<$Res> {
  factory $BroadcastFailedStateCopyWith(BroadcastFailedState value, $Res Function(BroadcastFailedState) _then) = _$BroadcastFailedStateCopyWithImpl;
@useResult
$Res call({
 BroadcastFailure reason
});




}
/// @nodoc
class _$BroadcastFailedStateCopyWithImpl<$Res>
    implements $BroadcastFailedStateCopyWith<$Res> {
  _$BroadcastFailedStateCopyWithImpl(this._self, this._then);

  final BroadcastFailedState _self;
  final $Res Function(BroadcastFailedState) _then;

/// Create a copy of BroadcasterSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(BroadcastFailedState(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as BroadcastFailure,
  ));
}


}

// dart format on
