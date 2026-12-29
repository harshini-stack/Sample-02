import 'package:flutter/material.dart';

import '../models/care_category.dart';
import '../models/diy_guide.dart';
import '../providers/car_care_provider.dart';
import '../theme/app_theme.dart';
import '../utils/category_icons.dart';
import '../widgets/guide_detail_sheet.dart';
import '../widgets/record_form_dialog.dart';

/// Detail screen for a selected CarCareDIY category showing image, tips, and guides.
class CategoryDetailScreen extends StatelessWidget {
  final CareCategory category;
  final List<DiyGuide> guides;
  final CarCareProvider? provider;

  const CategoryDetailScreen({
    super.key,
    required this.category,
    required this.guides,
    this.provider,
  });

  Future<void> _logCategoryService(BuildContext context) async {
    final p = provider;
    final vehicle = p?.selectedVehicle;
    if (p == null || vehicle == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Select or add a vehicle in Tracker > Garage first.'),
        ),
      );
      return;
    }
    final record = await showDialog(
      context: context,
      builder: (_) => RecordFormDialog(
        vehicle: vehicle,
        distanceUnit: p.distanceUnit,
      ),
    );
    if (record != null) {
      await p.addRecord(record);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Logged ${record.title}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final matchingGuides = guides
        .where((g) => g.category == category.serviceCategory)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(category.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppTheme.darkNavy, AppTheme.navyElevated],
              ),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    category.imageAsset,
                    width: 84,
                    height: 84,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 84,
                      height: 84,
                      color: AppTheme.navySurface,
                      child: Icon(
                        category.serviceCategory.icon,
                        color: AppTheme.performanceOrange,
                        size: 36,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.title,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: AppTheme.crispWhite,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        category.subtitle,
                        style: const TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 10),
                      FilledButton.icon(
                        onPressed: () => _logCategoryService(context),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.performanceOrange,
                          foregroundColor: AppTheme.crispWhite,
                        ),
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text('Log Service'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.tips_and_updates_outlined,
                color: AppTheme.performanceOrange,
              ),
              title: Text('Quick Tip', style: theme.textTheme.titleSmall),
              subtitle: Text(category.quickTip),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'DIY Guides for ${category.title}',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (matchingGuides.isEmpty)
            const Card(
              child: ListTile(
                leading: Icon(Icons.menu_book_outlined),
                title: Text('No guides found for this category yet.'),
              ),
            )
          else
            ...matchingGuides.map(
              (guide) => Card(
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.automotiveBlue.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      guide.category.icon,
                      color: AppTheme.automotiveBlue,
                    ),
                  ),
                  title: Text(guide.title, style: theme.textTheme.titleSmall),
                  subtitle: Text(
                    '${guide.difficulty} • ~${guide.estimatedMinutes} min',
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    color: AppTheme.performanceOrange,
                  ),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      useSafeArea: true,
                      builder: (_) => GuideDetailSheet(guide: guide),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
