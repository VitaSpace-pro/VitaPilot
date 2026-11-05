# Graph Report - SpecsViPilot  (2026-11-05)

## Corpus Check
- 156 files · ~67,364 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 45 file(s) not represented in the graph (top: .csv 35, .arb 6, (none) 3)

## Summary
- 2066 nodes · 2988 edges · 84 communities (65 shown, 19 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `0fc40398`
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
- Localization System
- Supabase Database & Schemas
- activity.dart
- user_fitness_program.dart
- settings_viewmodel.dart
- Vita Fitness & Workout Modules
- Vita Fitness & Workout Modules
- Vita Fitness & Workout Modules
- Supabase Database & Schemas
- Core UI & App Screens
- Domain Data Models
- Domain Data Models
- Vita Fitness & Workout Modules
- Vita Fitness & Workout Modules
- Vita Fitness & Workout Modules
- Domain Data Models
- Domain Data Models
- Domain Data Models
- vita_fitness_viewmodel.dart
- Supabase Database & Schemas
- Domain Data Models
- Module: Dart Convert
- Vita Fitness & Workout Modules
- Supabase Database & Schemas
- Supabase Database & Schemas
- Domain Data Models
- dependencies
- Domain Data Models
- Domain Data Models
- habit.dart
- Domain Data Models
- Supabase Database & Schemas
- Vita Mental Modules
- Vita Fitness & Workout Modules
- Spanish Localization
- Domain Data Models
- Supabase Database & Schemas
- Supabase Database & Schemas
- Module: Lib Data Utils Translatio
- Supabase Database & Schemas
- user_improv_path.dart
- upload_seed_data.dart
- Artifact Vocabulary
- Spec: Vita-Pilot SuperApp Core Architecture & Containers (Phase 1)
- add_new_program_viewmodel.dart
- onboarding_viewmodel.dart
- builders
- clean_db.dart
- Specs 2: Data model for purchase of Vita-Pilot in VitaSpace
- 2. Vita-Pilot Acquisition Process:
- analysis_options.yaml
- dart:io
- config.yaml
- 01-project-initialization.md
- 02-core-navigation-shell.md
- 03-general-modules-shared-containers.md
- 04-vita-mental-containers.md
- 05-vita-fitness-containers.md
- update_arb.dart
- package:vita_pilot/data/repositories/supabase_sync_repository.dart
- SpecsViPilot
- README.md

## God Nodes (most connected - your core abstractions)
1. `freezed` - 21 edges
2. `LocalStorageService` - 18 edges
3. `NavigationViewModel` - 18 edges
4. `dependencies` - 16 edges
5. `Artifact Vocabulary` - 13 edges
6. `VitaFitnessViewModel` - 12 edges
7. `supported_languages` - 12 edges
8. `AppLocalizations` - 11 edges
9. `Spec: Vita-Pilot SuperApp Core Architecture & Containers (Phase 1)` - 10 edges
10. `fitness_programs` - 9 edges

## Surprising Connections (you probably didn't know these)
- `FakeLocalStorageService` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/downloaded_content_screen_test.dart → lib/data/services/local_storage_service.dart
- `Activity` --configures--> `freezed`  [EXTRACTED]
  lib/domain/models/activity.dart → pubspec.yaml
- `CatalogTrackingModule` --configures--> `freezed`  [EXTRACTED]
  lib/domain/models/catalog_tracking_module.dart → pubspec.yaml
- `Category` --configures--> `freezed`  [EXTRACTED]
  lib/domain/models/category.dart → pubspec.yaml
- `Dimension` --configures--> `freezed`  [EXTRACTED]
  lib/domain/models/dimension.dart → pubspec.yaml

## Import Cycles
- None detected.

## Communities (84 total, 19 thin omitted)

### Community 0 - "Spanish Localization"
Cohesion: 0.01
Nodes (125): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+117 more)

### Community 1 - "German Localization"
Cohesion: 0.02
Nodes (117): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+109 more)

### Community 2 - "Spanish Localization"
Cohesion: 0.02
Nodes (117): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+109 more)

### Community 3 - "English Localization"
Cohesion: 0.02
Nodes (117): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+109 more)

### Community 4 - "French Localization"
Cohesion: 0.02
Nodes (117): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+109 more)

### Community 5 - "Italian Localization"
Cohesion: 0.02
Nodes (117): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+109 more)

### Community 6 - "Portuguese Localization"
Cohesion: 0.02
Nodes (117): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+109 more)

### Community 7 - "Localization System"
Cohesion: 0.06
Nodes (35): build, EditProfileScreen, build, NotificationsScreen, build, PlaceholderScreen, title, build (+27 more)

### Community 8 - "Supabase Database & Schemas"
Cohesion: 0.10
Nodes (46): activities, activity_translations, categories, category_translations, dimensions, exercise_definition_tags, exercise_definition_translations, exercise_definitions (+38 more)

### Community 9 - "activity.dart"
Cohesion: 0.16
Nodes (19): _, ActivityPatterns, class, hash, id, identical, null, operator (+11 more)

### Community 10 - "user_fitness_program.dart"
Cohesion: 0.08
Nodes (37): _, class, hash, id, identical, null, operator, orElse (+29 more)

### Community 11 - "settings_viewmodel.dart"
Cohesion: 0.12
Nodes (12): SupabaseSyncRepository, _fitnessRepository, _isSyncing, _locale, _localStorageService, setLocale, simulateSupabaseSync, _syncRepoOverride (+4 more)

### Community 12 - "Vita Fitness & Workout Modules"
Cohesion: 0.05
Nodes (42): _, class, ExercisePrescriptionPatterns, hashAll, id, identical, null, operator (+34 more)

### Community 13 - "Vita Fitness & Workout Modules"
Cohesion: 0.08
Nodes (24): build, _buildDropdownFilter, _buildFilters, _catalogFitnessPrograms, _catalogUserTrackingModules, createState, _fetchCatalogData, initState (+16 more)

### Community 14 - "Vita Fitness & Workout Modules"
Cohesion: 0.07
Nodes (3): appRouter, _rootNavigatorKey, _shellNavigatorKey

### Community 15 - "Supabase Database & Schemas"
Cohesion: 0.06
Nodes (26): _client, fetchActivities, fetchCatalogTrackingModules, fetchCategories, fetchDimensions, fetchExerciseDefinitions, fetchExercisePrescriptions, fetchFitnessPrograms (+18 more)

### Community 16 - "Core UI & App Screens"
Cohesion: 0.07
Nodes (20): _showSuccessDialog, build, child, MainScaffold, build, _codeController, createState, dispose (+12 more)

### Community 17 - "Domain Data Models"
Cohesion: 0.11
Nodes (22): _, class, hash, identical, MediaAttachmentPatterns, null, operator, orElse (+14 more)

### Community 18 - "Domain Data Models"
Cohesion: 0.17
Nodes (19): _, class, DimensionPatterns, hash, id, identical, null, operator (+11 more)

### Community 19 - "Vita Fitness & Workout Modules"
Cohesion: 0.11
Nodes (24): _activities, class, _habits, hash, id, identical, _intermediateGoals, null (+16 more)

### Community 20 - "Vita Fitness & Workout Modules"
Cohesion: 0.12
Nodes (26): _activities, class, _exercises, hash, id, identical, null, operator (+18 more)

### Community 21 - "Vita Fitness & Workout Modules"
Cohesion: 0.06
Nodes (39): clearLocalFitnessPrograms, FitnessRepository, getLocalFitnessPrograms, _localStorageService, saveFitnessPrograms, LocalStorageService, AddNewProgramScreen, _AddNewProgramScreenState (+31 more)

### Community 22 - "Domain Data Models"
Cohesion: 0.13
Nodes (25): _activities, class, _habits, hash, id, identical, ImprovPathPatterns, _intermediateGoals (+17 more)

### Community 23 - "Domain Data Models"
Cohesion: 0.13
Nodes (25): _activities, class, _habits, hash, id, identical, ImprovProgramPatterns, _intermediateGoals (+17 more)

### Community 24 - "Domain Data Models"
Cohesion: 0.13
Nodes (25): class, hash, identical, LocalizedMediaAttachmentPatterns, null, operator, orElse, _self (+17 more)

### Community 25 - "vita_fitness_viewmodel.dart"
Cohesion: 0.08
Nodes (17): _activePrograms, activeWorkoutPlans, activeWorkouts, availablePrograms, _categoryNames, dispose, fetchCategoryNames, _fitnessRepository (+9 more)

### Community 26 - "Supabase Database & Schemas"
Cohesion: 0.15
Nodes (22): _, class, ExerciseDefinitionPatterns, hash, id, identical, null, operator (+14 more)

### Community 27 - "Domain Data Models"
Cohesion: 0.15
Nodes (21): CatalogTrackingModulePatterns, class, hash, id, identical, null, operator, orElse (+13 more)

### Community 28 - "Module: Dart Convert"
Cohesion: 0.08
Nodes (21): clearFitnessPrograms, clearUserTrackingModules, fitnessProgramsBoxName, getContentLanguage, getFitnessPrograms, getHasCompletedOnboarding, getMyPrograms, getProgramContent (+13 more)

### Community 29 - "Vita Fitness & Workout Modules"
Cohesion: 0.16
Nodes (21): _, _activities, class, hash, id, identical, null, operator (+13 more)

### Community 30 - "Supabase Database & Schemas"
Cohesion: 0.20
Nodes (23): activities, categories, dimensions, exercise_definition_tags, exercise_definitions, exercise_prescriptions, fitness_programs, habits (+15 more)

### Community 31 - "Supabase Database & Schemas"
Cohesion: 0.12
Nodes (11): build, fitnessRepository, init, initialize, load, localStorageService, main, VitaPilotApp (+3 more)

### Community 32 - "Domain Data Models"
Cohesion: 0.17
Nodes (19): _, CategoryPatterns, class, hash, id, identical, null, operator (+11 more)

### Community 33 - "dependencies"
Cohesion: 0.07
Nodes (28): dependencies, csv, cupertino_icons, flutter, flutter_dotenv, flutter_localizations, freezed_annotation, go_router (+20 more)

### Community 34 - "Domain Data Models"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 35 - "Domain Data Models"
Cohesion: 0.12
Nodes (26): _, class, hash, id, identical, null, operator, orElse (+18 more)

### Community 36 - "habit.dart"
Cohesion: 0.17
Nodes (19): _, class, HabitPatterns, hash, id, identical, null, operator (+11 more)

### Community 37 - "Domain Data Models"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 38 - "Supabase Database & Schemas"
Cohesion: 0.16
Nodes (11): public.activation_codes, public.user_fitness_programs, public.user_improv_paths, public.user_improv_programs, redeem_activation_code(), test_redeem_code(), public.program_tracking_modules, public.tracking_modules (+3 more)

### Community 39 - "Vita Mental Modules"
Cohesion: 0.13
Nodes (11): build, children, SharedModuleContainer, title, build, createState, didChangeDependencies, _quoteIndex (+3 more)

### Community 40 - "Vita Fitness & Workout Modules"
Cohesion: 0.18
Nodes (5): build, _buildCounterCard, _buildDetailRow, payload, _showExerciseDetails

### Community 41 - "Spanish Localization"
Cohesion: 0.20
Nodes (9): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsDe, AppLocalizationsEn, AppLocalizationsEs, AppLocalizationsFr, AppLocalizationsIt, of (+1 more)

### Community 42 - "Domain Data Models"
Cohesion: 0.29
Nodes (4): FitnessProgramPatterns, FitnessProgram, _FitnessProgram, FitnessProgramTagsExt

### Community 43 - "Supabase Database & Schemas"
Cohesion: 0.29
Nodes (3): fromJson, SupabaseTagsConverter, toJson

### Community 44 - "Supabase Database & Schemas"
Cohesion: 0.48
Nodes (3): format_value(), generate_sql(), process_files()

### Community 45 - "Module: Lib Data Utils Translatio"
Cohesion: 0.50
Nodes (3): flattenTranslation, flattenTranslationList, translations

### Community 57 - "user_improv_path.dart"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 58 - "upload_seed_data.dart"
Cohesion: 0.11
Nodes (16): client, dataDirPath, envFile, envFilePath, envLines, envMap, field, inQuotes (+8 more)

### Community 59 - "Artifact Vocabulary"
Cohesion: 0.12
Nodes (16): Acceptance Criteria, ACT Workflow, Artifact Vocabulary, Blocker Reference, Blocking Decision, Blocking Questions, Covers, Domain Docs (+8 more)

### Community 60 - "Spec: Vita-Pilot SuperApp Core Architecture & Containers (Phase 1)"
Cohesion: 0.14
Nodes (13): 1. Overview, 2. Phase 1 Constraints & Rules, 3. General Structure & Hierarchy, 4. Core Navigation Layout, 5. General Modules (Shared across Sub-Apps), 6. Vita-Mental Sub-App, 7. Vita-Fitness Sub-App, 8.1. **Localization** (+5 more)

### Community 61 - "add_new_program_viewmodel.dart"
Cohesion: 0.14
Nodes (10): activateAndDownload, _activatedProgram, _errorMessage, _fitnessRepository, _isLoading, _localStorageService, _supabase, supabaseClient (+2 more)

### Community 62 - "onboarding_viewmodel.dart"
Cohesion: 0.18
Nodes (6): _errorMessage, _isLoading, _localStorageService, skipOnboarding, submitActivationCode, _supabase

### Community 63 - "builders"
Cohesion: 0.18
Nodes (10): json_serializable, source_gen|combining_builder, builders, options, explicit_to_json, field_rename, ignore_for_file, options (+2 more)

### Community 64 - "clean_db.dart"
Cohesion: 0.29
Nodes (5): client, envLines, envMap, from, main

### Community 65 - "Specs 2: Data model for purchase of Vita-Pilot in VitaSpace"
Cohesion: 0.33
Nodes (5): 1. Requirements, 2. Proposal to implement:, 3. Summary of the Implementation:, 4. Some questions about the Implementation:, Specs 2: Data model for purchase of Vita-Pilot in VitaSpace

### Community 66 - "2. Vita-Pilot Acquisition Process:"
Cohesion: 0.33
Nodes (5): 1. Overview, 2.1. Acquiring the app from an app store (free):, 2.2. Process for purchasing an improvement program in Vita-Space:, 2. Vita-Pilot Acquisition Process:, Specs 3: Flows and Data model for adquisition of Vita-Pilot or purchase of an improvement program

### Community 67 - "analysis_options.yaml"
Cohesion: 0.33
Nodes (5): analyzer, exclude, include, linter, rules

### Community 68 - "dart:io"
Cohesion: 0.33
Nodes (3): dir, files, main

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

### Community 75 - "update_arb.dart"
Cohesion: 0.40
Nodes (3): dir, files, main

## Knowledge Gaps
- **1093 isolated node(s):** `_rootNavigatorKey`, `_shellNavigatorKey`, `appRouter`, `_localStorageService`, `saveFitnessPrograms` (+1088 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1308 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **19 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `LocalStorageService` connect `Vita Fitness & Workout Modules` to `settings_viewmodel.dart`, `Core UI & App Screens`, `Module: Dart Convert`, `add_new_program_viewmodel.dart`, `onboarding_viewmodel.dart`?**
  _High betweenness centrality (0.040) - this node is a cross-community bridge._
- **What connects `_rootNavigatorKey`, `_shellNavigatorKey`, `appRouter` to the rest of the system?**
  _1093 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Spanish Localization` be split into smaller, more focused modules?**
  _Cohesion score 0.014705882352941176 - nodes in this community are weakly interconnected._
- **Why does `FitnessProgram` connect `Domain Data Models` to `Domain Data Models`, `Vita Fitness & Workout Modules`, `add_new_program_viewmodel.dart`?**
  _High betweenness centrality (0.035) - this node is a cross-community bridge._
- **Should `German Localization` be split into smaller, more focused modules?**
  _Cohesion score 0.01694915254237288 - nodes in this community are weakly interconnected._
- **Why does `freezed` connect `Domain Data Models` to `Domain Data Models`, `Domain Data Models`, `habit.dart`, `Domain Data Models`, `activity.dart`, `Domain Data Models`, `user_fitness_program.dart`, `Vita Fitness & Workout Modules`, `Domain Data Models`, `Domain Data Models`, `Vita Fitness & Workout Modules`, `Domain Data Models`, `Domain Data Models`, `Domain Data Models`, `user_improv_path.dart`, `Supabase Database & Schemas`, `Domain Data Models`, `Vita Fitness & Workout Modules`?**
  _High betweenness centrality (0.033) - this node is a cross-community bridge._
- **Should `Spanish Localization` be split into smaller, more focused modules?**
  _Cohesion score 0.01694915254237288 - nodes in this community are weakly interconnected._