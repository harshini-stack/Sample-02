import 'package:flutter/material.dart';

import '../models/app_preferences.dart';
import '../models/maintenance_record.dart';
import '../theme/app_theme.dart';
import '../utils/category_icons.dart';
import '../utils/formatters.dart';

/// List card for a single logged DIY maintenance record.
class ServiceRecordTile extends StatelessWidget {
  final MaintenanceRecord record;
  final DistanceUnit distanceUnit;
  final VoidCallback? onDelete;

  const ServiceRecordTile({
    super.key,
    required this.record,
    required this.distanceUnit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppTheme.automotiveBlue.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(record.category.icon, color: AppTheme.automotiveBlue),
        ),
        title: Text(
          record.title,
          style: theme.textTheme.titleSmall,
        ),
        subtitle: Text(
          '${record.category.label} • '
          '${Formatters.formatDate(record.date)} • '
          '${Formatters.formatOdometer(record.odometer, distanceUnit)}'
          '${record.notes.isNotEmpty ? '\n${record.notes}' : ''}',
        ),
        isThreeLine: record.notes.isNotEmpty,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.performanceOrange.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                Formatters.formatCurrency(record.cost),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.performanceOrange,
                ),
              ),
            ),
            if (onDelete != null)
              IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Delete log',
                onPressed: onDelete,
              ),
          ],
        ),
      ),
    );
  }
}
