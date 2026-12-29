import 'package:flutter/material.dart';

import '../data/default_guides.dart';
import '../models/care_category.dart';
import '../models/diy_guide.dart';
import '../services/guide_service.dart';
import '../theme/app_theme.dart';
import '../utils/category_icons.dart';
import '../widgets/category_grid.dart';
import '../widgets/guide_detail_sheet.dart';
import 'category_detail_screen.dart';

/// Offline step-by-step DIY car care guides with search, categories, and detail view.
class GuidesScreen extends StatefulWidget {
  const GuidesScreen({super.key});

  @override
  State<GuidesScreen> createState() => _GuidesScreenState();
}

class _GuidesScreenState extends State<GuidesScreen> {
  String _query = '';
  List<DiyGuide> _guides = defaultDiyGuides;

  @override
  void initState() {
    super.initState();
    _loadGuides();
  }

  Future<void> _loadGuides() async {
    final loaded = await GuideService.loadGuides();
    if (mounted) {
      setState(() => _guides = loaded);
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
    final q = _query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? _guides
        : _guides
            .where((g) =>
                g.title.toLowerCase().contains(q) ||
                g.category.label.toLowerCase().contains(q))
            .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search DIY guides (oil, tires, brakes...)',
            ),
            onChanged: (val) => setState(() => _query = val),
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 720;
              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                children: [
                  if (q.isEmpty) ...[
                    CategoryGrid(
                      onCategoryTap: (CareCategory category) {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => CategoryDetailScreen(
                              category: category,
                              guides: _guides,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (!isWide)
                    ...filtered.map((g) => _buildGuideCard(theme, g))
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 3.1,
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) =>
                          _buildGuideCard(theme, filtered[index]),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGuideCard(ThemeData theme, DiyGuide guide) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppTheme.automotiveBlue.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(guide.category.icon, color: AppTheme.automotiveBlue),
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
    );
  }
}
