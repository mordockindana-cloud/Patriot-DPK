import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import '../gen/assets.gen.dart';

class City {
  const City(this.name, this.region, this.population);

  factory City.fromJson(Map<String, dynamic> json) => City(
        json['name'] as String,
        json['region'] as String,
        (json['population'] as num).toInt(),
      );

  final String name;
  final String region;
  final int population;
}

class FaqItem {
  const FaqItem(this.question, this.answer);

  factory FaqItem.fromJson(Map<String, dynamic> json) =>
      FaqItem(json['question'] as String, json['answer'] as String);

  final String question;
  final String answer;
}

class Country {
  const Country(this.name, this.flag, this.code);

  factory Country.fromJson(Map<String, dynamic> json) => Country(
        json['name'] as String,
        json['flag'] as String,
        json['code'] as String,
      );

  final String name;
  final String flag;
  final String code;
}

class ThemeConfig {
  const ThemeConfig(this.brand, this.primary, this.secondary, this.accent);

  factory ThemeConfig.fromJson(Map<String, dynamic> json) => ThemeConfig(
        json['brand'] as String,
        _hex(json['primary'] as String),
        _hex(json['secondary'] as String),
        _hex(json['accent'] as String),
      );

  final String brand;
  final int primary;
  final int secondary;
  final int accent;

  static int _hex(String value) =>
      int.parse(value.replaceFirst('#', ''), radix: 16) | 0xFF000000;
}

class AssetRepository {
  AssetRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<List<City>> loadCities() async {
    final raw = await _bundle.loadString(Assets.data.citiesJson);
    return (jsonDecode(raw) as List<dynamic>)
        .map((item) => City.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<City>> loadCitiesCsv() async {
    final raw = await _bundle.loadString(Assets.data.citiesCsv);
    final lines = raw.split('\n').where((line) => line.trim().isNotEmpty).toList();
    return [
      for (final line in lines.skip(1))
        if (line.split(';').length == 3)
          City(
            line.split(';')[0],
            line.split(';')[1],
            int.tryParse(line.split(';')[2]) ?? 0,
          ),
    ];
  }

  Future<List<FaqItem>> loadFaq() async {
    final raw = await _bundle.loadString(Assets.data.faq);
    return (jsonDecode(raw) as List<dynamic>)
        .map((item) => FaqItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Country>> loadCountries() async {
    final raw = await _bundle.loadString(Assets.data.countries);
    return (jsonDecode(raw) as List<dynamic>)
        .map((item) => Country.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<ThemeConfig> loadThemeConfig() async {
    final raw = await _bundle.loadString(Assets.data.themeConfig);
    return ThemeConfig.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<String> loadPrivacy() => _bundle.loadString(Assets.data.privacy);

  Future<int> byteSize(String path) async {
    final data = await _bundle.load(path);
    return data.lengthInBytes;
  }

  Future<Uint8List> bytes(String path) async {
    final data = await _bundle.load(path);
    return data.buffer.asUint8List();
  }

  Future<List<City>> fetchCitiesWithDelay() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return loadCities();
  }

  Future<String> copyDatabase() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}${Platform.pathSeparator}prepopulated.db');
    if (!await file.exists()) {
      final data = await _bundle.load(Assets.binary.prepopulated);
      await file.writeAsBytes(data.buffer.asUint8List());
    }
    return file.path;
  }

  Future<List<String>> archiveEntries() async {
    final data = await _bundle.load(Assets.archive.sounds);
    final archive = ZipDecoder().decodeBytes(data.buffer.asUint8List());
    return [
      for (final entry in archive)
        if (entry.isFile) entry.name,
    ];
  }

  Future<int> unpackSounds() async {
    final data = await _bundle.load(Assets.archive.sounds);
    final archive = ZipDecoder().decodeBytes(data.buffer.asUint8List());
    final dir = await getApplicationDocumentsDirectory();
    final out = Directory('${dir.path}${Platform.pathSeparator}sounds');
    await out.create(recursive: true);
    var count = 0;
    for (final entry in archive) {
      if (!entry.isFile) continue;
      final file = File('${out.path}${Platform.pathSeparator}${entry.name}');
      await file.writeAsBytes(entry.content as List<int>);
      count++;
    }
    return count;
  }
}
