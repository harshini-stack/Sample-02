import 'package:flutter/material.dart';

import '../models/app_preferences.dart';
import '../models/maintenance_record.dart';
import '../models/vehicle.dart';
import '../services/local_storage_service.dart';

/// Central state controller for CarCareDIY vehicles, maintenance logs, and settings.
class CarCareProvider extends ChangeNotifier {
  final LocalStorageService _storage;

  List<Vehicle> _vehicles = [];
  List<MaintenanceRecord> _records = [];
  AppPreferences _preferences = const AppPreferences();

  CarCareProvider(this._storage) {
    _loadFromStorage();
  }

  List<Vehicle> get vehicles => List.unmodifiable(_vehicles);
  List<MaintenanceRecord> get allRecords => List.unmodifiable(_records);
  AppPreferences get preferences => _preferences;
  ThemeMode get themeMode => _preferences.themeMode;
  DistanceUnit get distanceUnit => _preferences.distanceUnit;

  Vehicle? get selectedVehicle {
    if (_vehicles.isEmpty) return null;
    final id = _preferences.selectedVehicleId;
    if (id == null) return _vehicles.first;
    return _vehicles.firstWhere(
      (v) => v.id == id,
      orElse: () => _vehicles.first,
    );
  }

  /// Records for the currently selected vehicle, newest first.
  List<MaintenanceRecord> get activeVehicleRecords {
    final vehicle = selectedVehicle;
    if (vehicle == null) return [];
    final list = _records.where((r) => r.vehicleId == vehicle.id).toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  /// Upcoming or overdue maintenance records for the selected vehicle.
  List<MaintenanceRecord> get alertRecords {
    final vehicle = selectedVehicle;
    if (vehicle == null) return [];
    return activeVehicleRecords.where((r) {
      final status = r.dueStatus(currentOdometer: vehicle.odometer);
      return status != MaintenanceDueStatus.ok;
    }).toList();
  }

  double get activeVehicleTotalSpend {
    return activeVehicleRecords.fold(0.0, (sum, r) => sum + r.cost);
  }

  void _loadFromStorage() {
    _vehicles = _storage.loadVehicles();
    _records = _storage.loadRecords();
    _preferences = _storage.loadPreferences();

    if (_vehicles.isNotEmpty && _preferences.selectedVehicleId == null) {
      _preferences = _preferences.copyWith(selectedVehicleId: _vehicles.first.id);
    }
    notifyListeners();
  }

  Future<void> selectVehicle(String vehicleId) async {
    _preferences = _preferences.copyWith(selectedVehicleId: vehicleId);
    await _storage.savePreferences(_preferences);
    notifyListeners();
  }

  Future<void> addVehicle(Vehicle vehicle) async {
    _vehicles.add(vehicle);
    _preferences = _preferences.copyWith(selectedVehicleId: vehicle.id);
    await _storage.saveVehicles(_vehicles);
    await _storage.savePreferences(_preferences);
    notifyListeners();
  }

  Future<void> updateVehicle(Vehicle updated) async {
    final index = _vehicles.indexWhere((v) => v.id == updated.id);
    if (index == -1) return;
    _vehicles[index] = updated;
    await _storage.saveVehicles(_vehicles);
    notifyListeners();
  }

  Future<void> deleteVehicle(String vehicleId) async {
    _vehicles.removeWhere((v) => v.id == vehicleId);
    _records.removeWhere((r) => r.vehicleId == vehicleId);

    if (_preferences.selectedVehicleId == vehicleId) {
      _preferences = _preferences.copyWith(
        selectedVehicleId: _vehicles.isNotEmpty ? _vehicles.first.id : null,
        clearSelectedVehicle: _vehicles.isEmpty,
      );
      await _storage.savePreferences(_preferences);
    }

    await _storage.saveVehicles(_vehicles);
    await _storage.saveRecords(_records);
    notifyListeners();
  }

  Future<void> addRecord(MaintenanceRecord record) async {
    _records.add(record);
    // Advance vehicle odometer if the logged service odometer is higher.
    final vIndex = _vehicles.indexWhere((v) => v.id == record.vehicleId);
    if (vIndex != -1 && record.odometer > _vehicles[vIndex].odometer) {
      _vehicles[vIndex] = _vehicles[vIndex].copyWith(odometer: record.odometer);
      await _storage.saveVehicles(_vehicles);
    }
    await _storage.saveRecords(_records);
    notifyListeners();
  }

  Future<void> deleteRecord(String recordId) async {
    _records.removeWhere((r) => r.id == recordId);
    await _storage.saveRecords(_records);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _preferences = _preferences.copyWith(themeMode: mode);
    await _storage.savePreferences(_preferences);
    notifyListeners();
  }

  Future<void> setDistanceUnit(DistanceUnit unit) async {
    _preferences = _preferences.copyWith(distanceUnit: unit);
    await _storage.savePreferences(_preferences);
    notifyListeners();
  }

  Future<void> resetAllData() async {
    await _storage.clearAll();
    _vehicles = [];
    _records = [];
    _preferences = const AppPreferences();
    notifyListeners();
  }
}
