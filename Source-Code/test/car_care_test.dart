import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:car_care_diy/app.dart';
import 'package:car_care_diy/models/app_preferences.dart';
import 'package:car_care_diy/models/maintenance_record.dart';
import 'package:car_care_diy/models/vehicle.dart';
import 'package:car_care_diy/providers/car_care_provider.dart';
import 'package:car_care_diy/services/guide_service.dart';
import 'package:car_care_diy/services/local_storage_service.dart';
import 'package:car_care_diy/utils/formatters.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Formatters & Models', () {
    test('formats odometer and currency', () {
      expect(Formatters.formatOdometer(45200, DistanceUnit.km), '45,200 km');
      expect(Formatters.formatOdometer(1200, DistanceUnit.mi), '1,200 mi');
      expect(Formatters.formatCurrency(42.5), '\$42.50');
    });

    test('computes maintenance due status accurately', () {
      final record = MaintenanceRecord(
        id: 'r1',
        vehicleId: 'v1',
        title: 'Oil Change',
        category: ServiceCategory.oil,
        date: DateTime(2026, 1, 1),
        odometer: 50000,
        cost: 45.0,
        nextDueOdometer: 55000,
      );

      expect(
        record.dueStatus(currentOdometer: 52000),
        MaintenanceDueStatus.ok,
      );
      expect(
        record.dueStatus(currentOdometer: 54700),
        MaintenanceDueStatus.dueSoon,
      );
      expect(
        record.dueStatus(currentOdometer: 55000),
        MaintenanceDueStatus.overdue,
      );
    });
  });

  group('LocalStorage & Provider', () {
    test('persists vehicles, records, and preferences', () async {
      SharedPreferences.setMockInitialValues({});
      final storage = await LocalStorageService.create();
      final provider = CarCareProvider(storage);

      final vehicle = Vehicle(
        id: 'v1',
        name: 'Daily Civic',
        make: 'Honda',
        model: 'Civic',
        year: 2020,
        odometer: 60000,
        createdAt: DateTime(2026, 1, 1),
      );
      await provider.addVehicle(vehicle);
      expect(provider.vehicles.length, 1);
      expect(provider.selectedVehicle?.id, 'v1');

      final record = MaintenanceRecord(
        id: 'r1',
        vehicleId: 'v1',
        title: 'Air Filter',
        category: ServiceCategory.filters,
        date: DateTime(2026, 2, 1),
        odometer: 60500,
        cost: 22.0,
      );
      await provider.addRecord(record);
      expect(provider.activeVehicleRecords.length, 1);
      expect(provider.selectedVehicle?.odometer, 60500);

      await provider.setDistanceUnit(DistanceUnit.mi);
      final reloaded = CarCareProvider(storage);
      expect(reloaded.vehicles.length, 1);
      expect(reloaded.allRecords.length, 1);
      expect(reloaded.distanceUnit, DistanceUnit.mi);
    });
  });

  group('CarCareApp Widget', () {
    testWidgets('renders welcome state and navigates tabs', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final storage = await LocalStorageService.create();
      final provider = CarCareProvider(storage);

      await tester.pumpWidget(CarCareApp(provider: provider));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to CarCareDIY'), findsOneWidget);
      expect(find.text('Quick Shortcuts'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Wiper Blades'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Wiper Blades'), findsOneWidget);
      expect(find.text('Coolant'), findsOneWidget);
      expect(find.text('Vehicle Bulbs'), findsOneWidget);
      expect(find.text('Battery Maintenance'), findsOneWidget);

      await tester.ensureVisible(find.text('Wiper Blades'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Wiper Blades'));
      await tester.pumpAndSettle();
      expect(find.text('Windshield Wiper Blade Replacement'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Featured Maintenance Guides'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Featured Maintenance Guides'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Video Previews'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Video Previews'), findsOneWidget);

      await tester.tap(find.text('Guides').last);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Engine Oil & Filter Change'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('Engine Oil & Filter Change'), findsOneWidget);

      await tester.tap(find.text('Videos').last);
      await tester.pumpAndSettle();
      expect(find.text('5-Minute Oil & Filter Change Walkthrough'), findsOneWidget);

      await tester.tap(find.text('AR Model').last);
      await tester.pumpAndSettle();
      expect(find.text('AR COMPONENT INSPECTOR'), findsOneWidget);

      await tester.tap(find.text('Safety').last);
      await tester.pumpAndSettle();
      expect(find.text('Pre-Work Safety Check'), findsOneWidget);

      await tester.tap(find.text('Tracker').last);
      await tester.pumpAndSettle();
      expect(find.text('Service Log'), findsOneWidget);
      expect(find.text('Garage'), findsOneWidget);
    });

    test('parses DIY guides from bundled JSON asset file', () {
      final raw = File('assets/data/diy_guides.json').readAsStringSync();
      final guides = GuideService.parseGuides(raw);
      expect(guides.length, 8);
      expect(guides.first.id, 'guide-oil-change');
    });
  });
}
