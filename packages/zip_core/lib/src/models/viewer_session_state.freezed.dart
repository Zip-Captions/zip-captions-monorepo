// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'viewer_session_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ViewerSessionState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ViewerSessionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ViewerSessionState()';
}


}

/// @nodoc
class $ViewerSessionStateCopyWith<$Res>  {
$ViewerSessionStateCopyWith(ViewerSessionState _, $Res Function(ViewerSessionState) __);
}


/// Adds pattern-matching-related methods to [ViewerSessionState].
extension ViewerSessionStatePatterns on ViewerSessionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ViewerIdleState value)?  idle,TResult Function( ResolvingState value)?  resolving,TResult Function( ConnectingState value)?  connecting,TResult Function( LiveViewState value)?  liveView,TResult Function( ViewerReconnectingState value)?  reconnecting,TResult Function( NotBroadcastingState value)?  notBroadcasting,TResult Function( EndedState value)?  ended,TResult Function( FullState value)?  full,TResult Function( CannotConnectState value)?  cannotConnect,TResult Function( InvalidInputState value)?  invalidInput,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ViewerIdleState() when idle != null:
return idle(_that);case ResolvingState() when resolving != null:
return resolving(_that);case ConnectingState() when connecting != null:
return connecting(_that);case LiveViewState() when liveView != null:
return liveView(_that);case ViewerReconnectingState() when reconnecting != null:
return reconnecting(_that);case NotBroadcastingState() when notBroadcasting != null:
return notBroadcasting(_that);case EndedState() when ended != null:
return ended(_that);case FullState() when full != null:
return full(_that);case CannotConnectState() when cannotConnect != null:
return cannotConnect(_that);case InvalidInputState() when invalidInput != null:
return invalidInput(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ViewerIdleState value)  idle,required TResult Function( ResolvingState value)  resolving,required TResult Function( ConnectingState value)  connecting,required TResult Function( LiveViewState value)  liveView,required TResult Function( ViewerReconnectingState value)  reconnecting,required TResult Function( NotBroadcastingState value)  notBroadcasting,required TResult Function( EndedState value)  ended,required TResult Function( FullState value)  full,required TResult Function( CannotConnectState value)  cannotConnect,required TResult Function( InvalidInputState value)  invalidInput,}){
final _that = this;
switch (_that) {
case ViewerIdleState():
return idle(_that);case ResolvingState():
return resolving(_that);case ConnectingState():
return connecting(_that);case LiveViewState():
return liveView(_that);case ViewerReconnectingState():
return reconnecting(_that);case NotBroadcastingState():
return notBroadcasting(_that);case EndedState():
return ended(_that);case FullState():
return full(_that);case CannotConnectState():
return cannotConnect(_that);case InvalidInputState():
return invalidInput(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ViewerIdleState value)?  idle,TResult? Function( ResolvingState value)?  resolving,TResult? Function( ConnectingState value)?  connecting,TResult? Function( LiveViewState value)?  liveView,TResult? Function( ViewerReconnectingState value)?  reconnecting,TResult? Function( NotBroadcastingState value)?  notBroadcasting,TResult? Function( EndedState value)?  ended,TResult? Function( FullState value)?  full,TResult? Function( CannotConnectState value)?  cannotConnect,TResult? Function( InvalidInputState value)?  invalidInput,}){
final _that = this;
switch (_that) {
case ViewerIdleState() when idle != null:
return idle(_that);case ResolvingState() when resolving != null:
return resolving(_that);case ConnectingState() when connecting != null:
return connecting(_that);case LiveViewState() when liveView != null:
return liveView(_that);case ViewerReconnectingState() when reconnecting != null:
return reconnecting(_that);case NotBroadcastingState() when notBroadcasting != null:
return notBroadcasting(_that);case EndedState() when ended != null:
return ended(_that);case FullState() when full != null:
return full(_that);case CannotConnectState() when cannotConnect != null:
return cannotConnect(_that);case InvalidInputState() when invalidInput != null:
return invalidInput(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  resolving,TResult Function()?  connecting,TResult Function( CaptionActivity captionActivity,  ConnectionType connectionType)?  liveView,TResult Function()?  reconnecting,TResult Function()?  notBroadcasting,TResult Function()?  ended,TResult Function()?  full,TResult Function( ConnectFailure reason)?  cannotConnect,TResult Function()?  invalidInput,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ViewerIdleState() when idle != null:
return idle();case ResolvingState() when resolving != null:
return resolving();case ConnectingState() when connecting != null:
return connecting();case LiveViewState() when liveView != null:
return liveView(_that.captionActivity,_that.connectionType);case ViewerReconnectingState() when reconnecting != null:
return reconnecting();case NotBroadcastingState() when notBroadcasting != null:
return notBroadcasting();case EndedState() when ended != null:
return ended();case FullState() when full != null:
return full();case CannotConnectState() when cannotConnect != null:
return cannotConnect(_that.reason);case InvalidInputState() when invalidInput != null:
return invalidInput();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  resolving,required TResult Function()  connecting,required TResult Function( CaptionActivity captionActivity,  ConnectionType connectionType)  liveView,required TResult Function()  reconnecting,required TResult Function()  notBroadcasting,required TResult Function()  ended,required TResult Function()  full,required TResult Function( ConnectFailure reason)  cannotConnect,required TResult Function()  invalidInput,}) {final _that = this;
switch (_that) {
case ViewerIdleState():
return idle();case ResolvingState():
return resolving();case ConnectingState():
return connecting();case LiveViewState():
return liveView(_that.captionActivity,_that.connectionType);case ViewerReconnectingState():
return reconnecting();case NotBroadcastingState():
return notBroadcasting();case EndedState():
return ended();case FullState():
return full();case CannotConnectState():
return cannotConnect(_that.reason);case InvalidInputState():
return invalidInput();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  resolving,TResult? Function()?  connecting,TResult? Function( CaptionActivity captionActivity,  ConnectionType connectionType)?  liveView,TResult? Function()?  reconnecting,TResult? Function()?  notBroadcasting,TResult? Function()?  ended,TResult? Function()?  full,TResult? Function( ConnectFailure reason)?  cannotConnect,TResult? Function()?  invalidInput,}) {final _that = this;
switch (_that) {
case ViewerIdleState() when idle != null:
return idle();case ResolvingState() when resolving != null:
return resolving();case ConnectingState() when connecting != null:
return connecting();case LiveViewState() when liveView != null:
return liveView(_that.captionActivity,_that.connectionType);case ViewerReconnectingState() when reconnecting != null:
return reconnecting();case NotBroadcastingState() when notBroadcasting != null:
return notBroadcasting();case EndedState() when ended != null:
return ended();case FullState() when full != null:
return full();case CannotConnectState() when cannotConnect != null:
return cannotConnect(_that.reason);case InvalidInputState() when invalidInput != null:
return invalidInput();case _:
  return null;

}
}

}

/// @nodoc


class ViewerIdleState implements ViewerSessionState {
  const ViewerIdleState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ViewerIdleState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ViewerSessionState.idle()';
}


}




/// @nodoc


class ResolvingState implements ViewerSessionState {
  const ResolvingState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResolvingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ViewerSessionState.resolving()';
}


}




/// @nodoc


class ConnectingState implements ViewerSessionState {
  const ConnectingState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ViewerSessionState.connecting()';
}


}




/// @nodoc


class LiveViewState implements ViewerSessionState {
  const LiveViewState({required this.captionActivity, required this.connectionType});
  

 final  CaptionActivity captionActivity;
 final  ConnectionType connectionType;

/// Create a copy of ViewerSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveViewStateCopyWith<LiveViewState> get copyWith => _$LiveViewStateCopyWithImpl<LiveViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveViewState&&(identical(other.captionActivity, captionActivity) || other.captionActivity == captionActivity)&&(identical(other.connectionType, connectionType) || other.connectionType == connectionType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,captionActivity,connectionType);
}

@override
String toString() {
    return 'ViewerSessionState.liveView(captionActivity: $captionActivity, connectionType: $connectionType)';
}


}

/// @nodoc
abstract mixin class $LiveViewStateCopyWith<$Res> implements $ViewerSessionStateCopyWith<$Res> {
  factory $LiveViewStateCopyWith(LiveViewState value, $Res Function(LiveViewState) _then) = _$LiveViewStateCopyWithImpl;
@useResult
$Res call({
 CaptionActivity captionActivity, ConnectionType connectionType
});




}
/// @nodoc
class _$LiveViewStateCopyWithImpl<$Res>
    implements $LiveViewStateCopyWith<$Res> {
  _$LiveViewStateCopyWithImpl(this._self, this._then);

  final LiveViewState _self;
  final $Res Function(LiveViewState) _then;

/// Create a copy of ViewerSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? captionActivity = null,Object? connectionType = null,}) {
  return _then(LiveViewState(
captionActivity: null == captionActivity ? _self.captionActivity : captionActivity // ignore: cast_nullable_to_non_nullable
as CaptionActivity,connectionType: null == connectionType ? _self.connectionType : connectionType // ignore: cast_nullable_to_non_nullable
as ConnectionType,
  ));
}


}

/// @nodoc


class ViewerReconnectingState implements ViewerSessionState {
  const ViewerReconnectingState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ViewerReconnectingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ViewerSessionState.reconnecting()';
}


}




/// @nodoc


class NotBroadcastingState implements ViewerSessionState {
  const NotBroadcastingState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotBroadcastingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ViewerSessionState.notBroadcasting()';
}


}




/// @nodoc


class EndedState implements ViewerSessionState {
  const EndedState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EndedState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ViewerSessionState.ended()';
}


}




/// @nodoc


class FullState implements ViewerSessionState {
  const FullState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FullState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ViewerSessionState.full()';
}


}




/// @nodoc


class CannotConnectState implements ViewerSessionState {
  const CannotConnectState(this.reason);
  

 final  ConnectFailure reason;

/// Create a copy of ViewerSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CannotConnectStateCopyWith<CannotConnectState> get copyWith => _$CannotConnectStateCopyWithImpl<CannotConnectState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CannotConnectState&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'ViewerSessionState.cannotConnect(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $CannotConnectStateCopyWith<$Res> implements $ViewerSessionStateCopyWith<$Res> {
  factory $CannotConnectStateCopyWith(CannotConnectState value, $Res Function(CannotConnectState) _then) = _$CannotConnectStateCopyWithImpl;
@useResult
$Res call({
 ConnectFailure reason
});




}
/// @nodoc
class _$CannotConnectStateCopyWithImpl<$Res>
    implements $CannotConnectStateCopyWith<$Res> {
  _$CannotConnectStateCopyWithImpl(this._self, this._then);

  final CannotConnectState _self;
  final $Res Function(CannotConnectState) _then;

/// Create a copy of ViewerSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(CannotConnectState(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as ConnectFailure,
  ));
}


}

/// @nodoc


class InvalidInputState implements ViewerSessionState {
  const InvalidInputState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidInputState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ViewerSessionState.invalidInput()';
}


}




// dart format on
