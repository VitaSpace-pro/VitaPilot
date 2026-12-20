import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';

part 'discovery_profile.freezed.dart';
part 'discovery_profile.g.dart';

/// User discovery and health-screening filter profile (v6.1).
///
/// Maps 1:1 to the Supabase discovery RPC parameters:
/// - `rpc_filter_fit_programs`
/// - `rpc_filter_fit_plans`
/// - `rpc_filter_workouts`
@freezed
abstract class DiscoveryProfile with _$DiscoveryProfile {
  const DiscoveryProfile._();

  const factory DiscoveryProfile({
    /// User goals (List A.1). Empty = no filter.
    @JsonKey(name: 'goals', readValue: readStringList)
    @Default([])
    List<String> goals,

    /// Preferred training modalities (List A.29). Empty = no filter.
    @JsonKey(name: 'modalities', readValue: readStringList)
    @Default([])
    List<String> modalities,

    /// Accepted difficulty / experience levels. Empty = no filter.
    @JsonKey(name: 'levels', readValue: readStringList)
    @Default([])
    List<String> levels,

    /// Venues where the user can train (List A.9). Empty = no filter.
    @JsonKey(name: 'environments', readValue: readStringList)
    @Default([])
    List<String> environments,

    /// Equipment the user owns (List A.8 slugs).
    /// `null` = no filter; `[]` = bodyweight only.
    @JsonKey(name: 'equipment', readValue: readNullableStringList)
    List<String>? equipment,

    /// User sex filter: `'female'`, `'male'`, or `null` (any).
    @JsonKey(name: 'sex') String? sex,

    /// User age in years, or `null` (no filter).
    @JsonKey(name: 'age') int? age,

    /// PAR-Q items answered YES (List A.30 slugs).
    @JsonKey(name: 'parq_yes', readValue: readStringList)
    @Default([])
    List<String> parqYes,

    /// Declared clinical conditions (List A.31 slugs).
    @JsonKey(name: 'conditions', readValue: readStringList)
    @Default([])
    List<String> conditions,

    /// Body-map regions with pain or injury (List A.32 slugs).
    @JsonKey(name: 'injuries', readValue: readStringList)
    @Default([])
    List<String> injuries,

    /// Requires `is_pregnancy_safe == true`.
    @JsonKey(name: 'pregnant', readValue: readBoolDefaultFalse)
    @Default(false)
    bool pregnant,

    /// Requires `is_postpartum_safe == true`.
    @JsonKey(name: 'postpartum', readValue: readBoolDefaultFalse)
    @Default(false)
    bool postpartum,

    /// Requires `is_low_impact == true`.
    @JsonKey(name: 'low_impact_only', readValue: readBoolDefaultFalse)
    @Default(false)
    bool lowImpactOnly,
  }) = _DiscoveryProfile;

  factory DiscoveryProfile.fromJson(Map<String, dynamic> json) =>
      _$DiscoveryProfileFromJson(json);

  Map<String, dynamic> _baseRpcParams({
    required int limit,
    required int offset,
  }) {
    return {
      'p_goals': goals.isEmpty ? null : goals,
      'p_modalities': modalities.isEmpty ? null : modalities,
      'p_levels': levels.isEmpty ? null : levels,
      'p_environments': environments.isEmpty ? null : environments,
      'p_equipment': equipment,
      'p_sex': sex,
      'p_age': age,
      'p_parq_yes': parqYes,
      'p_conditions': conditions,
      'p_injuries': injuries,
      'p_pregnant': pregnant,
      'p_postpartum': postpartum,
      'p_low_impact_only': lowImpactOnly,
      'p_limit': limit,
      'p_offset': offset,
    };
  }

  /// Builds named parameters for `rpc_filter_fit_programs`.
  Map<String, dynamic> toProgramsRpcParams({
    int limit = 20,
    int offset = 0,
  }) =>
      _baseRpcParams(limit: limit, offset: offset);

  /// Builds named parameters for `rpc_filter_fit_plans`.
  Map<String, dynamic> toPlansRpcParams({
    int limit = 20,
    int offset = 0,
  }) =>
      _baseRpcParams(limit: limit, offset: offset);

  /// Builds named parameters for `rpc_filter_workouts`.
  Map<String, dynamic> toWorkoutsRpcParams({
    int? maxMinutes,
    bool freeOnly = true,
    int limit = 20,
    int offset = 0,
  }) {
    return {
      ..._baseRpcParams(limit: limit, offset: offset),
      'p_max_minutes': maxMinutes,
      'p_free_only': freeOnly,
    };
  }
}
