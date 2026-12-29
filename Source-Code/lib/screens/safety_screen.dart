import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class _SafetyRule {
  final String title;
  final String detail;
  final IconData icon;

  const _SafetyRule({
    required this.title,
    required this.detail,
    required this.icon,
  });
}

const List<_SafetyRule> _safetyRules = [
  _SafetyRule(
    title: 'Never Rely on a Jack Alone',
    detail:
        'Always place rated jack stands under manufacturer lift points and chock the opposite wheels.',
    icon: Icons.warning_amber_rounded,
  ),
  _SafetyRule(
    title: 'Wear Eye & Hand Protection',
    detail:
        'Use ANSI-rated safety glasses and nitrile/mechanic gloves when handling oil, coolant, or brake cleaner.',
    icon: Icons.health_and_safety_outlined,
  ),
  _SafetyRule(
    title: 'Let Hot Components Cool',
    detail:
        'Never open a pressurized coolant reservoir or touch exhaust manifolds while the engine is hot.',
    icon: Icons.thermostat_outlined,
  ),
  _SafetyRule(
    title: 'Disconnect Negative Battery First',
    detail:
        'Prevent accidental short circuits by removing the (-) terminal first and reconnecting it last.',
    icon: Icons.battery_alert_outlined,
  ),
];

/// Interactive DIY automotive safety checklist and hazard reference screen.
class SafetyScreen extends StatefulWidget {
  const SafetyScreen({super.key});

  @override
  State<SafetyScreen> createState() => _SafetyScreenState();
}

class _SafetyScreenState extends State<SafetyScreen> {
  final List<String> _preWorkItems = const [
    'Vehicle parked on flat, level concrete',
    'Parking brake engaged & wheel chocks placed',
    'Rated jack stands positioned under frame/pinch welds',
    'Safety glasses & gloves ready',
    'Fire extinguisher & spill absorbent nearby',
  ];

  late final List<bool> _checked =
      List<bool>.filled(_preWorkItems.length, false);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completed = _checked.where((c) => c).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: AppTheme.darkNavy,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.performanceOrange.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.verified_user_outlined,
                    color: AppTheme.performanceOrange,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Pre-Work Safety Check',
                        style: TextStyle(
                          color: AppTheme.crispWhite,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$completed of ${_preWorkItems.length} checks completed',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: _preWorkItems.asMap().entries.map((entry) {
              return CheckboxListTile(
                value: _checked[entry.key],
                activeColor: AppTheme.performanceOrange,
                title: Text(entry.value),
                onChanged: (val) =>
                    setState(() => _checked[entry.key] = val ?? false),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16),
        Text('Essential DIY Safety Rules', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        ..._safetyRules.map(
          (rule) => Card(
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.performanceOrange.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(rule.icon, color: AppTheme.performanceOrange),
              ),
              title: Text(rule.title, style: theme.textTheme.titleSmall),
              subtitle: Text(rule.detail),
              isThreeLine: true,
            ),
          ),
        ),
      ],
    );
  }
}
