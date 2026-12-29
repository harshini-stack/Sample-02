import 'package:flutter/material.dart';

import 'providers/car_care_provider.dart';
import 'screens/dashboard_screen.dart';
import 'screens/garage_screen.dart';
import 'screens/guides_screen.dart';
import 'screens/service_log_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';

/// Root widget for CarCareDIY with Material 3 theming and bottom navigation.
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

  static const _titles = ['CarCareDIY', 'Service Log', 'DIY Guides', 'Garage'];

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(
        provider: widget.provider,
        onNavigateToLog: () => setState(() => _currentIndex = 1),
        onNavigateToGuides: () => setState(() => _currentIndex = 2),
      ),
      ServiceLogScreen(provider: widget.provider),
      const GuidesScreen(),
      GarageScreen(provider: widget.provider),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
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
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.build_outlined),
            selectedIcon: Icon(Icons.build),
            label: 'Log',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Guides',
          ),
          NavigationDestination(
            icon: Icon(Icons.directions_car_outlined),
            selectedIcon: Icon(Icons.directions_car),
            label: 'Garage',
          ),
        ],
      ),
    );
  }
}
