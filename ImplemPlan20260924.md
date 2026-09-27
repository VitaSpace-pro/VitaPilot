# Implementation Plan: Vita-Fitness Programs Classification

## 1. Analysis of Current Code & Data Classes
After analyzing the codebase (`tag.dart`, `fitness_program.dart`, `workout.dart`, `exercise_definition.dart`, and `supabase_schema.sql`), here is the status of the data classes needed to implement the classification:

*   **Tags System:** We have a robust `Tag` class that supports the required tag types (`Location`, `Equipment`, `WorkoutType`, `BodyPart`). 
*   **Workouts and Exercises:** Both `Workout` and `ExerciseDefinition` currently support tags (`tagIds` and `tags`). `ExerciseDefinition` also has a `difficultyLevel`.
*   **Fitness Programs:** The `FitnessProgram` model contains `categoryId` and `level` (DifficultyLevel). It does **not** have direct `tags` assigned to it in the schema.
*   **Conclusion:** We **do** have the necessary data classes to implement this. To classify a `FitnessProgram` by Location, Equipment, Workout Type, and Body Part, we can dynamically aggregate all the tags from the `Workout`s and `ExercisePrescription`s contained within that program.

## 2. Implementation Steps

### Step 1: Data Aggregation Logic (Domain Layer)
*   Create an extension method for `FitnessProgram` (e.g., `fitness_program_tags_ext.dart`).
*   This extension will iterate through the program's `workouts` and their underlying `exercises` (which link to `exercise_definitions`) to collect a unique `Set<Tag>` for the entire program.
*   This will allow us to filter the program by all required tag types without altering the Supabase schema.

### Step 2: Main AppBar Modification (UI Layer)
*   Modify `lib/ui/core/main_scaffold.dart`.
*   Check if the `currentDimension.name` corresponds to Vita-Fitness.
*   If it is Vita-Fitness, add an `actions` property to the `AppBar` containing an `IconButton(icon: Icon(Icons.add))` (the purple part).
*   Wire the button to navigate to the new screen.

### Step 3: Available Programs Screen (UI Layer)
*   Create `lib/ui/vita_fitness/screens/available_fitness_programs_screen.dart`.
*   Fetch the pre-downloaded list of `FitnessProgram`s from local storage (Hive).
*   Implement a robust filtering or grouping UI (using ChoiceChips, Dropdowns, or ExpansionPanels) following the requested classification hierarchy:
    1.  By Category (using `FitnessProgram.categoryId` & fetching Category name).
    2.  By Training Location (Tags with `type == 'Location'`).
    3.  By Equipment (Tags with `type == 'Equipment'`).
    4.  By Workout Type (Tags with `type == 'WorkoutType'`).
    5.  By Body Part (Tags with `type == 'BodyPart'`).
    6.  By Difficulty Level (using `FitnessProgram.level`).
*   Display the filtered results as interactive cards.

### Step 4: Localization & State
*   Add all necessary strings for the new screen and filter options to the `.arb` translation files.
*   Wire the selection of a program to the action of adding it to the user's active programs list.
