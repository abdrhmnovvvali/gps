import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gps_task/core/base/hive/base_hive.dart';
import 'package:gps_task/data/models/location_model.dart';
import 'package:gps_task/data/repositories/location_repository.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() {
  late LocationRepository repository;
  late Box<String> box;
  late String boxName;

  setUpAll(() async {
    await Hive.initFlutter();
  });

  setUp(() async {
    boxName = 'test_location_${Random().nextInt(999999)}';
    box = await Hive.openBox<String>(boxName);
    await box.clear();
    final hive = BaseHive.getInstance<LocationModel>(
      box: box,
      fromJson: (json) => LocationModel.fromJson(json as Map<String, dynamic>),
    );
    repository = LocationRepository(hive);
  });

  tearDown(() async {
    await box.close();
    await Hive.deleteBoxFromDisk(boxName);
  });

  group('LocationRepository', () {
    test('getLocations returns empty list initially', () {
      final locations = repository.getLocations();
      expect(locations, isEmpty);
    });

    test('saveLocation and getLocations', () async {
      final  location = LocationModel(
        latitude: 40.4093,
        longitude: 49.8671,
        accuracy: 15.0,
        timestamp: '2026-03-16T14:30:00',
      );

      await repository.saveLocation(location);
      final locations = repository.getLocations();

      expect(locations.length, 1);
      expect(locations.first.latitude, 40.4093);
      expect(locations.first.longitude, 49.8671);
    });

    test('getLocations returns last 10 only', () async {
      for (var i = 0; i < 15; i++) {
        await repository.saveLocation(LocationModel(
          latitude: 40.0 + i,
          longitude: 49.0,
          accuracy: 15.0,
          timestamp: '2026-03-16T14:30:00',
        ));
      }

      final locations = repository.getLocations();
      expect(locations.length, 10);
      expect(locations.first.latitude, 54.0);
    });

    test('clearLocations removes all', () async {
      await repository.saveLocation( LocationModel(
        latitude: 40.4093,
        longitude: 49.8671,
        accuracy: 15.0,
        timestamp: '2026-03-16T14:30:00',
      ));

      await repository.clearLocations();
      final locations = repository.getLocations();
      expect(locations, isEmpty);
    });
  });
}
