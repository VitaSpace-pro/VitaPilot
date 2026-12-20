import 'package:flutter_test/flutter_test.dart';
import 'package:supabase/supabase.dart';

void main() {
  test('verify exercises columns live schema', () async {
    const supabaseUrl = 'https://rgarwqlbemrguuzavwjq.supabase.co';
    const supabaseKey =
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJnYXJ3cWxiZW1yZ3V1emF2d2pxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTQ1NDAyODgsImV4cCI6MjExMDExNjI4OH0.dYlaR7wH4HfTlQGJExglR3btluTX3y2DtmQd6vAJu0w';

    final client = SupabaseClient(supabaseUrl, supabaseKey);
    final res = await client.from('cat_fit_exercises').select().limit(1);
    final row = (res as List).first as Map<String, dynamic>;
    expect(row['exercise_id'], isNotNull);
  });
}
