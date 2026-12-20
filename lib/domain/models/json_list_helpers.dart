import 'dart:convert';

/// Safely extracts a `List<dynamic>` from a JSON map, handling cases where
/// Supabase / Postgres returns a raw JSON string (e.g. `["step1", "step2"]`),
/// a Postgres array literal (e.g. `{"step1","step2"}`), a single String,
/// or an already parsed List.
Object? readDynamicList(Map json, String key) {
  final val = json[key];
  if (val == null) return const [];
  if (val is List) return val;
  if (val is String) {
    final trimmed = val.trim();
    if (trimmed.isEmpty) return const [];
    if (trimmed.startsWith('[') && trimmed.endsWith(']')) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is List) return decoded;
      } catch (_) {}
    }
    if (trimmed.startsWith('{') && trimmed.endsWith('}')) {
      final inner = trimmed.substring(1, trimmed.length - 1).trim();
      if (inner.isEmpty) return const [];
      return inner
          .split(RegExp(r'",\s*"|",|,"|,\s*'))
          .map((s) => s.replaceAll('"', '').trim())
          .where((s) => s.isNotEmpty)
          .toList();
    }
    return [trimmed];
  }
  return const [];
}

String _stringFromListItem(dynamic e) {
  if (e is Map) {
    return (e['instruction'] ?? e['step'] ?? e['text'] ?? e.toString()).toString().trim();
  }
  return e.toString().trim();
}

/// Safely extracts a `List<String>` from a JSON map, handling raw JSON strings,
/// Postgres array literals, semicolon/comma-separated strings, or typed Lists.
Object? readStringList(Map json, String key) {
  final val = json[key];
  if (val == null) return const <String>[];
  if (val is List) {
    return val.map(_stringFromListItem).where((e) => e.isNotEmpty).toList();
  }
  if (val is String) {
    final trimmed = val.trim();
    if (trimmed.isEmpty) return const <String>[];
    if (trimmed.startsWith('[') && trimmed.endsWith(']')) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is List) {
          return decoded.map(_stringFromListItem).where((e) => e.isNotEmpty).toList();
        }
      } catch (_) {}
    }
    if (trimmed.startsWith('{') && trimmed.endsWith('}')) {
      final inner = trimmed.substring(1, trimmed.length - 1).trim();
      if (inner.isEmpty) return const <String>[];
      return inner
          .split(RegExp(r'",\s*"|",|,"|[,;]\s*'))
          .map((s) => s.replaceAll('"', '').trim())
          .where((s) => s.isNotEmpty)
          .toList();
    }
    if (trimmed.contains(';')) {
      return trimmed.split(';').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
    }
    return [trimmed];
  }
  return const <String>[];
}

/// Safely extracts a nullable `List<String>?` from a JSON map.
/// Preserves `null` (critical for filters where `null` = no filter and `[]` = empty/bodyweight only).
Object? readNullableStringList(Map json, String key) {
  if (!json.containsKey(key) || json[key] == null) return null;
  return readStringList(json, key);
}

/// Safely extracts a `bool` from a JSON map with a restrictive `false` fallback.
/// Handles booleans, numeric flags (0/1), and Postgres/CSV strings ('true'/'t'/'yes'/'1').
Object? readBoolDefaultFalse(Map json, String key) {
  final val = json[key];
  if (val == null) return false;
  if (val is bool) return val;
  if (val is num) return val != 0;
  if (val is String) {
    final normalized = val.trim().toLowerCase();
    return normalized == 'true' || normalized == 't' || normalized == 'yes' || normalized == '1';
  }
  return false;
}

/// Safely extracts a `List<int>` from a JSON map, handling raw JSON arrays (e.g. `[1, 2]`),
/// Postgres array literals (e.g. `{1,2}`), semicolon/comma-separated strings (e.g. `7; 15`),
/// or typed Lists.
Object? readIntList(Map json, String key) =>
    _parseIntList(json[key], (e) => e > 0);

/// Like [readIntList] but keeps `0` (e.g. day offsets where day 0 = baseline).
/// Drops negatives and unparseable items.
Object? readNonNegativeIntList(Map json, String key) =>
    _parseIntList(json[key], (e) => e >= 0);

List<int> _parseIntList(dynamic val, bool Function(int) keep) {
  if (val == null) return const <int>[];
  if (val is List) {
    return val
        .map((e) => e is int ? e : int.tryParse(e.toString().trim()) ?? -1)
        .where(keep)
        .toList();
  }
  if (val is String) {
    final cleaned = val.replaceAll(RegExp(r'[\{\}\[\]\s]'), '');
    if (cleaned.isEmpty) return const <int>[];
    return cleaned
        .split(RegExp(r'[,;]'))
        .map((e) => int.tryParse(e.trim()) ?? -1)
        .where(keep)
        .toList();
  }
  return const <int>[];
}
