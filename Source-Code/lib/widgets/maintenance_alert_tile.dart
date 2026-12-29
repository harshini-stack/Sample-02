import 'package:flutter/material.dart';

import '../models/app_preferences.dart';
import '../models/maintenance_record.dart';
import '../theme/app_theme.dart';
import '../utils/category_icons.dart';
import '../utils/formatters.dart';

/// Displays an upcoming or overdue maintenance alert card.
class MaintenanceAlertTile extends StatelessWidget {
  final MaintenanceRecord record;
  final int currentOdometer;
  final DistanceUnit distanceUnit;

  const MaintenanceAlertTile({
    super.key,
    required this.record,
    required this.currentOdometer,
    required this.distanceUnit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = record.dueStatus(currentOdometer: currentOdometer);
    final isOverdue = status == MaintenanceDueStatus.overdue;
    final badgeColor =
        isOverdue ? theme.colorScheme.error : AppTheme.performanceOrange;

    return Card(
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: badgeColor.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            record.category.icon,
            color: badgeColor,
          ),
        ),
        title: Text(record.title, style: theme.textTheme.titleSmall),
        subtitle: Text(
          record.nextDueOdometer != null
              ? 'Due at ${Formatters.formatOdometer(record.nextDueOdometer!, distanceUnit)}'
              : 'Scheduled follow-up',
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: badgeColor.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            isOverdue ? 'Overdue' : 'Due Soon',
            style: TextStyle(
              color: badgeColor,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
