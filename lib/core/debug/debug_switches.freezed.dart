// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'debug_switches.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DebugSwitches {

 bool get failNextLoad; bool get failNextSave; bool get emptyNextLoad;
/// Create a copy of DebugSwitches
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugSwitchesCopyWith<DebugSwitches> get copyWith => _$DebugSwitchesCopyWithImpl<DebugSwitches>(this as DebugSwitches, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DebugSwitches;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugSwitches&&(identical(other.failNextLoad, _this.failNextLoad) || other.failNextLoad == _this.failNextLoad)&&(identical(other.failNextSave, _this.failNextSave) || other.failNextSave == _this.failNextSave)&&(identical(other.emptyNextLoad, _this.emptyNextLoad) || other.emptyNextLoad == _this.emptyNextLoad));
}


@override
int get hashCode {
  final _this = this as DebugSwitches;
  return Object.hash(runtimeType,_this.failNextLoad,_this.failNextSave,_this.emptyNextLoad);
}

@override
String toString() {
  final _this = this as DebugSwitches;
  return 'DebugSwitches(failNextLoad: ${_this.failNextLoad}, failNextSave: ${_this.failNextSave}, emptyNextLoad: ${_this.emptyNextLoad})';
}


}

/// @nodoc
abstract mixin class $DebugSwitchesCopyWith<$Res>  {
  factory $DebugSwitchesCopyWith(DebugSwitches value, $Res Function(DebugSwitches) _then) = _$DebugSwitchesCopyWithImpl;
@useResult
$Res call({
 bool failNextLoad, bool failNextSave, bool emptyNextLoad
});




}
/// @nodoc
class _$DebugSwitchesCopyWithImpl<$Res>
    implements $DebugSwitchesCopyWith<$Res> {
  _$DebugSwitchesCopyWithImpl(this._self, this._then);

  final DebugSwitches _self;
  final $Res Function(DebugSwitches) _then;

/// Create a copy of DebugSwitches
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoad = null,Object? failNextSave = null,Object? emptyNextLoad = null,}) {
  return _then(DebugSwitches(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,emptyNextLoad: null == emptyNextLoad ? _self.emptyNextLoad : emptyNextLoad // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugSwitches].
extension DebugSwitchesPatterns on DebugSwitches {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugSwitches value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugSwitches() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugSwitches value)  $default,){
final _that = this;
switch (_that) {
case _DebugSwitches():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugSwitches value)?  $default,){
final _that = this;
switch (_that) {
case _DebugSwitches() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave,  bool emptyNextLoad)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugSwitches() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyNextLoad);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave,  bool emptyNextLoad)  $default,) {final _that = this;
switch (_that) {
case _DebugSwitches():
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyNextLoad);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoad,  bool failNextSave,  bool emptyNextLoad)?  $default,) {final _that = this;
switch (_that) {
case _DebugSwitches() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyNextLoad);case _:
  return null;

}
}

}

/// @nodoc


class _DebugSwitches implements DebugSwitches {
  const _DebugSwitches({this.failNextLoad = false, this.failNextSave = false, this.emptyNextLoad = false});
  

@override@JsonKey() final  bool failNextLoad;
@override@JsonKey() final  bool failNextSave;
@override@JsonKey() final  bool emptyNextLoad;

/// Create a copy of DebugSwitches
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugSwitchesCopyWith<_DebugSwitches> get copyWith => __$DebugSwitchesCopyWithImpl<_DebugSwitches>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugSwitches&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave)&&(identical(other.emptyNextLoad, emptyNextLoad) || other.emptyNextLoad == emptyNextLoad));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failNextLoad,failNextSave,emptyNextLoad);
}

@override
String toString() {
    return 'DebugSwitches(failNextLoad: $failNextLoad, failNextSave: $failNextSave, emptyNextLoad: $emptyNextLoad)';
}


}

/// @nodoc
abstract mixin class _$DebugSwitchesCopyWith<$Res> implements $DebugSwitchesCopyWith<$Res> {
  factory _$DebugSwitchesCopyWith(_DebugSwitches value, $Res Function(_DebugSwitches) _then) = __$DebugSwitchesCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoad, bool failNextSave, bool emptyNextLoad
});




}
/// @nodoc
class __$DebugSwitchesCopyWithImpl<$Res>
    implements _$DebugSwitchesCopyWith<$Res> {
  __$DebugSwitchesCopyWithImpl(this._self, this._then);

  final _DebugSwitches _self;
  final $Res Function(_DebugSwitches) _then;

/// Create a copy of DebugSwitches
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoad = null,Object? failNextSave = null,Object? emptyNextLoad = null,}) {
  return _then(_DebugSwitches(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,emptyNextLoad: null == emptyNextLoad ? _self.emptyNextLoad : emptyNextLoad // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
