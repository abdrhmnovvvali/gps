import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gps_task/core/errors/location_failure.dart';
import 'package:gps_task/core/services/location_tracking_service.dart';
import 'package:gps_task/data/models/location_model.dart';

part 'location_tracking_state.dart';

class LocationTrackingCubit extends Cubit<LocationTrackingState> {
  LocationTrackingCubit(this._locationService) : super(LocationTrackingInitial()) {
    _locationSubscription = _locationService.locationStream.listen(_onLocationUpdate);
    _errorSubscription = _locationService.errorStream.listen(_onError);
  }

  final LocationTrackingService _locationService;
  StreamSubscription<LocationModel>? _locationSubscription;
  StreamSubscription<LocationFailure>? _errorSubscription;

  void _onLocationUpdate(LocationModel location) {
    final locations = _locationService.getLastLocations();
    emit(LocationTrackingSuccess(locations: locations));
  }

  void _onError(LocationFailure failure) {
    emit(LocationTrackingError(message: failure.message));
  }

  Future<void> requestPermissionAndLoad() async {
    emit(LocationTrackingLoading());
    final status = await _locationService.requestPermissions();
    switch (status) {
      case LocationPermissionStatus.granted:
        final locations = _locationService.getLastLocations();
        emit(LocationTrackingSuccess(locations: locations));
        break;
      case LocationPermissionStatus.denied:
        emit(const LocationTrackingPermissionDenied(
          message: 'Lokasiya icazəsi tələb olunur. Zəhmət olmasa icazə verin.',
        ));
        break;
      case LocationPermissionStatus.deniedForever:
        emit(const LocationTrackingPermissionDenied(
          message: 'Lokasiya icazəsi rədd edilib. Tətbiq parametrlərindən icazə verin.',
        ));
        break;
      case LocationPermissionStatus.serviceDisabled:
        emit(const LocationTrackingPermissionDenied(
          message: 'Lokasiya xidməti söndürülüb. Zəhmət olmasa GPS-i aktivləşdirin.',
        ));
        break;
    }
  }

  Future<void> startTracking() async {
    final status = await _locationService.requestPermissions();
    if (status != LocationPermissionStatus.granted) {
      emit(LocationTrackingPermissionDenied(
        message: status == LocationPermissionStatus.deniedForever
            ? 'Lokasiya icazəsi rədd edilib. Tətbiq parametrlərindən icazə verin.'
            : 'Lokasiya icazəsi tələb olunur.',
      ));
      return;
    }
    await _locationService.startTracking();
    final locations = _locationService.getLastLocations();
    emit(LocationTrackingSuccess(locations: locations));
  }

  Future<void> stopTracking() async {
    await _locationService.stopTracking();
    final locations = _locationService.getLastLocations();
    emit(LocationTrackingSuccess(locations: locations));
  }

  void onAppLifecycleChanged(AppLifecycleState state) {
    _locationService.updateLifecycleState(state);
  }

  void refreshLocations() {
    final locations = _locationService.getLastLocations();
    emit(LocationTrackingSuccess(locations: locations));
  }

  @override
  Future<void> close() {
    _locationSubscription?.cancel();
    _errorSubscription?.cancel();
    return super.close();
  }
}
