// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'repository_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RepositoryEvent {

 String get corruptFilePath;
/// Create a copy of RepositoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RepositoryEventCopyWith<RepositoryEvent> get copyWith => _$RepositoryEventCopyWithImpl<RepositoryEvent>(this as RepositoryEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RepositoryEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RepositoryEvent&&(identical(other.corruptFilePath, _this.corruptFilePath) || other.corruptFilePath == _this.corruptFilePath));
}


@override
int get hashCode {
  final _this = this as RepositoryEvent;
  return Object.hash(runtimeType,_this.corruptFilePath);
}

@override
String toString() {
  final _this = this as RepositoryEvent;
  return 'RepositoryEvent(corruptFilePath: ${_this.corruptFilePath})';
}


}

/// @nodoc
abstract mixin class $RepositoryEventCopyWith<$Res>  {
  factory $RepositoryEventCopyWith(RepositoryEvent value, $Res Function(RepositoryEvent) _then) = _$RepositoryEventCopyWithImpl;
@useResult
$Res call({
 String corruptFilePath
});




}
/// @nodoc
class _$RepositoryEventCopyWithImpl<$Res>
    implements $RepositoryEventCopyWith<$Res> {
  _$RepositoryEventCopyWithImpl(this._self, this._then);

  final RepositoryEvent _self;
  final $Res Function(RepositoryEvent) _then;

/// Create a copy of RepositoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? corruptFilePath = null,}) {
  return _then(RepositoryEvent.corruption(
corruptFilePath: null == corruptFilePath ? _self.corruptFilePath : corruptFilePath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RepositoryEvent].
extension RepositoryEventPatterns on RepositoryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CorruptionEvent value)?  corruption,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CorruptionEvent() when corruption != null:
return corruption(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CorruptionEvent value)  corruption,}){
final _that = this;
switch (_that) {
case CorruptionEvent():
return corruption(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CorruptionEvent value)?  corruption,}){
final _that = this;
switch (_that) {
case CorruptionEvent() when corruption != null:
return corruption(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String corruptFilePath)?  corruption,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CorruptionEvent() when corruption != null:
return corruption(_that.corruptFilePath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String corruptFilePath)  corruption,}) {final _that = this;
switch (_that) {
case CorruptionEvent():
return corruption(_that.corruptFilePath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String corruptFilePath)?  corruption,}) {final _that = this;
switch (_that) {
case CorruptionEvent() when corruption != null:
return corruption(_that.corruptFilePath);case _:
  return null;

}
}

}

/// @nodoc


class CorruptionEvent implements RepositoryEvent {
  const CorruptionEvent({required this.corruptFilePath});
  

@override final  String corruptFilePath;

/// Create a copy of RepositoryEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorruptionEventCopyWith<CorruptionEvent> get copyWith => _$CorruptionEventCopyWithImpl<CorruptionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CorruptionEvent&&(identical(other.corruptFilePath, corruptFilePath) || other.corruptFilePath == corruptFilePath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,corruptFilePath);
}

@override
String toString() {
    return 'RepositoryEvent.corruption(corruptFilePath: $corruptFilePath)';
}


}

/// @nodoc
abstract mixin class $CorruptionEventCopyWith<$Res> implements $RepositoryEventCopyWith<$Res> {
  factory $CorruptionEventCopyWith(CorruptionEvent value, $Res Function(CorruptionEvent) _then) = _$CorruptionEventCopyWithImpl;
@override @useResult
$Res call({
 String corruptFilePath
});




}
/// @nodoc
class _$CorruptionEventCopyWithImpl<$Res>
    implements $CorruptionEventCopyWith<$Res> {
  _$CorruptionEventCopyWithImpl(this._self, this._then);

  final CorruptionEvent _self;
  final $Res Function(CorruptionEvent) _then;

/// Create a copy of RepositoryEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? corruptFilePath = null,}) {
  return _then(CorruptionEvent(
corruptFilePath: null == corruptFilePath ? _self.corruptFilePath : corruptFilePath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
