import 'package:flutter/material.dart';

import '../models/maintenance_record.dart';
import '../providers/car_care_provider.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state_card.dart';
import '../widgets/record_form_dialog.dart';
import '../widgets/vehicle_form_dialog.dart';

/// Home dashboard showing active vehicle, alerts, spend summary, and recent logs.
class DashboardScreen extends StatelessWidget {
  final CarCareProvider provider;
  final VoidCallback onNavigateToLog;
  final VoidCallback onNavigateToGuides;

  const DashboardScreen({
    super.key,
    required this.provider,
    required this.onNavigateToLog,
    required this.onNavigateToGuides,
  });

  Future<void> _addVehicle(BuildContext context) async {
    final vehicle = await showDialog(
      context: context,
      builder: (_) => VehicleFormDialog(distanceUnit: provider.distanceUnit),
    );
    if (vehicle != null) {
      await provider.addVehicle(vehicle);
    }
  }

  Future<void> _logService(BuildContext context) async {
    final vehicle = provider.selectedVehicle;
    if (vehicle == null) return;
    final record = await showDialog<MaintenanceRecord>(
      context: context,
      builder: (_) => RecordFormDialog(
        vehicle: vehicle,
        distanceUnit: provider.distanceUnit,
      ),
    );
    if (record != null) {
      await provider.addRecord(record);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final vehicle = provider.selectedVehicle;

    if (vehicle == null) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          EmptyStateCard(
            icon: Icons.directions_car_outlined,
            title: 'Welcome to CarCareDIY',
            message:
                'Add your first vehicle to track odometer readings, DIY maintenance logs, and upcoming service intervals.',
            actionLabel: 'Add Vehicle',
            onAction: () => _addVehicle(context),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(Icons.menu_book_outlined,
                  color: theme.colorScheme.primary),
              title: const Text('Explore DIY Car Care Guides'),
              subtitle: const Text(
                  'Step-by-step instructions for oil, tires, brakes, filters, and battery.'),
              trailing: const Icon(Icons.chevron_right),
              onTap: onNavigateToGuides,
            ),
          ),
        ],
      );
    }

    final records = provider.activeVehicleRecords;
    final alerts = provider.alertRecords;
    final unit = provider.distanceUnit;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: theme.colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.directions_car,
                        color: theme.colorScheme.onPrimaryContainer),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        vehicle.name,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => _logService(context),
                      icon: const Icon(Icons.add),
                      label: const Text('Log DIY'),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  vehicle.displaySubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.speed, size: 18),
                      label: Text(
                          Formatters.formatOdometer(vehicle.odometer, unit)),
                    ),
                    Chip(
                      avatar: const Icon(Icons.build_outlined, size: 18),
                      label: Text('${records.length} Services'),
                    ),
                    Chip(
                      avatar: const Icon(Icons.attach_money, size: 18),
                      label: Text(
                        Formatters.formatCurrency(
                            provider.activeVehicleTotalSpend),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Maintenance Alerts',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        if (alerts.isEmpty)
          const Card(
            child: ListTile(
              leading: Icon(Icons.check_circle_outline, color: Colors.green),
              title: Text('All caught up!'),
              subtitle: Text('No overdue or upcoming maintenance alerts.'),
            ),
          )
        else
          ...alerts.map((record) {
            final status = record.dueStatus(currentOdometer: vehicle.odometer);
            final isOverdue = status == MaintenanceDueStatus.overdue;
            return Card(
              child: ListTile(
                leading: Icon(
                  isOverdue ? Icons.warning_amber_rounded : Icons.schedule,
                  color: isOverdue ? theme.colorScheme.error : Colors.orange,
                ),
                title: Text(record.title),
                subtitle: Text(
                  record.nextDueOdometer != null
                      ? 'Due at ${Formatters.formatOdometer(record.nextDueOdometer!, unit)}'
                      : 'Scheduled follow-up',
                ),
                trailing: Chip(
                  label: Text(isOverdue ? 'Overdue' : 'Due Soon'),
                ),
              ),
            );
          }),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Services',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            TextButton(
              onPressed: onNavigateToLog,
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 4),
        if (records.isEmpty)
          EmptyStateCard(
            icon: Icons.history,
            title: 'No Service Logs Yet',
            message: 'Record your first DIY oil change, tire check, or repair.',
            actionLabel: 'Log First Service',
            onAction: () => _logService(context),
          )
        else
          ...records.take(3).map(
                (r) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.build_circle_outlined),
                    title: Text(r.title),
                    subtitle: Text(
                      '${r.category.label} • ${Formatters.formatDate(r.date)}',
                    ),
                    trailing: Text(
                      Formatters.formatCurrency(r.cost),
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                ),
              ),
      ],
    );
  }
}
