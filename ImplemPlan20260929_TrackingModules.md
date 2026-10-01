# Implementation Plan: Tracking Modules (Alternative B with i18n & Offline Support)
**Date:** 2026-09-29

## 1. Overview
This plan outlines the implementation of **Alternative B (Denormalized User Payload)** for Tracking Modules. It strictly adheres to the offline-first requirement (once purchased, all necessary data resides locally without needing the master catalog) and introduces internationalization (i18n) for tracking module texts. 

The master catalog remains entirely on the server. The mobile app only queries the catalog for display in the store, and only downloads the specific customized data of the modules the user actually owns.

## 2. Supabase Backend Architecture
To support translation and many-to-many relationships, we will create/update the following tables:

### A. `tracking_modules` (Master Catalog - Language Independent)
Contains only universal, non-translatable fields.
- `id` (PK)
- `module_type` (Enum: Basic, Additional, SelfAssessment, SmartDevice, MedicalDevice)
- `catalog_status` (Enum: draft, available, archived)
- `price` (Numeric)
- `thumbnail_url` (String)

### B. `tracking_modules_i18n` (Master Catalog - Translations)
Separates translatable text, requested by the user's language setting.
- `id` (PK)
- `tracking_module_id` (FK to tracking_modules)
- `language_code` (e.g., 'en', 'es')
- `name` (String, Translated)
- `description` (Text, Translated)

### C. `program_tracking_modules` (Link Table)
Defines which modules belong to which programs.
- `id` (PK)
- `tracking_module_id` (FK to tracking_modules)
- `fitness_program_id` (FK to fitness_programs, nullable)
- `improv_program_id` (FK to improv_programs, nullable)
- `improv_path_id` (FK to improv_paths, nullable)
- `is_included_by_default` (Boolean)

### D. `user_tracking_modules` (User Purchases / Instances)
Stores the user's explicit ownership and personal configuration of a module.
- `id` (PK)
- `user_id` (FK to auth.users)
- `tracking_module_id` (FK to tracking_modules)
- `purchase_date` (Timestamp)
- `execution_status` (Enum: 'active', 'paused')
- `user_device_id` (String, nullable)
- `user_device_type` (String, nullable)

## 3. Flutter Application Architecture

### A. Denormalized Domain Model (`UserTrackingModule`)
Instead of linking relational tables in Dart, we will create a flattened model that contains everything the user needs offline.

```dart
@freezed
class UserTrackingModule with _$UserTrackingModule {
  const factory UserTrackingModule({
    required int trackingModuleId,
    required String moduleType,
    required String translatedName,
    required String translatedDescription,
    required ExecutionStatus executionStatus,
    String? userDeviceId,
    String? userDeviceType,
  }) = _UserTrackingModule;
}
```

### B. Sync Logic (The "Hydration" Process)
When a user explicitly syncs, purchases a program, or purchases a tracking module:
1. The app requests the user's payload from Supabase, specifying their `language_code`.
2. Supabase (or the Dart repository doing a joined query) fetches only the rows from `user_tracking_modules` belonging to this user.
3. It joins those rows with `tracking_modules` and `tracking_modules_i18n` to build the flat `UserTrackingModule` list.
4. **The Master Catalog is NEVER saved locally.**

### C. Offline Storage (`LocalStorageService`)
- The downloaded list of `UserTrackingModule` objects is converted to JSON.
- It is saved locally (e.g., `_localStorageService.saveUserTrackingModules(myModules)`).

### D. Offline Execution
When the user opens a program in any Dimension (Fitness, Mental, etc.):
1. The app retrieves the list of `UserTrackingModule` from local storage.
2. The app checks if the required module (e.g., "Calorie Counter") exists in this local list and has `executionStatus == ExecutionStatus.active`.
3. If true, the module functions are unlocked. **No network request is made.**

## 4. Execution Steps (When Approved)
1. **SQL Script:** Generate `supabase_tracking_modules.sql` to create the 4 tables defined in Section 2.
2. **Dart Models:** 
   - Update `tracking_module.dart` to match the new `UserTrackingModule` structure.
   - Remove fields like `improvProgramId` that no longer belong in the model.
3. **Repository Updates:** Add methods in `SupabaseSyncRepository` to fetch the denormalized user modules, keeping language in mind.
4. **Local Storage:** Update `LocalStorageService` to handle saving/loading `List<UserTrackingModule>`.
5. **Simulation Logic:** Update `SettingsViewModel.simulateSupabaseSync` to simulate "buying" a tracking module and adding it to the local storage list.
