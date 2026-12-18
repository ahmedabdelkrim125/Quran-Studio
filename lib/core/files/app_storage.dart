import 'dart:io';

import 'package:path_provider/path_provider.dart';

class AppStorage {
  AppStorage._();

  static Future<Directory> _folder(String name) async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory('${base.path}/$name');
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  static Future<Directory> recordings() => _folder('recordings');

  static Future<Directory> enhanced() => _folder('enhanced');

  static Future<String> enhancedPathFor(String originalPath) async {
    final dir = await enhanced();
    return '${dir.path}/${baseName(originalPath)}_clean.wav';
  }

  static String _fileName(String path) => path.split(RegExp(r'[\\/]')).last;

  static String baseName(String path) {
    final file = _fileName(path);
    final dot = file.lastIndexOf('.');
    return dot <= 0 ? file : file.substring(0, dot);
  }

  static String extension(String path) {
    final file = _fileName(path);
    final dot = file.lastIndexOf('.');
    return dot <= 0 ? 'wav' : file.substring(dot + 1);
  }

  static String stamp(DateTime value) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${value.year}${two(value.month)}${two(value.day)}_'
        '${two(value.hour)}${two(value.minute)}${two(value.second)}';
  }
}
