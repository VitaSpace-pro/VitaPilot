# Graph Report - SpecsViPilot  (2026-11-17)

## Corpus Check
- 213 files · ~120,045 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 47 file(s) not represented in the graph (top: .csv 35, .arb 6, (none) 5)

## Summary
- 3073 nodes · 4355 edges · 116 communities (91 shown, 25 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `a62146bc`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Spanish Localization
- German Localization
- Spanish Localization
- English Localization
- French Localization
- Italian Localization
- Portuguese Localization
- package:flutter/material.dart
- Supabase Database & Schemas
- user_exercise.dart
- T
- settings_viewmodel.dart
- Vita Fitness & Workout Modules
- Vita Fitness & Workout Modules
- Vita Fitness & Workout Modules
- Supabase Database & Schemas
- add_new_program_screen.dart
- localized_media_attachment.dart
- Domain Data Models
- catalog_fitness_program.dart
- improv_program.dart
- add_new_program_screen.dart
- improv_path.dart
- package:freezed_annotation/freezed_annotation.dart
- List
- user_training_plan.dart
- user_workout.dart
- Domain Data Models
- Module: Dart Convert
- exercises
- Supabase Database & Schemas
- vita_fitness_exercise_execution.dart
- Domain Data Models
- dependencies
- tag.dart
- Domain Data Models
- user_tracking_module.dart
- Domain Data Models
- Supabase Database & Schemas
- promotion_banner_card_test.dart
- offline_translation_switching_test.dart
- Spanish Localization
- 2. Group A: Templates & Training Structure
- Supabase Database & Schemas
- Module: Lib Data Utils Translatio
- Supabase Database & Schemas
- training_plans
- upload_seed_data.dart
- Artifact Vocabulary
- Spec: Life System SuperApp Core Architecture & Containers (Phase 1)
- user_workout_exercise.dart
- onboarding_viewmodel.dart
- builders
- user_exercise_set.dart
- Specs 2: Data model for purchase of Life System in VitaSpace
- 2. Life System Acquisition Process:
- analysis_options.yaml
- user_fitness_program.dart
- config.yaml
- 01-project-initialization.md
- 02-core-navigation-shell.md
- 03-general-modules-shared-containers.md
- 04-vita-mental-containers.md
- 05-vita-fitness-containers.md
- program_promotion.dart
- user_goal.dart
- SpecsViPilot
- README.md
- add_new_program_viewmodel.dart
- promotion_banner_viewmodel.dart
- promotions_repository_test.dart
- Records
- spec.md
- user_goal_guideline.dart
- user_goal_link.dart
- FitnessProgram
- public.program_promotions
- user_program_phase.dart
- promotions_repository.dart
- user_progression_rule.dart
- user_safety_note.dart
- goal_links
- 03_create_table_fitness_programs.sql
- 12_create_table_safety_notes.sql
- 09_create_table_progression_rules.sql
- fitness_repository.dart
- vita_fitness_viewmodel.dart
- main.dart
- ChangeNotifier
- @JsonSerializable
- Implementation Plan: Redesign Training Plan / Program Details Screen
- activity.dart
- freezed
- fitness_models_v3_test.dart
- program_details_payload.dart

## God Nodes (most connected - your core abstractions)
1. `LocalStorageService` - 32 edges
2. `freezed` - 28 edges
3. `NavigationViewModel` - 21 edges
4. `dependencies` - 16 edges
5. `Artifact Vocabulary` - 13 edges
6. `VitaFitnessViewModel` - 12 edges
7. `supported_languages` - 12 edges
8. `Records` - 12 edges
9. `AppLocalizations` - 11 edges
10. `exercises` - 11 edges

## Surprising Connections (you probably didn't know these)
- `FakeLocalStorageServiceForPromos` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/data/repositories/promotions_repository_test.dart → lib/data/services/local_storage_service.dart
- `FakeLocalStorageService` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/downloaded_content_screen_test.dart → lib/data/services/local_storage_service.dart
- `MockLocalStorageService` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/ui/core/viewmodels/promotion_banner_viewmodel_test.dart → lib/data/services/local_storage_service.dart
- `FakeLocalStorageForSmokeTest` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/widget_test.dart → lib/data/services/local_storage_service.dart
- `FakeLocalStorageForTranslationTest` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/data/repositories/offline_translation_switching_test.dart → lib/data/services/local_storage_service.dart

## Import Cycles
- None detected.

## Communities (116 total, 25 thin omitted)

### Community 0 - "Spanish Localization"
Cohesion: 0.01
Nodes (188): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, active, activeProgramsSubtitle (+180 more)

### Community 1 - "German Localization"
Cohesion: 0.01
Nodes (181): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, active, activeProgramsSubtitle (+173 more)

### Community 2 - "Spanish Localization"
Cohesion: 0.01
Nodes (181): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, active, activeProgramsSubtitle (+173 more)

### Community 3 - "English Localization"
Cohesion: 0.01
Nodes (181): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, active, activeProgramsSubtitle (+173 more)

### Community 4 - "French Localization"
Cohesion: 0.01
Nodes (181): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, active, activeProgramsSubtitle (+173 more)

### Community 5 - "Italian Localization"
Cohesion: 0.01
Nodes (181): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, active, activeProgramsSubtitle (+173 more)

### Community 6 - "Portuguese Localization"
Cohesion: 0.01
Nodes (181): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, active, activeProgramsSubtitle (+173 more)

### Community 7 - "package:flutter/material.dart"
Cohesion: 0.06
Nodes (33): build, EditProfileScreen, build, NotificationsScreen, build, PlaceholderScreen, title, build (+25 more)

### Community 8 - "Supabase Database & Schemas"
Cohesion: 0.10
Nodes (46): activities, activity_translations, categories, category_translations, dimensions, exercise_definition_tags, exercise_definition_translations, exercise_definitions (+38 more)

### Community 9 - "user_exercise.dart"
Cohesion: 0.12
Nodes (29): _, class, _coachingCues, _commonMistakes, _environment, _equipment, _executionSteps, hashAll (+21 more)

### Community 10 - "T"
Cohesion: 0.15
Nodes (19): _, class, HabitPatterns, hash, id, identical, null, operator (+11 more)

### Community 11 - "settings_viewmodel.dart"
Cohesion: 0.11
Nodes (14): canDisablePromotions, _fitnessRepository, _isSyncing, _locale, _localStorageService, _promotionsEnabled, setLocale, setPromotionsEnabled (+6 more)

### Community 12 - "Vita Fitness & Workout Modules"
Cohesion: 0.06
Nodes (27): build, _buildCounterCard, _calculateWorkDuration, createState, _currentDuration, _currentReps, _currentRest, _currentSeries (+19 more)

### Community 13 - "Vita Fitness & Workout Modules"
Cohesion: 0.08
Nodes (24): build, _buildDropdownFilter, _buildFilters, _catalogFitnessPrograms, _catalogUserTrackingModules, createState, _fetchCatalogData, initState (+16 more)

### Community 14 - "Vita Fitness & Workout Modules"
Cohesion: 0.04
Nodes (22): appRouter, _rootNavigatorKey, _shellNavigatorKey, _buildTestApp, fitnessRepo, getCachedPromotionsByDimension, getContentLanguage, getMyUserPrograms (+14 more)

### Community 15 - "Supabase Database & Schemas"
Cohesion: 0.05
Nodes (32): _client, downloadCompleteFitnessProgramData, fetchActivities, fetchCatalogTrackingModules, fetchCategories, fetchDimensions, fetchExercises, fetchExerciseSets (+24 more)

### Community 16 - "add_new_program_screen.dart"
Cohesion: 0.08
Nodes (24): _showSuccessDialog, build, child, MainScaffold, build, _codeController, createState, dispose (+16 more)

### Community 17 - "localized_media_attachment.dart"
Cohesion: 0.12
Nodes (25): class, hash, identical, LocalizedMediaAttachmentPatterns, null, operator, orElse, _self (+17 more)

### Community 18 - "Domain Data Models"
Cohesion: 0.11
Nodes (23): _, class, DimensionPatterns, hash, id, identical, null, operator (+15 more)

### Community 19 - "catalog_fitness_program.dart"
Cohesion: 0.07
Nodes (33): class, hashAll, identical, null, operator, orElse, _self, _specialPopulations (+25 more)

### Community 20 - "improv_program.dart"
Cohesion: 0.13
Nodes (25): _activities, class, _habits, hash, id, identical, ImprovProgramPatterns, _intermediateGoals (+17 more)

### Community 21 - "add_new_program_screen.dart"
Cohesion: 0.10
Nodes (16): AddNewProgramScreen, _AddNewProgramScreenState, _codeController, createState, dispose, _emailController, viewModel, SingleExerciseExecutionScreen (+8 more)

### Community 22 - "improv_path.dart"
Cohesion: 0.13
Nodes (25): _activities, class, _habits, hash, id, identical, ImprovPathPatterns, _intermediateGoals (+17 more)

### Community 23 - "package:freezed_annotation/freezed_annotation.dart"
Cohesion: 0.07
Nodes (41): _, class, hash, identical, MediaAttachmentPatterns, null, operator, orElse (+33 more)

### Community 24 - "List"
Cohesion: 0.07
Nodes (23): build, createState, DownloadedContentScreen, _DownloadedContentScreenState, _formatJson, initState, _isLoading, _loadContent (+15 more)

### Community 25 - "user_training_plan.dart"
Cohesion: 0.14
Nodes (24): _, class, _environment, _equipmentOptional, _equipmentRequired, hashAll, identical, null (+16 more)

### Community 26 - "user_workout.dart"
Cohesion: 0.10
Nodes (30): _activities, class, _environment, _equipmentRequired, hashAll, identical, null, operator (+22 more)

### Community 27 - "Domain Data Models"
Cohesion: 0.15
Nodes (21): CatalogTrackingModulePatterns, class, hash, id, identical, null, operator, orElse (+13 more)

### Community 28 - "Module: Dart Convert"
Cohesion: 0.04
Nodes (45): clearFitnessPrograms, clearPromotions, clearRawFitnessPrograms, clearUserTrackingModules, fitnessProgramsBoxName, fitnessProgramsRawBoxName, getCachedPromotions, getCachedPromotionsByDimension (+37 more)

### Community 29 - "exercises"
Cohesion: 0.13
Nodes (23): exercises, idx_exercises_difficulty, idx_exercises_environment, idx_exercises_equipment, idx_exercises_execution_steps, idx_exercises_mechanics, idx_exercises_movement_pattern, idx_exercises_primary_muscles (+15 more)

### Community 30 - "Supabase Database & Schemas"
Cohesion: 0.20
Nodes (23): activities, categories, dimensions, exercise_definition_tags, exercise_definitions, exercise_prescriptions, fitness_programs, habits (+15 more)

### Community 31 - "vita_fitness_exercise_execution.dart"
Cohesion: 0.07
Nodes (30): LocalStorageService, build, createState, dispose, _hoursController, _isSaving, moduleId, programId (+22 more)

### Community 32 - "Domain Data Models"
Cohesion: 0.17
Nodes (19): _, CategoryPatterns, class, hash, id, identical, null, operator (+11 more)

### Community 33 - "dependencies"
Cohesion: 0.07
Nodes (28): dependencies, csv, cupertino_icons, flutter, flutter_dotenv, flutter_localizations, freezed_annotation, go_router (+20 more)

### Community 34 - "tag.dart"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 35 - "Domain Data Models"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 36 - "user_tracking_module.dart"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 37 - "Domain Data Models"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 38 - "Supabase Database & Schemas"
Cohesion: 0.16
Nodes (11): public.activation_codes, public.user_fitness_programs, public.user_improv_paths, public.user_improv_programs, redeem_activation_code(), test_redeem_code(), public.program_tracking_modules, public.tracking_modules (+3 more)

### Community 39 - "promotion_banner_card_test.dart"
Cohesion: 0.06
Nodes (29): main, main, clearPromotions, enabled, getCachedPromotions, getCachedPromotionsByDimension, getPromotionsEnabled, hasPurchasedPrograms (+21 more)

### Community 40 - "offline_translation_switching_test.dart"
Cohesion: 0.11
Nodes (17): clearFitnessPrograms, clearRawFitnessPrograms, contentLanguage, flatPrograms, getContentLanguage, getFitnessPrograms, getMyUserPrograms, getProgramPhases (+9 more)

### Community 41 - "Spanish Localization"
Cohesion: 0.20
Nodes (9): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsDe, AppLocalizationsEn, AppLocalizationsEs, AppLocalizationsFr, AppLocalizationsIt, of (+1 more)

### Community 42 - "2. Group A: Templates & Training Structure"
Cohesion: 0.08
Nodes (25): 1.1 The Decoupled Option A Ecosystem, 1.2 The 13 Program Sheets and Relational CSV Output (Bottom-Up Sequence), 1.3 Referential Integrity Rules for the 60 Canonical Exercises, 1.4 Column Conventions & Audit Tracking, 1.5 Universal Audit Columns, 1. System Architecture & Overview, 2.1 `12_Main_Schedule` (Review Artifact Only: `Main_Schedule_Review_Only.csv`), 2.2 `11_FitnessPrograms` (+17 more)

### Community 44 - "Supabase Database & Schemas"
Cohesion: 0.48
Nodes (3): format_value(), generate_sql(), process_files()

### Community 45 - "Module: Lib Data Utils Translatio"
Cohesion: 0.50
Nodes (3): flattenTranslation, flattenTranslationList, translations

### Community 57 - "training_plans"
Cohesion: 0.14
Nodes (20): idx_training_plans_cycle_length, idx_training_plans_environment, idx_training_plans_equipment_req, idx_training_plans_experience, idx_training_plans_focus, idx_training_plans_split_type, idx_training_plans_weekdays, training_plans (+12 more)

### Community 58 - "upload_seed_data.dart"
Cohesion: 0.06
Nodes (27): client, envLines, envMap, from, main, dir, files, main (+19 more)

### Community 59 - "Artifact Vocabulary"
Cohesion: 0.12
Nodes (16): Acceptance Criteria, ACT Workflow, Artifact Vocabulary, Blocker Reference, Blocking Decision, Blocking Questions, Covers, Domain Docs (+8 more)

### Community 60 - "Spec: Life System SuperApp Core Architecture & Containers (Phase 1)"
Cohesion: 0.14
Nodes (13): 1. Overview, 2. Phase 1 Constraints & Rules, 3. General Structure & Hierarchy, 4. Core Navigation Layout, 5. General Modules (Shared across Sub-Apps), 6. Vita-Mental Sub-App, 7. Vita-Fitness Sub-App, 8.1. **Localization** (+5 more)

### Community 61 - "user_workout_exercise.dart"
Cohesion: 0.17
Nodes (19): _, _choiceOptions, class, hashAll, identical, null, operator, orElse (+11 more)

### Community 62 - "onboarding_viewmodel.dart"
Cohesion: 0.18
Nodes (6): _errorMessage, _isLoading, _localStorageService, skipOnboarding, submitActivationCode, _supabase

### Community 63 - "builders"
Cohesion: 0.18
Nodes (10): json_serializable, source_gen|combining_builder, builders, options, explicit_to_json, field_rename, ignore_for_file, options (+2 more)

### Community 64 - "user_exercise_set.dart"
Cohesion: 0.18
Nodes (18): _, class, hashAll, identical, null, operator, orElse, _self (+10 more)

### Community 65 - "Specs 2: Data model for purchase of Life System in VitaSpace"
Cohesion: 0.33
Nodes (5): 1. Requirements, 2. Proposal to implement:, 3. Summary of the Implementation:, 4. Some questions about the Implementation:, Specs 2: Data model for purchase of Life System in VitaSpace

### Community 66 - "2. Life System Acquisition Process:"
Cohesion: 0.33
Nodes (5): 1. Overview, 2.1. Acquiring the app from an app store (free):, 2.2. Process for purchasing an improvement program in Vita-Space:, 2. Life System Acquisition Process:, Specs 3: Flows and Data model for adquisition of Life System or purchase of an improvement program

### Community 67 - "analysis_options.yaml"
Cohesion: 0.33
Nodes (5): analyzer, exclude, include, linter, rules

### Community 68 - "user_fitness_program.dart"
Cohesion: 0.10
Nodes (30): class, hashAll, identical, null, operator, orElse, _self, _specialPopulations (+22 more)

### Community 69 - "config.yaml"
Cohesion: 0.40
Nodes (4): local, path, workflow, backend

### Community 70 - "01-project-initialization.md"
Cohesion: 0.40
Nodes (4): Acceptance criteria, Blocked by, Covers, What to build

### Community 71 - "02-core-navigation-shell.md"
Cohesion: 0.40
Nodes (4): Acceptance criteria, Blocked by, Covers, What to build

### Community 72 - "03-general-modules-shared-containers.md"
Cohesion: 0.40
Nodes (4): Acceptance criteria, Blocked by, Covers, What to build

### Community 73 - "04-vita-mental-containers.md"
Cohesion: 0.40
Nodes (4): Acceptance criteria, Blocked by, Covers, What to build

### Community 74 - "05-vita-fitness-containers.md"
Cohesion: 0.40
Nodes (4): Acceptance criteria, Blocked by, Covers, What to build

### Community 75 - "program_promotion.dart"
Cohesion: 0.12
Nodes (15): copyWith, descriptionKey, dimensionId, endDate, fromJson, hashCode, id, imageUrl (+7 more)

### Community 76 - "user_goal.dart"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 84 - "add_new_program_viewmodel.dart"
Cohesion: 0.13
Nodes (11): SupabaseSyncRepository, activateAndDownload, _activatedProgram, _errorMessage, _fitnessRepository, _isLoading, _localStorageService, _supabase (+3 more)

### Community 85 - "promotion_banner_viewmodel.dart"
Cohesion: 0.15
Nodes (11): ProgramPromotion, _activeDimensionId, _currentPromotion, dismiss, dispose, _isDismissedForSession, isVisible, loadPromotionForDimension (+3 more)

### Community 86 - "promotions_repository_test.dart"
Cohesion: 0.12
Nodes (16): cachedPromotions, clearPromotions, FakeLocalStorageServiceForPromos, fitnessPrograms, getCachedPromotions, getCachedPromotionsByDimension, getFitnessPrograms, getMyPrograms (+8 more)

### Community 87 - "Records"
Cohesion: 0.15
Nodes (12): L1, L10, L11, L2, L3, L4, L5, L6 (+4 more)

### Community 88 - "spec.md"
Cohesion: 0.15
Nodes (12): 1. Delivery & Network Pull, 2. Dashboard Banner Presentation, 3. User Interactions, 4. Settings Configuration, 5. Localization & Coding Standards, Out of Scope, Problem, Proposed Outcome (+4 more)

### Community 89 - "user_goal_guideline.dart"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 90 - "user_goal_link.dart"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 91 - "FitnessProgram"
Cohesion: 0.18
Nodes (4): FitnessProgramTagsExt, fromJson, SupabaseTagsConverter, toJson

### Community 93 - "user_program_phase.dart"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 94 - "promotions_repository.dart"
Cohesion: 0.18
Nodes (7): clearLocalPromotions, _clientOverride, fetchAndCachePromotions, getCachedPromotions, getCachedPromotionsByDimension, getRandomPromotionForDimension, _localStorageService

### Community 95 - "user_progression_rule.dart"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 96 - "user_safety_note.dart"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 97 - "goal_links"
Cohesion: 0.22
Nodes (12): goals, idx_goals_category, idx_goals_name, goal_guidelines, idx_goal_guidelines_category, idx_goal_guidelines_exp, idx_goal_guidelines_goal, goal_links (+4 more)

### Community 98 - "03_create_table_fitness_programs.sql"
Cohesion: 0.52
Nodes (6): fitness_programs, idx_fitness_programs_days, idx_fitness_programs_duration, idx_fitness_programs_experience, idx_fitness_programs_sex, idx_fitness_programs_special_pops

### Community 99 - "12_create_table_safety_notes.sql"
Cohesion: 0.52
Nodes (6): idx_safety_notes_conditions, idx_safety_notes_entity, idx_safety_notes_goal, idx_safety_notes_moment, idx_safety_notes_severity, safety_notes

### Community 100 - "09_create_table_progression_rules.sql"
Cohesion: 0.60
Nodes (5): idx_progression_rules_action, idx_progression_rules_kind, idx_progression_rules_target, idx_progression_rules_trigger, progression_rules

### Community 105 - "fitness_repository.dart"
Cohesion: 0.25
Nodes (6): clearLocalFitnessPrograms, getLocalFitnessPrograms, _localStorageService, reloadForLanguage, saveFitnessPrograms, saveRawFitnessPrograms

### Community 106 - "vita_fitness_viewmodel.dart"
Cohesion: 0.10
Nodes (18): _activePrograms, activeTrainingPlans, activeWorkouts, availablePrograms, _categoryNames, dispose, fetchCategoryNames, _fitnessRepository (+10 more)

### Community 107 - "main.dart"
Cohesion: 0.11
Nodes (12): build, fitnessRepository, init, initialize, load, localStorageService, main, promotionsRepository (+4 more)

### Community 108 - "ChangeNotifier"
Cohesion: 0.33
Nodes (5): FitnessRepository, PromotionsRepository, build, OnboardingViewModel, AddNewProgramViewModel

### Community 109 - "@JsonSerializable"
Cohesion: 0.50
Nodes (3): CatalogFitnessProgramPatterns, CatalogFitnessProgram, _CatalogFitnessProgram

### Community 110 - "Implementation Plan: Redesign Training Plan / Program Details Screen"
Cohesion: 0.50
Nodes (3): 1. Objectives, 2. Technical Strategy & Data Models, Implementation Plan: Redesign Training Plan / Program Details Screen

### Community 111 - "activity.dart"
Cohesion: 0.17
Nodes (19): _, ActivityPatterns, class, hash, id, identical, null, operator (+11 more)

### Community 112 - "freezed"
Cohesion: 0.29
Nodes (7): dev_dependencies, build_runner, flutter_lints, flutter_test, freezed, json_serializable, sdk

### Community 114 - "fitness_models_v3_test.dart"
Cohesion: 0.14
Nodes (6): exercise, ExerciseExecutionPayload, sets, workout, workoutExercise, main

### Community 115 - "program_details_payload.dart"
Cohesion: 0.20
Nodes (6): initialPlan, phases, program, ProgramDetailsPayload, trainingPlans, workouts

## Knowledge Gaps
- **1754 isolated node(s):** `_rootNavigatorKey`, `_shellNavigatorKey`, `appRouter`, `_localStorageService`, `saveRawFitnessPrograms` (+1749 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 2027 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **25 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `LocalStorageService` connect `vita_fitness_exercise_execution.dart` to `promotion_banner_card_test.dart`, `fitness_repository.dart`, `vita_fitness_viewmodel.dart`, `settings_viewmodel.dart`, `ChangeNotifier`, `Vita Fitness & Workout Modules`, `add_new_program_screen.dart`, `add_new_program_viewmodel.dart`, `add_new_program_screen.dart`, `promotions_repository_test.dart`, `List`, `onboarding_viewmodel.dart`, `Module: Dart Convert`, `promotions_repository.dart`?**
  _High betweenness centrality (0.024) - this node is a cross-community bridge._
- **What connects `_rootNavigatorKey`, `_shellNavigatorKey`, `appRouter` to the rest of the system?**
  _1754 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Spanish Localization` be split into smaller, more focused modules?**
  _Cohesion score 0.010050251256281407 - nodes in this community are weakly interconnected._
- **Why does `freezed` connect `freezed` to `user_exercise.dart`, `T`, `localized_media_attachment.dart`, `Domain Data Models`, `improv_program.dart`, `improv_path.dart`, `package:freezed_annotation/freezed_annotation.dart`, `user_training_plan.dart`, `user_workout.dart`, `Domain Data Models`, `Domain Data Models`, `tag.dart`, `Domain Data Models`, `user_tracking_module.dart`, `Domain Data Models`, `user_workout_exercise.dart`, `user_exercise_set.dart`, `user_fitness_program.dart`, `user_goal.dart`, `user_goal_guideline.dart`, `user_goal_link.dart`, `user_program_phase.dart`, `user_progression_rule.dart`, `user_safety_note.dart`, `@JsonSerializable`, `activity.dart`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **Should `German Localization` be split into smaller, more focused modules?**
  _Cohesion score 0.01092896174863388 - nodes in this community are weakly interconnected._
- **Why does `dev_dependencies` connect `freezed` to `dependencies`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **Should `Spanish Localization` be split into smaller, more focused modules?**
  _Cohesion score 0.01092896174863388 - nodes in this community are weakly interconnected._