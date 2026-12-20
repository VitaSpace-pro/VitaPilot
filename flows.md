When the user taps "Adquire Programs or Modules" in the lateral drawer, the app opens PurchaseFitnessProgramsScreen.

The following data classes are currently utilized to display that catalog:

1. FitnessProgram (lib/domain/models/fitness_program.dart)
Role: Holds each catalog program card shown to the user (name, price, summary, experienceLevel, media, catalogStatus).
Source: Fetched via SupabaseSyncRepository.fetchFitnessPrograms().
2. CatalogTrackingModule (lib/domain/models/catalog_tracking_module.dart)
Role: Holds the additional measurement/tracking modules that users can acquire.
3. CatalogStatus (lib/domain/models/catalog_status.dart)
Role: Enum (draft, available, archived, retired) used to filter and only display programs whose status is available.
4. Category (lib/domain/models/category.dart)
Role: Populates the category filter chips at the top of the catalog screen.

