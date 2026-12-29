import 'package:flutter/material.dart';

import 'app.dart';
import 'providers/car_care_provider.dart';
import 'services/local_storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await LocalStorageService.create();
  final provider = CarCareProvider(storage);
  runApp(CarCareApp(provider: provider));
}
