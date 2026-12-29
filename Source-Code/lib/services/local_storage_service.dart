import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_preferences.dart';
import '../models/maintenance_record.dart';
import '../models/vehicle.dart';

/// Offline JSON persistence backed by SharedPreferences.
class LocalStorageService {
  static const String _vehiclesKey = 'car_care_vehicles_v1';
  static const String _recordsKey = 'car_care_records_v1';
  static const String _prefsKey = 'car_care_prefs_v1';

  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  static Future<LocalStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorageService(prefs);
  }

  List<Vehicle> loadVehicles() {
    final raw = _prefs.getString(_vehiclesKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => Vehicle.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveVehicles(List<Vehicle> vehicles) async {
    final encoded = jsonEncode(vehicles.map((v) => v.toJson()).toList());
    await _prefs.setString(_vehiclesKey, encoded);
  }

  List<MaintenanceRecord> loadRecords() {
    final raw = _prefs.getString(_recordsKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => MaintenanceRecord.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveRecords(List<MaintenanceRecord> records) async {
    final encoded = jsonEncode(records.map((r) => r.toJson()).toList());
    await _prefs.setString(_recordsKey, encoded);
  }

  AppPreferences loadPreferences() {
    final raw = _prefs.getString(_prefsKey);
    if (raw == null || raw.isEmpty) return const AppPreferences();
    return AppPreferences.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> savePreferences(AppPreferences prefs) async {
    await _prefs.setString(_prefsKey, jsonEncode(prefs.toJson()));
  }

  Future<void> clearAll() async {
    await _prefs.remove(_vehiclesKey);
    await _prefs.remove(_recordsKey);
    await _prefs.remove(_prefsKey);
  }
}
