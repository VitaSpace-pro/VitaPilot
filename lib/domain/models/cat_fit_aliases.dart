import 'package:life_system/domain/models/user_goal.dart';
import 'package:life_system/domain/models/user_goal_guideline.dart';
import 'package:life_system/domain/models/user_goal_link.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/domain/models/user_progression_rule.dart';
import 'package:life_system/domain/models/user_safety_note.dart';
import 'package:life_system/domain/models/user_holistic_profile.dart';
import 'package:life_system/domain/models/user_program_habit.dart';

// --- CatFit Table-Aligned Typedef Aliases ---
// Maps Supabase renamed tables directly to their corresponding Dart domain models.

/// Maps to Supabase table `goals` (centralized; `cat_fit_goals` retired)
typedef CatFitGoal = UserGoal;

/// Maps to Supabase table `cat_fit_goalguidelines`
typedef CatFitGoalGuideline = UserGoalGuideline;

/// Maps to Supabase table `cat_fit_goallinks`
typedef CatFitGoalLink = UserGoalLink;

/// Maps to Supabase table `cat_fit_exercises`
typedef CatFitExercise = UserExercise;

/// Maps to Supabase table `cat_fit_programs` (Catalog)
typedef CatFitProgram = CatalogFitnessProgram;

/// Maps to Supabase table `cat_fit_programs` (User Downloaded)
typedef CatFitUserProgram = UserFitnessProgram;

/// Maps to Supabase table `cat_fit_program_phases`
typedef CatFitProgramPhase = UserProgramPhase;

/// Maps to Supabase table `cat_fit_training_plans`
typedef CatFitTrainingPlan = UserTrainingPlan;

/// Maps to Supabase table `cat_fit_workouts`
typedef CatFitWorkout = UserWorkout;

/// Maps to Supabase table `cat_fit_workoutexercises`
typedef CatFitWorkoutExercise = UserWorkoutExercise;

/// Maps to Supabase table `cat_fit_exercise_sets`
typedef CatFitExerciseSet = UserExerciseSet;

/// Maps to Supabase table `cat_fit_progression_rules`
typedef CatFitProgressionRule = UserProgressionRule;

/// Maps to Supabase table `cat_fit_safety_notes`
typedef CatFitSafetyNote = UserSafetyNote;

/// Maps to Supabase table `cat_fit_holistic_profiles`
typedef CatFitHolisticProfile = UserHolisticProfile;

/// Maps to Supabase table `cat_fit_program_habits`
typedef CatFitProgramHabit = UserProgramHabit;
