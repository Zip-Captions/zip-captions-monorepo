// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'selection_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SelectionResult {

 SelectionOutcome get outcome; ReasonKind get reason;/// The model used, offered or blocked, when there is one.
 String? get modelId;/// The model's tag for the session language (BR7.2).
 String? get languageTag; List<RecoveryAction> get actions;
/// Create a copy of SelectionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectionResultCopyWith<SelectionResult> get copyWith => _$SelectionResultCopyWithImpl<SelectionResult>(this as SelectionResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SelectionResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectionResult&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.languageTag, _this.languageTag) || other.languageTag == _this.languageTag)&&const DeepCollectionEquality().equals(other.actions, _this.actions));
}


@override
int get hashCode {
  final _this = this as SelectionResult;
  return Object.hash(runtimeType,_this.outcome,_this.reason,_this.modelId,_this.languageTag,const DeepCollectionEquality().hash(_this.actions));
}

@override
String toString() {
  final _this = this as SelectionResult;
  return 'SelectionResult(outcome: ${_this.outcome}, reason: ${_this.reason}, modelId: ${_this.modelId}, languageTag: ${_this.languageTag}, actions: ${_this.actions})';
}


}

/// @nodoc
abstract mixin class $SelectionResultCopyWith<$Res>  {
  factory $SelectionResultCopyWith(SelectionResult value, $Res Function(SelectionResult) _then) = _$SelectionResultCopyWithImpl;
@useResult
$Res call({
 SelectionOutcome outcome, ReasonKind reason, String? modelId, String? languageTag, List<RecoveryAction> actions
});




}
/// @nodoc
class _$SelectionResultCopyWithImpl<$Res>
    implements $SelectionResultCopyWith<$Res> {
  _$SelectionResultCopyWithImpl(this._self, this._then);

  final SelectionResult _self;
  final $Res Function(SelectionResult) _then;

/// Create a copy of SelectionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? outcome = null,Object? reason = null,Object? modelId = freezed,Object? languageTag = freezed,Object? actions = null,}) {
  return _then(SelectionResult(
outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as SelectionOutcome,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as ReasonKind,modelId: freezed == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String?,languageTag: freezed == languageTag ? _self.languageTag : languageTag // ignore: cast_nullable_to_non_nullable
as String?,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as List<RecoveryAction>,
  ));
}

}


/// Adds pattern-matching-related methods to [SelectionResult].
extension SelectionResultPatterns on SelectionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SelectionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SelectionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SelectionResult value)  $default,){
final _that = this;
switch (_that) {
case _SelectionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SelectionResult value)?  $default,){
final _that = this;
switch (_that) {
case _SelectionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SelectionOutcome outcome,  ReasonKind reason,  String? modelId,  String? languageTag,  List<RecoveryAction> actions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SelectionResult() when $default != null:
return $default(_that.outcome,_that.reason,_that.modelId,_that.languageTag,_that.actions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SelectionOutcome outcome,  ReasonKind reason,  String? modelId,  String? languageTag,  List<RecoveryAction> actions)  $default,) {final _that = this;
switch (_that) {
case _SelectionResult():
return $default(_that.outcome,_that.reason,_that.modelId,_that.languageTag,_that.actions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SelectionOutcome outcome,  ReasonKind reason,  String? modelId,  String? languageTag,  List<RecoveryAction> actions)?  $default,) {final _that = this;
switch (_that) {
case _SelectionResult() when $default != null:
return $default(_that.outcome,_that.reason,_that.modelId,_that.languageTag,_that.actions);case _:
  return null;

}
}

}

/// @nodoc


class _SelectionResult extends SelectionResult {
  const _SelectionResult({required this.outcome, required this.reason, this.modelId, this.languageTag,  List<RecoveryAction> actions = const <RecoveryAction>[]}): _actions = actions,super._();
  

@override final  SelectionOutcome outcome;
@override final  ReasonKind reason;
/// The model used, offered or blocked, when there is one.
@override final  String? modelId;
/// The model's tag for the session language (BR7.2).
@override final  String? languageTag;
 final  List<RecoveryAction> _actions;
@override@JsonKey() List<RecoveryAction> get actions {
  if (_actions is EqualUnmodifiableListView) return _actions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_actions);
}


/// Create a copy of SelectionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectionResultCopyWith<_SelectionResult> get copyWith => __$SelectionResultCopyWithImpl<_SelectionResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectionResult&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.languageTag, languageTag) || other.languageTag == languageTag)&&const DeepCollectionEquality().equals(other.actions, _actions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,outcome,reason,modelId,languageTag,const DeepCollectionEquality().hash(_actions));
}

@override
String toString() {
    return 'SelectionResult(outcome: $outcome, reason: $reason, modelId: $modelId, languageTag: $languageTag, actions: $actions)';
}


}

/// @nodoc
abstract mixin class _$SelectionResultCopyWith<$Res> implements $SelectionResultCopyWith<$Res> {
  factory _$SelectionResultCopyWith(_SelectionResult value, $Res Function(_SelectionResult) _then) = __$SelectionResultCopyWithImpl;
@override @useResult
$Res call({
 SelectionOutcome outcome, ReasonKind reason, String? modelId, String? languageTag, List<RecoveryAction> actions
});




}
/// @nodoc
class __$SelectionResultCopyWithImpl<$Res>
    implements _$SelectionResultCopyWith<$Res> {
  __$SelectionResultCopyWithImpl(this._self, this._then);

  final _SelectionResult _self;
  final $Res Function(_SelectionResult) _then;

/// Create a copy of SelectionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? outcome = null,Object? reason = null,Object? modelId = freezed,Object? languageTag = freezed,Object? actions = null,}) {
  return _then(_SelectionResult(
outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as SelectionOutcome,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as ReasonKind,modelId: freezed == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String?,languageTag: freezed == languageTag ? _self.languageTag : languageTag // ignore: cast_nullable_to_non_nullable
as String?,actions: null == actions ? _self._actions : actions // ignore: cast_nullable_to_non_nullable
as List<RecoveryAction>,
  ));
}


}

// dart format on
