import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:gps_task/core/errors/location_failure.dart';
import 'package:gps_task/data/contracts/location_api_contract.dart';
import 'package:gps_task/data/contracts/location_contract.dart';
import 'package:gps_task/data/models/location_model.dart';
import 'package:permission_handler/permission_handler.dart';

enum LocationPermissionStatus {
  granted,
  denied,
  deniedForever,
  serviceDisabled,
}

class LocationTrackingService {
  LocationTrackingService(
    this._locationContract,
    this._locationApi, {
    this.batchSize = 5,
    this.batchInterval = const Duration(seconds: 30),
  });

  final LocationContract _locationContract;
  final LocationApiContract _locationApi;
  final int batchSize;
  final Duration batchInterval;

  StreamSubscription<Position>? _positionSubscription;
  Timer? _batchTimer;
  Position? _lastPosition;
  bool _isTracking = false;
  bool _shouldTrack = false;
  final List<LocationModel> _batchBuffer = [];

  bool get isTracking => _isTracking;

  Stream<LocationModel> get locationStream => _locationController.stream;
  Stream<LocationFailure> get errorStream => _errorController.stream;
  final _locationController = StreamController<LocationModel>.broadcast();
  final _errorController = StreamController<LocationFailure>.broadcast();

  Future<LocationPermissionStatus> requestPermissions() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return LocationPermissionStatus.serviceDisabled;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied) {
        return LocationPermissionStatus.denied;
      }
      if (permission == LocationPermission.deniedForever) {
        return LocationPermissionStatus.deniedForever;
      }

      if (permission == LocationPermission.whileInUse) {
        await Permission.locationAlways.request();
      }

      return LocationPermissionStatus.granted;
    } catch (e) {
      _errorController.add(LocationPermissionFailure(e.toString()));
      return LocationPermissionStatus.denied;
    }
  }

  void updateLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _shouldTrack = true;
        if (_isTracking) _startPositionStream();
        break;
      case AppLifecycleState.inactive:
        break;
      case AppLifecycleState.paused:
        _shouldTrack = true;
        if (_isTracking) _startPositionStream();
        break;
      case AppLifecycleState.detached:
        _shouldTrack = false;
        _stopPositionStream();
        _flushBatch();
        break;
      case AppLifecycleState.hidden:
        break;
    }
  }

  Future<void> startTracking() async {
    if (_isTracking) return;
    _isTracking = true;
    _shouldTrack = true;
    _batchBuffer.clear();
    await _startPositionStream();
  }

  Future<void> stopTracking() async {
    _isTracking = false;
    _shouldTrack = false;
    await _stopPositionStream();
    await _flushBatch();
  }

  Future<void> _startPositionStream() async {
    if (!_shouldTrack) return;

    await _positionSubscription?.cancel();
    _batchTimer?.cancel();

    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen(
      _onPositionUpdate,
      onError: (error) {
        _errorController.add(LocationServiceFailure(error.toString()));
      },
    );

    _batchTimer = Timer.periodic(batchInterval, (_) => _flushBatch());
  }

  Future<void> _stopPositionStream() async {
    _batchTimer?.cancel();
    _batchTimer = null;
    await _positionSubscription?.cancel();
    _positionSubscription = null;
  }

  void _onPositionUpdate(Position position) async {
    if (!_shouldTrack) return;

    if (_lastPosition != null &&
        _lastPosition!.latitude == position.latitude &&
        _lastPosition!.longitude == position.longitude) {
      return;
    }
    _lastPosition = position;

    final model = LocationModel(
      latitude: position.latitude,
      longitude: position.longitude,
      accuracy: position.accuracy,
      timestamp: position.timestamp?.toIso8601String() ??
          DateTime.now().toIso8601String(),
    );

    try {
      await _locationContract.saveLocation(model);
      _batchBuffer.add(model);
      _locationController.add(model);

      if (_batchBuffer.length >= batchSize) {
        await _flushBatch();
      }
    } catch (e) {
      _errorController.add(LocationStorageFailure(e.toString()));
    }
  }

  Future<void> _flushBatch() async {
    if (_batchBuffer.isEmpty) return;

    final batch = List<LocationModel>.from(_batchBuffer);
    _batchBuffer.clear();

    try {
      await _locationApi.sendLocations(batch);
    } catch (e) {
      _errorController.add(LocationApiFailure(e.toString()));
    }
  }

  List<LocationModel> getLastLocations() => _locationContract.getLocations();

  void dispose() {
    _positionSubscription?.cancel();
    _batchTimer?.cancel();
    _locationController.close();
    _errorController.close();
  }
}
