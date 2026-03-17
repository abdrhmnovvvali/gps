import 'package:flutter/material.dart';

class LocationTrackingAppBar extends StatelessWidget implements PreferredSizeWidget {
  const LocationTrackingAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Lokasiya İzləmə'),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
    );
  }
}
