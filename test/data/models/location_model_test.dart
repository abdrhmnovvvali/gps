import 'package:flutter_test/flutter_test.dart';
import 'package:gps_task/data/models/location_model.dart';

void main() {
  group('LocationModel', () {
    test('fromJson creates model correctly', () {
      final json = {
        'latitude': 40.4093,
        'longitude': 49.8671,
        'accuracy': 15.0,
        'timestamp': '2026-03-16T14:30:00',
      };

      final model = LocationModel.fromJson(json);

      expect(model.latitude, 40.4093);
      expect(model.longitude, 49.8671);
      expect(model.accuracy, 15.0);
      expect(model.timestamp, '2026-03-16T14:30:00');
    });

    test('toJson returns correct map', () {
      final  model = LocationModel(
        latitude: 40.4093,
        longitude: 49.8671,
        accuracy: 15.0,
        timestamp: '2026-03-16T14:30:00',
      );

      final json = model.toJson();

      expect(json['latitude'], 40.4093);
      expect(json['longitude'], 49.8671);
      expect(json['accuracy'], 15.0);
      expect(json['timestamp'], '2026-03-16T14:30:00');
    });

    test('fromJson then toJson round-trip', () {
      final json = {
        'latitude': 40.4093,
        'longitude': 49.8671,
        'accuracy': 15.0,
        'timestamp': '2026-03-16T14:30:00',
      };

      final model = LocationModel.fromJson(json);
      final result = LocationModel.fromJson(model.toJson());

      expect(result.latitude, model.latitude);
      expect(result.longitude, model.longitude);
      expect(result.accuracy, model.accuracy);
      expect(result.timestamp, model.timestamp);
    });
  });
}
