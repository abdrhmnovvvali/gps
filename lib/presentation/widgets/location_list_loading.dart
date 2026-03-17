import 'package:flutter/material.dart';

class LocationListLoading extends StatelessWidget {
  const LocationListLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
