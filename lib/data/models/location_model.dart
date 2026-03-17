import 'package:gps_task/core/base/model/base_model.dart';

class LocationModel extends BaseModel {
  final double latitude;
  final double longitude;
  final double accuracy;
  final String timestamp;

   LocationModel({
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.timestamp,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) => LocationModel(
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        accuracy: (json['accuracy'] as num).toDouble(),
        timestamp: json['timestamp'] as String,
      );

  @override
  Map<String, dynamic> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
        'accuracy': accuracy,
        'timestamp': timestamp,
      };

  @override
  List<Object?> get props => [latitude, longitude, accuracy, timestamp];
}
