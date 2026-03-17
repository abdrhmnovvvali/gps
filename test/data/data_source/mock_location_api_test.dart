import 'package:flutter_test/flutter_test.dart';
import 'package:gps_task/data/data_source/remote/mock_location_api.dart';
import 'package:gps_task/data/models/location_model.dart';

void main() {
  group('MockLocationApi', () {
    test('sendLocations completes without error', () async {
      final api = MockLocationApi();
      final locations = [
         LocationModel(
          latitude: 40.4093,
          longitude: 49.8671,
          accuracy: 15.0,
          timestamp: '2026-03-16T14:30:00',
        ),
      ];

      await expectLater(
        api.sendLocations(locations),
        completes,
      );
    });

    test('sendLocations with empty list completes', () async {
      final api = MockLocationApi();

      await expectLater(
        api.sendLocations([]),
        completes,
      );
    });
  });
}
