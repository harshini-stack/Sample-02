import 'package:flutter/material.dart';

import '../models/maintenance_record.dart';
import '../providers/car_care_provider.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state_card.dart';
import '../widgets/record_form_dialog.dart';

/// Displays and manages DIY maintenance history for the active vehicle.
class ServiceLogScreen extends StatefulWidget {
  final CarCareProvider provider;

  const ServiceLogScreen({super.key, required this.provider});

  @override
  State<ServiceLogScreen> createState() => _ServiceLogScreenState();
}

class _ServiceLogScreenState extends State<ServiceLogScreen> {
  ServiceCategory? _selectedCategory;

  Future<void> _addRecord() async {
    final vehicle = widget.provider.selectedVehicle;
    if (vehicle == null) return;
    final record = await showDialog<MaintenanceRecord>(
      context: context,
      builder: (_) => RecordFormDialog(
        vehicle: vehicle,
        distanceUnit: widget.provider.distanceUnit,
      ),
    );
    if (record != null) {
      await widget.provider.addRecord(record);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vehicle = widget.provider.selectedVehicle;
    if (vehicle == null) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: EmptyStateCard(
          icon: Icons.directions_car_outlined,
          title: 'No Active Vehicle',
          message: 'Add a vehicle in the Garage tab before logging services.',
        ),
      );
    }

    final allRecords = widget.provider.activeVehicleRecords;
    final filtered = _selectedCategory == null
        ? allRecords
        : allRecords.where((r) => r.category == _selectedCategory).toList();
    final unit = widget.provider.distanceUnit;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addRecord,
        icon: const Icon(Icons.add),
        label: const Text('Log Service'),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _selectedCategory == null,
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
                const SizedBox(width: 8),
                ...ServiceCategory.values.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(c.label),
                      selected: _selectedCategory == c,
                      onSelected: (_) => setState(() => _selectedCategory = c),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: EmptyStateCard(
                      icon: Icons.receipt_long_outlined,
                      title: 'No Maintenance Logs',
                      message: _selectedCategory == null
                          ? 'Tap "Log Service" to record DIY work for ${vehicle.name}.'
                          : 'No logs found in ${_selectedCategory!.label}.',
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final record = filtered[index];
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.build_outlined),
                          title: Text(record.title),
                          subtitle: Text(
                            '${record.category.label} • '
                            '${Formatters.formatDate(record.date)} • '
                            '${Formatters.formatOdometer(record.odometer, unit)}'
                            '${record.notes.isNotEmpty ? '\n${record.notes}' : ''}',
                          ),
                          isThreeLine: record.notes.isNotEmpty,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(Formatters.formatCurrency(record.cost)),
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                tooltip: 'Delete log',
                                onPressed: () =>
                                    widget.provider.deleteRecord(record.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
