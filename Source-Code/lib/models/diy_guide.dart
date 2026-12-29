import 'maintenance_record.dart';

/// Represents an offline step-by-step DIY car care guide.
class DiyGuide {
  final String id;
  final String title;
  final ServiceCategory category;
  final String difficulty;
  final int estimatedMinutes;
  final List<String> tools;
  final List<String> steps;
  final String safetyTip;

  const DiyGuide({
    required this.id,
    required this.title,
    required this.category,
    required this.difficulty,
    required this.estimatedMinutes,
    required this.tools,
    required this.steps,
    required this.safetyTip,
  });

  factory DiyGuide.fromJson(Map<String, dynamic> json) => DiyGuide(
        id: json['id'] as String,
        title: json['title'] as String,
        category: ServiceCategory.fromString(json['category'] as String),
        difficulty: json['difficulty'] as String,
        estimatedMinutes: (json['estimatedMinutes'] as num).toInt(),
        tools: List<String>.from(json['tools'] as List<dynamic>),
        steps: List<String>.from(json['steps'] as List<dynamic>),
        safetyTip: json['safetyTip'] as String,
      );
}
