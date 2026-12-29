import 'package:flutter/material.dart';

import '../models/maintenance_record.dart';
import '../theme/app_theme.dart';
import '../utils/category_icons.dart';
import '../widgets/car_illustration.dart';

class _VehicleHotspot {
  final String name;
  final ServiceCategory category;
  final String interval;
  final String specTip;

  const _VehicleHotspot({
    required this.name,
    required this.category,
    required this.interval,
    required this.specTip,
  });
}

const List<_VehicleHotspot> _hotspots = [
  _VehicleHotspot(
    name: 'Engine & Oil Filter',
    category: ServiceCategory.oil,
    interval: 'Every 5,000–7,500 mi (8,000–12,000 km)',
    specTip: 'Verify oil viscosity (e.g., 0W-20 / 5W-30) on the oil filler cap.',
  ),
  _VehicleHotspot(
    name: 'Brake Pads & Rotors',
    category: ServiceCategory.brakes,
    interval: 'Inspect every 10,000 mi (16,000 km)',
    specTip: 'Replace pads if lining is under 3 mm; check for rotor lipping.',
  ),
  _VehicleHotspot(
    name: '12V Battery & Terminals',
    category: ServiceCategory.battery,
    interval: 'Test every 6 months',
    specTip: 'Healthy resting voltage is 12.6V+; charging should read 13.8V–14.4V.',
  ),
  _VehicleHotspot(
    name: 'Tires & Alignment',
    category: ServiceCategory.tires,
    interval: 'Rotate every 5,000–7,500 mi',
    specTip: 'Check cold PSI against the driver door-jamb placard.',
  ),
  _VehicleHotspot(
    name: 'Engine & Cabin Air Filters',
    category: ServiceCategory.filters,
    interval: 'Replace every 15,000–20,000 mi',
    specTip: 'Match airflow arrows on cabin filter housing before closing.',
  ),
];

/// Interactive AR-style vehicle component inspector screen.
class ArModelScreen extends StatefulWidget {
  const ArModelScreen({super.key});

  @override
  State<ArModelScreen> createState() => _ArModelScreenState();
}

class _ArModelScreenState extends State<ArModelScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selected = _hotspots[_selectedIndex];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppTheme.darkNavy, AppTheme.navyElevated],
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'AR COMPONENT INSPECTOR',
                    style: TextStyle(
                      color: AppTheme.performanceOrange,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.automotiveBlue.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Interactive 3D View',
                      style: TextStyle(
                        color: AppTheme.crispWhite,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const CarIllustration(width: 240, height: 110),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: _hotspots.asMap().entries.map((entry) {
                  final isSelected = entry.key == _selectedIndex;
                  return ChoiceChip(
                    avatar: Icon(
                      entry.value.category.icon,
                      size: 16,
                      color: isSelected
                          ? AppTheme.crispWhite
                          : AppTheme.automotiveBlue,
                    ),
                    label: Text(entry.value.name),
                    selected: isSelected,
                    selectedColor: AppTheme.performanceOrange,
                    labelStyle: TextStyle(
                      color: isSelected ? AppTheme.crispWhite : null,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) =>
                        setState(() => _selectedIndex = entry.key),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.automotiveBlue.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        selected.category.icon,
                        color: AppTheme.automotiveBlue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(selected.name, style: theme.textTheme.titleMedium),
                          Text(
                            selected.category.label,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                Text('Recommended Interval', style: theme.textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(selected.interval, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 12),
                Text('DIY Inspection Tip', style: theme.textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(selected.specTip, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
