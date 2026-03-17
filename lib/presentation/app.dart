import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gps_task/core/di/locator.dart';
import 'package:gps_task/cubits/location_tracking/location_tracking_cubit.dart';
import 'package:gps_task/presentation/location_tracking_page.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with WidgetsBindingObserver {
  late final LocationTrackingCubit _locationCubit;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _locationCubit = locator<LocationTrackingCubit>();
    _locationCubit.requestPermissionAndLoad();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _locationCubit.onAppLifecycleChanged(state);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _locationCubit,
      child: MaterialApp(
        title: 'GPS Task',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const LocationTrackingPage(),
      ),
    );
  }
}
