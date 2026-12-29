import 'package:flutter/material.dart';

import '../models/app_preferences.dart';
import '../providers/car_care_provider.dart';

/// Settings screen for theme, distance units, and data reset.
class SettingsScreen extends StatelessWidget {
  final CarCareProvider provider;

  const SettingsScreen({super.key, required this.provider});

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset All Data?'),
        content: const Text(
          'This will permanently delete all vehicles, maintenance logs, and preferences.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await provider.resetAllData();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('All CarCareDIY data cleared.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Appearance',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                          value: ThemeMode.system, label: Text('System')),
                      ButtonSegment(
                          value: ThemeMode.light, label: Text('Light')),
                      ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                    ],
                    selected: {provider.themeMode},
                    onSelectionChanged: (set) =>
                        provider.setThemeMode(set.first),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Distance Unit',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  SegmentedButton<DistanceUnit>(
                    segments: const [
                      ButtonSegment(
                          value: DistanceUnit.km, label: Text('Kilometers (km)')),
                      ButtonSegment(
                          value: DistanceUnit.mi, label: Text('Miles (mi)')),
                    ],
                    selected: {provider.distanceUnit},
                    onSelectionChanged: (set) =>
                        provider.setDistanceUnit(set.first),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Icon(Icons.delete_forever_outlined,
                  color: Theme.of(context).colorScheme.error),
              title: const Text('Reset All Local Data'),
              subtitle: const Text('Clear vehicles, logs, and preferences'),
              onTap: () => _confirmReset(context),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('CarCareDIY'),
              subtitle: Text('Offline-first DIY vehicle maintenance tracker'),
            ),
          ),
        ],
      ),
    );
  }
}
