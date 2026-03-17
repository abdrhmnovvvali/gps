import 'package:equatable/equatable.dart';

sealed class LocationFailure extends Equatable {
  const LocationFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class LocationPermissionFailure extends LocationFailure {
  const LocationPermissionFailure(super.message);
}

final class LocationServiceFailure extends LocationFailure {
  const LocationServiceFailure(super.message);
}

final class LocationStorageFailure extends LocationFailure {
  const LocationStorageFailure(super.message);
}

final class LocationApiFailure extends LocationFailure {
  const LocationApiFailure(super.message);
}
