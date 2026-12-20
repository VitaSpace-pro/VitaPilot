# Changes to `cat_fit_*` Supabase Tables (Reference for Life System Flutter App)

**Supabase Project:** `VitaPilot` (`rgarwqlbemrguuzavwjq`)  
**Scope:** Strictly the **`public.cat_fit_*`** tables read by the **Life System Flutter App**.  
**Status:** **ALL CHANGES LIVE NOW in Supabase** (applied in `M3a`, `M3b`, `M4`, `M6`, `M7`, and `M10`). Life System continues using strictly the **12 `cat_fit_*` tables**. 

---

## 1. Quick Summary Matrix Across All `cat_fit_*` Tables

| Table Name | Status in Supabase | Summary of Change Affecting Flutter |
|---|---|---|
| `public.cat_fit_programs` | **Modified (Live)** | `+3` new columns (`commercial_pitch`, `goal_achievement_summary`, `level_advancement_summary`); `difficulty_level` expanded from 3 $\rightarrow$ **5 values**; new incoming PostgREST FKs from `cat_fit_program_phases` & `cat_fit_holistic_profiles`. |
| `public.cat_fit_training_plans` | **Modified (Live)** | `+3` new columns (`commercial_pitch`, `goal_achievement_summary`, `level_advancement_summary`); `difficulty_level` expanded from 3 $\rightarrow$ **5 values**. |
| `public.cat_fit_program_habits` | **Modified (Live)** | `+8` new columns (`dimension_id`, `start_day_offset`, `end_day_offset`, `detailed_instructions`, `training_plan_id`, `checkpoint_day_offsets`, `directionality`, `level_advancement_criterion`); `holistic_profile_id` & `fitness_program_id` made nullable; expanded `pillar`, `frequency_type`, and `target_unit` checks. |
| `public.cat_fit_holistic_profiles` | **Modified (Live)** | `+1` new column (`prototype_id` FK $\rightarrow$ `public.user_prototypes(prototype_id)`); added explicit FK `fitness_program_id -> cat_fit_programs`; dropped restrictive 9-value `persona_code` check constraint. |
| `public.cat_fit_progression_rules` | **Modified (Live)** | `+2` new columns (`macro_transition_plan_id`, `min_adherence_percent`) + FK `macro_transition_program_id -> cat_fit_programs`; expanded `rule_kind`, `action_type`, `trigger_type`, `completion_criterion`, and `trigger_unit` checks for goal milestones & level graduation. |
| `public.cat_fit_workouts` | **Constraint Only (Live)** | **Zero new/dropped columns.** `difficulty_level` `CHECK` expanded from 3 $\rightarrow$ **5 values**. |
| `public.cat_fit_exercises` | **Constraint Only (Live)** | **Zero new/dropped columns.** `difficulty_level` `CHECK` expanded from 3 $\rightarrow$ **5 values**. |
| `public.cat_fit_program_phases` | **FK Only (Live)** | **Zero new/dropped columns.** Added explicit FK `fitness_program_id -> cat_fit_programs(fitness_program_id)` (enables PostgREST embedded select). |
| `public.cat_fit_workoutexercises` | **Unchanged** | Zero changes (24 columns). |
| `public.cat_fit_exercise_sets` | **Unchanged** | Zero changes (25 columns). |
| `public.cat_fit_goallinks` | **Unchanged from v7.1** | Zero changes in M1–M10 (12 columns; uses integer `goal_id` FK $\rightarrow$ `public.goals(goal_id)` introduced in v7.1). |
| `public.cat_fit_safety_notes` | **Unchanged** | Zero changes (16 columns). |

---

## 2. Detailed Live Modifications by `cat_fit_*` Table

### 2.1 Shared Enum / Value Expansion: `difficulty_level` (4 Tables)
Applies to:
- `public.cat_fit_programs.difficulty_level`
- `public.cat_fit_training_plans.difficulty_level`
- `public.cat_fit_workouts.difficulty_level`
- `public.cat_fit_exercises.difficulty_level`

| Before | Now (Live `CHECK` Constraint) |
|---|---|
| `'beginner'`, `'intermediate'`, `'advanced'` | `'beginner'`, `'intermediate'`, `'advanced'`, **`'master'`**, **`'top_masters'`** |

> [!WARNING]
> **Flutter Enum Deserialization Impact:**  
> If LifePilot parses `difficulty_level` into a Dart `enum` (e.g., `DifficultyLevel.values.byName(json['difficulty_level'])` or a `switch` without a fallback), you **must** add `master` and `topMasters` (mapped from `'top_masters'`) to your Dart enum parser so `'master'` and `'top_masters'` rows do not throw a runtime `ArgumentError`.

---

### 2.2 `public.cat_fit_programs` (40 $\rightarrow$ 43 Columns)
No existing columns were renamed or removed. Three columns were appended at positions 41–43:

| Col # | Column Name | Postgres Type | Nullable | Default | Dart Type & `fromJson` Guidance |
|:---:|---|---|:---:|---|---|
| 41 | `commercial_pitch` | `TEXT` | `NO` | `''` | `String` — `json['commercial_pitch'] as String? ?? ''` |
| 42 | `goal_achievement_summary` | `TEXT` | `YES` | `NULL` | `String?` — `json['goal_achievement_summary'] as String?` |
| 43 | `level_advancement_summary` | `TEXT` | `YES` | `NULL` | `String?` — `json['level_advancement_summary'] as String?` |

- **Constraint updated:** `cat_fit_programs_difficulty_level_check` now allows `'beginner' | 'intermediate' | 'advanced' | 'master' | 'top_masters'`.

---

### 2.3 `public.cat_fit_training_plans` (54 $\rightarrow$ 57 Columns)
No existing columns were renamed or removed. Three columns were appended at positions 55–57:

| Col # | Column Name | Postgres Type | Nullable | Default | Dart Type & `fromJson` Guidance |
|:---:|---|---|:---:|---|---|
| 55 | `commercial_pitch` | `TEXT` | `NO` | `''` | `String` — `json['commercial_pitch'] as String? ?? ''` |
| 56 | `goal_achievement_summary` | `TEXT` | `YES` | `NULL` | `String?` — `json['goal_achievement_summary'] as String?` |
| 57 | `level_advancement_summary` | `TEXT` | `YES` | `NULL` | `String?` — `json['level_advancement_summary'] as String?` |

- **Constraint updated:** Replaced `cat_fit_training_plans_experience_level_check` with `cat_fit_training_plans_difficulty_level_check` allowing `'beginner' | 'intermediate' | 'advanced' | 'master' | 'top_masters'`.

---

### 2.4 `public.cat_fit_holistic_profiles` (42 $\rightarrow$ 43 Columns)
No existing columns were renamed or removed (`persona_code` is still present for backward compatibility). One FK column was appended and two constraints were updated:

| Col # | Column Name | Postgres Type | Nullable | Default | Foreign Key | Dart Type & `fromJson` Guidance |
|:---:|---|---|:---:|---|---|---|
| 43 | `prototype_id` | `INTEGER` (`int4`) | `YES` | `NULL` | `REFERENCES public.user_prototypes(prototype_id) ON DELETE RESTRICT` | `int?` — `json['prototype_id'] as int?` |

- **Backfill status:** All `5/5` existing rows in `cat_fit_holistic_profiles` already have `prototype_id` populated (`0` nulls).
- **Constraint & FK changes:**
  1. **Added FK `cat_fit_holistic_profiles_fitness_program_id_fkey`:** `FOREIGN KEY (fitness_program_id) REFERENCES public.cat_fit_programs(fitness_program_id) ON DELETE CASCADE`.
  2. **Added FK `cat_fit_holistic_profiles_prototype_id_fkey`:** `FOREIGN KEY (prototype_id) REFERENCES public.user_prototypes(prototype_id) ON DELETE RESTRICT`.
  3. **Dropped hardcoded `cat_fit_holistic_profiles_persona_code_check`:** `persona_code` is no longer restricted to the old 9-string list; any Fitness prototype code defined in `public.user_prototypes` (`dimension_id = 2`) is now valid! **If Flutter parses `persona_code` as a closed Dart enum, treat `persona_code` as an open `String` (or add an `unknown` fallback) and match by `prototype_id` going forward.**

---

### 2.5 `public.cat_fit_program_habits` (24 $\rightarrow$ 32 Columns)
`holistic_profile_id` and `fitness_program_id` were updated from `NOT NULL` to **nullable** (`int?` in Dart) so checkpoints/habits can attach either to a Program Persona (`fitness_program_id` + `holistic_profile_id`) or to a standalone Plan (`training_plan_id` with `dimension_id = 2`). Eight columns were appended:

| Col # | Column Name | Postgres Type | Nullable | Default | Constraints / FK | Dart Type & `fromJson` Guidance |
|:---:|---|---|:---:|---|---|---|
| 25 | `dimension_id` | `INTEGER` (`int4`) | `NO` | `4` | `REFERENCES public.dimensions(id) ON DELETE RESTRICT` | `int` — `json['dimension_id'] as int? ?? 2` |
| 26 | `start_day_offset` | `INTEGER` (`int4`) | `NO` | `0` | `CHECK (start_day_offset >= 0)` | `int` — `json['start_day_offset'] as int? ?? 0` |
| 27 | `end_day_offset` | `INTEGER` (`int4`) | `YES` | `NULL` | `CHECK (end_day_offset IS NULL OR end_day_offset >= start_day_offset)` | `int?` — `json['end_day_offset'] as int?` |
| 28 | `detailed_instructions` | `TEXT` | `YES` | `NULL` | — | `String?` — `json['detailed_instructions'] as String?` |
| 29 | `training_plan_id` | `INTEGER` (`int4`) | `YES` | `NULL` | `REFERENCES public.cat_fit_training_plans(training_plan_id) ON DELETE CASCADE` | `int?` — `json['training_plan_id'] as int?` |
| 30 | `checkpoint_day_offsets` | `INTEGER[]` (`_int4`) | `NO` | `'{}'` | Non-empty when `frequency_type = 'checkpoint'` | `List<int>` — `(json['checkpoint_day_offsets'] as List? ?? []).cast<int>()` |
| 31 | `directionality` | `TEXT` | `YES` | `NULL` | `'higher_is_better' \| 'lower_is_better' \| 'target_range'` | `String?` — `json['directionality'] as String?` |
| 32 | `level_advancement_criterion` | `TEXT` | `YES` | `NULL` | — | `String?` — `json['level_advancement_criterion'] as String?` |

- **Expanded closed-list checks:** `pillar` (`+ 'biometric_assessment'`), `frequency_type` (`+ 'checkpoint'`), `target_unit` (`+ 'kg', 'lb', 'cm', 'in', '%', 'bpm', 'mmHg', 'score_1_10'`), and signed negative targets allowed on `'checkpoint'` rows.

---

### 2.6 `public.cat_fit_progression_rules` (36 $\rightarrow$ 38 Columns)
Two nullable columns were appended and closed-list `CHECK` constraints were expanded for scheduled baseline/final tests, goal milestones, and difficulty-level graduation:

| Col # | Column Name | Postgres Type | Nullable | Default | Constraints / FK | Dart Type & `fromJson` Guidance |
|:---:|---|---|:---:|---|---|---|
| 37 | `macro_transition_plan_id` | `INTEGER` (`int4`) | `YES` | `NULL` | `REFERENCES public.cat_fit_training_plans(training_plan_id) ON DELETE SET NULL` | `int?` — `json['macro_transition_plan_id'] as int?` |
| 38 | `min_adherence_percent` | `NUMERIC` | `YES` | `NULL` | `CHECK (0 <= min_adherence_percent <= 100)` | `double?` — `(json['min_adherence_percent'] as num?)?.toDouble()` |

- **Added FK:** `macro_transition_program_id REFERENCES public.cat_fit_programs(fitness_program_id) ON DELETE SET NULL`.
- **Expanded closed-list checks (update any closed Dart enums!):**
  - `rule_kind`: `+ 'goal_milestone'`
  - `action_type`: `+ 'mark_goal_achieved', 'repeat_current_level'`
  - `trigger_type`: `+ 'scheduled_day_offset', 'baseline_gain_ge_percent', 'baseline_gain_lt_percent', 'adherence_ge_percent'`
  - `completion_criterion`: `+ 'test_metric_threshold', 'relative_gain_from_baseline', 'minimum_adherence_and_gain'`
  - `trigger_unit`: `+ '%', 'days', 'kg', 'lb', 'meters'`

---

### 2.7 `public.cat_fit_program_phases`, `public.cat_fit_workouts`, `public.cat_fit_exercises` (Zero Column Changes)
- **`public.cat_fit_program_phases` (16 columns — unchanged column list):**
  - Added formal database foreign key `cat_fit_program_phases_fitness_program_id_fkey` (`fitness_program_id -> cat_fit_programs.fitness_program_id ON DELETE CASCADE`).
  - *PostgREST benefit for Flutter:* Embedded nested selects such as:
    ```dart
    await supabase
        .from('cat_fit_programs')
        .select('*, cat_fit_program_phases(*, cat_fit_training_plans(*)), cat_fit_holistic_profiles(*, cat_fit_program_habits(*))')
        .eq('fitness_program_id', programId)
        .single();
    ```
    now work cleanly in a single PostgREST round-trip.
- **`public.cat_fit_workouts` (47 columns — unchanged column list):** Only `difficulty_level` `CHECK` expanded to 5 tiers.
- **`public.cat_fit_exercises` (34 columns — unchanged column list):** Only `difficulty_level` `CHECK` expanded to 5 tiers.

---

## 3. Unchanged `cat_fit_*` Tables (No Flutter Model Updates Needed)

The following 4 tables had **zero schema, column, or constraint changes** across `M1–M10`:
1. `public.cat_fit_workoutexercises` *(24 columns)*
2. `public.cat_fit_exercise_sets` *(25 columns, including DB-generated `set_mode`)*
3. `public.cat_fit_goallinks` *(12 columns — reminder: uses `goal_id: int` referencing `public.goals(goal_id)` as established in v7.1)*
4. `public.cat_fit_safety_notes` *(16 columns)*

---

## 4. Action Checklist for Life System Flutter Code

- [ ] **`DifficultyLevel` Enum / Parser:** Add `'master'` and `'top_masters'` across programs, plans, workouts, and exercises.
- [ ] **`CatFitProgram` & `CatFitTrainingPlan` Models:** Add `commercialPitch` (`String`, default `''`), `goalAchievementSummary` (`String?`), and `levelAdvancementSummary` (`String?`).
- [ ] **`CatFitHolisticProfile` Model:** Add `prototypeId` (`int?`), and treat `personaCode` as an open `String`.
- [ ] **`CatFitProgramHabit` Model:** Make `holisticProfileId` & `fitnessProgramId` nullable (`int?`); add `dimensionId` (`int`), `startDayOffset` (`int`), `endDayOffset` (`int?`), `detailedInstructions` (`String?`), `trainingPlanId` (`int?`), `checkpointDayOffsets` (`List<int>`), `directionality` (`String?`), and `levelAdvancementCriterion` (`String?`); update closed-list parsers for `'biometric_assessment'`, `'checkpoint'`, and biometric units.
- [ ] **`CatFitProgressionRule` Model:** Add `macroTransitionPlanId` (`int?`) and `minAdherencePercent` (`double?`), and update closed-list parsers for `'goal_milestone'`, `'mark_goal_achieved'`, `'repeat_current_level'`, `'scheduled_day_offset'`, `'baseline_gain_ge_percent'`, `'baseline_gain_lt_percent'`, `'adherence_ge_percent'`, `'test_metric_threshold'`, `'relative_gain_from_baseline'`, `'minimum_adherence_and_gain'`, and `trigger_unit` (`'%'`, `'days'`, `'kg'`, `'lb'`, `'meters'`).