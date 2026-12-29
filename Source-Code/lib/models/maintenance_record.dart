/// Categories for DIY car maintenance tasks.
enum ServiceCategory {
  oil('Engine Oil'),
  tires('Tires & Wheels'),
  brakes('Brakes'),
  filters('Filters'),
  battery('Battery & Electrical'),
  fluids('Fluids & Coolant'),
  wipers('Wiper Blades'),
  bulbs('Vehicle Bulbs'),
  inspection('General Inspection');

  final String label;
  const ServiceCategory(this.label);

  static ServiceCategory fromString(String value) {
    return ServiceCategory.values.firstWhere(
      (c) => c.name == value,
      orElse: () => ServiceCategory.inspection,
    );
  }
}

/// Due status for a maintenance record's next scheduled service.
enum MaintenanceDueStatus { ok, dueSoon, overdue }

/// Represents a logged DIY maintenance or inspection record.
class MaintenanceRecord {
  final String id;
  final String vehicleId;
  final String title;
  final ServiceCategory category;
  final DateTime date;
  final int odometer;
  final double cost;
  final String notes;
  final int? nextDueOdometer;
  final DateTime? nextDueDate;

  const MaintenanceRecord({
    required this.id,
    required this.vehicleId,
    required this.title,
    required this.category,
    required this.date,
    required this.odometer,
    required this.cost,
    this.notes = '',
    this.nextDueOdometer,
    this.nextDueDate,
  });

  /// Evaluates whether the next service is ok, due soon, or overdue.
  MaintenanceDueStatus dueStatus({
    required int currentOdometer,
    DateTime? now,
    int soonThresholdKm = 500,
    int soonThresholdDays = 14,
  }) {
    final today = now ?? DateTime.now();

    if (nextDueOdometer != null && currentOdometer >= nextDueOdometer!) {
      return MaintenanceDueStatus.overdue;
    }
    if (nextDueDate != null && !today.isBefore(nextDueDate!)) {
      return MaintenanceDueStatus.overdue;
    }

    if (nextDueOdometer != null &&
        nextDueOdometer! - currentOdometer <= soonThresholdKm) {
      return MaintenanceDueStatus.dueSoon;
    }
    if (nextDueDate != null &&
        nextDueDate!.difference(today).inDays <= soonThresholdDays) {
      return MaintenanceDueStatus.dueSoon;
    }

    return MaintenanceDueStatus.ok;
  }

  MaintenanceRecord copyWith({
    String? id,
    String? vehicleId,
    String? title,
    ServiceCategory? category,
    DateTime? date,
    int? odometer,
    double? cost,
    String? notes,
    int? nextDueOdometer,
    DateTime? nextDueDate,
  }) {
    return MaintenanceRecord(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      title: title ?? this.title,
      category: category ?? this.category,
      date: date ?? this.date,
      odometer: odometer ?? this.odometer,
      cost: cost ?? this.cost,
      notes: notes ?? this.notes,
      nextDueOdometer: nextDueOdometer ?? this.nextDueOdometer,
      nextDueDate: nextDueDate ?? this.nextDueDate,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'vehicleId': vehicleId,
        'title': title,
        'category': category.name,
        'date': date.toIso8601String(),
        'odometer': odometer,
        'cost': cost,
        'notes': notes,
        'nextDueOdometer': nextDueOdometer,
        'nextDueDate': nextDueDate?.toIso8601String(),
      };

  factory MaintenanceRecord.fromJson(Map<String, dynamic> json) =>
      MaintenanceRecord(
        id: json['id'] as String,
        vehicleId: json['vehicleId'] as String,
        title: json['title'] as String,
        category: ServiceCategory.fromString(json['category'] as String),
        date: DateTime.parse(json['date'] as String),
        odometer: (json['odometer'] as num).toInt(),
        cost: (json['cost'] as num).toDouble(),
        notes: (json['notes'] as String?) ?? '',
        nextDueOdometer: (json['nextDueOdometer'] as num?)?.toInt(),
        nextDueDate: json['nextDueDate'] != null
            ? DateTime.parse(json['nextDueDate'] as String)
            : null,
      );
}
