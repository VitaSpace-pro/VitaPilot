/// Formats a [DateTime] strictly as `YYYY-MM-DD`.
String formatDateYmd(DateTime date) {
  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

/// Normalizes a date value (`DateTime`, `YYYY-MM-DD`, or ISO-8601 string) to `YYYY-MM-DD`.
String? normalizeDateYmd(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return formatDateYmd(value);
  final raw = value.toString().trim();
  if (raw.isEmpty) return null;
  final parsed = DateTime.tryParse(raw);
  if (parsed != null) return formatDateYmd(parsed);
  return raw.split('T').first;
}

/// JSON serializer for nullable [DateTime] fields outputting `YYYY-MM-DD`.
String? dateOnlyToJson(DateTime? date) => date == null ? null : formatDateYmd(date);

/// JSON deserializer for nullable [DateTime] fields accepting `YYYY-MM-DD` or ISO-8601.
DateTime? dateOnlyFromJson(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  final raw = value.toString().trim();
  if (raw.isEmpty) return null;
  return DateTime.tryParse(raw);
}
