import 'package:flutter/material.dart';

import '../models/maintenance_record.dart';

/// Maps each service category to a consistent automotive icon.
extension ServiceCategoryVisuals on ServiceCategory {
  IconData get icon {
    switch (this) {
      case ServiceCategory.oil:
        return Icons.oil_barrel_outlined;
      case ServiceCategory.tires:
        return Icons.tire_repair_outlined;
      case ServiceCategory.brakes:
        return Icons.disc_full_outlined;
      case ServiceCategory.filters:
        return Icons.air_outlined;
      case ServiceCategory.battery:
        return Icons.battery_charging_full_outlined;
      case ServiceCategory.fluids:
        return Icons.water_drop_outlined;
      case ServiceCategory.wipers:
        return Icons.cleaning_services_outlined;
      case ServiceCategory.bulbs:
        return Icons.lightbulb_outline;
      case ServiceCategory.inspection:
        return Icons.fact_check_outlined;
    }
  }
}
