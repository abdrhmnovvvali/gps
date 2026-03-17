import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gps_task/cubits/location_tracking/location_tracking_cubit.dart';
import 'package:gps_task/presentation/widgets/location_item.dart';
import 'package:gps_task/presentation/widgets/location_list_empty.dart';
import 'package:gps_task/presentation/widgets/location_list_error.dart';
import 'package:gps_task/presentation/widgets/location_list_initial.dart';
import 'package:gps_task/presentation/widgets/location_list_loading.dart';

class LocationList extends StatelessWidget {
  const LocationList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocationTrackingCubit, LocationTrackingState>(
      builder: (context, state) {
        if (state is LocationTrackingLoading) {
          return const LocationListLoading();
        }

        if (state is LocationTrackingInitial) {
          return const LocationListInitial();
        }

        if (state is LocationTrackingSuccess) {
          final locations = state.locations;
          if (locations.isEmpty) {
            return const LocationListEmpty();
          }
          return ListView.separated(
            itemCount: locations.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              return LocationItem(location: locations[index]);
            },
          );
        }

        if (state is LocationTrackingPermissionDenied ||
            state is LocationTrackingError) {
          final message = state is LocationTrackingPermissionDenied
              ? state.message
              : (state as LocationTrackingError).message;
          return LocationListError(message: message);
        }

        return const SizedBox.shrink();
      },
    );
  }
}
