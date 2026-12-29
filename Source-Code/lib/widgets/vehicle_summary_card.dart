import 'package:flutter/material.dart';

import '../models/app_preferences.dart';
import '../models/vehicle.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import 'car_illustration.dart';

/// Premium automotive hero card for the currently active vehicle.
class VehicleSummaryCard extends StatelessWidget {
  final Vehicle vehicle;
  final DistanceUnit distanceUnit;
  final int serviceCount;
  final double totalSpend;
  final VoidCallback onLogService;

  const VehicleSummaryCard({
    super.key,
    required this.vehicle,
    required this.distanceUnit,
    required this.serviceCount,
    required this.totalSpend,
    required this.onLogService,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.darkNavy,
            AppTheme.navyElevated,
            Color(0xFF163D82),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkNavy.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 460;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.performanceOrange
                                  .withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppTheme.performanceOrange
                                    .withValues(alpha: 0.6),
                              ),
                            ),
                            child: const Text(
                              'ACTIVE VEHICLE',
                              style: TextStyle(
                                color: AppTheme.crispWhite,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            vehicle.name,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: AppTheme.crispWhite,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            vehicle.displaySubtitle,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isWide)
                      const CarIllustration(
                        width: 150,
                        height: 70,
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _StatPill(
                      icon: Icons.speed,
                      label: Formatters.formatOdometer(
                        vehicle.odometer,
                        distanceUnit,
                      ),
                    ),
                    _StatPill(
                      icon: Icons.build_outlined,
                      label: '$serviceCount Services',
                    ),
                    _StatPill(
                      icon: Icons.attach_money,
                      label: Formatters.formatCurrency(totalSpend),
                    ),
                    FilledButton.icon(
                      onPressed: onLogService,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.performanceOrange,
                        foregroundColor: AppTheme.crispWhite,
                      ),
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Log DIY'),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _StatPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppTheme.crispWhite),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.crispWhite,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
