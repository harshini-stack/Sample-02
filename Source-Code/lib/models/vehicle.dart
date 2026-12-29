/// Represents a user's vehicle tracked in CarCareDIY.
class Vehicle {
  final String id;
  final String name;
  final String make;
  final String model;
  final int year;
  final int odometer;
  final DateTime createdAt;

  const Vehicle({
    required this.id,
    required this.name,
    required this.make,
    required this.model,
    required this.year,
    required this.odometer,
    required this.createdAt,
  });

  String get displaySubtitle => '$year $make $model';

  Vehicle copyWith({
    String? id,
    String? name,
    String? make,
    String? model,
    int? year,
    int? odometer,
    DateTime? createdAt,
  }) {
    return Vehicle(
      id: id ?? this.id,
      name: name ?? this.name,
      make: make ?? this.make,
      model: model ?? this.model,
      year: year ?? this.year,
      odometer: odometer ?? this.odometer,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'make': make,
        'model': model,
        'year': year,
        'odometer': odometer,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
        id: json['id'] as String,
        name: json['name'] as String,
        make: json['make'] as String,
        model: json['model'] as String,
        year: (json['year'] as num).toInt(),
        odometer: (json['odometer'] as num).toInt(),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}
