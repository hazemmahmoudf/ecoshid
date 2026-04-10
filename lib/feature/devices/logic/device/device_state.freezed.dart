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

// Lists
 List<DeviceModel> get allDevices; List<DeviceModel> get filteredDevices; List<CategoryData> get activeCategories; List<LocationData> get activeLocations; List<AnalyzeReadingModel?> get analyzeReadings;// Single Objects
 DeviceModel? get device; HealthModel? get health; String? get recommendation;// Filter Status
 String? get selectedCategoryId; String? get selectedLocationId; FilterType get filterType;// Request Statuses
 RequestState get getDevicesStatus; RequestState get getDeviceStatus; RequestState get createDeviceStatus; RequestState get deleteDeviceStatus; RequestState get updateDeviceStatus; RequestState get getDeviceRecommendationStatus; RequestState get getDeviceHealthStatus; Map<String, RequestState> get devicePowerStatusById; String? get loadingDeviceId;// Error Handling
 String? get errorMessage;
/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceStateCopyWith<DeviceState> get copyWith => _$DeviceStateCopyWithImpl<DeviceState>(this as DeviceState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceState&&const DeepCollectionEquality().equals(other.allDevices, allDevices)&&const DeepCollectionEquality().equals(other.filteredDevices, filteredDevices)&&const DeepCollectionEquality().equals(other.activeCategories, activeCategories)&&const DeepCollectionEquality().equals(other.activeLocations, activeLocations)&&const DeepCollectionEquality().equals(other.analyzeReadings, analyzeReadings)&&(identical(other.device, device) || other.device == device)&&(identical(other.health, health) || other.health == health)&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation)&&(identical(other.selectedCategoryId, selectedCategoryId) || other.selectedCategoryId == selectedCategoryId)&&(identical(other.selectedLocationId, selectedLocationId) || other.selectedLocationId == selectedLocationId)&&(identical(other.filterType, filterType) || other.filterType == filterType)&&(identical(other.getDevicesStatus, getDevicesStatus) || other.getDevicesStatus == getDevicesStatus)&&(identical(other.getDeviceStatus, getDeviceStatus) || other.getDeviceStatus == getDeviceStatus)&&(identical(other.createDeviceStatus, createDeviceStatus) || other.createDeviceStatus == createDeviceStatus)&&(identical(other.deleteDeviceStatus, deleteDeviceStatus) || other.deleteDeviceStatus == deleteDeviceStatus)&&(identical(other.updateDeviceStatus, updateDeviceStatus) || other.updateDeviceStatus == updateDeviceStatus)&&(identical(other.getDeviceRecommendationStatus, getDeviceRecommendationStatus) || other.getDeviceRecommendationStatus == getDeviceRecommendationStatus)&&(identical(other.getDeviceHealthStatus, getDeviceHealthStatus) || other.getDeviceHealthStatus == getDeviceHealthStatus)&&const DeepCollectionEquality().equals(other.devicePowerStatusById, devicePowerStatusById)&&(identical(other.loadingDeviceId, loadingDeviceId) || other.loadingDeviceId == loadingDeviceId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(allDevices),const DeepCollectionEquality().hash(filteredDevices),const DeepCollectionEquality().hash(activeCategories),const DeepCollectionEquality().hash(activeLocations),const DeepCollectionEquality().hash(analyzeReadings),device,health,recommendation,selectedCategoryId,selectedLocationId,filterType,getDevicesStatus,getDeviceStatus,createDeviceStatus,deleteDeviceStatus,updateDeviceStatus,getDeviceRecommendationStatus,getDeviceHealthStatus,const DeepCollectionEquality().hash(devicePowerStatusById),loadingDeviceId,errorMessage]);

@override
String toString() {
  return 'DeviceState(allDevices: $allDevices, filteredDevices: $filteredDevices, activeCategories: $activeCategories, activeLocations: $activeLocations, analyzeReadings: $analyzeReadings, device: $device, health: $health, recommendation: $recommendation, selectedCategoryId: $selectedCategoryId, selectedLocationId: $selectedLocationId, filterType: $filterType, getDevicesStatus: $getDevicesStatus, getDeviceStatus: $getDeviceStatus, createDeviceStatus: $createDeviceStatus, deleteDeviceStatus: $deleteDeviceStatus, updateDeviceStatus: $updateDeviceStatus, getDeviceRecommendationStatus: $getDeviceRecommendationStatus, getDeviceHealthStatus: $getDeviceHealthStatus, devicePowerStatusById: $devicePowerStatusById, loadingDeviceId: $loadingDeviceId, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $DeviceStateCopyWith<$Res>  {
  factory $DeviceStateCopyWith(DeviceState value, $Res Function(DeviceState) _then) = _$DeviceStateCopyWithImpl;
@useResult
$Res call({
 List<DeviceModel> allDevices, List<DeviceModel> filteredDevices, List<CategoryData> activeCategories, List<LocationData> activeLocations, List<AnalyzeReadingModel?> analyzeReadings, DeviceModel? device, HealthModel? health, String? recommendation, String? selectedCategoryId, String? selectedLocationId, FilterType filterType, RequestState getDevicesStatus, RequestState getDeviceStatus, RequestState createDeviceStatus, RequestState deleteDeviceStatus, RequestState updateDeviceStatus, RequestState getDeviceRecommendationStatus, RequestState getDeviceHealthStatus, Map<String, RequestState> devicePowerStatusById, String? loadingDeviceId, String? errorMessage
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
@pragma('vm:prefer-inline') @override $Res call({Object? allDevices = null,Object? filteredDevices = null,Object? activeCategories = null,Object? activeLocations = null,Object? analyzeReadings = null,Object? device = freezed,Object? health = freezed,Object? recommendation = freezed,Object? selectedCategoryId = freezed,Object? selectedLocationId = freezed,Object? filterType = null,Object? getDevicesStatus = null,Object? getDeviceStatus = null,Object? createDeviceStatus = null,Object? deleteDeviceStatus = null,Object? updateDeviceStatus = null,Object? getDeviceRecommendationStatus = null,Object? getDeviceHealthStatus = null,Object? devicePowerStatusById = null,Object? loadingDeviceId = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
allDevices: null == allDevices ? _self.allDevices : allDevices // ignore: cast_nullable_to_non_nullable
as List<DeviceModel>,filteredDevices: null == filteredDevices ? _self.filteredDevices : filteredDevices // ignore: cast_nullable_to_non_nullable
as List<DeviceModel>,activeCategories: null == activeCategories ? _self.activeCategories : activeCategories // ignore: cast_nullable_to_non_nullable
as List<CategoryData>,activeLocations: null == activeLocations ? _self.activeLocations : activeLocations // ignore: cast_nullable_to_non_nullable
as List<LocationData>,analyzeReadings: null == analyzeReadings ? _self.analyzeReadings : analyzeReadings // ignore: cast_nullable_to_non_nullable
as List<AnalyzeReadingModel?>,device: freezed == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as DeviceModel?,health: freezed == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as HealthModel?,recommendation: freezed == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as String?,selectedCategoryId: freezed == selectedCategoryId ? _self.selectedCategoryId : selectedCategoryId // ignore: cast_nullable_to_non_nullable
as String?,selectedLocationId: freezed == selectedLocationId ? _self.selectedLocationId : selectedLocationId // ignore: cast_nullable_to_non_nullable
as String?,filterType: null == filterType ? _self.filterType : filterType // ignore: cast_nullable_to_non_nullable
as FilterType,getDevicesStatus: null == getDevicesStatus ? _self.getDevicesStatus : getDevicesStatus // ignore: cast_nullable_to_non_nullable
as RequestState,getDeviceStatus: null == getDeviceStatus ? _self.getDeviceStatus : getDeviceStatus // ignore: cast_nullable_to_non_nullable
as RequestState,createDeviceStatus: null == createDeviceStatus ? _self.createDeviceStatus : createDeviceStatus // ignore: cast_nullable_to_non_nullable
as RequestState,deleteDeviceStatus: null == deleteDeviceStatus ? _self.deleteDeviceStatus : deleteDeviceStatus // ignore: cast_nullable_to_non_nullable
as RequestState,updateDeviceStatus: null == updateDeviceStatus ? _self.updateDeviceStatus : updateDeviceStatus // ignore: cast_nullable_to_non_nullable
as RequestState,getDeviceRecommendationStatus: null == getDeviceRecommendationStatus ? _self.getDeviceRecommendationStatus : getDeviceRecommendationStatus // ignore: cast_nullable_to_non_nullable
as RequestState,getDeviceHealthStatus: null == getDeviceHealthStatus ? _self.getDeviceHealthStatus : getDeviceHealthStatus // ignore: cast_nullable_to_non_nullable
as RequestState,devicePowerStatusById: null == devicePowerStatusById ? _self.devicePowerStatusById : devicePowerStatusById // ignore: cast_nullable_to_non_nullable
as Map<String, RequestState>,loadingDeviceId: freezed == loadingDeviceId ? _self.loadingDeviceId : loadingDeviceId // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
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
return $default(_that);}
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DeviceModel> allDevices,  List<DeviceModel> filteredDevices,  List<CategoryData> activeCategories,  List<LocationData> activeLocations,  List<AnalyzeReadingModel?> analyzeReadings,  DeviceModel? device,  HealthModel? health,  String? recommendation,  String? selectedCategoryId,  String? selectedLocationId,  FilterType filterType,  RequestState getDevicesStatus,  RequestState getDeviceStatus,  RequestState createDeviceStatus,  RequestState deleteDeviceStatus,  RequestState updateDeviceStatus,  RequestState getDeviceRecommendationStatus,  RequestState getDeviceHealthStatus,  Map<String, RequestState> devicePowerStatusById,  String? loadingDeviceId,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceState() when $default != null:
return $default(_that.allDevices,_that.filteredDevices,_that.activeCategories,_that.activeLocations,_that.analyzeReadings,_that.device,_that.health,_that.recommendation,_that.selectedCategoryId,_that.selectedLocationId,_that.filterType,_that.getDevicesStatus,_that.getDeviceStatus,_that.createDeviceStatus,_that.deleteDeviceStatus,_that.updateDeviceStatus,_that.getDeviceRecommendationStatus,_that.getDeviceHealthStatus,_that.devicePowerStatusById,_that.loadingDeviceId,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DeviceModel> allDevices,  List<DeviceModel> filteredDevices,  List<CategoryData> activeCategories,  List<LocationData> activeLocations,  List<AnalyzeReadingModel?> analyzeReadings,  DeviceModel? device,  HealthModel? health,  String? recommendation,  String? selectedCategoryId,  String? selectedLocationId,  FilterType filterType,  RequestState getDevicesStatus,  RequestState getDeviceStatus,  RequestState createDeviceStatus,  RequestState deleteDeviceStatus,  RequestState updateDeviceStatus,  RequestState getDeviceRecommendationStatus,  RequestState getDeviceHealthStatus,  Map<String, RequestState> devicePowerStatusById,  String? loadingDeviceId,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _DeviceState():
return $default(_that.allDevices,_that.filteredDevices,_that.activeCategories,_that.activeLocations,_that.analyzeReadings,_that.device,_that.health,_that.recommendation,_that.selectedCategoryId,_that.selectedLocationId,_that.filterType,_that.getDevicesStatus,_that.getDeviceStatus,_that.createDeviceStatus,_that.deleteDeviceStatus,_that.updateDeviceStatus,_that.getDeviceRecommendationStatus,_that.getDeviceHealthStatus,_that.devicePowerStatusById,_that.loadingDeviceId,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DeviceModel> allDevices,  List<DeviceModel> filteredDevices,  List<CategoryData> activeCategories,  List<LocationData> activeLocations,  List<AnalyzeReadingModel?> analyzeReadings,  DeviceModel? device,  HealthModel? health,  String? recommendation,  String? selectedCategoryId,  String? selectedLocationId,  FilterType filterType,  RequestState getDevicesStatus,  RequestState getDeviceStatus,  RequestState createDeviceStatus,  RequestState deleteDeviceStatus,  RequestState updateDeviceStatus,  RequestState getDeviceRecommendationStatus,  RequestState getDeviceHealthStatus,  Map<String, RequestState> devicePowerStatusById,  String? loadingDeviceId,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _DeviceState() when $default != null:
return $default(_that.allDevices,_that.filteredDevices,_that.activeCategories,_that.activeLocations,_that.analyzeReadings,_that.device,_that.health,_that.recommendation,_that.selectedCategoryId,_that.selectedLocationId,_that.filterType,_that.getDevicesStatus,_that.getDeviceStatus,_that.createDeviceStatus,_that.deleteDeviceStatus,_that.updateDeviceStatus,_that.getDeviceRecommendationStatus,_that.getDeviceHealthStatus,_that.devicePowerStatusById,_that.loadingDeviceId,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceState implements DeviceState {
  const _DeviceState({final  List<DeviceModel> allDevices = const [], final  List<DeviceModel> filteredDevices = const [], final  List<CategoryData> activeCategories = const [], final  List<LocationData> activeLocations = const [], final  List<AnalyzeReadingModel?> analyzeReadings = const [], this.device, this.health, this.recommendation, this.selectedCategoryId, this.selectedLocationId, this.filterType = FilterType.location, this.getDevicesStatus = RequestState.initial, this.getDeviceStatus = RequestState.initial, this.createDeviceStatus = RequestState.initial, this.deleteDeviceStatus = RequestState.initial, this.updateDeviceStatus = RequestState.initial, this.getDeviceRecommendationStatus = RequestState.initial, this.getDeviceHealthStatus = RequestState.initial, final  Map<String, RequestState> devicePowerStatusById = const {}, this.loadingDeviceId, this.errorMessage}): _allDevices = allDevices,_filteredDevices = filteredDevices,_activeCategories = activeCategories,_activeLocations = activeLocations,_analyzeReadings = analyzeReadings,_devicePowerStatusById = devicePowerStatusById;
  

// Lists
 final  List<DeviceModel> _allDevices;
// Lists
@override@JsonKey() List<DeviceModel> get allDevices {
  if (_allDevices is EqualUnmodifiableListView) return _allDevices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allDevices);
}

 final  List<DeviceModel> _filteredDevices;
@override@JsonKey() List<DeviceModel> get filteredDevices {
  if (_filteredDevices is EqualUnmodifiableListView) return _filteredDevices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredDevices);
}

 final  List<CategoryData> _activeCategories;
@override@JsonKey() List<CategoryData> get activeCategories {
  if (_activeCategories is EqualUnmodifiableListView) return _activeCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activeCategories);
}

 final  List<LocationData> _activeLocations;
@override@JsonKey() List<LocationData> get activeLocations {
  if (_activeLocations is EqualUnmodifiableListView) return _activeLocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activeLocations);
}

 final  List<AnalyzeReadingModel?> _analyzeReadings;
@override@JsonKey() List<AnalyzeReadingModel?> get analyzeReadings {
  if (_analyzeReadings is EqualUnmodifiableListView) return _analyzeReadings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_analyzeReadings);
}

// Single Objects
@override final  DeviceModel? device;
@override final  HealthModel? health;
@override final  String? recommendation;
// Filter Status
@override final  String? selectedCategoryId;
@override final  String? selectedLocationId;
@override@JsonKey() final  FilterType filterType;
// Request Statuses
@override@JsonKey() final  RequestState getDevicesStatus;
@override@JsonKey() final  RequestState getDeviceStatus;
@override@JsonKey() final  RequestState createDeviceStatus;
@override@JsonKey() final  RequestState deleteDeviceStatus;
@override@JsonKey() final  RequestState updateDeviceStatus;
@override@JsonKey() final  RequestState getDeviceRecommendationStatus;
@override@JsonKey() final  RequestState getDeviceHealthStatus;
 final  Map<String, RequestState> _devicePowerStatusById;
@override@JsonKey() Map<String, RequestState> get devicePowerStatusById {
  if (_devicePowerStatusById is EqualUnmodifiableMapView) return _devicePowerStatusById;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_devicePowerStatusById);
}

@override final  String? loadingDeviceId;
// Error Handling
@override final  String? errorMessage;

/// Create a copy of DeviceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceStateCopyWith<_DeviceState> get copyWith => __$DeviceStateCopyWithImpl<_DeviceState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceState&&const DeepCollectionEquality().equals(other._allDevices, _allDevices)&&const DeepCollectionEquality().equals(other._filteredDevices, _filteredDevices)&&const DeepCollectionEquality().equals(other._activeCategories, _activeCategories)&&const DeepCollectionEquality().equals(other._activeLocations, _activeLocations)&&const DeepCollectionEquality().equals(other._analyzeReadings, _analyzeReadings)&&(identical(other.device, device) || other.device == device)&&(identical(other.health, health) || other.health == health)&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation)&&(identical(other.selectedCategoryId, selectedCategoryId) || other.selectedCategoryId == selectedCategoryId)&&(identical(other.selectedLocationId, selectedLocationId) || other.selectedLocationId == selectedLocationId)&&(identical(other.filterType, filterType) || other.filterType == filterType)&&(identical(other.getDevicesStatus, getDevicesStatus) || other.getDevicesStatus == getDevicesStatus)&&(identical(other.getDeviceStatus, getDeviceStatus) || other.getDeviceStatus == getDeviceStatus)&&(identical(other.createDeviceStatus, createDeviceStatus) || other.createDeviceStatus == createDeviceStatus)&&(identical(other.deleteDeviceStatus, deleteDeviceStatus) || other.deleteDeviceStatus == deleteDeviceStatus)&&(identical(other.updateDeviceStatus, updateDeviceStatus) || other.updateDeviceStatus == updateDeviceStatus)&&(identical(other.getDeviceRecommendationStatus, getDeviceRecommendationStatus) || other.getDeviceRecommendationStatus == getDeviceRecommendationStatus)&&(identical(other.getDeviceHealthStatus, getDeviceHealthStatus) || other.getDeviceHealthStatus == getDeviceHealthStatus)&&const DeepCollectionEquality().equals(other._devicePowerStatusById, _devicePowerStatusById)&&(identical(other.loadingDeviceId, loadingDeviceId) || other.loadingDeviceId == loadingDeviceId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_allDevices),const DeepCollectionEquality().hash(_filteredDevices),const DeepCollectionEquality().hash(_activeCategories),const DeepCollectionEquality().hash(_activeLocations),const DeepCollectionEquality().hash(_analyzeReadings),device,health,recommendation,selectedCategoryId,selectedLocationId,filterType,getDevicesStatus,getDeviceStatus,createDeviceStatus,deleteDeviceStatus,updateDeviceStatus,getDeviceRecommendationStatus,getDeviceHealthStatus,const DeepCollectionEquality().hash(_devicePowerStatusById),loadingDeviceId,errorMessage]);

@override
String toString() {
  return 'DeviceState(allDevices: $allDevices, filteredDevices: $filteredDevices, activeCategories: $activeCategories, activeLocations: $activeLocations, analyzeReadings: $analyzeReadings, device: $device, health: $health, recommendation: $recommendation, selectedCategoryId: $selectedCategoryId, selectedLocationId: $selectedLocationId, filterType: $filterType, getDevicesStatus: $getDevicesStatus, getDeviceStatus: $getDeviceStatus, createDeviceStatus: $createDeviceStatus, deleteDeviceStatus: $deleteDeviceStatus, updateDeviceStatus: $updateDeviceStatus, getDeviceRecommendationStatus: $getDeviceRecommendationStatus, getDeviceHealthStatus: $getDeviceHealthStatus, devicePowerStatusById: $devicePowerStatusById, loadingDeviceId: $loadingDeviceId, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$DeviceStateCopyWith<$Res> implements $DeviceStateCopyWith<$Res> {
  factory _$DeviceStateCopyWith(_DeviceState value, $Res Function(_DeviceState) _then) = __$DeviceStateCopyWithImpl;
@override @useResult
$Res call({
 List<DeviceModel> allDevices, List<DeviceModel> filteredDevices, List<CategoryData> activeCategories, List<LocationData> activeLocations, List<AnalyzeReadingModel?> analyzeReadings, DeviceModel? device, HealthModel? health, String? recommendation, String? selectedCategoryId, String? selectedLocationId, FilterType filterType, RequestState getDevicesStatus, RequestState getDeviceStatus, RequestState createDeviceStatus, RequestState deleteDeviceStatus, RequestState updateDeviceStatus, RequestState getDeviceRecommendationStatus, RequestState getDeviceHealthStatus, Map<String, RequestState> devicePowerStatusById, String? loadingDeviceId, String? errorMessage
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
@override @pragma('vm:prefer-inline') $Res call({Object? allDevices = null,Object? filteredDevices = null,Object? activeCategories = null,Object? activeLocations = null,Object? analyzeReadings = null,Object? device = freezed,Object? health = freezed,Object? recommendation = freezed,Object? selectedCategoryId = freezed,Object? selectedLocationId = freezed,Object? filterType = null,Object? getDevicesStatus = null,Object? getDeviceStatus = null,Object? createDeviceStatus = null,Object? deleteDeviceStatus = null,Object? updateDeviceStatus = null,Object? getDeviceRecommendationStatus = null,Object? getDeviceHealthStatus = null,Object? devicePowerStatusById = null,Object? loadingDeviceId = freezed,Object? errorMessage = freezed,}) {
  return _then(_DeviceState(
allDevices: null == allDevices ? _self._allDevices : allDevices // ignore: cast_nullable_to_non_nullable
as List<DeviceModel>,filteredDevices: null == filteredDevices ? _self._filteredDevices : filteredDevices // ignore: cast_nullable_to_non_nullable
as List<DeviceModel>,activeCategories: null == activeCategories ? _self._activeCategories : activeCategories // ignore: cast_nullable_to_non_nullable
as List<CategoryData>,activeLocations: null == activeLocations ? _self._activeLocations : activeLocations // ignore: cast_nullable_to_non_nullable
as List<LocationData>,analyzeReadings: null == analyzeReadings ? _self._analyzeReadings : analyzeReadings // ignore: cast_nullable_to_non_nullable
as List<AnalyzeReadingModel?>,device: freezed == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as DeviceModel?,health: freezed == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as HealthModel?,recommendation: freezed == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as String?,selectedCategoryId: freezed == selectedCategoryId ? _self.selectedCategoryId : selectedCategoryId // ignore: cast_nullable_to_non_nullable
as String?,selectedLocationId: freezed == selectedLocationId ? _self.selectedLocationId : selectedLocationId // ignore: cast_nullable_to_non_nullable
as String?,filterType: null == filterType ? _self.filterType : filterType // ignore: cast_nullable_to_non_nullable
as FilterType,getDevicesStatus: null == getDevicesStatus ? _self.getDevicesStatus : getDevicesStatus // ignore: cast_nullable_to_non_nullable
as RequestState,getDeviceStatus: null == getDeviceStatus ? _self.getDeviceStatus : getDeviceStatus // ignore: cast_nullable_to_non_nullable
as RequestState,createDeviceStatus: null == createDeviceStatus ? _self.createDeviceStatus : createDeviceStatus // ignore: cast_nullable_to_non_nullable
as RequestState,deleteDeviceStatus: null == deleteDeviceStatus ? _self.deleteDeviceStatus : deleteDeviceStatus // ignore: cast_nullable_to_non_nullable
as RequestState,updateDeviceStatus: null == updateDeviceStatus ? _self.updateDeviceStatus : updateDeviceStatus // ignore: cast_nullable_to_non_nullable
as RequestState,getDeviceRecommendationStatus: null == getDeviceRecommendationStatus ? _self.getDeviceRecommendationStatus : getDeviceRecommendationStatus // ignore: cast_nullable_to_non_nullable
as RequestState,getDeviceHealthStatus: null == getDeviceHealthStatus ? _self.getDeviceHealthStatus : getDeviceHealthStatus // ignore: cast_nullable_to_non_nullable
as RequestState,devicePowerStatusById: null == devicePowerStatusById ? _self._devicePowerStatusById : devicePowerStatusById // ignore: cast_nullable_to_non_nullable
as Map<String, RequestState>,loadingDeviceId: freezed == loadingDeviceId ? _self.loadingDeviceId : loadingDeviceId // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
