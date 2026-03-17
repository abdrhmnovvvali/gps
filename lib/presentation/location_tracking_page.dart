import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gps_task/cubits/location_tracking/location_tracking_cubit.dart';
import 'package:gps_task/presentation/widgets/location_list.dart';
import 'package:gps_task/presentation/widgets/location_tracking_app_bar.dart';
import 'package:gps_task/presentation/widgets/location_tracking_buttons.dart';

class LocationTrackingPage extends StatelessWidget {
  const LocationTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LocationTrackingCubit, LocationTrackingState>(
      listener: (context, state) {
        if (state is LocationTrackingPermissionDenied ||
            state is LocationTrackingError) {
          final message = state is LocationTrackingPermissionDenied
              ? state.message
              : (state as LocationTrackingError).message;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: const LocationTrackingAppBar(),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const LocationTrackingButtons(),
              const SizedBox(height: 24),
              Text(
                'Son 10 lokasiya',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: const LocationList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
