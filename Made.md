# Notes about work already done

- **Sept 12**: the code of specs_phase1 until section 7 was made.

- **Sept 14**: the code of specs_phase1 section 8.1 and 8.2 was made, with the following details:
- Localization (Section 8.1): Set up flutter_localizations, created translation files (.arb) for all 6 languages (English, Spanish, Portuguese, French, Italian, German), and generated the localization classes.
- Settings & State: Implemented a SettingsViewModel and injected it into main.dart to handle dynamic language switching and dark/light mode toggles.
- Lateral Menu (Section 8.2): Reordered the bottom options in the drawer to include Notifications, Settings, and Acquire Programs, completely hooked up to the generated localization strings and navigation paths.
- New Screens: Created the SettingsScreen with the Edit Profile and Submit Suggestions mock forms, and placeholder screens for Notifications, Acquire Programs, Privacy Policy, and Terms of Use.
- Global Localization Expansion: Expanded the `flutter_localizations` coverage to extract all hardcoded strings across `Vita-Mental`, `Vita-Fitness`, Shared Containers, and the remaining Lateral Menu items, translating them into all 6 languages.
- Architecture Improvement: Added a dedicated `Exercise` domain model with strongly-typed properties (`series`, `repetitions`, `restTimeSeconds`) to strictly separate fitness routines from generic activities and habits, setting a solid foundation for the future Supabase backend.
- Media Support: Introduced a `MediaAttachment` object and `MediaType` enum (video, audio, image). Updated `Habit`, `Activity`, and `Exercise` models to optionally include media attachments, allowing the UI to dynamically render appropriate media players based on Supabase data.

- **Sept 20**: Deep refactoring of the domain models to support a "Dumb Client" architecture, preparing for the Supabase backend:
  - **Exercise Refactoring**: Split the legacy `Exercise` class into `ExerciseDefinition` (static catalog data) and `ExercisePrescription` (dynamic sets/reps assigned to a workout).
  - **Polymorphic Tracking System**: Created an abstract `TrackingModule` class and implemented specific inherited modules (`BasicTrackingModule`, `AdditionalTrackingModule`, `SelfAssessment`, `SmartDeviceTrackModule`, `MedicalDeviceTrackModule`).
  - **Measurements Logging**: Replaced internal `metrics` maps with a dedicated `TrackingMeasurement` class to handle time-series progress logging efficiently.
  - **Workout Hierarchy**: Structured `WorkoutPlan` to contain multiple `Workout`s, which in turn contain `ExercisePrescription`s and `Activity` objects.
  - **Dynamic Tags System**: Replaced hardcoded classification strings with a unified `Tag` class to allow filtering options to be served directly from the backend. Deleted the obsolete `Exercise` class.

- **Sept 21**: Supabase Database Hydration & JSON Serialization:
  - Migrated all Dart domain models to use the `freezed` and `json_serializable` packages, converting fields to `snake_case` to match the backend.
  - Initialized the Supabase PostgreSQL database using the `supabase_schema.sql` script and successfully uploaded the dummy seed data for all 14 tables via a custom Dart script.
  - Implemented the `SupabaseSyncRepository` in Dart to perform backend data fetching.
  - Successfully validated the end-to-end connection by downloading all 14 tables from Supabase into the app's state, instantly deserializing the JSON into strongly-typed Dart Freezed objects.
  - Corrected Data-Types on SQL Script (`TEXT` instead of `INTEGER` for levels) and fixed enum JSON string mappings.
  
- **Sept 22**: Deep UI & State Integration with Hive:
  - **Local Persistence**: Implemented `Hive` (via `LocalStorageService`) to cache the downloaded Supabase `FitnessProgram` nested JSON string arrays, allowing programs to natively survive app restarts.
  - **Deep Database Queries**: Updated the `SupabaseSyncRepository` to perform deep SQL nested relationships (`workouts(*, exercises:exercise_prescriptions(*, definition:exercise_definitions(*)))`) to hydrate the entire dependency tree.
  - **Dynamic UI Navigation**: Replaced hardcoded elements in the `Practices` screen to dynamically populate "Available Workout Plans" and "Available Workouts" retrieved locally. Configured smart button logic to automatically disable if the collections are empty.
  - **Context-Aware Screens**: Overhauled the `ExerciseExecution` screen to contextually read parameters passed by the router. It conditionally displays a Workout list (if given a Workout Plan), or fully expands into dynamic Exercise Cards (if given a Workout), preserving original placeholder logic.
  - **Comprehensive Details Modal**: Added a detailed modal component for exercises, dynamically conditionally rendering all defined fields across both `ExerciseDefinition` and `ExercisePrescription`.

- **Sept 24**: Purchase Screen & Complex Many-to-Many Tags Integration:
  - **Dynamic Data Aggregation**: Created `FitnessProgramTagsExt` to recursively parse nested workouts and exercises to calculate a unique `Set<Tag>` for entire fitness programs natively on the device.
  - **Purchase/Filtering UI**: Built `PurchaseFitnessProgramsScreen` containing dynamic dropdown filters (by Category, Location, Equipment, Workout Type, Body Part, Difficulty Level) that extract options automatically based on locally available Hive program records.
  - **Advanced Supabase Joins**: Greatly enhanced the `SupabaseSyncRepository` by leveraging deep aliased many-to-many joins (`tags:workout_tags(tags(*))`) to natively retrieve tagging hierarchies without creating new REST endpoints.
  - **Custom JSON Hydration**: Modified the Freezed data models (`Workout` and `ExerciseDefinition`) with custom JSON interceptors inside the `fromJson` factories to flatten nested Supabase relational arrays into strictly typed `List<Tag>`.
  - **UI Navigation Context**: Extended `MainScaffold` AppBar logic to inject custom actions (like adding a fitness program) conditionally based on the active domain dimension (Vita-Fitness vs other dimensions).
  - **Database Seeding**: Debugged foreign key constraints and successfully deployed the missing nested relationships for `workout_plans` inside the custom data seeding script.
  - **Interactive Exercise Execution**: Built the `SingleExerciseExecutionScreen` featuring a dynamic interval timer that strictly follows physiological rest/work cycles. It automatically orchestrates `Duration`, `Repetitions`, `Rest Time`, and `Series` states based on the nested fields within `ExercisePrescription`.

  - **Sept 25** : 2 issues of Tables were solved:
    - **Issue 1 — Missing FKs in Workout**: Added workoutPlanId and fitnessProgramId as int? fields to `workout.dart`.
    - **Issue 2 — Missing FK in WorkoutPlan**: Added fitnessProgramId as int? to `workout_plan.dart`.
    - **Pre-existing fix — broken JSON serialization**: The custom fromJson factories in Workout and ExerciseDefinition were preventing freezed from generating toJson (and .g.dart files) for them and every model that references them (ExercisePrescription, WorkoutPlan, FitnessProgram).     
   - **Fixed by**:
   - **Creating a reusable SupabaseTagsConverter** that handles the Supabase nested join-table format.
   - **Replacing the custom** fromJson overrides with @SupabaseTagsConverter() annotations on the tags fields This generated 5 new .g.dart files that were previously missing, giving  full toJson/fromJson support to the entire model chain.

  - **Sept 27** : Implemented Translation Table Architecture (v2):
    - **Database Redesign**: Split all translatable text properties into 11 new `_translations` tables (e.g. `fitness_program_translations`, `exercise_definition_translations`) keyed by `language_code` to allow multi-language localization without duplicating core domain entities.
    - **Dynamic Repository Flattening**: Refactored `supabase_sync_repository.dart` to fetch language-specific rows and automatically flatten the localized strings back into the domain models using a custom `translation_flattener.dart` utility.
    - **Dart Model Refactoring**: Removed the `DifficultyLevel` enum, converted `level` fields to `String` across all domain models, fixed `name` getter errors in the UI, and cleanly regenerated the Freezed mappings.
    - **Settings Integration & Caching**: Added content language state to `SettingsViewModel`, stored user language preferences securely via `hive` (`settings_box`), and wired the system to instantly clear the cached data and fetch new localized content when the UI language changes.
    - **Automated CSV Splitting & Seeding**: Wrote Python scripts to automatically migrate 14 existing legacy `.csv` files into the new translated schema layout. Updated `upload_seed_data.dart` to accept command-line arguments to precisely upload targeted tables into Supabase.

  - **Sept 28** : Media Integration & Exercise Execution Player:
    - **Localized Media Refactoring**: Swapped the standard `media` field for a new `localized_media` field using `@JsonKey(name: 'localized_media')` in `Activity`, `Habit`, and `ExerciseDefinition` models. This allows dynamic fetching of language-specific video/image URLs based on the user's locale.
    - **Vita-Mental Scaffolding**: Added new Dart models for `ImprovPath` and `ImprovProgram` (including their translations and CSV seed files) and successfully mapped them in the Supabase schema to prepare for the Vita-Mental sub-app.
    - **Dynamic Motivation Cards**: Updated logic in the Teaching Screen of Vita-Mental, to randomize motivational indices correctly based on list length.
    - **UI Thumbnail Implementation**: Modified `PurchaseFitnessProgramsScreen` to dynamically extract the thumbnail URL from the standard `media` field, rendering a sleek rounded image using `Image.network` with an `errorBuilder` fallback.
    - **Video Player Implementation**: Integrated the official `video_player` package. Updated `SingleExerciseExecutionScreen` to automatically replace the static placeholder with an active video stream fetched from `localized_media`. Wired the video playback to start, pause, and reset flawlessly in tandem with the existing exercise countdown timer.

  - **Sept 29** : Tracking Modules & Junction Tables Refactoring:
    - **Domain Segregation**: Renamed the generic `TrackingModule` class to `UserTrackingModule` globally. Decoupled and created a specialized `CatalogTrackingModule` to represent store items without user execution states.
    - **M2M Database Joins**: Mapped the `program_tracking_modules` junction table in Supabase to link tracking modules dynamically to Fitness Programs during catalog hydration.
    - **Resilient Parsing**: Successfully orchestrated error handling for Improv Programs and Paths which currently do not support tracking modules via the DB junction table yet.
    - **UI Layout Fixes**: Fixed severe constraint overflow issues on the Purchase Tracking Modules screen by refactoring rigid `ListTile` components into dynamic flexible `Row` and `Padding` structures.
