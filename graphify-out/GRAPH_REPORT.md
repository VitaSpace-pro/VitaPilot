# Graph Report - SpecsViPilot  (2026-11-05)

## Corpus Check
- 171 files · ~75,151 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 45 file(s) not represented in the graph (top: .csv 35, .arb 6, (none) 3)

## Summary
- 2305 nodes · 3297 edges · 102 communities (81 shown, 21 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `85720d0d`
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
- activity.dart
- activity.dart
- settings_viewmodel.dart
- Vita Fitness & Workout Modules
- Vita Fitness & Workout Modules
- Vita Fitness & Workout Modules
- Supabase Database & Schemas
- NavigationViewModel
- Domain Data Models
- Domain Data Models
- Vita Fitness & Workout Modules
- Vita Fitness & Workout Modules
- Vita Fitness & Workout Modules
- Domain Data Models
- Domain Data Models
- user_improv_path.dart
- downloaded_content_screen_test.dart
- exercise_definition.dart
- Domain Data Models
- Module: Dart Convert
- Vita Fitness & Workout Modules
- Supabase Database & Schemas
- Supabase Database & Schemas
- Domain Data Models
- dependencies
- tag.dart
- Domain Data Models
- State
- Domain Data Models
- Supabase Database & Schemas
- offline_translation_switching_test.dart
- Vita Fitness & Workout Modules
- Spanish Localization
- package:vita_pilot/data/services/local_storage_service.dart
- Supabase Database & Schemas
- Module: Lib Data Utils Translatio
- Supabase Database & Schemas
- dart:convert
- upload_seed_data.dart
- Artifact Vocabulary
- Spec: Vita-Pilot SuperApp Core Architecture & Containers (Phase 1)
- add_new_program_viewmodel.dart
- fitness_repository.dart
- builders
- exercise_prescription.dart
- Specs 2: Data model for purchase of Vita-Pilot in VitaSpace
- 2. Vita-Pilot Acquisition Process:
- analysis_options.yaml
- user_fitness_program.dart
- config.yaml
- 01-project-initialization.md
- 02-core-navigation-shell.md
- 03-general-modules-shared-containers.md
- 04-vita-mental-containers.md
- 05-vita-fitness-containers.md
- program_promotion.dart
- Implementation Plan - In-App Program Promotions Banner & Delivery (Date: 2026-11-05)
- SpecsViPilot
- README.md
- vita_fitness_viewmodel.dart
- promotion_banner_viewmodel.dart
- promotions_repository_test.dart
- Records
- spec.md
- promotions_repository.dart
- promotion_banner_card_test.dart
- FitnessProgram
- public.program_promotions
- downloaded_content_screen.dart
- VitaFitnessViewModel
- promotion_banner_card.dart
- onboarding_screen.dart
- onboarding_viewmodel.dart
- clean_db.dart
- placeholder_screen.dart
- Walkthrough - In-App Program Promotions Banner & Delivery (Date: 2026-11-05)

## God Nodes (most connected - your core abstractions)
1. `LocalStorageService` - 24 edges
2. `NavigationViewModel` - 21 edges
3. `freezed` - 21 edges
4. `dependencies` - 16 edges
5. `Artifact Vocabulary` - 13 edges
6. `supported_languages` - 12 edges
7. `Records` - 12 edges
8. `VitaFitnessViewModel` - 12 edges
9. `AppLocalizations` - 11 edges
10. `Spec: Vita-Pilot SuperApp Core Architecture & Containers (Phase 1)` - 10 edges

## Surprising Connections (you probably didn't know these)
- `FakeLocalStorageForTranslationTest` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/data/repositories/offline_translation_switching_test.dart → lib/data/services/local_storage_service.dart
- `FakeLocalStorageServiceForPromos` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/data/repositories/promotions_repository_test.dart → lib/data/services/local_storage_service.dart
- `FakeLocalStorageService` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/downloaded_content_screen_test.dart → lib/data/services/local_storage_service.dart
- `MockLocalStorageService` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/ui/core/viewmodels/promotion_banner_viewmodel_test.dart → lib/data/services/local_storage_service.dart
- `FakeStorageForWidgetTest` --inherits--> `LocalStorageService`  [EXTRACTED]
  test/ui/core/widgets/promotion_banner_card_test.dart → lib/data/services/local_storage_service.dart

## Import Cycles
- None detected.

## Communities (102 total, 21 thin omitted)

### Community 0 - "Spanish Localization"
Cohesion: 0.01
Nodes (131): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+123 more)

### Community 1 - "German Localization"
Cohesion: 0.02
Nodes (123): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+115 more)

### Community 2 - "Spanish Localization"
Cohesion: 0.02
Nodes (123): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+115 more)

### Community 3 - "English Localization"
Cohesion: 0.02
Nodes (123): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+115 more)

### Community 4 - "French Localization"
Cohesion: 0.02
Nodes (123): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+115 more)

### Community 5 - "Italian Localization"
Cohesion: 0.02
Nodes (123): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+115 more)

### Community 6 - "Portuguese Localization"
Cohesion: 0.02
Nodes (123): acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activationCode, activeProgramsSubtitle, addNewProgram, age (+115 more)

### Community 7 - "package:flutter/material.dart"
Cohesion: 0.07
Nodes (30): build, EditProfileScreen, build, NotificationsScreen, build, PrivacyPolicyScreen, build, SubmitSuggestionsScreen (+22 more)

### Community 8 - "Supabase Database & Schemas"
Cohesion: 0.10
Nodes (46): activities, activity_translations, categories, category_translations, dimensions, exercise_definition_tags, exercise_definition_translations, exercise_definitions (+38 more)

### Community 9 - "activity.dart"
Cohesion: 0.17
Nodes (19): _, class, HabitPatterns, hash, id, identical, null, operator (+11 more)

### Community 10 - "activity.dart"
Cohesion: 0.16
Nodes (19): _, ActivityPatterns, class, hash, id, identical, null, operator (+11 more)

### Community 11 - "settings_viewmodel.dart"
Cohesion: 0.11
Nodes (14): canDisablePromotions, _fitnessRepository, _isSyncing, _locale, _localStorageService, _promotionsEnabled, setLocale, setPromotionsEnabled (+6 more)

### Community 12 - "Vita Fitness & Workout Modules"
Cohesion: 0.07
Nodes (23): build, _buildCounterCard, createState, _currentDuration, _currentReps, _currentRest, _currentSeries, didChangeDependencies (+15 more)

### Community 13 - "Vita Fitness & Workout Modules"
Cohesion: 0.11
Nodes (17): _buildDropdownFilter, _buildFilters, _catalogFitnessPrograms, _catalogUserTrackingModules, createState, _fetchCatalogData, _isLoadingModules, _isLoadingPrograms (+9 more)

### Community 14 - "Vita Fitness & Workout Modules"
Cohesion: 0.07
Nodes (3): appRouter, _rootNavigatorKey, _shellNavigatorKey

### Community 15 - "Supabase Database & Schemas"
Cohesion: 0.06
Nodes (30): _client, fetchActivities, fetchCatalogTrackingModules, fetchCategories, fetchDimensions, fetchExerciseDefinitions, fetchExercisePrescriptions, fetchFitnessPrograms (+22 more)

### Community 16 - "NavigationViewModel"
Cohesion: 0.09
Nodes (15): _codeController, createState, dispose, _emailController, _showSuccessDialog, viewModel, build, child (+7 more)

### Community 17 - "Domain Data Models"
Cohesion: 0.06
Nodes (47): class, hash, identical, LocalizedMediaAttachmentPatterns, null, operator, orElse, _self (+39 more)

### Community 18 - "Domain Data Models"
Cohesion: 0.12
Nodes (23): _, class, DimensionPatterns, hash, id, identical, null, operator (+15 more)

### Community 19 - "Vita Fitness & Workout Modules"
Cohesion: 0.11
Nodes (27): _activities, class, FitnessProgramPatterns, _habits, hash, id, identical, _intermediateGoals (+19 more)

### Community 20 - "Vita Fitness & Workout Modules"
Cohesion: 0.13
Nodes (26): _activities, class, _exercises, hash, id, identical, null, operator (+18 more)

### Community 21 - "Vita Fitness & Workout Modules"
Cohesion: 0.19
Nodes (12): LocalStorageService, _loadContent, build, createState, dispose, _hoursController, _isSaving, moduleId (+4 more)

### Community 22 - "Domain Data Models"
Cohesion: 0.13
Nodes (25): _activities, class, _habits, hash, id, identical, ImprovPathPatterns, _intermediateGoals (+17 more)

### Community 23 - "Domain Data Models"
Cohesion: 0.13
Nodes (25): _activities, class, _habits, hash, id, identical, ImprovProgramPatterns, _intermediateGoals (+17 more)

### Community 24 - "user_improv_path.dart"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 25 - "downloaded_content_screen_test.dart"
Cohesion: 0.17
Nodes (9): fakeContents, FakeLocalStorageService, fakePrograms, getContentLanguage, getMyPrograms, getProgramContent, getPromotionsEnabled, main (+1 more)

### Community 26 - "exercise_definition.dart"
Cohesion: 0.14
Nodes (22): _, class, ExerciseDefinitionPatterns, hash, id, identical, null, operator (+14 more)

### Community 27 - "Domain Data Models"
Cohesion: 0.15
Nodes (21): CatalogTrackingModulePatterns, class, hash, id, identical, null, operator, orElse (+13 more)

### Community 28 - "Module: Dart Convert"
Cohesion: 0.05
Nodes (34): clearFitnessPrograms, clearPromotions, clearRawFitnessPrograms, clearUserTrackingModules, fitnessProgramsBoxName, fitnessProgramsRawBoxName, getCachedPromotions, getCachedPromotionsByDimension (+26 more)

### Community 29 - "Vita Fitness & Workout Modules"
Cohesion: 0.15
Nodes (21): _, _activities, class, hash, id, identical, null, operator (+13 more)

### Community 30 - "Supabase Database & Schemas"
Cohesion: 0.20
Nodes (23): activities, categories, dimensions, exercise_definition_tags, exercise_definitions, exercise_prescriptions, fitness_programs, habits (+15 more)

### Community 31 - "Supabase Database & Schemas"
Cohesion: 0.11
Nodes (12): build, fitnessRepository, init, initialize, load, localStorageService, main, promotionsRepository (+4 more)

### Community 32 - "Domain Data Models"
Cohesion: 0.17
Nodes (19): _, CategoryPatterns, class, hash, id, identical, null, operator (+11 more)

### Community 33 - "dependencies"
Cohesion: 0.07
Nodes (28): dependencies, csv, cupertino_icons, flutter, flutter_dotenv, flutter_localizations, freezed_annotation, go_router (+20 more)

### Community 34 - "tag.dart"
Cohesion: 0.07
Nodes (44): _, class, hash, id, identical, null, operator, orElse (+36 more)

### Community 35 - "Domain Data Models"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 36 - "State"
Cohesion: 0.32
Nodes (6): AddNewProgramScreen, _AddNewProgramScreenState, SingleExerciseExecutionScreen, _SingleExerciseExecutionScreenState, VitaMentalTeachings, _VitaMentalTeachingsState

### Community 37 - "Domain Data Models"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 38 - "Supabase Database & Schemas"
Cohesion: 0.16
Nodes (11): public.activation_codes, public.user_fitness_programs, public.user_improv_paths, public.user_improv_programs, redeem_activation_code(), test_redeem_code(), public.program_tracking_modules, public.tracking_modules (+3 more)

### Community 39 - "offline_translation_switching_test.dart"
Cohesion: 0.14
Nodes (13): clearFitnessPrograms, clearRawFitnessPrograms, contentLanguage, FakeLocalStorageForTranslationTest, flatPrograms, getContentLanguage, getFitnessPrograms, getRawFitnessPrograms (+5 more)

### Community 40 - "Vita Fitness & Workout Modules"
Cohesion: 0.17
Nodes (6): build, _buildCounterCard, _buildDetailRow, payload, _showExerciseDetails, VitaFitnessExerciseExecution

### Community 41 - "Spanish Localization"
Cohesion: 0.20
Nodes (9): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsDe, AppLocalizationsEn, AppLocalizationsEs, AppLocalizationsFr, AppLocalizationsIt, of (+1 more)

### Community 42 - "package:vita_pilot/data/services/local_storage_service.dart"
Cohesion: 0.09
Nodes (17): main, clearPromotions, enabled, getCachedPromotions, getCachedPromotionsByDimension, getPromotionsEnabled, hasPurchasedPrograms, isPurchased (+9 more)

### Community 44 - "Supabase Database & Schemas"
Cohesion: 0.48
Nodes (3): format_value(), generate_sql(), process_files()

### Community 45 - "Module: Lib Data Utils Translatio"
Cohesion: 0.50
Nodes (3): flattenTranslation, flattenTranslationList, translations

### Community 57 - "dart:convert"
Cohesion: 0.18
Nodes (6): dir, files, main, dir, files, main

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
Cohesion: 0.10
Nodes (16): FitnessRepository, PromotionsRepository, SupabaseSyncRepository, build, OnboardingViewModel, activateAndDownload, _activatedProgram, AddNewProgramViewModel (+8 more)

### Community 62 - "fitness_repository.dart"
Cohesion: 0.18
Nodes (7): clearLocalFitnessPrograms, getLocalFitnessPrograms, _localStorageService, reloadForLanguage, saveFitnessPrograms, saveRawFitnessPrograms, FitnessProgramTagsExt

### Community 63 - "builders"
Cohesion: 0.18
Nodes (10): json_serializable, source_gen|combining_builder, builders, options, explicit_to_json, field_rename, ignore_for_file, options (+2 more)

### Community 64 - "exercise_prescription.dart"
Cohesion: 0.16
Nodes (19): _, class, ExercisePrescriptionPatterns, hashAll, id, identical, null, operator (+11 more)

### Community 65 - "Specs 2: Data model for purchase of Vita-Pilot in VitaSpace"
Cohesion: 0.33
Nodes (5): 1. Requirements, 2. Proposal to implement:, 3. Summary of the Implementation:, 4. Some questions about the Implementation:, Specs 2: Data model for purchase of Vita-Pilot in VitaSpace

### Community 66 - "2. Vita-Pilot Acquisition Process:"
Cohesion: 0.33
Nodes (5): 1. Overview, 2.1. Acquiring the app from an app store (free):, 2.2. Process for purchasing an improvement program in Vita-Space:, 2. Vita-Pilot Acquisition Process:, Specs 3: Flows and Data model for adquisition of Vita-Pilot or purchase of an improvement program

### Community 67 - "analysis_options.yaml"
Cohesion: 0.33
Nodes (5): analyzer, exclude, include, linter, rules

### Community 68 - "user_fitness_program.dart"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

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

### Community 76 - "Implementation Plan - In-App Program Promotions Banner & Delivery (Date: 2026-11-05)"
Cohesion: 0.11
Nodes (17): 1. Overview, 2. Supabase Database Schema (`program_promotions`), 3.1 Domain Model: `ProgramPromotion`, 3.2 Local Persistence (`LocalStorageService`), 3.3 Remote & Sync Repository (`PromotionsRepository`), 3. Data & Domain Layer, 4.1 Settings Integration, 4.2 Localization (6 Languages) (+9 more)

### Community 84 - "vita_fitness_viewmodel.dart"
Cohesion: 0.17
Nodes (10): _activePrograms, activeWorkoutPlans, activeWorkouts, availablePrograms, _categoryNames, dispose, fetchCategoryNames, _fitnessRepository (+2 more)

### Community 85 - "promotion_banner_viewmodel.dart"
Cohesion: 0.15
Nodes (11): ProgramPromotion, _activeDimensionId, _currentPromotion, dismiss, dispose, _isDismissedForSession, isVisible, loadPromotionForDimension (+3 more)

### Community 86 - "promotions_repository_test.dart"
Cohesion: 0.07
Nodes (25): build, children, SharedModuleContainer, title, build, createState, didChangeDependencies, _quoteIndex (+17 more)

### Community 87 - "Records"
Cohesion: 0.15
Nodes (12): L1, L10, L11, L2, L3, L4, L5, L6 (+4 more)

### Community 88 - "spec.md"
Cohesion: 0.15
Nodes (12): 1. Delivery & Network Pull, 2. Dashboard Banner Presentation, 3. User Interactions, 4. Settings Configuration, 5. Localization & Coding Standards, Out of Scope, Problem, Proposed Outcome (+4 more)

### Community 89 - "promotions_repository.dart"
Cohesion: 0.18
Nodes (7): clearLocalPromotions, _clientOverride, fetchAndCachePromotions, getCachedPromotions, getCachedPromotionsByDimension, getRandomPromotionForDimension, _localStorageService

### Community 90 - "promotion_banner_card_test.dart"
Cohesion: 0.14
Nodes (12): clearPromotions, FakeStorageForWidgetTest, getCachedPromotions, getCachedPromotionsByDimension, getContentLanguage, getPromotionsEnabled, hasPurchasedPrograms, isPurchased (+4 more)

### Community 91 - "FitnessProgram"
Cohesion: 0.25
Nodes (3): fromJson, SupabaseTagsConverter, toJson

### Community 93 - "downloaded_content_screen.dart"
Cohesion: 0.20
Nodes (9): build, createState, DownloadedContentScreen, _DownloadedContentScreenState, _formatJson, initState, _isLoading, _myPrograms (+1 more)

### Community 94 - "VitaFitnessViewModel"
Cohesion: 0.21
Nodes (7): build, initState, VitaFitnessViewModel, build, VitaFitnessDashboard, build, VitaFitnessPractices

### Community 95 - "promotion_banner_card.dart"
Cohesion: 0.27
Nodes (8): PromotionBannerViewModel, build, createState, didUpdateWidget, dimensionId, initState, PromotionBannerCard, _PromotionBannerCardState

### Community 96 - "onboarding_screen.dart"
Cohesion: 0.20
Nodes (7): build, _codeController, createState, dispose, _emailController, OnboardingScreen, _OnboardingScreenState

### Community 97 - "onboarding_viewmodel.dart"
Cohesion: 0.20
Nodes (6): _errorMessage, _isLoading, _localStorageService, skipOnboarding, submitActivationCode, _supabase

### Community 98 - "clean_db.dart"
Cohesion: 0.29
Nodes (5): client, envLines, envMap, from, main

### Community 99 - "placeholder_screen.dart"
Cohesion: 0.50
Nodes (3): build, PlaceholderScreen, title

### Community 100 - "Walkthrough - In-App Program Promotions Banner & Delivery (Date: 2026-11-05)"
Cohesion: 0.22
Nodes (8): 1.1 Flutter Code Implementation, 1. Summary of Implemented Changes, 2. SQL Scripts for Supabase, 4.1 Changes Implemented, 4. Offline-First Translation Cache & Dynamic Language Switching (Option B), 5.1 Architecture & Changes, 5. Acquisition Type & Promotional Ads Control Logic, Walkthrough - In-App Program Promotions Banner & Delivery (Date: 2026-11-05)

## Knowledge Gaps
- **1245 isolated node(s):** `_localStorageService`, `_clientOverride`, `fetchAndCachePromotions`, `getCachedPromotions`, `getCachedPromotionsByDimension` (+1240 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1503 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **21 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `freezed` connect `tag.dart` to `Domain Data Models`, `exercise_prescription.dart`, `Domain Data Models`, `user_fitness_program.dart`, `Domain Data Models`, `activity.dart`, `activity.dart`, `Domain Data Models`, `Domain Data Models`, `Vita Fitness & Workout Modules`, `Vita Fitness & Workout Modules`, `Domain Data Models`, `Domain Data Models`, `user_improv_path.dart`, `exercise_definition.dart`, `Domain Data Models`, `Vita Fitness & Workout Modules`?**
  _High betweenness centrality (0.051) - this node is a cross-community bridge._
- **What connects `_localStorageService`, `_clientOverride`, `fetchAndCachePromotions` to the rest of the system?**
  _1245 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Spanish Localization` be split into smaller, more focused modules?**
  _Cohesion score 0.014084507042253521 - nodes in this community are weakly interconnected._
- **Why does `FitnessProgram` connect `Vita Fitness & Workout Modules` to `tag.dart`, `add_new_program_viewmodel.dart`, `fitness_repository.dart`?**
  _High betweenness centrality (0.042) - this node is a cross-community bridge._
- **Should `German Localization` be split into smaller, more focused modules?**
  _Cohesion score 0.016129032258064516 - nodes in this community are weakly interconnected._
- **Why does `dev_dependencies` connect `tag.dart` to `dependencies`?**
  _High betweenness centrality (0.039) - this node is a cross-community bridge._
- **Should `Spanish Localization` be split into smaller, more focused modules?**
  _Cohesion score 0.016 - nodes in this community are weakly interconnected._