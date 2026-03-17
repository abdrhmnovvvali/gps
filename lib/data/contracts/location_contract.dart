import 'package:gps_task/data/models/location_model.dart';

abstract class LocationContract {
  Future<void> saveLocation(LocationModel location);
  List<LocationModel> getLocations();
  Future<void> clearLocations();
}
