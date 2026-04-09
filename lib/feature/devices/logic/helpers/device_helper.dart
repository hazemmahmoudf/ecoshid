import '../../data/models/device_model.dart';
import '../../../admin/data/models/category_data.dart';
import '../../../admin/data/models/location_data.dart';

class DeviceDataHelper {
  static List<CategoryData> extractActiveCategories(List<DeviceModel> devices) {
    final Map<String, CategoryData> categoriesMap = {};
    for (var device in devices) {
      if (device.category.id.isNotEmpty) {
        categoriesMap[device.category.id] = device.category;
      }
    }
    return categoriesMap.values.toList();
  }

  static List<LocationData> extractActiveLocations(List<DeviceModel> devices) {
    final Map<String, LocationData> locationsMap = {};
    for (var device in devices) {
      if (device.location.id.isNotEmpty) {
        locationsMap[device.location.id] = device.location;
      }
    }
    return locationsMap.values.toList();
  }

  static List<DeviceModel> filterDevices({
    required List<DeviceModel> allDevices,
    String? categoryId,
    String? locationId,
  }) {
    if (categoryId != null) {
      return allDevices.where((d) => d.category.id == categoryId).toList();
    }
    if (locationId != null) {
      return allDevices.where((d) => d.location.id == locationId).toList();
    }
    return allDevices;
  }
}
