import 'package:flutter/material.dart';
import 'package:gps_task/data/models/location_model.dart';

class LocationItem extends StatelessWidget {
  const LocationItem({super.key, required this.location});

  final LocationModel location;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${location.latitude.toStringAsFixed(6)}, ${location.longitude.toStringAsFixed(6)}',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            Text(
              'Accuracy: ${location.accuracy.toStringAsFixed(1)} m',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              location.timestamp,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
