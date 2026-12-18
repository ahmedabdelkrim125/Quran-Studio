import 'package:flutter/material.dart';
import 'package:quran_clear/core/di/injection.dart';
import 'package:quran_clear/quran_clear_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const QuranClearApp());
}
