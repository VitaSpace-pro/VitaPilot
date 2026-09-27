import 'package:json_annotation/json_annotation.dart';
import 'package:vita_pilot/domain/models/tag.dart';

/// Converts Supabase nested join-table tag arrays into flat [Tag] lists.
///
/// Supabase returns many-to-many joins as:
/// `[{"tags": {"id":1, "name":"..."}}, ...]`
///
/// This converter flattens them to `[{"id":1, "name":"..."}, ...]`
/// so freezed can deserialize directly into `List<Tag>`.
class SupabaseTagsConverter
    implements JsonConverter<List<Tag>?, List<dynamic>?> {
  const SupabaseTagsConverter();

  @override
  List<Tag>? fromJson(List<dynamic>? json) {
    if (json == null) return null;
    if (json.isEmpty) return [];

    // Handle Supabase nested format: [{"tags": {...}}, ...]
    if (json.first is Map && (json.first as Map).containsKey('tags')) {
      return json
          .map((e) => Tag.fromJson(e['tags'] as Map<String, dynamic>))
          .toList();
    }

    // Handle flat format: [{"id": 1, "name": "..."}, ...]
    return json
        .map((e) => Tag.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  List<dynamic>? toJson(List<Tag>? tags) {
    return tags?.map((t) => t.toJson()).toList();
  }
}
