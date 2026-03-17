import 'package:flutter_test/flutter_test.dart';
import 'package:gps_task/core/services/location_tracking_service.dart';
import 'package:gps_task/cubits/location_tracking/location_tracking_cubit.dart';
import 'package:gps_task/data/models/location_model.dart';
import 'package:mocktail/mocktail.dart';

class MockLocationTrackingService extends Mock implements LocationTrackingService {}

void main() {
  late LocationTrackingCubit cubit;
  late MockLocationTrackingService mockService;

  setUp(() {
    mockService = MockLocationTrackingService();
  });

  group('LocationTrackingCubit', () {
    test('initial state is LocationTrackingInitial', () {
      when(() => mockService.locationStream).thenAnswer((_) => Stream.value(
             LocationModel(
              latitude: 40.0,
              longitude: 49.0,
              accuracy: 15.0,
              timestamp: '2026-03-16T14:30:00',
            ),
          ));
      when(() => mockService.errorStream).thenAnswer((_) => const Stream.empty());

      cubit = LocationTrackingCubit(mockService);

      expect(cubit.state, isA<LocationTrackingInitial>());
      cubit.close();
    });

    test('startTracking emits LocationTrackingSuccess when permission granted',
        () async {
      when(() => mockService.locationStream).thenAnswer((_) => const Stream.empty());
      when(() => mockService.errorStream).thenAnswer((_) => const Stream.empty());
      when(() => mockService.requestPermissions()).thenAnswer(
        (_) async => LocationPermissionStatus.granted,
      );
      when(() => mockService.startTracking()).thenAnswer((_) async {});
      when(() => mockService.getLastLocations()).thenReturn([
         LocationModel(
          latitude: 40.4093,
          longitude: 49.8671,
          accuracy: 15.0,
          timestamp: '2026-03-16T14:30:00',
        ),
      ]);

      cubit = LocationTrackingCubit(mockService);

      await cubit.startTracking();

      expect(cubit.state, isA<LocationTrackingSuccess>());
      expect((cubit.state as LocationTrackingSuccess).locations.length, 1);
      cubit.close();
    });

    test('startTracking emits LocationTrackingPermissionDenied when denied',
        () async {
      when(() => mockService.locationStream).thenAnswer((_) => const Stream.empty());
      when(() => mockService.errorStream).thenAnswer((_) => const Stream.empty());
      when(() => mockService.requestPermissions()).thenAnswer(
        (_) async => LocationPermissionStatus.denied,
      );

      cubit = LocationTrackingCubit(mockService);

      await cubit.startTracking();

      expect(cubit.state, isA<LocationTrackingPermissionDenied>());
      cubit.close();
    });

    test('stopTracking emits LocationTrackingSuccess', () async {
      when(() => mockService.locationStream).thenAnswer((_) => const Stream.empty());
      when(() => mockService.errorStream).thenAnswer((_) => const Stream.empty());
      when(() => mockService.stopTracking()).thenAnswer((_) async {});
      when(() => mockService.getLastLocations()).thenReturn([]);

      cubit = LocationTrackingCubit(mockService);

      await cubit.stopTracking();

      expect(cubit.state, isA<LocationTrackingSuccess>());
      cubit.close();
    });
  });
}
