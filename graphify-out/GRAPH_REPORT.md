# Graph Report - SpecsViPilot  (2026-12-19)

## Corpus Check
- 82 files · ~195,567 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 5454 nodes · 6845 edges · 81 communities (78 shown, 3 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- App Localizations Base
- Portuguese Localizations
- Community 2
- Community 3
- Community 4
- Portuguese Localizations
- Portuguese Localizations
- Local Storage Service
- Active Exercise Player
- Fitness Discovery ViewModel
- Supabase Fitness Schema Tables
- Discovery Catalog UI
- Main Scaffold & Onboarding UI
- Media Download Service
- Catalog Fitness Program Model
- Supabase Sync Repository
- Holistic Profile & Safety Models
- Single Exercise Execution Screen
- User Workout Model
- Community 19
- Discovery Filter Sheet UI
- Community 21
- Catalog Aliases & Execution Payload
- Discovery Profile Model
- Settings & Add Program ViewModels
- App Router Configuration
- Supabase Fitness Table Constants
- App Entrypoint & Profile Edit
- Catalog Aliases & Execution Payload
- Fitness ViewModel & Add Screen
- Workout Prep & Rest Logger
- Improvement Path & Program Models
- Workout Prep & Rest Logger
- Improvement Path & Program Models
- Dimension & Promotion Models
- Promotions Repository & ViewModel
- Media Attachment Models
- Discovery Catalog UI
- User Workout Exercise Model
- Settings & Add Program ViewModels
- Fitness Dashboard & Discovery UI
- Fitness ViewModel & Add Screen
- Media Attachment Models
- User Exercise Set Model
- Holistic Profile & Safety Models
- Community 45
- Fitness ViewModel & Add Screen
- Activity & Habit Models
- Catalog Tracking Module Model
- Category Domain Model
- Dimension & Promotion Models
- Activity & Habit Models
- Tag Domain Model
- Tracking Measurement Model
- User Improvement Path Model
- User Improvement Program Model
- Fitness Dashboard & Discovery UI
- Catalog Aliases & Execution Payload
- Community 58
- User Goal Guideline Model
- User Tracking Module Model
- User Program Phase Model
- User Tracking Module Model
- Fitness Local Repository
- Fitness Contract Mappers
- Fitness ViewModel & Add Screen
- Workout Prep & Rest Logger
- Promotions Repository & ViewModel
- JSON List Helpers
- User Workout Model
- Fitness ViewModel & Add Screen
- Date Format Helpers
- Discovery Empty State Widget
- Localization Delegates
- Supabase Progression Rules Table
- Supabase Safety Notes Table
- Catalog & Execution Status Enums
- Translation Flattener Utility

## God Nodes (most connected - your core abstractions)
1. `_` - 64 edges
2. `_` - 52 edges
3. `_` - 49 edges
4. `_` - 41 edges
5. `LocalStorageService` - 40 edges
6. `_` - 40 edges
7. `_` - 40 edges
8. `_` - 34 edges
9. `_` - 31 edges
10. `_` - 30 edges

## Surprising Connections (you probably didn't know these)
- `_loadContent` --references--> `LocalStorageService`  [EXTRACTED]
  lib/ui/core/downloaded_content_screen.dart → lib/data/services/local_storage_service.dart
- `_loadPlanWorkoutsIfNeeded` --references--> `LocalStorageService`  [EXTRACTED]
  lib/ui/fitness/screens/program_details_screen.dart → lib/data/services/local_storage_service.dart
- `rpc_filter_fit_programs()` --reads_from--> `cat_fit_programs`  [EXTRACTED]
  supabase/NewTables/97_functions_discovery_filters_v6.sql → supabase/NewTables/03_create_table_fitness_programs.sql
- `rpc_filter_fit_plans()` --reads_from--> `cat_fit_training_plans`  [EXTRACTED]
  supabase/NewTables/97_functions_discovery_filters_v6.sql → supabase/NewTables/04_create_table_training_plans.sql
- `rpc_filter_workouts()` --reads_from--> `cat_fit_workouts`  [EXTRACTED]
  supabase/NewTables/97_functions_discovery_filters_v6.sql → supabase/NewTables/06_create_table_workouts.sql

## Import Cycles
- None detected.

## Communities (81 total, 3 thin omitted)

### Community 0 - "App Localizations Base"
Cohesion: 0.00
Nodes (489): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activatingProgram, activationCode, active (+481 more)

### Community 1 - "Portuguese Localizations"
Cohesion: 0.00
Nodes (482): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activatingProgram, activationCode, active (+474 more)

### Community 2 - "Community 2"
Cohesion: 0.00
Nodes (482): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activatingProgram, activationCode, active (+474 more)

### Community 3 - "Community 3"
Cohesion: 0.00
Nodes (482): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activatingProgram, activationCode, active (+474 more)

### Community 4 - "Community 4"
Cohesion: 0.00
Nodes (482): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activatingProgram, activationCode, active (+474 more)

### Community 5 - "Portuguese Localizations"
Cohesion: 0.00
Nodes (482): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activatingProgram, activationCode, active (+474 more)

### Community 6 - "Portuguese Localizations"
Cohesion: 0.00
Nodes (482): accessory, acquirePrograms, activateAndDownload, activateProgramSubtitle, activateYourProgram, activatingProgram, activationCode, active (+474 more)

### Community 7 - "Local Storage Service"
Cohesion: 0.02
Nodes (110): _addTrackedId, _allKnownTrainingPlanIds, _allKnownWorkoutIds, buildFitProgramBoxRecord, buildTrainingPlanBoxRecord, buildWorkoutBoxRecord, calculateBmi, clearFitnessPrograms (+102 more)

### Community 8 - "Active Exercise Player"
Cohesion: 0.02
Nodes (81): ActivePlayerStage, _add15SecondsRest, _advanceAfterRest, _autoStartNextSet, build, _buildActiveMediaWidget, _buildActivePrimaryButton, _buildActiveSetScreen (+73 more)

### Community 9 - "Fitness Discovery ViewModel"
Cohesion: 0.03
Nodes (58): activeFilterCountForTab, applyFilters, clearAge, clearAllFilters, clearEquipmentFilter, clearPreferenceFilters, clearSex, dispose (+50 more)

### Community 10 - "Supabase Fitness Schema Tables"
Cohesion: 0.06
Nodes (43): cat_fit_goals, idx_goals_category, idx_goals_name, cat_fit_exercises, cat_fit_programs, cat_fit_training_plans, cat_fit_program_phases, idx_program_phases_day_offset (+35 more)

### Community 11 - "Discovery Catalog UI"
Cohesion: 0.06
Nodes (36): build, NotificationsScreen, build, PlaceholderScreen, title, build, PrivacyPolicyScreen, build (+28 more)

### Community 12 - "Main Scaffold & Onboarding UI"
Cohesion: 0.06
Nodes (25): _showSuccessDialog, build, child, MainScaffold, build, _codeController, createState, dispose (+17 more)

### Community 13 - "Media Download Service"
Cohesion: 0.04
Nodes (39): _addMediaAndThumbTasks, baseDirOverride, category, _client, _collectMediaTasks, downloadProgramMedia, downloadTrainingPlanMedia, downloadWorkoutMedia (+31 more)

### Community 14 - "Catalog Fitness Program Model"
Cohesion: 0.06
Nodes (44): CatalogFitnessProgramPatterns, class, _clinicalContraindications, _environment, _equipmentOptional, _equipmentRequired, _excludedInjuriesAndPain, _externalResources (+36 more)

### Community 15 - "Supabase Sync Repository"
Cohesion: 0.04
Nodes (42): _appendReferencedExercises, _asInt, _client, downloadCompleteFitnessProgramData, downloadFreeSampleWorkout, downloadStandaloneTrainingPlan, fetchActivities, fetchCatalogTrackingModules (+34 more)

### Community 16 - "Holistic Profile & Safety Models"
Cohesion: 0.08
Nodes (38): _, class, hashAll, identical, null, operator, orElse, _restDayModalities (+30 more)

### Community 17 - "Single Exercise Execution Screen"
Cohesion: 0.04
Nodes (39): build, _buildCounterCard, _buildSetMetricsCard, _buildSmallCard, _calculateWorkDuration, createState, _currentDuration, _currentExerciseIndex (+31 more)

### Community 18 - "User Workout Model"
Cohesion: 0.08
Nodes (40): _activities, class, _clinicalContraindications, _environment, _equipmentOptional, _equipmentRequired, _excludedInjuriesAndPain, _goals (+32 more)

### Community 19 - "Community 19"
Cohesion: 0.08
Nodes (38): class, _clinicalContraindications, _environment, _equipmentOptional, _equipmentRequired, _excludedInjuriesAndPain, _externalResources, hashAll (+30 more)

### Community 20 - "Discovery Filter Sheet UI"
Cohesion: 0.05
Nodes (37): _ageController, build, _buildProfile, _conditions, createState, DiscoveryFilterSheet, _DiscoveryFilterSheetState, dispose (+29 more)

### Community 21 - "Community 21"
Cohesion: 0.10
Nodes (35): _, class, _clinicalContraindications, _coachingCues, _commonMistakes, _environment, _equipment, _executionSteps (+27 more)

### Community 22 - "Catalog Aliases & Execution Payload"
Cohesion: 0.10
Nodes (33): _, class, _clinicalContraindications, _environment, _equipmentOptional, _equipmentRequired, _excludedInjuriesAndPain, _externalResources (+25 more)

### Community 23 - "Discovery Profile Model"
Cohesion: 0.10
Nodes (32): class, _conditions, DiscoveryProfilePatterns, _environments, _equipment, _goals, hash, identical (+24 more)

### Community 24 - "Settings & Add Program ViewModels"
Cohesion: 0.07
Nodes (21): _errorMessage, _isLoading, _localStorageService, mediaDownloadService, skipOnboarding, submitActivationCode, _supabase, activateAndDownload (+13 more)

### Community 25 - "App Router Configuration"
Cohesion: 0.06
Nodes (3): appRouter, _rootNavigatorKey, _shellNavigatorKey

### Community 26 - "Supabase Fitness Table Constants"
Cohesion: 0.06
Nodes (31): exercises, exerciseSets, goalGuidelines, goalLinks, goals, holisticProfiles, legacyExercises, legacyExerciseSets (+23 more)

### Community 27 - "App Entrypoint & Profile Edit"
Cohesion: 0.07
Nodes (25): build, fitnessRepository, init, initialize, load, localStorageService, main, PilotApp (+17 more)

### Community 28 - "Catalog Aliases & Execution Payload"
Cohesion: 0.07
Nodes (14): CatFitExercise, CatFitExerciseSet, CatFitGoal, CatFitGoalGuideline, CatFitGoalLink, CatFitProgramPhase, CatFitWorkoutExercise, exercise (+6 more)

### Community 29 - "Fitness ViewModel & Add Screen"
Cohesion: 0.08
Nodes (26): FitnessExerciseExecution, _FitnessExerciseExecutionState, ActiveExercise, _ActiveExerciseState, build, _buildActiveTrainingPlanCard, _buildCurrentWeekWorkoutsSection, _buildPhasesSection (+18 more)

### Community 30 - "Workout Prep & Rest Logger"
Cohesion: 0.07
Nodes (29): build, _buildModalRow, _convertToKg, createState, dispose, _estRepsController, _estWeightController, exercise (+21 more)

### Community 31 - "Improvement Path & Program Models"
Cohesion: 0.13
Nodes (24): _activities, class, _habits, hash, id, identical, ImprovProgramPatterns, _intermediateGoals (+16 more)

### Community 32 - "Workout Prep & Rest Logger"
Cohesion: 0.07
Nodes (26): build, createState, detailsMap, detailsTitle, DownloadedContentScreen, _DownloadedContentScreenState, _DownloadedEntitySection, emptyDetailsMessage (+18 more)

### Community 33 - "Improvement Path & Program Models"
Cohesion: 0.13
Nodes (24): _activities, class, _habits, hash, id, identical, ImprovPathPatterns, _intermediateGoals (+16 more)

### Community 34 - "Dimension & Promotion Models"
Cohesion: 0.07
Nodes (20): copyWith, descriptionKey, dimensionId, endDate, fromJson, hashCode, id, imageUrl (+12 more)

### Community 35 - "Promotions Repository & ViewModel"
Cohesion: 0.08
Nodes (17): clearLocalPromotions, _clientOverride, fetchAndCachePromotions, getCachedPromotions, getCachedPromotionsByDimension, getRandomPromotionForDimension, _localStorageService, _activeDimensionId (+9 more)

### Community 36 - "Media Attachment Models"
Cohesion: 0.14
Nodes (24): class, hash, identical, LocalizedMediaAttachmentPatterns, null, operator, orElse, _self (+16 more)

### Community 37 - "Discovery Catalog UI"
Cohesion: 0.08
Nodes (18): bold, build, _compactChip, fallbackIcon, isLoadingMore, _labeledSummaryLine, _leadingThumbnail, module (+10 more)

### Community 38 - "User Workout Exercise Model"
Cohesion: 0.15
Nodes (22): _choiceOptionIds, _choiceOptions, class, hashAll, identical, null, operator, orElse (+14 more)

### Community 39 - "Settings & Add Program ViewModels"
Cohesion: 0.08
Nodes (18): canDisablePromotions, _fitnessRepository, _isSyncing, _locale, _localStorageService, _promotionsEnabled, saveBodyMetrics, setLocale (+10 more)

### Community 40 - "Fitness Dashboard & Discovery UI"
Cohesion: 0.10
Nodes (16): build, FitnessDashboard, build, FitnessPractices, didChangeDependencies, FitnessViewModel, clinicalLabel, DiscoveryFilterL10n (+8 more)

### Community 41 - "Fitness ViewModel & Add Screen"
Cohesion: 0.08
Nodes (20): build, _buildDetailRow, _buildProgramDetailsView, _buildStatBox, _calculateTotalCaloriesBurned, _cleanPhaseName, createState, _formatCommonMistakes (+12 more)

### Community 42 - "Media Attachment Models"
Cohesion: 0.16
Nodes (19): _, class, hash, identical, MediaAttachmentPatterns, null, operator, orElse (+11 more)

### Community 43 - "User Exercise Set Model"
Cohesion: 0.16
Nodes (20): class, hashAll, identical, null, operator, orElse, _self, _that (+12 more)

### Community 44 - "Holistic Profile & Safety Models"
Cohesion: 0.15
Nodes (20): _, _checkpointDayOffsets, class, hashAll, identical, null, operator, orElse (+12 more)

### Community 45 - "Community 45"
Cohesion: 0.16
Nodes (20): _, class, hashAll, identical, null, operator, orElse, _scopeDetail (+12 more)

### Community 46 - "Fitness ViewModel & Add Screen"
Cohesion: 0.09
Nodes (19): _activePrograms, activeTrainingPlans, activeWorkouts, availablePrograms, _categoryNames, dispose, fetchCategoryNames, _fitnessRepository (+11 more)

### Community 47 - "Activity & Habit Models"
Cohesion: 0.16
Nodes (18): _, ActivityPatterns, class, hash, id, identical, null, operator (+10 more)

### Community 48 - "Catalog Tracking Module Model"
Cohesion: 0.16
Nodes (20): CatalogTrackingModulePatterns, class, hash, id, identical, null, operator, orElse (+12 more)

### Community 49 - "Category Domain Model"
Cohesion: 0.17
Nodes (19): _, CategoryPatterns, class, hash, id, identical, null, operator (+11 more)

### Community 50 - "Dimension & Promotion Models"
Cohesion: 0.17
Nodes (19): _, class, DimensionPatterns, hash, id, identical, null, operator (+11 more)

### Community 51 - "Activity & Habit Models"
Cohesion: 0.16
Nodes (18): _, class, HabitPatterns, hash, id, identical, null, operator (+10 more)

### Community 52 - "Tag Domain Model"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 53 - "Tracking Measurement Model"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 54 - "User Improvement Path Model"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 55 - "User Improvement Program Model"
Cohesion: 0.17
Nodes (19): _, class, hash, id, identical, null, operator, orElse (+11 more)

### Community 56 - "Fitness Dashboard & Discovery UI"
Cohesion: 0.10
Nodes (17): SupabaseSyncRepository, build, _buildProgramsTab, _buildTrackingModulesTab, _buildTrainingPlansTab, _buildWorkoutsTab, createState, _discoveryViewModel (+9 more)

### Community 57 - "Catalog Aliases & Execution Payload"
Cohesion: 0.10
Nodes (14): Activity, CatFitHolisticProfile, CatFitProgressionRule, CatFitSafetyNote, CatalogTrackingModule, DiscoveryProfile, Habit, ImprovPath (+6 more)

### Community 58 - "Community 58"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 59 - "User Goal Guideline Model"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 60 - "User Tracking Module Model"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 61 - "User Program Phase Model"
Cohesion: 0.18
Nodes (18): _, class, hash, identical, null, operator, orElse, _self (+10 more)

### Community 62 - "User Tracking Module Model"
Cohesion: 0.17
Nodes (17): _, class, hash, identical, null, operator, orElse, _self (+9 more)

### Community 63 - "Fitness Local Repository"
Cohesion: 0.10
Nodes (20): clearLocalFitnessPrograms, deleteSampleWorkout, deleteStandaloneTrainingPlan, getAllSampleWorkouts, getAllStandaloneTrainingPlans, getLocalFitnessPrograms, getMyTrainingPlans, getMyWorkouts (+12 more)

### Community 64 - "Fitness Contract Mappers"
Cohesion: 0.11
Nodes (18): cleanSlugLabel, computeAndFormatPercentageLoad, epleyEstimate1Rm, FitnessContractMappers, formatDistanceText, formatLoadText, formatRepsOrAmrap, formatRepsText (+10 more)

### Community 65 - "Fitness ViewModel & Add Screen"
Cohesion: 0.14
Nodes (13): FitnessRepository, PromotionsRepository, AddNewProgramScreen, _AddNewProgramScreenState, build, _codeController, createState, dispose (+5 more)

### Community 66 - "Workout Prep & Rest Logger"
Cohesion: 0.13
Nodes (17): LocalStorageService, _loadV3ExercisesIfAvailable, didChangeDependencies, _resolveLocalStorage, build, createState, dispose, _hoursController (+9 more)

### Community 67 - "Promotions Repository & ViewModel"
Cohesion: 0.13
Nodes (11): build, createState, didChangeDependencies, MentalTeachings, _MentalTeachingsState, _quoteIndex, _quotes, build (+3 more)

### Community 68 - "JSON List Helpers"
Cohesion: 0.13
Nodes (13): false, json, key, _parseIntList, readBoolDefaultFalse, readDynamicList, readIntList, readNonNegativeIntList (+5 more)

### Community 69 - "User Workout Model"
Cohesion: 0.15
Nodes (6): CatFitProgram, CatalogFitnessProgram, FitnessProgramTagsExt, fromJson, SupabaseTagsConverter, toJson

### Community 70 - "Fitness ViewModel & Add Screen"
Cohesion: 0.15
Nodes (8): CatFitUserProgram, initialPlan, phases, program, ProgramDetailsPayload, trainingPlans, workouts, UserFitnessProgram

### Community 71 - "Date Format Helpers"
Cohesion: 0.17
Nodes (11): dateOnlyFromJson, dateOnlyToJson, day, formatDateYmd, month, normalizeDateYmd, parsed, raw (+3 more)

### Community 72 - "Discovery Empty State Widget"
Cohesion: 0.17
Nodes (10): build, defaultEmptyMessage, DiscoveryEmptyState, errorDetail, hasError, hasPreferenceFilters, hasSafetyFilters, onAdjustFilters (+2 more)

### Community 73 - "Localization Delegates"
Cohesion: 0.20
Nodes (9): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsDe, AppLocalizationsEn, AppLocalizationsEs, AppLocalizationsFr, AppLocalizationsIt, of (+1 more)

### Community 74 - "Supabase Progression Rules Table"
Cohesion: 0.42
Nodes (8): cat_fit_progression_rules, idx_progression_rules_action, idx_progression_rules_exercise_ids, idx_progression_rules_kind, idx_progression_rules_target, idx_progression_rules_timing, idx_progression_rules_trigger, uq_progression_rules_order

### Community 75 - "Supabase Safety Notes Table"
Cohesion: 0.46
Nodes (7): cat_fit_safety_notes, idx_safety_notes_conditions, idx_safety_notes_entity, idx_safety_notes_goal, idx_safety_notes_moment, idx_safety_notes_playback, idx_safety_notes_severity

### Community 76 - "Catalog & Execution Status Enums"
Cohesion: 0.33
Nodes (3): CatalogStatus, ExecutionStatus, MediaType

### Community 77 - "Translation Flattener Utility"
Cohesion: 0.50
Nodes (3): flattenTranslation, flattenTranslationList, translations

## Knowledge Gaps
- **4257 isolated node(s):** `build`, `children`, `title`, `MediaDownloadService`, `fromJson` (+4252 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 4403 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **3 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `_` connect `Catalog Fitness Program Model` to `Dimension & Promotion Models`, `Promotions Repository & ViewModel`, `Promotions Repository & ViewModel`, `User Workout Model`, `Fitness ViewModel & Add Screen`, `JSON List Helpers`, `Fitness Dashboard & Discovery UI`, `Catalog & Execution Status Enums`, `Fitness ViewModel & Add Screen`, `Holistic Profile & Safety Models`, `Settings & Add Program ViewModels`, `User Tracking Module Model`, `Improvement Path & Program Models`?**
  _High betweenness centrality (0.102) - this node is a cross-community bridge._
- **What connects `build`, `children`, `title` to the rest of the system?**
  _4257 weakly-connected nodes found - possible missing edges._
- **Should `App Localizations Base` be split into smaller, more focused modules?**
  _Cohesion score 0.004008016032064128 - nodes in this community are weakly interconnected._
- **Why does `_` connect `Community 19` to `Promotions Repository & ViewModel`, `JSON List Helpers`, `Fitness ViewModel & Add Screen`, `Catalog & Execution Status Enums`, `Holistic Profile & Safety Models`, `Settings & Add Program ViewModels`, `User Tracking Module Model`?**
  _High betweenness centrality (0.082) - this node is a cross-community bridge._
- **Should `Portuguese Localizations` be split into smaller, more focused modules?**
  _Cohesion score 0.004123711340206186 - nodes in this community are weakly interconnected._
- **Why does `_` connect `User Workout Model` to `Dimension & Promotion Models`, `Promotions Repository & ViewModel`, `JSON List Helpers`, `User Workout Model`, `Catalog & Execution Status Enums`, `Holistic Profile & Safety Models`, `Settings & Add Program ViewModels`, `User Tracking Module Model`, `Improvement Path & Program Models`?**
  _High betweenness centrality (0.081) - this node is a cross-community bridge._
- **Should `Community 2` be split into smaller, more focused modules?**
  _Cohesion score 0.004140786749482402 - nodes in this community are weakly interconnected._