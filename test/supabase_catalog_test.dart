// ignore_for_file: avoid_print, depend_on_referenced_packages

import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';

void main() {
  test('fetch catalog programs test', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    HttpOverrides.global = null;
    SharedPreferences.setMockInitialValues({});

    final envFile = File('.env');
    final lines = envFile.readAsLinesSync();
    final envMap = <String, String>{};
    for (var line in lines) {
      final parts = line.split('=');
      if (parts.length >= 2) {
        envMap[parts[0].trim()] = parts.sublist(1).join('=').trim().replaceAll('"', '');
      }
    }

    await Supabase.initialize(
      url: envMap['SUPABASE_URL']!,
      publishableKey: envMap['SUPABASE_ANON_KEY']!,
    );

    final repo = SupabaseSyncRepository();
    print('=== Calling fetchCategories(en) ===');
    try {
      final cats = await repo.fetchCategories('en');
      print('RESULT cats: ${cats.length} categories returned');
    } catch (e) {
      print('ERROR cats: $e');
    }
    for (var lang in ['en', 'es', 'pt', 'fr', 'it', 'de']) {
      print('=== Calling fetchFitnessPrograms($lang) ===');
      try {
        final progs = await repo.fetchFitnessPrograms(lang);
        print('RESULT [$lang]: ${progs.length} programs returned');
        for (var p in progs) {
          print('  Program ${p.id}: "${p.name}", status=${p.catalogStatus}, isFree=${p.isFree}');
        }
      } catch (e, st) {
        print('ERROR [$lang]: $e');
        print(st);
        rethrow;
      }

      print('=== Calling fetchCatalogTrackingModules($lang) ===');
      try {
        final mods = await repo.fetchCatalogTrackingModules(lang);
        print('RESULT [$lang]: ${mods.length} modules returned');
        for (var m in mods) {
          print('  Module ${m.id}: "${m.translatedName}", status=${m.catalogStatus}');
        }
      } catch (e, st) {
        print('ERROR [$lang]: $e');
        print(st);
        rethrow;
      }
    }
  });
}
