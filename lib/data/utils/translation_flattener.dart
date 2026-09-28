/// Flattens a nested Supabase translation array into the parent JSON map.
///
/// [row] — the parent entity's JSON map (mutated in place).
/// [translationKey] — the key containing the translations array.
/// [fields] — the text fields to extract.
/// [languageCode] — the target language to look for.
void flattenTranslation(
  Map<String, dynamic> row,
  String translationKey,
  List<String> fields,
  String languageCode,
) {
  final translations = row[translationKey] as List<dynamic>?;
  if (translations != null && translations.isNotEmpty) {
    Map<String, dynamic>? targetTranslation;
    
    // 1. Try to find the requested language
    for (final t in translations) {
      if (t['language_code'] == languageCode) {
        targetTranslation = t as Map<String, dynamic>;
        break;
      }
    }
    
    // 2. Fallback to English ('en')
    if (targetTranslation == null) {
      for (final t in translations) {
        if (t['language_code'] == 'en') {
          targetTranslation = t as Map<String, dynamic>;
          break;
        }
      }
    }
    
    // 3. Fallback to the first available translation
    targetTranslation ??= translations[0] as Map<String, dynamic>;
    
    // Flatten fields
    for (final field in fields) {
      row[field] = targetTranslation[field];
    }
  }
  row.remove(translationKey);
}

/// Applies [flattenTranslation] to a list of rows.
void flattenTranslationList(
  List<dynamic> rows,
  String translationKey,
  List<String> fields,
  String languageCode,
) {
  for (final row in rows) {
    if (row is Map<String, dynamic>) {
      flattenTranslation(row, translationKey, fields, languageCode);
    }
  }
}
