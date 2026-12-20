// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_safety_note.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSafetyNote _$UserSafetyNoteFromJson(Map<String, dynamic> json) =>
    _UserSafetyNote(
      safetyNoteId: (json['safety_note_id'] as num).toInt(),
      entityType: _readEntityType(json, 'entity_type') as String,
      entityId: (json['entity_id'] as num?)?.toInt(),
      goal: json['goal'] as String?,
      safetyType: json['safety_type'] as String,
      appliesToConditions:
          (readStringList(json, 'applies_to_conditions') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      severity: json['severity'] as String,
      recommendedAction: json['recommended_action'] as String,
      displayMoment: json['display_moment'] as String,
      statementText: json['statement_text'] as String,
      statementSummary: json['statement_summary'] as String,
      additionalNotes: json['additional_notes'] as String?,
    );

Map<String, dynamic> _$UserSafetyNoteToJson(_UserSafetyNote instance) =>
    <String, dynamic>{
      'safety_note_id': instance.safetyNoteId,
      'entity_type': instance.entityType,
      'entity_id': instance.entityId,
      'goal': instance.goal,
      'safety_type': instance.safetyType,
      'applies_to_conditions': instance.appliesToConditions,
      'severity': instance.severity,
      'recommended_action': instance.recommendedAction,
      'display_moment': instance.displayMoment,
      'statement_text': instance.statementText,
      'statement_summary': instance.statementSummary,
      'additional_notes': instance.additionalNotes,
    };
