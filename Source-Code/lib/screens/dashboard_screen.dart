import 'package:flutter/material.dart';

import '../data/default_guides.dart';
import '../models/care_category.dart';
import '../models/diy_guide.dart';
import '../models/maintenance_record.dart';
import '../providers/car_care_provider.dart';
import '../theme/app_theme.dart';
import '../utils/category_icons.dart';
import '../widgets/car_illustration.dart';
import '../widgets/category_grid.dart';
import '../widgets/empty_state_card.dart';
import '../widgets/guide_detail_sheet.dart';
import '../widgets/maintenance_alert_tile.dart';
import '../widgets/record_form_dialog.dart';
import '../widgets/service_record_tile.dart';
import '../widgets/vehicle_form_dialog.dart';
import '../widgets/vehicle_summary_card.dart';
import 'category_detail_screen.dart';

class _VideoPreview {
  final String title;
  final ServiceCategory category;
  final String duration;
  final String level;

  const _VideoPreview({
    required this.title,
    required this.category,
    required this.duration,
    required this.level,
  });
}

const List<_VideoPreview> _featuredVideos = [
  _VideoPreview(
    title: '5-Minute Oil & Filter Change',
    category: ServiceCategory.oil,
    duration: '06:45',
    level: 'Beginner',
  ),
  _VideoPreview(
    title: 'Tire Rotation & Tread Check',
    category: ServiceCategory.tires,
    duration: '05:20',
    level: 'Easy',
  ),
  _VideoPreview(
    title: 'Brake Pads & Rotors Inspection',
    category: ServiceCategory.brakes,
    duration: '08:10',
    level: 'Intermediate',
  ),
];

/// Home dashboard with welcome section, search, 6 feature shortcuts,
/// featured maintenance guides, video previews, and vehicle tracking summary.
class DashboardScreen extends StatefulWidget {
  final CarCareProvider provider;
  final ValueChanged<int> onSelectTab;

  const DashboardScreen({
    super.key,
    required this.provider,
    required this.onSelectTab,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _searchQuery = '';

  Future<void> _addVehicle() async {
    final vehicle = await showDialog(
      context: context,
      builder: (_) =>
          VehicleFormDialog(distanceUnit: widget.provider.distanceUnit),
    );
    if (vehicle != null) {
      await widget.provider.addVehicle(vehicle);
    }
  }

  Future<void> _logService() async {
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

  void _openGuide(DiyGuide guide) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => GuideDetailSheet(guide: guide),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final vehicle = widget.provider.selectedVehicle;
    final records = widget.provider.activeVehicleRecords;
    final alerts = widget.provider.alertRecords;
    final unit = widget.provider.distanceUnit;
    final q = _searchQuery.trim().toLowerCase();

    final matchingGuides = q.isEmpty
        ? defaultDiyGuides.take(3).toList()
        : defaultDiyGuides
            .where((g) =>
                g.title.toLowerCase().contains(q) ||
                g.category.label.toLowerCase().contains(q))
            .toList();

    final matchingVideos = q.isEmpty
        ? _featuredVideos
        : _featuredVideos
            .where((v) =>
                v.title.toLowerCase().contains(q) ||
                v.category.label.toLowerCase().contains(q))
            .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 1. Welcome / Active Vehicle Section
        if (vehicle == null)
          _WelcomeBanner(onAddVehicle: _addVehicle)
        else
          VehicleSummaryCard(
            vehicle: vehicle,
            distanceUnit: unit,
            serviceCount: records.length,
            totalSpend: widget.provider.activeVehicleTotalSpend,
            onLogService: _logService,
          ),
        const SizedBox(height: 16),

        // 2. Search Bar
        TextField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Search guides, videos, or car care topics...',
          ),
          onChanged: (val) => setState(() => _searchQuery = val),
        ),
        const SizedBox(height: 20),

        // 3. Shortcuts to All Six Features
        Text('Quick Shortcuts', style: theme.textTheme.titleMedium),
        const SizedBox(height: 10),
        _ShortcutsGrid(onSelectTab: widget.onSelectTab),
        const SizedBox(height: 22),

        // 4. Four Maintenance Categories
        Text('Maintenance Categories', style: theme.textTheme.titleMedium),
        const SizedBox(height: 10),
        CategoryGrid(
          onCategoryTap: (CareCategory category) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => CategoryDetailScreen(
                  category: category,
                  guides: defaultDiyGuides,
                  provider: widget.provider,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 22),

        // 4. Featured Maintenance Guides
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Featured Maintenance Guides',
                style: theme.textTheme.titleMedium),
            TextButton(
              onPressed: () => widget.onSelectTab(1),
              child: const Text('All Guides'),
            ),
          ],
        ),
        const SizedBox(height: 6),
        if (matchingGuides.isEmpty)
          const Card(
            child: ListTile(
              leading: Icon(Icons.search_off),
              title: Text('No matching guides'),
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
                  child: Icon(guide.category.icon,
                      color: AppTheme.automotiveBlue),
                ),
                title: Text(guide.title, style: theme.textTheme.titleSmall),
                subtitle: Text(
                  '${guide.category.label} • ${guide.difficulty} • ~${guide.estimatedMinutes} min',
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  color: AppTheme.performanceOrange,
                ),
                onTap: () => _openGuide(guide),
              ),
            ),
          ),
        const SizedBox(height: 20),

        // 5. Video Previews
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Video Previews', style: theme.textTheme.titleMedium),
            TextButton(
              onPressed: () => widget.onSelectTab(2),
              child: const Text('All Videos'),
            ),
          ],
        ),
        const SizedBox(height: 6),
        if (matchingVideos.isEmpty)
          const Card(
            child: ListTile(
              leading: Icon(Icons.videocam_off_outlined),
              title: Text('No matching video previews'),
            ),
          )
        else
          SizedBox(
            height: 156,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: matchingVideos.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final video = matchingVideos[index];
                return SizedBox(
                  width: 220,
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => widget.onSelectTab(2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 68,
                            width: double.infinity,
                            color: AppTheme.darkNavy,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  video.category.icon,
                                  color: Colors.white70,
                                ),
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: const BoxDecoration(
                                    color: AppTheme.performanceOrange,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.play_arrow_rounded,
                                    color: AppTheme.crispWhite,
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  video.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleSmall,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${video.duration} • ${video.level}',
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

        // 6. Active Vehicle Alerts & Recent Logs
        if (vehicle != null) ...[
          const SizedBox(height: 20),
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
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent Services', style: theme.textTheme.titleMedium),
              TextButton(
                onPressed: () => widget.onSelectTab(5),
                child: const Text('Open Tracker'),
              ),
            ],
          ),
          if (records.isEmpty)
            EmptyStateCard(
              icon: Icons.history,
              title: 'No Service Logs Yet',
              message:
                  'Record your first DIY oil change, tire check, or repair.',
              actionLabel: 'Log First Service',
              onAction: _logService,
            )
          else
            ...records.take(3).map(
                  (r) => ServiceRecordTile(record: r, distanceUnit: unit),
                ),
        ],
      ],
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  final VoidCallback onAddVehicle;

  const _WelcomeBanner({required this.onAddVehicle});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.darkNavy, AppTheme.navyElevated, Color(0xFF163D82)],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 460;
          return Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to CarCareDIY',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: AppTheme.crispWhite,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Your offline garage companion for DIY guides, videos, AR inspections, safety checks, and service tracking.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: onAddVehicle,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.performanceOrange,
                        foregroundColor: AppTheme.crispWhite,
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text('Add Vehicle'),
                    ),
                  ],
                ),
              ),
              if (isWide) ...[
                const SizedBox(width: 12),
                const CarIllustration(width: 150, height: 70),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _ShortcutsGrid extends StatelessWidget {
  final ValueChanged<int> onSelectTab;

  const _ShortcutsGrid({required this.onSelectTab});

  static const _shortcuts = [
    (index: 0, label: 'Home', icon: Icons.home_outlined),
    (index: 1, label: 'Guides', icon: Icons.menu_book_outlined),
    (index: 2, label: 'Videos', icon: Icons.play_circle_outline),
    (index: 3, label: 'AR Model', icon: Icons.view_in_ar_outlined),
    (index: 4, label: 'Safety', icon: Icons.health_and_safety_outlined),
    (index: 5, label: 'Tracker', icon: Icons.track_changes_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 720 ? 6 : 3;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.35,
          ),
          itemCount: _shortcuts.length,
          itemBuilder: (context, idx) {
            final item = _shortcuts[idx];
            return Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => onSelectTab(item.index),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item.icon,
                      color: item.index == 4
                          ? AppTheme.performanceOrange
                          : AppTheme.automotiveBlue,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.label,
                      style: theme.textTheme.labelLarge,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
