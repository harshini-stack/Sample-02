import 'package:flutter/material.dart';

import '../models/vehicle.dart';
import '../providers/car_care_provider.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state_card.dart';
import '../widgets/vehicle_form_dialog.dart';

/// Manage vehicles in the user's garage.
class GarageScreen extends StatelessWidget {
  final CarCareProvider provider;

  const GarageScreen({super.key, required this.provider});

  Future<void> _addOrEditVehicle(BuildContext context, [Vehicle? existing]) async {
    final result = await showDialog<Vehicle>(
      context: context,
      builder: (_) => VehicleFormDialog(
        existing: existing,
        distanceUnit: provider.distanceUnit,
      ),
    );
    if (result == null) return;
    if (existing == null) {
      await provider.addVehicle(result);
    } else {
      await provider.updateVehicle(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = provider.vehicles;
    final selectedId = provider.selectedVehicle?.id;
    final unit = provider.distanceUnit;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addOrEditVehicle(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Vehicle'),
      ),
      body: vehicles.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: EmptyStateCard(
                icon: Icons.garage_outlined,
                title: 'Your Garage is Empty',
                message: 'Add your car, motorcycle, or truck to start tracking.',
                actionLabel: 'Add Vehicle',
                onAction: () => _addOrEditVehicle(context),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
              itemCount: vehicles.length,
              itemBuilder: (context, index) {
                final v = vehicles[index];
                final isSelected = v.id == selectedId;
                return Card(
                  child: ListTile(
                    leading: Icon(
                      isSelected
                          ? Icons.check_circle
                          : Icons.directions_car_outlined,
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : null,
                    ),
                    title: Text(v.name),
                    subtitle: Text(
                      '${v.displaySubtitle} • ${Formatters.formatOdometer(v.odometer, unit)}',
                    ),
                    onTap: () => provider.selectVehicle(v.id),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          tooltip: 'Edit vehicle',
                          onPressed: () => _addOrEditVehicle(context, v),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Delete vehicle',
                          onPressed: () => provider.deleteVehicle(v.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
