import 'package:flutter_test/flutter_test.dart';
import 'package:supabase/supabase.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';

void main() {
  test('test Supabase live download deserialization', () async {
    const supabaseUrl = 'https://rgarwqlbemrguuzavwjq.supabase.co';
    const supabaseKey =
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJnYXJ3cWxiZW1yZ3V1emF2d2pxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTQ1NDAyODgsImV4cCI6MjExMDExNjI4OH0.dYlaR7wH4HfTlQGJExglR3btluTX3y2DtmQd6vAJu0w';

    final client = SupabaseClient(supabaseUrl, supabaseKey);
    final repo = SupabaseSyncRepository(client);

    final rawMap = await repo.fetchSingleFitnessProgramRaw('3');
    expect(rawMap, isNotNull);
    final userProgram = UserFitnessProgram.fromRaw(rawMap!);
    expect(userProgram.id, equals(3));

    final related = await repo.downloadCompleteFitnessProgramData(3);
    expect(related.containsKey('exercises'), isTrue);
    final exercises = related['exercises'] as List;
    expect(exercises, isNotEmpty);
  });
}
