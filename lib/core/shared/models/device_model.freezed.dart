// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeviceModel {

@JsonKey(name: '_id', defaultValue: '') String get id;@JsonKey(defaultValue: '') String get deviceId;@JsonKey(defaultValue: '') String get name;@JsonKey(defaultValue: '') String get description;@JsonKey(defaultValue: 'OFF') String get status;@JsonKey(defaultValue: false) bool get isOnline;@JsonKey(defaultValue: '') String get userId;@JsonKey(defaultValue: '') String get createdAt;@JsonKey(defaultValue: '') String get updatedAt;// -------- nested --------
@JsonKey(fromJson: _locationFromJson) LocationData get location;@JsonKey(name: 'categoryId', fromJson: _categoryFromJson) CategoryData get category;@JsonKey(name: 'lastReading', fromJson: _lastReadingFromJson) LastReadingModel? get lastReading;@JsonKey(fromJson: _thresholdFromJson) ThresholdsModel? get thresholds;
/// Create a copy of DeviceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceModelCopyWith<DeviceModel> get copyWith => _$DeviceModelCopyWithImpl<DeviceModel>(this as DeviceModel, _$identity);

  /// Serializes this DeviceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.location, location) || other.location == location)&&(identical(other.category, category) || other.category == category)&&(identical(other.lastReading, lastReading) || other.lastReading == lastReading)&&(identical(other.thresholds, thresholds) || other.thresholds == thresholds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,deviceId,name,description,status,isOnline,userId,createdAt,updatedAt,location,category,lastReading,thresholds);

@override
String toString() {
  return 'DeviceModel(id: $id, deviceId: $deviceId, name: $name, description: $description, status: $status, isOnline: $isOnline, userId: $userId, createdAt: $createdAt, updatedAt: $updatedAt, location: $location, category: $category, lastReading: $lastReading, thresholds: $thresholds)';
}


}

/// @nodoc
abstract mixin class $DeviceModelCopyWith<$Res>  {
  factory $DeviceModelCopyWith(DeviceModel value, $Res Function(DeviceModel) _then) = _$DeviceModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id', defaultValue: '') String id,@JsonKey(defaultValue: '') String deviceId,@JsonKey(defaultValue: '') String name,@JsonKey(defaultValue: '') String description,@JsonKey(defaultValue: 'OFF') String status,@JsonKey(defaultValue: false) bool isOnline,@JsonKey(defaultValue: '') String userId,@JsonKey(defaultValue: '') String createdAt,@JsonKey(defaultValue: '') String updatedAt,@JsonKey(fromJson: _locationFromJson) LocationData location,@JsonKey(name: 'categoryId', fromJson: _categoryFromJson) CategoryData category,@JsonKey(name: 'lastReading', fromJson: _lastReadingFromJson) LastReadingModel? lastReading,@JsonKey(fromJson: _thresholdFromJson) ThresholdsModel? thresholds
});




}
/// @nodoc
class _$DeviceModelCopyWithImpl<$Res>
    implements $DeviceModelCopyWith<$Res> {
  _$DeviceModelCopyWithImpl(this._self, this._then);

  final DeviceModel _self;
  final $Res Function(DeviceModel) _then;

/// Create a copy of DeviceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? deviceId = null,Object? name = null,Object? description = null,Object? status = null,Object? isOnline = null,Object? userId = null,Object? createdAt = null,Object? updatedAt = null,Object? location = null,Object? category = null,Object? lastReading = freezed,Object? thresholds = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as LocationData,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryData,lastReading: freezed == lastReading ? _self.lastReading : lastReading // ignore: cast_nullable_to_non_nullable
as LastReadingModel?,thresholds: freezed == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as ThresholdsModel?,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceModel].
extension DeviceModelPatterns on DeviceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceModel value)  $default,){
final _that = this;
switch (_that) {
case _DeviceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String deviceId, @JsonKey(defaultValue: '')  String name, @JsonKey(defaultValue: '')  String description, @JsonKey(defaultValue: 'OFF')  String status, @JsonKey(defaultValue: false)  bool isOnline, @JsonKey(defaultValue: '')  String userId, @JsonKey(defaultValue: '')  String createdAt, @JsonKey(defaultValue: '')  String updatedAt, @JsonKey(fromJson: _locationFromJson)  LocationData location, @JsonKey(name: 'categoryId', fromJson: _categoryFromJson)  CategoryData category, @JsonKey(name: 'lastReading', fromJson: _lastReadingFromJson)  LastReadingModel? lastReading, @JsonKey(fromJson: _thresholdFromJson)  ThresholdsModel? thresholds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceModel() when $default != null:
return $default(_that.id,_that.deviceId,_that.name,_that.description,_that.status,_that.isOnline,_that.userId,_that.createdAt,_that.updatedAt,_that.location,_that.category,_that.lastReading,_that.thresholds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String deviceId, @JsonKey(defaultValue: '')  String name, @JsonKey(defaultValue: '')  String description, @JsonKey(defaultValue: 'OFF')  String status, @JsonKey(defaultValue: false)  bool isOnline, @JsonKey(defaultValue: '')  String userId, @JsonKey(defaultValue: '')  String createdAt, @JsonKey(defaultValue: '')  String updatedAt, @JsonKey(fromJson: _locationFromJson)  LocationData location, @JsonKey(name: 'categoryId', fromJson: _categoryFromJson)  CategoryData category, @JsonKey(name: 'lastReading', fromJson: _lastReadingFromJson)  LastReadingModel? lastReading, @JsonKey(fromJson: _thresholdFromJson)  ThresholdsModel? thresholds)  $default,) {final _that = this;
switch (_that) {
case _DeviceModel():
return $default(_that.id,_that.deviceId,_that.name,_that.description,_that.status,_that.isOnline,_that.userId,_that.createdAt,_that.updatedAt,_that.location,_that.category,_that.lastReading,_that.thresholds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String deviceId, @JsonKey(defaultValue: '')  String name, @JsonKey(defaultValue: '')  String description, @JsonKey(defaultValue: 'OFF')  String status, @JsonKey(defaultValue: false)  bool isOnline, @JsonKey(defaultValue: '')  String userId, @JsonKey(defaultValue: '')  String createdAt, @JsonKey(defaultValue: '')  String updatedAt, @JsonKey(fromJson: _locationFromJson)  LocationData location, @JsonKey(name: 'categoryId', fromJson: _categoryFromJson)  CategoryData category, @JsonKey(name: 'lastReading', fromJson: _lastReadingFromJson)  LastReadingModel? lastReading, @JsonKey(fromJson: _thresholdFromJson)  ThresholdsModel? thresholds)?  $default,) {final _that = this;
switch (_that) {
case _DeviceModel() when $default != null:
return $default(_that.id,_that.deviceId,_that.name,_that.description,_that.status,_that.isOnline,_that.userId,_that.createdAt,_that.updatedAt,_that.location,_that.category,_that.lastReading,_that.thresholds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceModel implements DeviceModel {
  const _DeviceModel({@JsonKey(name: '_id', defaultValue: '') required this.id, @JsonKey(defaultValue: '') required this.deviceId, @JsonKey(defaultValue: '') required this.name, @JsonKey(defaultValue: '') required this.description, @JsonKey(defaultValue: 'OFF') required this.status, @JsonKey(defaultValue: false) required this.isOnline, @JsonKey(defaultValue: '') required this.userId, @JsonKey(defaultValue: '') required this.createdAt, @JsonKey(defaultValue: '') required this.updatedAt, @JsonKey(fromJson: _locationFromJson) required this.location, @JsonKey(name: 'categoryId', fromJson: _categoryFromJson) required this.category, @JsonKey(name: 'lastReading', fromJson: _lastReadingFromJson) this.lastReading, @JsonKey(fromJson: _thresholdFromJson) this.thresholds});
  factory _DeviceModel.fromJson(Map<String, dynamic> json) => _$DeviceModelFromJson(json);

@override@JsonKey(name: '_id', defaultValue: '') final  String id;
@override@JsonKey(defaultValue: '') final  String deviceId;
@override@JsonKey(defaultValue: '') final  String name;
@override@JsonKey(defaultValue: '') final  String description;
@override@JsonKey(defaultValue: 'OFF') final  String status;
@override@JsonKey(defaultValue: false) final  bool isOnline;
@override@JsonKey(defaultValue: '') final  String userId;
@override@JsonKey(defaultValue: '') final  String createdAt;
@override@JsonKey(defaultValue: '') final  String updatedAt;
// -------- nested --------
@override@JsonKey(fromJson: _locationFromJson) final  LocationData location;
@override@JsonKey(name: 'categoryId', fromJson: _categoryFromJson) final  CategoryData category;
@override@JsonKey(name: 'lastReading', fromJson: _lastReadingFromJson) final  LastReadingModel? lastReading;
@override@JsonKey(fromJson: _thresholdFromJson) final  ThresholdsModel? thresholds;

/// Create a copy of DeviceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceModelCopyWith<_DeviceModel> get copyWith => __$DeviceModelCopyWithImpl<_DeviceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.location, location) || other.location == location)&&(identical(other.category, category) || other.category == category)&&(identical(other.lastReading, lastReading) || other.lastReading == lastReading)&&(identical(other.thresholds, thresholds) || other.thresholds == thresholds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,deviceId,name,description,status,isOnline,userId,createdAt,updatedAt,location,category,lastReading,thresholds);

@override
String toString() {
  return 'DeviceModel(id: $id, deviceId: $deviceId, name: $name, description: $description, status: $status, isOnline: $isOnline, userId: $userId, createdAt: $createdAt, updatedAt: $updatedAt, location: $location, category: $category, lastReading: $lastReading, thresholds: $thresholds)';
}


}

/// @nodoc
abstract mixin class _$DeviceModelCopyWith<$Res> implements $DeviceModelCopyWith<$Res> {
  factory _$DeviceModelCopyWith(_DeviceModel value, $Res Function(_DeviceModel) _then) = __$DeviceModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id', defaultValue: '') String id,@JsonKey(defaultValue: '') String deviceId,@JsonKey(defaultValue: '') String name,@JsonKey(defaultValue: '') String description,@JsonKey(defaultValue: 'OFF') String status,@JsonKey(defaultValue: false) bool isOnline,@JsonKey(defaultValue: '') String userId,@JsonKey(defaultValue: '') String createdAt,@JsonKey(defaultValue: '') String updatedAt,@JsonKey(fromJson: _locationFromJson) LocationData location,@JsonKey(name: 'categoryId', fromJson: _categoryFromJson) CategoryData category,@JsonKey(name: 'lastReading', fromJson: _lastReadingFromJson) LastReadingModel? lastReading,@JsonKey(fromJson: _thresholdFromJson) ThresholdsModel? thresholds
});




}
/// @nodoc
class __$DeviceModelCopyWithImpl<$Res>
    implements _$DeviceModelCopyWith<$Res> {
  __$DeviceModelCopyWithImpl(this._self, this._then);

  final _DeviceModel _self;
  final $Res Function(_DeviceModel) _then;

/// Create a copy of DeviceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? deviceId = null,Object? name = null,Object? description = null,Object? status = null,Object? isOnline = null,Object? userId = null,Object? createdAt = null,Object? updatedAt = null,Object? location = null,Object? category = null,Object? lastReading = freezed,Object? thresholds = freezed,}) {
  return _then(_DeviceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as LocationData,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryData,lastReading: freezed == lastReading ? _self.lastReading : lastReading // ignore: cast_nullable_to_non_nullable
as LastReadingModel?,thresholds: freezed == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as ThresholdsModel?,
  ));
}


}

// dart format on
