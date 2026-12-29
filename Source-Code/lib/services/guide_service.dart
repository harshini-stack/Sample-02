import 'dart:convert';

import 'package:flutter/services.dart';

import '../data/default_guides.dart';
import '../models/diy_guide.dart';

/// Loads offline DIY car care guides from bundled JSON assets.
class GuideService {
  static const String _assetPath = 'assets/data/diy_guides.json';

  static List<DiyGuide> parseGuides(String raw) {
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => DiyGuide.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<List<DiyGuide>> loadGuides() async {
    try {
      final raw = await rootBundle.loadString(_assetPath);
      return parseGuides(raw);
    } catch (_) {
      return defaultDiyGuides;
    }
  }
}
