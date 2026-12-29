import 'maintenance_record.dart';

/// Featured CarCareDIY maintenance category with an illustration asset.
class CareCategory {
  final String id;
  final String title;
  final String subtitle;
  final String imageAsset;
  final ServiceCategory serviceCategory;
  final String quickTip;

  const CareCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    required this.serviceCategory,
    required this.quickTip,
  });
}

const List<CareCategory> featuredCareCategories = [
  CareCategory(
    id: 'cat-wipers',
    title: 'Wiper Blades',
    subtitle: 'Visibility & rubber wear',
    imageAsset: 'assets/images/wiper_blades.jpg',
    serviceCategory: ServiceCategory.wipers,
    quickTip: 'Replace blades every 6–12 months or at the first sign of streaking.',
  ),
  CareCategory(
    id: 'cat-coolant',
    title: 'Coolant',
    subtitle: 'Level, flush & leaks',
    imageAsset: 'assets/images/coolant.jpg',
    serviceCategory: ServiceCategory.fluids,
    quickTip: 'Only check or open the coolant reservoir when the engine is completely cool.',
  ),
  CareCategory(
    id: 'cat-bulbs',
    title: 'Vehicle Bulbs',
    subtitle: 'Headlights, brake & signal',
    imageAsset: 'assets/images/vehicle_bulbs.jpg',
    serviceCategory: ServiceCategory.bulbs,
    quickTip: 'Wear clean gloves when installing halogen bulbs; skin oil shortens bulb life.',
  ),
  CareCategory(
    id: 'cat-battery',
    title: 'Battery Maintenance',
    subtitle: '12V test & terminals',
    imageAsset: 'assets/images/battery_maintenance.jpg',
    serviceCategory: ServiceCategory.battery,
    quickTip: 'Always disconnect the negative (-) terminal first and reconnect it last.',
  ),
];
