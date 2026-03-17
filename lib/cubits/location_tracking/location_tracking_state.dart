part of 'location_tracking_cubit.dart';

sealed class LocationTrackingState extends Equatable {
  const LocationTrackingState();

  @override
  List<Object?> get props => [];
}

final class LocationTrackingInitial extends LocationTrackingState {}

final class LocationTrackingLoading extends LocationTrackingState {}

final class LocationTrackingSuccess extends LocationTrackingState {
  const LocationTrackingSuccess({required this.locations});
  final List<LocationModel> locations;

  @override
  List<Object?> get props => [locations];
}

final class LocationTrackingPermissionDenied extends LocationTrackingState {
  const LocationTrackingPermissionDenied({required this.message});
  final String message;

  @override
  List<Object?> get props => [message];
}

final class LocationTrackingError extends LocationTrackingState {
  const LocationTrackingError({required this.message});
  final String message;

  @override
  List<Object?> get props => [message];
}
