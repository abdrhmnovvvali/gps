import 'package:gps_task/data/models/location_model.dart';

abstract class LocationApiContract {
  Future<void> sendLocations(List<LocationModel> locations);
}
