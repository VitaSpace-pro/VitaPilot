import 'package:supabase/supabase.dart';
import 'dart:io';

void main() async {
  final envLines = await File('.env').readAsLines();
  final envMap = <String, String>{};
  for (var line in envLines) {
    if (line.trim().isEmpty || line.startsWith('#')) continue;
    final parts = line.split('=');
    if (parts.length >= 2) {
      envMap[parts[0].trim()] = parts.sublist(1).join('=').trim().replaceAll('"', '');
    }
  }

  final client = SupabaseClient(envMap['SUPABASE_URL']!, envMap['SUPABASE_ANON_KEY']!);
  
  stdout.writeln('Deleting duplicate exercise_prescriptions...');
  await client.from('exercise_prescriptions').delete().neq('id', '00000000-0000-0000-0000-000000000000');
  stdout.writeln('Deleted.');
  
  exit(0);
}
