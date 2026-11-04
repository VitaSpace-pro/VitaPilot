-- ===========================================================================
-- VITA-PILOT SUPABASE POSTGRESQL SCHEMA v2
-- Translation Table Architecture
-- Single-file deployment script for the Dumb Client architecture.
-- ===========================================================================

-- 0. Supported Languages Reference Table
CREATE TABLE supported_languages (
  code TEXT PRIMARY KEY,  -- 'en', 'es', 'pt', 'fr', 'it', 'de'
  name TEXT NOT NULL      -- 'English', 'Spanish', etc.
);

INSERT INTO supported_languages (code, name) VALUES
  ('en', 'English'),
  ('es', 'Spanish'),
  ('pt', 'Portuguese'),
  ('fr', 'French'),
  ('it', 'Italian'),
  ('de', 'German');

-- ===========================================================================
-- 1. Base Dimensions and Categories
-- ===========================================================================

-- Dimensions: internal filtering only, no translations needed
CREATE TABLE dimensions (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT NOT NULL
);

CREATE TABLE categories (
  id SERIAL PRIMARY KEY,
  dimension_id INTEGER REFERENCES dimensions(id) ON DELETE CASCADE
);

CREATE TABLE category_translations (
  id SERIAL PRIMARY KEY,
  category_id INTEGER NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  UNIQUE (category_id, language_code)
);
CREATE INDEX idx_cat_trans_lang ON category_translations(category_id, language_code);

-- ===========================================================================
-- 2. Tags System (Polymorphic Classifications)
-- ===========================================================================

CREATE TABLE tags (
  id SERIAL PRIMARY KEY,
  type TEXT NOT NULL,  -- e.g., 'BodyPart', 'Location', 'Equipment', 'Difficulty'
  icon_url TEXT
);

CREATE TABLE tag_translations (
  id SERIAL PRIMARY KEY,
  tag_id INTEGER NOT NULL REFERENCES tags(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  UNIQUE (tag_id, language_code)
);
CREATE INDEX idx_tag_trans_lang ON tag_translations(tag_id, language_code);

-- ===========================================================================
-- 3. Programs (main tables: no translatable text fields)
-- ===========================================================================

CREATE TABLE fitness_programs (
  id SERIAL PRIMARY KEY,
  category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
  status TEXT NOT NULL,
  initiation_date TIMESTAMPTZ,
  final_date TIMESTAMPTZ
);

CREATE TABLE fitness_program_translations (
  id SERIAL PRIMARY KEY,
  fitness_program_id INTEGER NOT NULL REFERENCES fitness_programs(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  level TEXT NOT NULL,
  main_goal TEXT NOT NULL,
  intermediate_goals TEXT[],
  UNIQUE (fitness_program_id, language_code)
);
CREATE INDEX idx_fitprog_trans_lang ON fitness_program_translations(fitness_program_id, language_code);


CREATE TABLE improv_programs (
  id SERIAL PRIMARY KEY,
  category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
  status TEXT NOT NULL,
  initiation_date TIMESTAMPTZ,
  final_date TIMESTAMPTZ
);

CREATE TABLE improv_program_translations (
  id SERIAL PRIMARY KEY,
  improv_program_id INTEGER NOT NULL REFERENCES improv_programs(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  level TEXT NOT NULL,
  main_goal TEXT NOT NULL,
  intermediate_goals TEXT[],
  UNIQUE (improv_program_id, language_code)
);
CREATE INDEX idx_impprog_trans_lang ON improv_program_translations(improv_program_id, language_code);


CREATE TABLE improv_paths (
  id SERIAL PRIMARY KEY,
  category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
  status TEXT NOT NULL,
  initiation_date TIMESTAMPTZ,
  final_date TIMESTAMPTZ
);

CREATE TABLE improv_path_translations (
  id SERIAL PRIMARY KEY,
  improv_path_id INTEGER NOT NULL REFERENCES improv_paths(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  level TEXT NOT NULL,
  main_goal TEXT NOT NULL,
  intermediate_goals TEXT[],
  UNIQUE (improv_path_id, language_code)
);
CREATE INDEX idx_imppath_trans_lang ON improv_path_translations(improv_path_id, language_code);

-- ===========================================================================
-- 4. Tracking Modules (Single Table Inheritance)
-- ===========================================================================

CREATE TABLE tracking_modules (
  id SERIAL PRIMARY KEY,
  module_type TEXT NOT NULL,  -- 'BASIC', 'ADDITIONAL', 'SELF_ASSESSMENT', 'SMART_DEVICE', 'MEDICAL_DEVICE'
  is_active BOOLEAN NOT NULL DEFAULT true,

  -- Polymorphic Sub-fields
  device_id TEXT,              -- Used by SMART_DEVICE and MEDICAL_DEVICE
  device_type TEXT,            -- Used by SMART_DEVICE
  medical_metric_type TEXT,    -- Used by MEDICAL_DEVICE

  -- Foreign Keys (At least one should be present)
  fitness_program_id INTEGER REFERENCES fitness_programs(id) ON DELETE CASCADE,
  improv_program_id INTEGER REFERENCES improv_programs(id) ON DELETE CASCADE,
  improv_path_id INTEGER REFERENCES improv_paths(id) ON DELETE CASCADE
);

CREATE TABLE tracking_module_translations (
  id SERIAL PRIMARY KEY,
  tracking_module_id INTEGER NOT NULL REFERENCES tracking_modules(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  UNIQUE (tracking_module_id, language_code)
);
CREATE INDEX idx_trackmod_trans_lang ON tracking_module_translations(tracking_module_id, language_code);

CREATE TABLE tracking_measurements (
  id SERIAL PRIMARY KEY,
  tracking_module_id INTEGER REFERENCES tracking_modules(id) ON DELETE CASCADE,
  date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  value DOUBLE PRECISION NOT NULL,
  notes TEXT
);

-- ===========================================================================
-- 5. Fitness Specific: Workouts & Plans
-- ===========================================================================

CREATE TABLE workout_plans (
  id SERIAL PRIMARY KEY,
  fitness_program_id INTEGER REFERENCES fitness_programs(id) ON DELETE CASCADE
);

CREATE TABLE workout_plan_translations (
  id SERIAL PRIMARY KEY,
  workout_plan_id INTEGER NOT NULL REFERENCES workout_plans(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  UNIQUE (workout_plan_id, language_code)
);
CREATE INDEX idx_wkplan_trans_lang ON workout_plan_translations(workout_plan_id, language_code);

CREATE TABLE workouts (
  id SERIAL PRIMARY KEY,
  workout_plan_id INTEGER REFERENCES workout_plans(id) ON DELETE CASCADE,
  fitness_program_id INTEGER REFERENCES fitness_programs(id) ON DELETE CASCADE
);

CREATE TABLE workout_translations (
  id SERIAL PRIMARY KEY,
  workout_id INTEGER NOT NULL REFERENCES workouts(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  UNIQUE (workout_id, language_code)
);
CREATE INDEX idx_wk_trans_lang ON workout_translations(workout_id, language_code);

-- Join table for Workout Tags
CREATE TABLE workout_tags (
  workout_id INTEGER REFERENCES workouts(id) ON DELETE CASCADE,
  tag_id INTEGER REFERENCES tags(id) ON DELETE CASCADE,
  PRIMARY KEY (workout_id, tag_id)
);

-- ===========================================================================
-- 6. Activities & Habits
-- ===========================================================================

CREATE TABLE activities (
  id SERIAL PRIMARY KEY,
  recommended_date TIMESTAMPTZ,
  media JSONB,  -- e.g., {"type": "video", "url": "...", "thumbnailUrl": "..."}

  -- Foreign Keys
  fitness_program_id INTEGER REFERENCES fitness_programs(id) ON DELETE CASCADE,
  improv_program_id INTEGER REFERENCES improv_programs(id) ON DELETE CASCADE,
  improv_path_id INTEGER REFERENCES improv_paths(id) ON DELETE CASCADE,
  workout_plan_id INTEGER REFERENCES workout_plans(id) ON DELETE CASCADE,
  workout_id INTEGER REFERENCES workouts(id) ON DELETE CASCADE
);

CREATE TABLE activity_translations (
  id SERIAL PRIMARY KEY,
  activity_id INTEGER NOT NULL REFERENCES activities(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  UNIQUE (activity_id, language_code)
);
CREATE INDEX idx_act_trans_lang ON activity_translations(activity_id, language_code);

CREATE TABLE habits (
  id SERIAL PRIMARY KEY,
  recommended_date TIMESTAMPTZ,
  media JSONB,

  -- Foreign Keys
  fitness_program_id INTEGER REFERENCES fitness_programs(id) ON DELETE CASCADE,
  improv_program_id INTEGER REFERENCES improv_programs(id) ON DELETE CASCADE,
  improv_path_id INTEGER REFERENCES improv_paths(id) ON DELETE CASCADE
);

CREATE TABLE habit_translations (
  id SERIAL PRIMARY KEY,
  habit_id INTEGER NOT NULL REFERENCES habits(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  UNIQUE (habit_id, language_code)
);
CREATE INDEX idx_hab_trans_lang ON habit_translations(habit_id, language_code);

-- ===========================================================================
-- 7. Exercise Definitions & Prescriptions
-- ===========================================================================

CREATE TABLE exercise_definitions (
  id SERIAL PRIMARY KEY,
  movement_pattern TEXT NOT NULL,
  primary_goal TEXT NOT NULL,
  default_resistance_type TEXT,
  recommended_date TIMESTAMPTZ,
  media JSONB
);

CREATE TABLE exercise_definition_translations (
  id SERIAL PRIMARY KEY,
  exercise_definition_id INTEGER NOT NULL REFERENCES exercise_definitions(id) ON DELETE CASCADE,
  language_code TEXT NOT NULL REFERENCES supported_languages(code),
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  instructions TEXT NOT NULL,
  level TEXT NOT NULL,  -- renamed from difficulty_level; translated per language
  UNIQUE (exercise_definition_id, language_code)
);
CREATE INDEX idx_exdef_trans_lang ON exercise_definition_translations(exercise_definition_id, language_code);

-- Join table for Exercise Tags (Body Parts, Equipment, Locations, etc.)
CREATE TABLE exercise_definition_tags (
  exercise_definition_id INTEGER REFERENCES exercise_definitions(id) ON DELETE CASCADE,
  tag_id INTEGER REFERENCES tags(id) ON DELETE CASCADE,
  PRIMARY KEY (exercise_definition_id, tag_id)
);

CREATE TABLE exercise_prescriptions (
  id SERIAL PRIMARY KEY,
  workout_id INTEGER REFERENCES workouts(id) ON DELETE CASCADE,
  exercise_definition_id INTEGER REFERENCES exercise_definitions(id) ON DELETE RESTRICT,

  -- Prescription Params
  sets INTEGER,
  repetitions INTEGER,
  duration_seconds INTEGER,
  rest_seconds INTEGER,
  distance DOUBLE PRECISION,
  load DOUBLE PRECISION,
  load_unit TEXT,
  tempo TEXT,
  intensity_rpe DOUBLE PRECISION,
  intensity_rir INTEGER,
  cadence INTEGER,
  frequency TEXT,
  calories_burned DOUBLE PRECISION,

  -- Resistance Params
  resistance_type TEXT,
  resistance_quantity INTEGER,
  resistance_value DOUBLE PRECISION,
  resistance_unit TEXT,
  resistance_side TEXT,
  resistance_equipment_id TEXT,
  resistance_configuration TEXT
);

-- ===========================================================================
-- 8. Performance Indexes
-- ===========================================================================

CREATE INDEX idx_fitness_program_category ON fitness_programs(category_id);
CREATE INDEX idx_improv_program_category ON improv_programs(category_id);
CREATE INDEX idx_improv_path_category ON improv_paths(category_id);
CREATE INDEX idx_workout_plans_fitness ON workout_plans(fitness_program_id);
CREATE INDEX idx_workouts_plan ON workouts(workout_plan_id);
CREATE INDEX idx_prescriptions_workout ON exercise_prescriptions(workout_id);
CREATE INDEX idx_tracking_measurements_module ON tracking_measurements(tracking_module_id);
