// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceFormState {

 CategoryData? get selectedCategory; LocationData? get selectedLocation; bool get isLoading; String? get errorMessage; bool get isSuccess;
/// Create a copy of DeviceFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceFormStateCopyWith<DeviceFormState> get copyWith => _$DeviceFormStateCopyWithImpl<DeviceFormState>(this as DeviceFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceFormState&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.selectedLocation, selectedLocation) || other.selectedLocation == selectedLocation)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isSuccess, isSuccess) || other.isSuccess == isSuccess));
}


@override
int get hashCode => Object.hash(runtimeType,selectedCategory,selectedLocation,isLoading,errorMessage,isSuccess);

@override
String toString() {
  return 'DeviceFormState(selectedCategory: $selectedCategory, selectedLocation: $selectedLocation, isLoading: $isLoading, errorMessage: $errorMessage, isSuccess: $isSuccess)';
}


}

/// @nodoc
abstract mixin class $DeviceFormStateCopyWith<$Res>  {
  factory $DeviceFormStateCopyWith(DeviceFormState value, $Res Function(DeviceFormState) _then) = _$DeviceFormStateCopyWithImpl;
@useResult
$Res call({
 CategoryData? selectedCategory, LocationData? selectedLocation, bool isLoading, String? errorMessage, bool isSuccess
});




}
/// @nodoc
class _$DeviceFormStateCopyWithImpl<$Res>
    implements $DeviceFormStateCopyWith<$Res> {
  _$DeviceFormStateCopyWithImpl(this._self, this._then);

  final DeviceFormState _self;
  final $Res Function(DeviceFormState) _then;

/// Create a copy of DeviceFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedCategory = freezed,Object? selectedLocation = freezed,Object? isLoading = null,Object? errorMessage = freezed,Object? isSuccess = null,}) {
  return _then(_self.copyWith(
selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as CategoryData?,selectedLocation: freezed == selectedLocation ? _self.selectedLocation : selectedLocation // ignore: cast_nullable_to_non_nullable
as LocationData?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isSuccess: null == isSuccess ? _self.isSuccess : isSuccess // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceFormState].
extension DeviceFormStatePatterns on DeviceFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceFormState value)  $default,){
final _that = this;
switch (_that) {
case _DeviceFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceFormState value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CategoryData? selectedCategory,  LocationData? selectedLocation,  bool isLoading,  String? errorMessage,  bool isSuccess)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceFormState() when $default != null:
return $default(_that.selectedCategory,_that.selectedLocation,_that.isLoading,_that.errorMessage,_that.isSuccess);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CategoryData? selectedCategory,  LocationData? selectedLocation,  bool isLoading,  String? errorMessage,  bool isSuccess)  $default,) {final _that = this;
switch (_that) {
case _DeviceFormState():
return $default(_that.selectedCategory,_that.selectedLocation,_that.isLoading,_that.errorMessage,_that.isSuccess);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CategoryData? selectedCategory,  LocationData? selectedLocation,  bool isLoading,  String? errorMessage,  bool isSuccess)?  $default,) {final _that = this;
switch (_that) {
case _DeviceFormState() when $default != null:
return $default(_that.selectedCategory,_that.selectedLocation,_that.isLoading,_that.errorMessage,_that.isSuccess);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceFormState implements DeviceFormState {
  const _DeviceFormState({this.selectedCategory, this.selectedLocation, this.isLoading = false, this.errorMessage, this.isSuccess = false});
  

@override final  CategoryData? selectedCategory;
@override final  LocationData? selectedLocation;
@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;
@override@JsonKey() final  bool isSuccess;

/// Create a copy of DeviceFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceFormStateCopyWith<_DeviceFormState> get copyWith => __$DeviceFormStateCopyWithImpl<_DeviceFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceFormState&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.selectedLocation, selectedLocation) || other.selectedLocation == selectedLocation)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isSuccess, isSuccess) || other.isSuccess == isSuccess));
}


@override
int get hashCode => Object.hash(runtimeType,selectedCategory,selectedLocation,isLoading,errorMessage,isSuccess);

@override
String toString() {
  return 'DeviceFormState(selectedCategory: $selectedCategory, selectedLocation: $selectedLocation, isLoading: $isLoading, errorMessage: $errorMessage, isSuccess: $isSuccess)';
}


}

/// @nodoc
abstract mixin class _$DeviceFormStateCopyWith<$Res> implements $DeviceFormStateCopyWith<$Res> {
  factory _$DeviceFormStateCopyWith(_DeviceFormState value, $Res Function(_DeviceFormState) _then) = __$DeviceFormStateCopyWithImpl;
@override @useResult
$Res call({
 CategoryData? selectedCategory, LocationData? selectedLocation, bool isLoading, String? errorMessage, bool isSuccess
});




}
/// @nodoc
class __$DeviceFormStateCopyWithImpl<$Res>
    implements _$DeviceFormStateCopyWith<$Res> {
  __$DeviceFormStateCopyWithImpl(this._self, this._then);

  final _DeviceFormState _self;
  final $Res Function(_DeviceFormState) _then;

/// Create a copy of DeviceFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedCategory = freezed,Object? selectedLocation = freezed,Object? isLoading = null,Object? errorMessage = freezed,Object? isSuccess = null,}) {
  return _then(_DeviceFormState(
selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as CategoryData?,selectedLocation: freezed == selectedLocation ? _self.selectedLocation : selectedLocation // ignore: cast_nullable_to_non_nullable
as LocationData?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isSuccess: null == isSuccess ? _self.isSuccess : isSuccess // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
