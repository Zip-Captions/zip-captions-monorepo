// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'engine_choice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EngineChoice {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineChoice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EngineChoice()';
}


}

/// @nodoc
class $EngineChoiceCopyWith<$Res>  {
$EngineChoiceCopyWith(EngineChoice _, $Res Function(EngineChoice) __);
}


/// Adds pattern-matching-related methods to [EngineChoice].
extension EngineChoicePatterns on EngineChoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AutomaticEngine value)?  automatic,TResult Function( DeviceEngine value)?  device,TResult Function( LocalEngine value)?  local,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AutomaticEngine() when automatic != null:
return automatic(_that);case DeviceEngine() when device != null:
return device(_that);case LocalEngine() when local != null:
return local(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AutomaticEngine value)  automatic,required TResult Function( DeviceEngine value)  device,required TResult Function( LocalEngine value)  local,}){
final _that = this;
switch (_that) {
case AutomaticEngine():
return automatic(_that);case DeviceEngine():
return device(_that);case LocalEngine():
return local(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AutomaticEngine value)?  automatic,TResult? Function( DeviceEngine value)?  device,TResult? Function( LocalEngine value)?  local,}){
final _that = this;
switch (_that) {
case AutomaticEngine() when automatic != null:
return automatic(_that);case DeviceEngine() when device != null:
return device(_that);case LocalEngine() when local != null:
return local(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  automatic,TResult Function()?  device,TResult Function( String modelId)?  local,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AutomaticEngine() when automatic != null:
return automatic();case DeviceEngine() when device != null:
return device();case LocalEngine() when local != null:
return local(_that.modelId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  automatic,required TResult Function()  device,required TResult Function( String modelId)  local,}) {final _that = this;
switch (_that) {
case AutomaticEngine():
return automatic();case DeviceEngine():
return device();case LocalEngine():
return local(_that.modelId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  automatic,TResult? Function()?  device,TResult? Function( String modelId)?  local,}) {final _that = this;
switch (_that) {
case AutomaticEngine() when automatic != null:
return automatic();case DeviceEngine() when device != null:
return device();case LocalEngine() when local != null:
return local(_that.modelId);case _:
  return null;

}
}

}

/// @nodoc


class AutomaticEngine extends EngineChoice {
  const AutomaticEngine(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AutomaticEngine);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EngineChoice.automatic()';
}


}




/// @nodoc


class DeviceEngine extends EngineChoice {
  const DeviceEngine(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceEngine);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EngineChoice.device()';
}


}




/// @nodoc


class LocalEngine extends EngineChoice {
  const LocalEngine(this.modelId): super._();
  

 final  String modelId;

/// Create a copy of EngineChoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalEngineCopyWith<LocalEngine> get copyWith => _$LocalEngineCopyWithImpl<LocalEngine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalEngine&&(identical(other.modelId, modelId) || other.modelId == modelId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,modelId);
}

@override
String toString() {
    return 'EngineChoice.local(modelId: $modelId)';
}


}

/// @nodoc
abstract mixin class $LocalEngineCopyWith<$Res> implements $EngineChoiceCopyWith<$Res> {
  factory $LocalEngineCopyWith(LocalEngine value, $Res Function(LocalEngine) _then) = _$LocalEngineCopyWithImpl;
@useResult
$Res call({
 String modelId
});




}
/// @nodoc
class _$LocalEngineCopyWithImpl<$Res>
    implements $LocalEngineCopyWith<$Res> {
  _$LocalEngineCopyWithImpl(this._self, this._then);

  final LocalEngine _self;
  final $Res Function(LocalEngine) _then;

/// Create a copy of EngineChoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? modelId = null,}) {
  return _then(LocalEngine(
null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
