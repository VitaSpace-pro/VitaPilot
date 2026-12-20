/// Centralized table names for Supabase Fitness Catalog schema (cat_fit_*).
/// Adheres strictly to the Supabase multi-product rename migrations.
class SupabaseFitnessTables {
  // Migration 012: `cat_fit_goals` was retired; all goals live in `goals`.
  // static const String goals = 'cat_fit_goals';
  static const String goals = 'goals';
  static const String goalGuidelines = 'cat_fit_goalguidelines';
  static const String goalLinks = 'cat_fit_goallinks';
  static const String exercises = 'cat_fit_exercises';
  static const String programs = 'cat_fit_programs';
  static const String programPhases = 'cat_fit_program_phases';
  static const String trainingPlans = 'cat_fit_training_plans';
  static const String workouts = 'cat_fit_workouts';
  static const String workoutExercises = 'cat_fit_workoutexercises';
  static const String exerciseSets = 'cat_fit_exercise_sets';
  static const String progressionRules = 'cat_fit_progression_rules';
  static const String safetyNotes = 'cat_fit_safety_notes';
  static const String holisticProfiles = 'cat_fit_holistic_profiles';
  static const String programHabits = 'cat_fit_program_habits';

  // Legacy fallback table names
  // Migration 012: `goals` is now the primary table (see [goals]).
  // static const String legacyGoals = 'goals';
  static const String legacyGoalGuidelines = 'goal_guidelines';
  static const String legacyGoalLinks = 'goal_links';
  static const String legacyExercises = 'exercises';
  static const String legacyPrograms = 'catalog_fitness_programs';
  static const String legacyProgramPhases = 'program_phases';
  static const String legacyTrainingPlans = 'training_plans';
  static const String legacyWorkouts = 'workouts';
  static const String legacyWorkoutExercises = 'workout_exercises';
  static const String legacyExerciseSets = 'exercise_sets';
  static const String legacyProgressionRules = 'progression_rules';
  static const String legacySafetyNotes = 'safety_notes';
  static const String legacyHolisticProfiles = 'holistic_profiles';
  static const String legacyProgramHabits = 'program_habits';

  // v8.0 Discovery & Health-Screening Filter RPCs
  static const String rpcFilterFitPrograms = 'rpc_filter_fit_programs';
  static const String rpcFilterFitPlans = 'rpc_filter_fit_plans';
  static const String rpcFilterWorkouts = 'rpc_filter_workouts';
}
