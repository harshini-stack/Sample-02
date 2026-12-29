import 'package:flutter/material.dart';

/// Distance display unit preference.
enum DistanceUnit {
  km('km'),
  mi('mi');

  final String label;
  const DistanceUnit(this.label);

  static DistanceUnit fromString(String value) {
    return DistanceUnit.values.firstWhere(
      (u) => u.name == value,
      orElse: () => DistanceUnit.km,
    );
  }
}

/// User preferences persisted locally.
class AppPreferences {
  final ThemeMode themeMode;
  final DistanceUnit distanceUnit;
  final String? selectedVehicleId;

  const AppPreferences({
    this.themeMode = ThemeMode.system,
    this.distanceUnit = DistanceUnit.km,
    this.selectedVehicleId,
  });

  AppPreferences copyWith({
    ThemeMode? themeMode,
    DistanceUnit? distanceUnit,
    String? selectedVehicleId,
    bool clearSelectedVehicle = false,
  }) {
    return AppPreferences(
      themeMode: themeMode ?? this.themeMode,
      distanceUnit: distanceUnit ?? this.distanceUnit,
      selectedVehicleId: clearSelectedVehicle
          ? null
          : (selectedVehicleId ?? this.selectedVehicleId),
    );
  }

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode.name,
        'distanceUnit': distanceUnit.name,
        'selectedVehicleId': selectedVehicleId,
      };

  factory AppPreferences.fromJson(Map<String, dynamic> json) {
    final modeStr = (json['themeMode'] as String?) ?? 'system';
    final themeMode = ThemeMode.values.firstWhere(
      (m) => m.name == modeStr,
      orElse: () => ThemeMode.system,
    );
    return AppPreferences(
      themeMode: themeMode,
      distanceUnit:
          DistanceUnit.fromString((json['distanceUnit'] as String?) ?? 'km'),
      selectedVehicleId: json['selectedVehicleId'] as String?,
    );
  }
}
