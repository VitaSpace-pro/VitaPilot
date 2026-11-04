import 'package:supabase/supabase.dart';
// ignore_for_file: avoid_print

import 'dart:io';
import 'dart:convert';

// Configuration
const String envFilePath = '.env';
const String dataDirPath = 'supabase/seed_data';

// The exact order matters for Foreign Keys
const List<String> tableUploadOrder = [
  'tags',
  'tag_translations',
  'dimensions',
  'categories',
  'category_translations',
  'catalog_fitness_programs',
  'fitness_program_translations',
  'catalog_improv_programs',
  'improv_program_translations',
  'catalog_improv_paths',
  'improv_path_translations',
  'workout_plans',
  'workout_plan_translations',
  'workouts',
  'workout_translations',
  'exercise_definitions',
  'exercise_definition_translations',
  'exercise_prescriptions',
  'activities',
  'activity_translations',
  'habits',
  'habit_translations',
  'catalog_tracking_modules',
  'tracking_modules_i18n',
  'program_tracking_modules',
  'user_fitness_programs',
  'user_improv_programs',
  'user_improv_paths',
  'user_tracking_modules',
  'activation_codes',
  'exercise_definition_tags',
  'workout_tags',
];

// Robust CSV Parser
List<List<dynamic>> parseCsv(String input) {
  List<List<dynamic>> result = [];
  List<dynamic> row = [];
  StringBuffer field = StringBuffer();
  bool inQuotes = false;
  
  for (int i = 0; i < input.length; i++) {
    String char = input[i];
    if (char == '"') {
      if (inQuotes && i + 1 < input.length && input[i + 1] == '"') {
        field.write('"'); // Escaped quote
        i++;
      } else {
        inQuotes = !inQuotes;
      }
    } else if (char == ',' && !inQuotes) {
      row.add(field.toString());
      field.clear();
    } else if (char == '\n' && !inQuotes) {
      row.add(field.toString());
      result.add(row);
      row = [];
      field.clear();
    } else {
      if (char != '\r') field.write(char);
    }
  }
  if (field.isNotEmpty || row.isNotEmpty) {
    row.add(field.toString());
    result.add(row);
  }
  return result;
}

void main(List<String> args) async {
  print('--- Vita-Pilot Data Uploader ---');

  // 1. Load Environment Variables Manually
  final envFile = File(envFilePath);
  if (!await envFile.exists()) {
    print('Error: $envFilePath file not found.');
    print('Please copy .env.example to .env and fill in your Supabase credentials.');
    exit(1);
  }

  final envLines = await envFile.readAsLines();
  final envMap = <String, String>{};
  for (var line in envLines) {
    if (line.trim().isEmpty || line.startsWith('#')) continue;
    final parts = line.split('=');
    if (parts.length >= 2) {
      envMap[parts[0].trim()] = parts.sublist(1).join('=').trim().replaceAll('"', '');
    }
  }

  final supabaseUrl = envMap['SUPABASE_URL'];
  final supabaseKey = envMap['SUPABASE_ANON_KEY'];

  if (supabaseUrl == null || supabaseKey == null || supabaseUrl.contains('YOUR_SUPABASE_URL')) {
    print('Error: Invalid SUPABASE_URL or SUPABASE_ANON_KEY in .env file.');
    exit(1);
  }

  // 2. Initialize Supabase Client
  final client = SupabaseClient(supabaseUrl, supabaseKey);
  print('Connected to Supabase at $supabaseUrl\n');

  // Determine which tables to upload based on command-line arguments
  List<String> tablesToUpload = tableUploadOrder;
  if (args.isNotEmpty) {
    tablesToUpload = args.map((e) => e.replaceAll('.csv', '')).toList();
    print('Targeted upload for: ${tablesToUpload.join(', ')}');
  }

  // 3. Process Each Table
  for (final tableName in tablesToUpload) {
    final csvFile = File('$dataDirPath/$tableName.csv');
    if (!await csvFile.exists()) {
      print('Skip: $tableName.csv not found.');
      continue;
    }

    String content;
    try {
      content = await csvFile.readAsString();
    } catch (e) {
      // Excel on Windows sometimes saves CSVs in latin1 instead of utf8
      final bytes = await csvFile.readAsBytes();
      content = latin1.decode(bytes);
    }
    if (content.trim().isEmpty) continue;

    // Parse CSV
    final List<List<dynamic>> rows = parseCsv(content);
    
    if (rows.length <= 1) {
      print('Skip: $tableName is empty.');
      continue;
    }

    final headers = rows.first.map((e) => e.toString().trim()).toList();
    final List<Map<String, dynamic>> dataToInsert = [];

    // Map rows to JSON objects
    for (var i = 1; i < rows.length; i++) {
      final row = rows[i];
      final map = <String, dynamic>{};
      
      for (var j = 0; j < headers.length; j++) {
        var value = j < row.length ? row[j] : null;
        final header = headers[j];
        
        // Clean empty values to null (vital for DB constraints)
        if (value == '' || value == 'null') {
          value = null;
        }
        
        // Arrays: convert comma-separated strings to List
        if (header == 'intermediate_goals' && value != null && value is String) {
          value = value.split(',').map((e) => e.trim()).toList();
        }

        // Integers: explicitly parse the new integer fields to avoid type mismatches
        if ((header == 'duration_in_days' || header == 'offset_days' || header == 'order_index') && value != null && value is String) {
          final parsedInt = int.tryParse(value);
          if (parsedInt != null) {
            value = parsedInt;
          }
        }

        // Doubles: explicitly parse price
        if (header == 'price' && value != null && value is String) {
          final parsedDouble = double.tryParse(value);
          if (parsedDouble != null) {
            value = parsedDouble;
          }
        }
        
        // JSON fields: convert JSON strings to Maps for Supabase JSONB columns
        if ((header == 'media' || header == 'localized_media') && value != null && value is String) {
          try {
            value = jsonDecode(value);
          } catch (e) {
            print('Warning: Invalid JSON in column $header: $value');
          }
        }

        // Only add non-null values to allow Supabase defaults (SERIAL/UUID) to work
        if (value != null) {
          map[header] = value;
        }
      }
      
      // Remove entirely empty rows
      if (map.values.any((v) => v != null)) {
        dataToInsert.add(map);
      }
    }

    if (dataToInsert.isEmpty) continue;

    print('Uploading ${dataToInsert.length} rows to [$tableName]...');
    try {
      // Upsert data to handle updates and avoid duplicate key errors on re-runs
      await client.from(tableName).upsert(dataToInsert).select();
      print('✅ Success: [$tableName]');
    } catch (e) {
      print('❌ Error uploading to [$tableName]: $e');
    }
  }

  print('\n🎉 Upload Process Completed.');
  exit(0);
}
