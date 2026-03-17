import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gps_task/cubits/location_tracking/location_tracking_cubit.dart';
import 'package:gps_task/core/services/location_tracking_service.dart';
import 'package:gps_task/presentation/location_tracking_page.dart';
import 'package:mocktail/mocktail.dart';

class MockLocationTrackingService extends Mock implements LocationTrackingService {}

void main() {
  late MockLocationTrackingService mockService;

  setUp(() {
    mockService = MockLocationTrackingService();
  });

  group('LocationTrackingPage', () {
    testWidgets('renders Start and Stop buttons', (tester) async {
      when(() => mockService.locationStream).thenAnswer((_) => const Stream.empty());
      when(() => mockService.errorStream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<LocationTrackingCubit>(
            create: (_) => LocationTrackingCubit(mockService),
            child: const LocationTrackingPage(),
          ),
        ),
      );

      expect(find.text('Start Tracking'), findsOneWidget);
      expect(find.text('Stop Tracking'), findsOneWidget);
    });

    testWidgets('renders Son 10 lokasiya title', (tester) async {
      when(() => mockService.locationStream).thenAnswer((_) => const Stream.empty());
      when(() => mockService.errorStream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<LocationTrackingCubit>(
            create: (_) => LocationTrackingCubit(mockService),
            child: const LocationTrackingPage(),
          ),
        ),
      );

      expect(find.text('Son 10 lokasiya'), findsOneWidget);
    });
  });
}
