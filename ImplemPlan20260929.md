# Implementation Plan: Fitness Program Date Hierarchy Update

## Overview
This plan outlines the changes required to shift the scheduling logic from individual exercises to workouts using an offset-based approach, separating master definitions from user-specific instances in the database, while using a unified Dart model as a shortcut in the mobile app.

## 1. Analysis of Proposed Changes & Recommendations

Your proposed changes are spot on, but I have a few refinements to ensure clean architecture:

*   **Exercise Definition:** YES, change `recommended_date` to `order_index` (Integer). Perfect.
*   **Workout / Workout Plan:** YES, add `offset_days` (Integer) to the `Workout` table.
*   **Computed Execution Date:** `workout_exec_date` should **not** be a field in Supabase. It should be a computed property (a getter) inside the Dart model `Workout` on the mobile device, calculated as `start_date + offset_days`.
*   **User vs. Master Definitions:**
    *   **Master `fitness_program` (Supabase):** Should have NO dates. 
    *   **User's `user_fitness_programs` (Supabase):** Should store the `start_date` and `final_date`. 
*   **Answering your question about adding a Duration to Fitness Program:** YES, you should add `duration_in_days` to the master `fitness_program` in Supabase. **Why?** So you can display "30-Day Program" on the store/purchase screen *without* having to download and loop through all the workouts to find the MAX offset.

---

## 2. Execution Steps

### Step 2.1: Supabase Database Updates
*(Note: As the backend is Supabase, we will need to update the table schemas via SQL or the Supabase Studio)*
1.  **`exercise_definitions` table:** Remove `recommended_date`, add `order_index` (integer).
2.  **`workouts` table:** Add `offset_days` (integer).
3.  **`fitness_programs` table (Master):** Add `duration_in_days` (integer), and **delete** `start_date` and `final_date` (or `initiation_date`).
4.  **`user_fitness_programs` table (User Transactions):** Create this new junction table. Ensure it has `start_date` (timestamptz) and `final_date` (timestamptz) to map a User to a Program.

### Step 2.2: Dart Data Models (lib/domain/models) Updates
*(Note: As a shortcut, we are using the existing `FitnessProgram` class as a unified model for both Master and User data by utilizing nullable fields)*
1.  **`exercise_definition.dart`:** Replace `recommendedDate` with `orderIndex` (int). 
2.  **`workout.dart`:**
    *   Add `offsetDays` (int).
    *   Add a computed method to calculate the exact date dynamically when needed: `DateTime executionDate(DateTime programStartDate) => programStartDate.add(Duration(days: offsetDays));`
3.  **`fitness_program.dart` (Unified entity):** Change `initiationDate` to `startDate`, keep `finalDate` as nullable, and add `durationInDays` (int). *(No new `user_fitness_program.dart` file is needed).*
4.  Run `build_runner` to generate the updated Freezed files.

### Step 2.3: Mobile App Logic (Domain / Data Layers)
1.  **On Download/Purchase:** Insert a record into Supabase `user_fitness_programs` and create the local program record (using the unified `FitnessProgram` model).
2.  **On Program Start:** Update the local `FitnessProgram.startDate` to `DateTime.now()`.
3.  **Calculate Final Date:** Set `finalDate = startDate.add(Duration(days: durationInDays))` (or calculate via the MAX offset if preferred).
4.  Update the UI to consume the new properties and getters.
