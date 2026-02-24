import 'device_model.dart';

class AddDeviceRequest {
  final String name;
  final String categoryId;
  final String description;
  final String location;
  final Thresholds thresholds;

  AddDeviceRequest({
    required this.name,
    required this.categoryId,
    required this.location,
    required this.thresholds,
    required this.description,
  });

  Map<String, dynamic> toJson() => {
    "name": name,
    "categoryId": categoryId,
    "location": location,
    "thresholds": thresholds.toJson(),
    "description": description,
  };
}