import 'dart:async';

import 'package:gps_task/data/contracts/location_api_contract.dart';
import 'package:gps_task/data/models/location_model.dart';

class MockLocationApi implements LocationApiContract {
  static const _mockDelay = Duration(milliseconds: 500);

  @override
  Future<void> sendLocations(List<LocationModel> locations) async {
    await Future.delayed(_mockDelay);
    if (locations.isEmpty) return;
    await Future.delayed(const Duration(milliseconds: 100));
  }
}
