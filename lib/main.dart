import 'package:flutter/material.dart';
import 'package:gsheet_wrapper/core/app_initializer.dart';
import 'package:gsheet_wrapper/module/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInitializer.init();
  runApp(const MyApp()); //
}
