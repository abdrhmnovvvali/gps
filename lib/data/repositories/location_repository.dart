import 'package:gps_task/core/base/hive/base_hive.dart';
import 'package:gps_task/data/contracts/location_contract.dart';
import 'package:gps_task/data/models/location_model.dart';

class LocationRepository implements LocationContract {
  LocationRepository(this._hive);

  final BaseHive<LocationModel> _hive;

  @override
  Future<void> saveLocation(LocationModel location) async {
    final locations = _hive.getListData();
    locations.add(location);
    await _hive.saveListData(locations);
  }

  @override
  List<LocationModel> getLocations() {
    final locations = _hive.getListData();
    final last10 = locations.length > 10 ? locations.sublist(locations.length - 10).reversed.toList() : locations.reversed.toList();
    return last10;
  }

  @override
  Future<void> clearLocations() => _hive.clearData();
}
