import 'package:flutter/material.dart';

import '../providers/car_care_provider.dart';
import 'garage_screen.dart';
import 'service_log_screen.dart';

/// Unified Tracker tab combining Service Logs and Garage vehicle management.
class TrackerScreen extends StatelessWidget {
  final CarCareProvider provider;

  const TrackerScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.build_outlined), text: 'Service Log'),
              Tab(icon: Icon(Icons.directions_car_outlined), text: 'Garage'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                ServiceLogScreen(provider: provider),
                GarageScreen(provider: provider),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
