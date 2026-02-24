// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceState {

 List<DeviceModel> get devices; List<DeviceModel> get allDevices; DeviceModel? get device; List<CategoryModel> get categories; int get selectedCardIndex; bool get showLocation; RequestState get getDevicesState; RequestState get getCategoriesState; RequestState get createDeviceState; RequestState get deleteDeviceState; RequestState get updateDeviceState; RequestState get getDeviceState; String? get errorMessageDevices; String? get errorMessageCategories; String? get errorMessageCreateDevice; String? get errorMessageDeleteDevice; String? get errorMessageUpdateDevice; String? get errorMessageGetDevice; String? get selectedCategoryName; String? get selectedCategoryId;
/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceStateCopyWith<DeviceState> get copyWith => _$DeviceStateCopyWithImpl<DeviceState>(this as DeviceState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceState&&const DeepCollectionEquality().equals(other.devices, devices)&&const DeepCollectionEquality().equals(other.allDevices, allDevices)&&(identical(other.device, device) || other.device == device)&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.selectedCardIndex, selectedCardIndex) || other.selectedCardIndex == selectedCardIndex)&&(identical(other.showLocation, showLocation) || other.showLocation == showLocation)&&(identical(other.getDevicesState, getDevicesState) || other.getDevicesState == getDevicesState)&&(identical(other.getCategoriesState, getCategoriesState) || other.getCategoriesState == getCategoriesState)&&(identical(other.createDeviceState, createDeviceState) || other.createDeviceState == createDeviceState)&&(identical(other.deleteDeviceState, deleteDeviceState) || other.deleteDeviceState == deleteDeviceState)&&(identical(other.updateDeviceState, updateDeviceState) || other.updateDeviceState == updateDeviceState)&&(identical(other.getDeviceState, getDeviceState) || other.getDeviceState == getDeviceState)&&(identical(other.errorMessageDevices, errorMessageDevices) || other.errorMessageDevices == errorMessageDevices)&&(identical(other.errorMessageCategories, errorMessageCategories) || other.errorMessageCategories == errorMessageCategories)&&(identical(other.errorMessageCreateDevice, errorMessageCreateDevice) || other.errorMessageCreateDevice == errorMessageCreateDevice)&&(identical(other.errorMessageDeleteDevice, errorMessageDeleteDevice) || other.errorMessageDeleteDevice == errorMessageDeleteDevice)&&(identical(other.errorMessageUpdateDevice, errorMessageUpdateDevice) || other.errorMessageUpdateDevice == errorMessageUpdateDevice)&&(identical(other.errorMessageGetDevice, errorMessageGetDevice) || other.errorMessageGetDevice == errorMessageGetDevice)&&(identical(other.selectedCategoryName, selectedCategoryName) || other.selectedCategoryName == selectedCategoryName)&&(identical(other.selectedCategoryId, selectedCategoryId) || other.selectedCategoryId == selectedCategoryId));
}


@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(devices),const DeepCollectionEquality().hash(allDevices),device,const DeepCollectionEquality().hash(categories),selectedCardIndex,showLocation,getDevicesState,getCategoriesState,createDeviceState,deleteDeviceState,updateDeviceState,getDeviceState,errorMessageDevices,errorMessageCategories,errorMessageCreateDevice,errorMessageDeleteDevice,errorMessageUpdateDevice,errorMessageGetDevice,selectedCategoryName,selectedCategoryId]);

@override
String toString() {
  return 'DeviceState(devices: $devices, allDevices: $allDevices, device: $device, categories: $categories, selectedCardIndex: $selectedCardIndex, showLocation: $showLocation, getDevicesState: $getDevicesState, getCategoriesState: $getCategoriesState, createDeviceState: $createDeviceState, deleteDeviceState: $deleteDeviceState, updateDeviceState: $updateDeviceState, getDeviceState: $getDeviceState, errorMessageDevices: $errorMessageDevices, errorMessageCategories: $errorMessageCategories, errorMessageCreateDevice: $errorMessageCreateDevice, errorMessageDeleteDevice: $errorMessageDeleteDevice, errorMessageUpdateDevice: $errorMessageUpdateDevice, errorMessageGetDevice: $errorMessageGetDevice, selectedCategoryName: $selectedCategoryName, selectedCategoryId: $selectedCategoryId)';
}


}

/// @nodoc
abstract mixin class $DeviceStateCopyWith<$Res>  {
  factory $DeviceStateCopyWith(DeviceState value, $Res Function(DeviceState) _then) = _$DeviceStateCopyWithImpl;
@useResult
$Res call({
 List<DeviceModel> devices, List<DeviceModel> allDevices, DeviceModel? device, List<CategoryModel> categories, int selectedCardIndex, bool showLocation, RequestState getDevicesState, RequestState getCategoriesState, RequestState createDeviceState, RequestState deleteDeviceState, RequestState updateDeviceState, RequestState getDeviceState, String? errorMessageDevices, String? errorMessageCategories, String? errorMessageCreateDevice, String? errorMessageDeleteDevice, String? errorMessageUpdateDevice, String? errorMessageGetDevice, String? selectedCategoryName, String? selectedCategoryId
});




}
/// @nodoc
class _$DeviceStateCopyWithImpl<$Res>
    implements $DeviceStateCopyWith<$Res> {
  _$DeviceStateCopyWithImpl(this._self, this._then);

  final DeviceState _self;
  final $Res Function(DeviceState) _then;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? devices = null,Object? allDevices = null,Object? device = freezed,Object? categories = null,Object? selectedCardIndex = null,Object? showLocation = null,Object? getDevicesState = null,Object? getCategoriesState = null,Object? createDeviceState = null,Object? deleteDeviceState = null,Object? updateDeviceState = null,Object? getDeviceState = null,Object? errorMessageDevices = freezed,Object? errorMessageCategories = freezed,Object? errorMessageCreateDevice = freezed,Object? errorMessageDeleteDevice = freezed,Object? errorMessageUpdateDevice = freezed,Object? errorMessageGetDevice = freezed,Object? selectedCategoryName = freezed,Object? selectedCategoryId = freezed,}) {
  return _then(_self.copyWith(
devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as List<DeviceModel>,allDevices: null == allDevices ? _self.allDevices : allDevices // ignore: cast_nullable_to_non_nullable
as List<DeviceModel>,device: freezed == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as DeviceModel?,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryModel>,selectedCardIndex: null == selectedCardIndex ? _self.selectedCardIndex : selectedCardIndex // ignore: cast_nullable_to_non_nullable
as int,showLocation: null == showLocation ? _self.showLocation : showLocation // ignore: cast_nullable_to_non_nullable
as bool,getDevicesState: null == getDevicesState ? _self.getDevicesState : getDevicesState // ignore: cast_nullable_to_non_nullable
as RequestState,getCategoriesState: null == getCategoriesState ? _self.getCategoriesState : getCategoriesState // ignore: cast_nullable_to_non_nullable
as RequestState,createDeviceState: null == createDeviceState ? _self.createDeviceState : createDeviceState // ignore: cast_nullable_to_non_nullable
as RequestState,deleteDeviceState: null == deleteDeviceState ? _self.deleteDeviceState : deleteDeviceState // ignore: cast_nullable_to_non_nullable
as RequestState,updateDeviceState: null == updateDeviceState ? _self.updateDeviceState : updateDeviceState // ignore: cast_nullable_to_non_nullable
as RequestState,getDeviceState: null == getDeviceState ? _self.getDeviceState : getDeviceState // ignore: cast_nullable_to_non_nullable
as RequestState,errorMessageDevices: freezed == errorMessageDevices ? _self.errorMessageDevices : errorMessageDevices // ignore: cast_nullable_to_non_nullable
as String?,errorMessageCategories: freezed == errorMessageCategories ? _self.errorMessageCategories : errorMessageCategories // ignore: cast_nullable_to_non_nullable
as String?,errorMessageCreateDevice: freezed == errorMessageCreateDevice ? _self.errorMessageCreateDevice : errorMessageCreateDevice // ignore: cast_nullable_to_non_nullable
as String?,errorMessageDeleteDevice: freezed == errorMessageDeleteDevice ? _self.errorMessageDeleteDevice : errorMessageDeleteDevice // ignore: cast_nullable_to_non_nullable
as String?,errorMessageUpdateDevice: freezed == errorMessageUpdateDevice ? _self.errorMessageUpdateDevice : errorMessageUpdateDevice // ignore: cast_nullable_to_non_nullable
as String?,errorMessageGetDevice: freezed == errorMessageGetDevice ? _self.errorMessageGetDevice : errorMessageGetDevice // ignore: cast_nullable_to_non_nullable
as String?,selectedCategoryName: freezed == selectedCategoryName ? _self.selectedCategoryName : selectedCategoryName // ignore: cast_nullable_to_non_nullable
as String?,selectedCategoryId: freezed == selectedCategoryId ? _self.selectedCategoryId : selectedCategoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceState].
extension DeviceStatePatterns on DeviceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceState value)  $default,){
final _that = this;
switch (_that) {
case _DeviceState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceState value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DeviceModel> devices,  List<DeviceModel> allDevices,  DeviceModel? device,  List<CategoryModel> categories,  int selectedCardIndex,  bool showLocation,  RequestState getDevicesState,  RequestState getCategoriesState,  RequestState createDeviceState,  RequestState deleteDeviceState,  RequestState updateDeviceState,  RequestState getDeviceState,  String? errorMessageDevices,  String? errorMessageCategories,  String? errorMessageCreateDevice,  String? errorMessageDeleteDevice,  String? errorMessageUpdateDevice,  String? errorMessageGetDevice,  String? selectedCategoryName,  String? selectedCategoryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceState() when $default != null:
return $default(_that.devices,_that.allDevices,_that.device,_that.categories,_that.selectedCardIndex,_that.showLocation,_that.getDevicesState,_that.getCategoriesState,_that.createDeviceState,_that.deleteDeviceState,_that.updateDeviceState,_that.getDeviceState,_that.errorMessageDevices,_that.errorMessageCategories,_that.errorMessageCreateDevice,_that.errorMessageDeleteDevice,_that.errorMessageUpdateDevice,_that.errorMessageGetDevice,_that.selectedCategoryName,_that.selectedCategoryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DeviceModel> devices,  List<DeviceModel> allDevices,  DeviceModel? device,  List<CategoryModel> categories,  int selectedCardIndex,  bool showLocation,  RequestState getDevicesState,  RequestState getCategoriesState,  RequestState createDeviceState,  RequestState deleteDeviceState,  RequestState updateDeviceState,  RequestState getDeviceState,  String? errorMessageDevices,  String? errorMessageCategories,  String? errorMessageCreateDevice,  String? errorMessageDeleteDevice,  String? errorMessageUpdateDevice,  String? errorMessageGetDevice,  String? selectedCategoryName,  String? selectedCategoryId)  $default,) {final _that = this;
switch (_that) {
case _DeviceState():
return $default(_that.devices,_that.allDevices,_that.device,_that.categories,_that.selectedCardIndex,_that.showLocation,_that.getDevicesState,_that.getCategoriesState,_that.createDeviceState,_that.deleteDeviceState,_that.updateDeviceState,_that.getDeviceState,_that.errorMessageDevices,_that.errorMessageCategories,_that.errorMessageCreateDevice,_that.errorMessageDeleteDevice,_that.errorMessageUpdateDevice,_that.errorMessageGetDevice,_that.selectedCategoryName,_that.selectedCategoryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DeviceModel> devices,  List<DeviceModel> allDevices,  DeviceModel? device,  List<CategoryModel> categories,  int selectedCardIndex,  bool showLocation,  RequestState getDevicesState,  RequestState getCategoriesState,  RequestState createDeviceState,  RequestState deleteDeviceState,  RequestState updateDeviceState,  RequestState getDeviceState,  String? errorMessageDevices,  String? errorMessageCategories,  String? errorMessageCreateDevice,  String? errorMessageDeleteDevice,  String? errorMessageUpdateDevice,  String? errorMessageGetDevice,  String? selectedCategoryName,  String? selectedCategoryId)?  $default,) {final _that = this;
switch (_that) {
case _DeviceState() when $default != null:
return $default(_that.devices,_that.allDevices,_that.device,_that.categories,_that.selectedCardIndex,_that.showLocation,_that.getDevicesState,_that.getCategoriesState,_that.createDeviceState,_that.deleteDeviceState,_that.updateDeviceState,_that.getDeviceState,_that.errorMessageDevices,_that.errorMessageCategories,_that.errorMessageCreateDevice,_that.errorMessageDeleteDevice,_that.errorMessageUpdateDevice,_that.errorMessageGetDevice,_that.selectedCategoryName,_that.selectedCategoryId);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceState implements DeviceState {
  const _DeviceState({final  List<DeviceModel> devices = const [], final  List<DeviceModel> allDevices = const [], this.device, final  List<CategoryModel> categories = const [], this.selectedCardIndex = 0, this.showLocation = true, this.getDevicesState = RequestState.initial, this.getCategoriesState = RequestState.initial, this.createDeviceState = RequestState.initial, this.deleteDeviceState = RequestState.initial, this.updateDeviceState = RequestState.initial, this.getDeviceState = RequestState.initial, this.errorMessageDevices, this.errorMessageCategories, this.errorMessageCreateDevice, this.errorMessageDeleteDevice, this.errorMessageUpdateDevice, this.errorMessageGetDevice, this.selectedCategoryName, this.selectedCategoryId}): _devices = devices,_allDevices = allDevices,_categories = categories;
  

 final  List<DeviceModel> _devices;
@override@JsonKey() List<DeviceModel> get devices {
  if (_devices is EqualUnmodifiableListView) return _devices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_devices);
}

 final  List<DeviceModel> _allDevices;
@override@JsonKey() List<DeviceModel> get allDevices {
  if (_allDevices is EqualUnmodifiableListView) return _allDevices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allDevices);
}

@override final  DeviceModel? device;
 final  List<CategoryModel> _categories;
@override@JsonKey() List<CategoryModel> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override@JsonKey() final  int selectedCardIndex;
@override@JsonKey() final  bool showLocation;
@override@JsonKey() final  RequestState getDevicesState;
@override@JsonKey() final  RequestState getCategoriesState;
@override@JsonKey() final  RequestState createDeviceState;
@override@JsonKey() final  RequestState deleteDeviceState;
@override@JsonKey() final  RequestState updateDeviceState;
@override@JsonKey() final  RequestState getDeviceState;
@override final  String? errorMessageDevices;
@override final  String? errorMessageCategories;
@override final  String? errorMessageCreateDevice;
@override final  String? errorMessageDeleteDevice;
@override final  String? errorMessageUpdateDevice;
@override final  String? errorMessageGetDevice;
@override final  String? selectedCategoryName;
@override final  String? selectedCategoryId;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceStateCopyWith<_DeviceState> get copyWith => __$DeviceStateCopyWithImpl<_DeviceState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceState&&const DeepCollectionEquality().equals(other._devices, _devices)&&const DeepCollectionEquality().equals(other._allDevices, _allDevices)&&(identical(other.device, device) || other.device == device)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.selectedCardIndex, selectedCardIndex) || other.selectedCardIndex == selectedCardIndex)&&(identical(other.showLocation, showLocation) || other.showLocation == showLocation)&&(identical(other.getDevicesState, getDevicesState) || other.getDevicesState == getDevicesState)&&(identical(other.getCategoriesState, getCategoriesState) || other.getCategoriesState == getCategoriesState)&&(identical(other.createDeviceState, createDeviceState) || other.createDeviceState == createDeviceState)&&(identical(other.deleteDeviceState, deleteDeviceState) || other.deleteDeviceState == deleteDeviceState)&&(identical(other.updateDeviceState, updateDeviceState) || other.updateDeviceState == updateDeviceState)&&(identical(other.getDeviceState, getDeviceState) || other.getDeviceState == getDeviceState)&&(identical(other.errorMessageDevices, errorMessageDevices) || other.errorMessageDevices == errorMessageDevices)&&(identical(other.errorMessageCategories, errorMessageCategories) || other.errorMessageCategories == errorMessageCategories)&&(identical(other.errorMessageCreateDevice, errorMessageCreateDevice) || other.errorMessageCreateDevice == errorMessageCreateDevice)&&(identical(other.errorMessageDeleteDevice, errorMessageDeleteDevice) || other.errorMessageDeleteDevice == errorMessageDeleteDevice)&&(identical(other.errorMessageUpdateDevice, errorMessageUpdateDevice) || other.errorMessageUpdateDevice == errorMessageUpdateDevice)&&(identical(other.errorMessageGetDevice, errorMessageGetDevice) || other.errorMessageGetDevice == errorMessageGetDevice)&&(identical(other.selectedCategoryName, selectedCategoryName) || other.selectedCategoryName == selectedCategoryName)&&(identical(other.selectedCategoryId, selectedCategoryId) || other.selectedCategoryId == selectedCategoryId));
}


@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_devices),const DeepCollectionEquality().hash(_allDevices),device,const DeepCollectionEquality().hash(_categories),selectedCardIndex,showLocation,getDevicesState,getCategoriesState,createDeviceState,deleteDeviceState,updateDeviceState,getDeviceState,errorMessageDevices,errorMessageCategories,errorMessageCreateDevice,errorMessageDeleteDevice,errorMessageUpdateDevice,errorMessageGetDevice,selectedCategoryName,selectedCategoryId]);

@override
String toString() {
  return 'DeviceState(devices: $devices, allDevices: $allDevices, device: $device, categories: $categories, selectedCardIndex: $selectedCardIndex, showLocation: $showLocation, getDevicesState: $getDevicesState, getCategoriesState: $getCategoriesState, createDeviceState: $createDeviceState, deleteDeviceState: $deleteDeviceState, updateDeviceState: $updateDeviceState, getDeviceState: $getDeviceState, errorMessageDevices: $errorMessageDevices, errorMessageCategories: $errorMessageCategories, errorMessageCreateDevice: $errorMessageCreateDevice, errorMessageDeleteDevice: $errorMessageDeleteDevice, errorMessageUpdateDevice: $errorMessageUpdateDevice, errorMessageGetDevice: $errorMessageGetDevice, selectedCategoryName: $selectedCategoryName, selectedCategoryId: $selectedCategoryId)';
}


}

/// @nodoc
abstract mixin class _$DeviceStateCopyWith<$Res> implements $DeviceStateCopyWith<$Res> {
  factory _$DeviceStateCopyWith(_DeviceState value, $Res Function(_DeviceState) _then) = __$DeviceStateCopyWithImpl;
@override @useResult
$Res call({
 List<DeviceModel> devices, List<DeviceModel> allDevices, DeviceModel? device, List<CategoryModel> categories, int selectedCardIndex, bool showLocation, RequestState getDevicesState, RequestState getCategoriesState, RequestState createDeviceState, RequestState deleteDeviceState, RequestState updateDeviceState, RequestState getDeviceState, String? errorMessageDevices, String? errorMessageCategories, String? errorMessageCreateDevice, String? errorMessageDeleteDevice, String? errorMessageUpdateDevice, String? errorMessageGetDevice, String? selectedCategoryName, String? selectedCategoryId
});




}
/// @nodoc
class __$DeviceStateCopyWithImpl<$Res>
    implements _$DeviceStateCopyWith<$Res> {
  __$DeviceStateCopyWithImpl(this._self, this._then);

  final _DeviceState _self;
  final $Res Function(_DeviceState) _then;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? devices = null,Object? allDevices = null,Object? device = freezed,Object? categories = null,Object? selectedCardIndex = null,Object? showLocation = null,Object? getDevicesState = null,Object? getCategoriesState = null,Object? createDeviceState = null,Object? deleteDeviceState = null,Object? updateDeviceState = null,Object? getDeviceState = null,Object? errorMessageDevices = freezed,Object? errorMessageCategories = freezed,Object? errorMessageCreateDevice = freezed,Object? errorMessageDeleteDevice = freezed,Object? errorMessageUpdateDevice = freezed,Object? errorMessageGetDevice = freezed,Object? selectedCategoryName = freezed,Object? selectedCategoryId = freezed,}) {
  return _then(_DeviceState(
devices: null == devices ? _self._devices : devices // ignore: cast_nullable_to_non_nullable
as List<DeviceModel>,allDevices: null == allDevices ? _self._allDevices : allDevices // ignore: cast_nullable_to_non_nullable
as List<DeviceModel>,device: freezed == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as DeviceModel?,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryModel>,selectedCardIndex: null == selectedCardIndex ? _self.selectedCardIndex : selectedCardIndex // ignore: cast_nullable_to_non_nullable
as int,showLocation: null == showLocation ? _self.showLocation : showLocation // ignore: cast_nullable_to_non_nullable
as bool,getDevicesState: null == getDevicesState ? _self.getDevicesState : getDevicesState // ignore: cast_nullable_to_non_nullable
as RequestState,getCategoriesState: null == getCategoriesState ? _self.getCategoriesState : getCategoriesState // ignore: cast_nullable_to_non_nullable
as RequestState,createDeviceState: null == createDeviceState ? _self.createDeviceState : createDeviceState // ignore: cast_nullable_to_non_nullable
as RequestState,deleteDeviceState: null == deleteDeviceState ? _self.deleteDeviceState : deleteDeviceState // ignore: cast_nullable_to_non_nullable
as RequestState,updateDeviceState: null == updateDeviceState ? _self.updateDeviceState : updateDeviceState // ignore: cast_nullable_to_non_nullable
as RequestState,getDeviceState: null == getDeviceState ? _self.getDeviceState : getDeviceState // ignore: cast_nullable_to_non_nullable
as RequestState,errorMessageDevices: freezed == errorMessageDevices ? _self.errorMessageDevices : errorMessageDevices // ignore: cast_nullable_to_non_nullable
as String?,errorMessageCategories: freezed == errorMessageCategories ? _self.errorMessageCategories : errorMessageCategories // ignore: cast_nullable_to_non_nullable
as String?,errorMessageCreateDevice: freezed == errorMessageCreateDevice ? _self.errorMessageCreateDevice : errorMessageCreateDevice // ignore: cast_nullable_to_non_nullable
as String?,errorMessageDeleteDevice: freezed == errorMessageDeleteDevice ? _self.errorMessageDeleteDevice : errorMessageDeleteDevice // ignore: cast_nullable_to_non_nullable
as String?,errorMessageUpdateDevice: freezed == errorMessageUpdateDevice ? _self.errorMessageUpdateDevice : errorMessageUpdateDevice // ignore: cast_nullable_to_non_nullable
as String?,errorMessageGetDevice: freezed == errorMessageGetDevice ? _self.errorMessageGetDevice : errorMessageGetDevice // ignore: cast_nullable_to_non_nullable
as String?,selectedCategoryName: freezed == selectedCategoryName ? _self.selectedCategoryName : selectedCategoryName // ignore: cast_nullable_to_non_nullable
as String?,selectedCategoryId: freezed == selectedCategoryId ? _self.selectedCategoryId : selectedCategoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
