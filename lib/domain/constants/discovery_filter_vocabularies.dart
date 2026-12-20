/// Authoritative v6.1 closed-list vocabularies for Fitness Discovery & Health-Screening Filters.
///
/// Values here match the exact canonical phrases (Lists A.1, A.29) and PostgreSQL slugs
/// (Lists A.2, A.4, A.8, A.9, A.30, A.31, A.32) expected by:
/// - `rpc_filter_fit_programs`
/// - `rpc_filter_fit_plans`
/// - `rpc_filter_workouts`
class DiscoveryFilterVocabularies {
  DiscoveryFilterVocabularies._();

  /// List A.1 — 37 Canonical Goals (English phrases as stored in `primary_goals`).
  static const List<String> primaryGoals = [
    'Losing weight',
    'Burning body fat',
    'Reducing body fat percentage',
    'Gaining muscle mass',
    'Increasing strength',
    'Toning the body',
    'Improving posture',
    'Improving balance',
    'Improving coordination',
    'Increasing speed',
    'Improving agility',
    'Improving muscular endurance',
    'Enhancing athletic performance',
    'Increasing energy and vitality',
    'Improving performance in daily activities',
    'Improving cardiovascular endurance',
    'Improving cardiovascular health',
    'Strengthening bones',
    'Strengthening joints',
    'Increasing body weight in a healthy way',
    'Improving body composition',
    'Maintaining a healthy weight',
    'Improving overall physical fitness',
    'Increasing flexibility',
    'Improving joint mobility',
    'Improving sleep quality',
    'Reducing stress and anxiety',
    'Regaining physical fitness',
    'Preventing injuries',
    'Rehabilitating after an injury',
    'Improving metabolic health',
    'Increasing aerobic capacity',
    'Increasing muscular power',
    'Improving core stability and strength',
    'Correcting muscle imbalances and movement dysfunctions',
    'Reducing fall risk',
    'Reducing sedentary behavior',
  ];

  /// List A.29 — 41 Training Modalities (English phrases as stored in `training_modalities`).
  static const List<String> sportsModalities = [
    'Walking',
    'Hiking',
    'Calisthenics',
    'Floor Yoga',
    'Chair Yoga',
    'Tai Chi',
    'Pilates',
    'Barre',
    'Bodyweight Training',
    'Bodyweight Conditioning',
    'Cardio',
    'Running',
    'Indoor Spinning',
    'Rowing',
    'Jump Rope',
    'Dance Fitness',
    'Circuit Training',
    'Aerobic Gymnastics',
    'HIIT',
    'Plyometrics',
    'Resistance Training',
    'Strength Training',
    'Weightlifting',
    'Olympic Weightlifting',
    'Powerlifting',
    'Bodybuilding',
    'Powerbuilding',
    'CrossFit',
    'Kettlebell Training',
    'Suspension Training (TRX)',
    'Core Training',
    'Functional Training',
    'Stretching & Mobility',
    'Active Recovery',
    'Joint Mobility',
    'Active Stretching',
    'Breathwork',
    'Prenatal Fitness',
    'Postpartum Fitness',
    'Swimming',
    'Kickboxing',
  ];

  /// List A.2 — Experience / Difficulty Levels.
  static const List<String> difficultyLevels = [
    'beginner',
    'intermediate',
    'advanced',
    'master',
    // 'top_masters' is valid in Supabase but intentionally excluded from the
    // Discovery filter (owner decision 2026-12-17).
  ];

  /// List A.4 — Target Sex (non-null filter values; `null` = Any).
  static const List<String> sexOptions = [
    'female',
    'male',
  ];

  /// List A.9 — 7 Environments (slugs as stored in `environment`).
  static const List<String> environments = [
    'gym',
    'home',
    'outdoor',
    'in_park',
    'swimming_pool',
    'office',
    'hotel_limited_gym',
  ];

  /// List A.8 — 36 Equipment items (slugs as stored in `equipment_required`).
  /// Note: Bodyweight-only mode is represented by `DiscoveryProfile.equipment == const []`.
  static const List<String> equipment = [
    'barbell',
    'weight_plates',
    'squat_rack',
    'bench_flat',
    'bench_adjustable',
    'dumbbells_fixed',
    'dumbbells_adjustable',
    'kettlebell',
    'pull_up_bar',
    'dip_station',
    'cable_station',
    'lat_pulldown_machine',
    'leg_press',
    'leg_curl_extension',
    'other_machine',
    'resistance_band',
    'medicine_ball',
    'plyo_box',
    'sled',
    'treadmill',
    'stationary_bike',
    'rower',
    'elliptical',
    'jump_rope',
    'mat',
    'foam_roller',
    'chair',
    'yoga_block',
    'yoga_strap',
    'pool',
    'kickboard',
    'pull_buoy',
    'swim_fins',
    'swim_paddles',
    'skates',
    'cones',
  ];

  /// List A.30 — 7 Official PAR-Q items (slugs).
  static const List<String> parqItems = [
    'heart_condition',
    'chest_pain_activity',
    'chest_pain_rest',
    'dizziness_syncope',
    'bone_joint_problem',
    'hypertension_medication',
    'other_medical_reasons',
  ];

  /// High-priority cardio/neurological PAR-Q items that trigger a physician clearance warning.
  static const Set<String> parqClearanceAlertItems = {
    'heart_condition',
    'chest_pain_activity',
    'chest_pain_rest',
    'dizziness_syncope',
  };

  /// List A.31 — 12 Clinical Contraindications (slugs).
  static const List<String> clinicalConditions = [
    'uncontrolled_hypertension',
    'unstable_angina',
    'recent_myocardial_infarction',
    'uncontrolled_arrhythmia',
    'severe_aortic_stenosis',
    'decompensated_heart_failure',
    'acute_hernia',
    'severe_copd',
    'uncontrolled_diabetes',
    'epilepsy',
    'osteoporosis',
    'glaucoma_or_retinal_risk',
  ];

  /// List A.32 — 8 Body-Map Injury / Pain Regions (slugs).
  static const List<String> injuryRegions = [
    'lumbar_spine',
    'cervical_spine',
    'shoulder',
    'elbow',
    'wrist',
    'hip',
    'knee',
    'ankle',
  ];

  /// Preset maximum session duration filters (minutes) for Workouts tab.
  static const List<int> workoutMaxMinutesPresets = [15, 30, 45, 60];
}
