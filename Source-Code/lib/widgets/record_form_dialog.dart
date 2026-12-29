import 'package:flutter/material.dart';

import '../models/app_preferences.dart';
import '../models/maintenance_record.dart';
import '../models/vehicle.dart';

/// Dialog for logging a new DIY maintenance record.
class RecordFormDialog extends StatefulWidget {
  final Vehicle vehicle;
  final DistanceUnit distanceUnit;

  const RecordFormDialog({
    super.key,
    required this.vehicle,
    required this.distanceUnit,
  });

  @override
  State<RecordFormDialog> createState() => _RecordFormDialogState();
}

class _RecordFormDialogState extends State<RecordFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  late final TextEditingController _odometerController;
  final _costController = TextEditingController(text: '0');
  final _nextOdometerController = TextEditingController();
  final _notesController = TextEditingController();
  ServiceCategory _category = ServiceCategory.oil;

  @override
  void initState() {
    super.initState();
    _odometerController =
        TextEditingController(text: widget.vehicle.odometer.toString());
  }

  @override
  void dispose() {
    _titleController.dispose();
    _odometerController.dispose();
    _costController.dispose();
    _nextOdometerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final nextOdoText = _nextOdometerController.text.trim();
    final record = MaintenanceRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      vehicleId: widget.vehicle.id,
      title: _titleController.text.trim(),
      category: _category,
      date: DateTime.now(),
      odometer: int.parse(_odometerController.text.trim()),
      cost: double.tryParse(_costController.text.trim()) ?? 0.0,
      notes: _notesController.text.trim(),
      nextDueOdometer: nextOdoText.isEmpty ? null : int.tryParse(nextOdoText),
    );
    Navigator.of(context).pop(record);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Log DIY Maintenance'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<ServiceCategory>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: ServiceCategory.values
                    .map(
                      (c) => DropdownMenuItem(value: c, child: Text(c.label)),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _category = val);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Service Title (e.g. 5W-30 Oil Change)',
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Enter a title' : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _odometerController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Odometer (${widget.distanceUnit.label})',
                      ),
                      validator: (v) {
                        final parsed = int.tryParse(v ?? '');
                        if (parsed == null || parsed < 0) {
                          return 'Valid >= 0';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _costController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(labelText: 'Cost (\$)'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nextOdometerController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText:
                      'Next Due Odometer (${widget.distanceUnit.label}, optional)',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Notes (optional)'),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Save Log'),
        ),
      ],
    );
  }
}
