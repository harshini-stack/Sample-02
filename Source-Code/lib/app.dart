import 'package:flutter/material.dart';

import 'providers/car_care_provider.dart';
import 'screens/ar_model_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guides_screen.dart';
import 'screens/safety_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/tracker_screen.dart';
import 'screens/videos_screen.dart';
import 'theme/app_theme.dart';

/// Root widget for CarCareDIY with automotive Material 3 theming and 6-tab navigation.
class CarCareApp extends StatelessWidget {
  final CarCareProvider provider;

  const CarCareApp({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: provider,
      builder: (context, _) {
        return MaterialApp(
          title: 'CarCareDIY',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: provider.themeMode,
          home: _CarCareShell(provider: provider),
        );
      },
    );
  }
}

class _CarCareShell extends StatefulWidget {
  final CarCareProvider provider;

  const _CarCareShell({required this.provider});

  @override
  State<_CarCareShell> createState() => _CarCareShellState();
}

class _CarCareShellState extends State<_CarCareShell> {
  int _currentIndex = 0;

  static const _titles = [
    'CarCareDIY',
    'DIY Guides',
    'DIY Videos',
    'AR Model',
    'DIY Safety',
    'Tracker',
  ];

  static const _navItems = [
    (
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
    ),
    (
      label: 'Guides',
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book,
    ),
    (
      label: 'Videos',
      icon: Icons.play_circle_outline,
      selectedIcon: Icons.play_circle,
    ),
    (
      label: 'AR Model',
      icon: Icons.view_in_ar_outlined,
      selectedIcon: Icons.view_in_ar,
    ),
    (
      label: 'Safety',
      icon: Icons.health_and_safety_outlined,
      selectedIcon: Icons.health_and_safety,
    ),
    (
      label: 'Tracker',
      icon: Icons.track_changes_outlined,
      selectedIcon: Icons.track_changes,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(
        provider: widget.provider,
        onSelectTab: (index) => setState(() => _currentIndex = index),
      ),
      const GuidesScreen(),
      const VideosScreen(),
      const ArModelScreen(),
      const SafetyScreen(),
      TrackerScreen(provider: widget.provider),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final useRail = constraints.maxWidth >= 720;

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppTheme.performanceOrange,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.car_repair,
                    size: 18,
                    color: AppTheme.crispWhite,
                  ),
                ),
                const SizedBox(width: 10),
                Text(_titles[_currentIndex]),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_outlined),
                tooltip: 'Settings',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SettingsScreen(provider: widget.provider),
                    ),
                  );
                },
              ),
            ],
          ),
          body: useRail
              ? Row(
                  children: [
                    NavigationRail(
                      selectedIndex: _currentIndex,
                      onDestinationSelected: (index) =>
                          setState(() => _currentIndex = index),
                      labelType: NavigationRailLabelType.all,
                      destinations: _navItems
                          .map(
                            (item) => NavigationRailDestination(
                              icon: Icon(item.icon),
                              selectedIcon: Icon(item.selectedIcon),
                              label: Text(item.label),
                            ),
                          )
                          .toList(),
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1080),
                          child: pages[_currentIndex],
                        ),
                      ),
                    ),
                  ],
                )
              : pages[_currentIndex],
          bottomNavigationBar: useRail
              ? null
              : NavigationBar(
                  selectedIndex: _currentIndex,
                  labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
                  onDestinationSelected: (index) =>
                      setState(() => _currentIndex = index),
                  destinations: _navItems
                      .map(
                        (item) => NavigationDestination(
                          icon: Icon(item.icon),
                          selectedIcon: Icon(item.selectedIcon),
                          label: item.label,
                        ),
                      )
                      .toList(),
                ),
        );
      },
    );
  }
}
