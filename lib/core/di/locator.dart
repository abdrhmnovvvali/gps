import 'package:hive_flutter/hive_flutter.dart';

import 'package:gps_task/core/base/hive/base_hive.dart';
import 'package:gps_task/core/base/locator/base_locator.dart';
import 'package:gps_task/core/constants/hive_keys.dart';
import 'package:gps_task/core/services/location_tracking_service.dart';
import 'package:gps_task/cubits/location_tracking/location_tracking_cubit.dart';
import 'package:gps_task/data/contracts/location_api_contract.dart';
import 'package:gps_task/data/contracts/location_contract.dart';
import 'package:gps_task/data/data_source/remote/mock_location_api.dart';
import 'package:gps_task/data/models/location_model.dart';
import 'package:gps_task/data/repositories/location_repository.dart';

final locator = BaseLocator.instance;

Future<void> setupLocator() async {
  final locationHive = BaseHive.getInstance<LocationModel>(
    box: await Hive.openBox<String>(HiveKeys.locationBox),
    fromJson: (json) => LocationModel.fromJson(json as Map<String, dynamic>),
  );

  locator.registerSingleton(locationHive);

  locator.registerLazySingleton<LocationContract>(
    () => LocationRepository(locator<BaseHive<LocationModel>>()),
  );

  locator.registerLazySingleton<LocationApiContract>(() => MockLocationApi());

  locator.registerLazySingleton<LocationTrackingService>(
    () => LocationTrackingService(
      locator<LocationContract>(),
      locator<LocationApiContract>(),
    ),
  );

  locator.registerLazySingleton<LocationTrackingCubit>(
    () => LocationTrackingCubit(locator<LocationTrackingService>()),
  );
}
