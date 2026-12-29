import 'package:flutter/material.dart';

import '../models/maintenance_record.dart';
import '../theme/app_theme.dart';
import '../utils/category_icons.dart';

class _DiyVideoItem {
  final String id;
  final String title;
  final ServiceCategory category;
  final String duration;
  final String level;
  final String summary;
  final List<String> keyChapters;

  const _DiyVideoItem({
    required this.id,
    required this.title,
    required this.category,
    required this.duration,
    required this.level,
    required this.summary,
    required this.keyChapters,
  });
}

const List<_DiyVideoItem> _diyVideos = [
  _DiyVideoItem(
    id: 'vid-oil',
    title: '5-Minute Oil & Filter Change Walkthrough',
    category: ServiceCategory.oil,
    duration: '06:45',
    level: 'Beginner',
    summary: 'Step-by-step lift, drain plug torque, filter priming, and dipstick check.',
    keyChapters: [
      '00:00 Warm up & jack stand setup',
      '01:40 Draining old engine oil safely',
      '03:30 Replacing & hand-tightening filter',
      '05:10 Refilling & checking for leaks',
    ],
  ),
  _DiyVideoItem(
    id: 'vid-tires',
    title: 'Tire Rotation & Tread Depth Check',
    category: ServiceCategory.tires,
    duration: '05:20',
    level: 'Easy',
    summary: 'Learn directional vs. non-directional rotation patterns and lug torque.',
    keyChapters: [
      '00:00 Choosing the right rotation pattern',
      '01:50 Checking tread wear indicators',
      '03:40 Star-pattern lug nut torque',
    ],
  ),
  _DiyVideoItem(
    id: 'vid-brakes',
    title: 'Inspecting Brake Pads & Rotors at Home',
    category: ServiceCategory.brakes,
    duration: '08:10',
    level: 'Intermediate',
    summary: 'Spot worn pads, caliper slide pin sticking, and rotor scoring.',
    keyChapters: [
      '00:00 Wheel removal & safety chocks',
      '02:15 Measuring pad thickness',
      '05:00 Checking rotor lip & surface',
    ],
  ),
  _DiyVideoItem(
    id: 'vid-battery',
    title: 'Battery Health Test & Terminal Cleaning',
    category: ServiceCategory.battery,
    duration: '04:30',
    level: 'Easy',
    summary: 'Use a multimeter to verify 12.6V resting and 14.2V alternator output.',
    keyChapters: [
      '00:00 Resting vs. charging voltage test',
      '02:00 Safe negative-first disconnect',
      '03:20 Cleaning & dielectric protection',
    ],
  ),
];

/// Curated offline DIY automotive video tutorials screen.
class VideosScreen extends StatefulWidget {
  const VideosScreen({super.key});

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  ServiceCategory? _filter;

  void _openVideoPreview(_DiyVideoItem video) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 170,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: [AppTheme.darkNavy, AppTheme.navyElevated],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: const BoxDecoration(
                        color: AppTheme.performanceOrange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        size: 36,
                        color: AppTheme.crispWhite,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${video.duration} • ${video.level}',
                      style: const TextStyle(
                        color: AppTheme.crispWhite,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(video.title, style: theme.textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(video.summary, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 14),
              Text('Chapters', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              ...video.keyChapters.map(
                (c) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.play_circle_outline,
                        size: 18,
                        color: AppTheme.automotiveBlue,
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(c)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = _filter == null
        ? _diyVideos
        : _diyVideos.where((v) => v.category == _filter).toList();

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              FilterChip(
                label: const Text('All'),
                selected: _filter == null,
                onSelected: (_) => setState(() => _filter = null),
              ),
              const SizedBox(width: 8),
              ...[
                ServiceCategory.oil,
                ServiceCategory.tires,
                ServiceCategory.brakes,
                ServiceCategory.battery,
              ].map(
                (c) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(c.label),
                    selected: _filter == c,
                    onSelected: (_) => setState(() => _filter = c),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final video = items[index];
              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppTheme.darkNavy,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      video.category.icon,
                      color: AppTheme.performanceOrange,
                    ),
                  ),
                  title: Text(video.title, style: theme.textTheme.titleSmall),
                  subtitle: Text(
                    '${video.category.label} • ${video.duration} • ${video.level}',
                  ),
                  trailing: const Icon(
                    Icons.play_circle_fill,
                    color: AppTheme.automotiveBlue,
                    size: 30,
                  ),
                  onTap: () => _openVideoPreview(video),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
