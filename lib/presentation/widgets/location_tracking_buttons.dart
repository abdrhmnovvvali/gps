import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gps_task/cubits/location_tracking/location_tracking_cubit.dart';

class LocationTrackingButtons extends StatelessWidget {
  const LocationTrackingButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocationTrackingCubit, LocationTrackingState>(
      builder: (context, state) {
        final isLoading = state is LocationTrackingLoading;

        return Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: isLoading
                    ? null
                    : () => context.read<LocationTrackingCubit>().startTracking(),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Tracking'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: isLoading
                    ? null
                    : () => context.read<LocationTrackingCubit>().stopTracking(),
                icon: const Icon(Icons.stop),
                label: const Text('Stop Tracking'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
