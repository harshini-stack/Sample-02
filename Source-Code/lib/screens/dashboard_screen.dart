import 'package:flutter/material.dart';

import '../models/maintenance_record.dart';
import '../providers/car_care_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state_card.dart';
import '../widgets/maintenance_alert_tile.dart';
import '../widgets/record_form_dialog.dart';
import '../widgets/service_record_tile.dart';
import '../widgets/vehicle_form_dialog.dart';
import '../widgets/vehicle_summary_card.dart';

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
            showCarIllustration: true,
            title: 'Welcome to CarCareDIY',
            message:
                'Add your first vehicle to track odometer readings, DIY maintenance logs, and upcoming service intervals.',
            actionLabel: 'Add Vehicle',
            onAction: () => _addVehicle(context),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.automotiveBlue.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.menu_book_outlined,
                  color: AppTheme.automotiveBlue,
                ),
              ),
              title: Text(
                'Explore DIY Car Care Guides',
                style: theme.textTheme.titleSmall,
              ),
              subtitle: const Text(
                'Step-by-step instructions for oil, tires, brakes, filters, and battery.',
              ),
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

    final alertsSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Maintenance Alerts', style: theme.textTheme.titleMedium),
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
          ...alerts.map(
            (record) => MaintenanceAlertTile(
              record: record,
              currentOdometer: vehicle.odometer,
              distanceUnit: unit,
            ),
          ),
      ],
    );

    final recentSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Recent Services', style: theme.textTheme.titleMedium),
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
                (r) => ServiceRecordTile(record: r, distanceUnit: unit),
              ),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 720;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            VehicleSummaryCard(
              vehicle: vehicle,
              distanceUnit: unit,
              serviceCount: records.length,
              totalSpend: provider.activeVehicleTotalSpend,
              onLogService: () => _logService(context),
            ),
            const SizedBox(height: 20),
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: alertsSection),
                  const SizedBox(width: 16),
                  Expanded(child: recentSection),
                ],
              )
            else ...[
              alertsSection,
              const SizedBox(height: 16),
              recentSection,
            ],
          ],
        );
      },
    );
  }
}
