-- ===========================================================================
-- VITA-PILOT SUPABASE POSTGRESQL SCHEMA
-- Single-file deployment script for the Dumb Client architecture.
-- ===========================================================================

-- 1. Base Dimensions and Categories
CREATE TABLE dimensions (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT NOT NULL
);

CREATE TABLE categories (
  id SERIAL PRIMARY KEY,
  dimension_id INTEGER REFERENCES dimensions(id) ON DELETE CASCADE,
  name TEXT NOT NULL
);

-- 2. Tags System (Polymorphic Classifications)
CREATE TABLE tags (
  id SERIAL PRIMARY KEY,
  type TEXT NOT NULL, -- e.g., 'BodyPart', 'Location', 'Equipment', 'Difficulty'
  name TEXT NOT NULL,
  icon_url TEXT
);

-- 3. Programs
CREATE TABLE fitness_programs (
  id SERIAL PRIMARY KEY,
  category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
  name TEXT NOT NULL,
  level TEXT NOT NULL,
  status TEXT NOT NULL,
  initiation_date TIMESTAMPTZ,
  final_date TIMESTAMPTZ,
  main_goal TEXT NOT NULL,
  intermediate_goals TEXT[]
);

CREATE TABLE improv_programs (
  id SERIAL PRIMARY KEY,
  category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
  name TEXT NOT NULL,
  level TEXT NOT NULL,
  status TEXT NOT NULL,
  initiation_date TIMESTAMPTZ,
  final_date TIMESTAMPTZ,
  main_goal TEXT NOT NULL,
  intermediate_goals TEXT[]
);

CREATE TABLE improv_paths (
  id SERIAL PRIMARY KEY,
  category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
  name TEXT NOT NULL,
  level TEXT NOT NULL,
  status TEXT NOT NULL,
  initiation_date TIMESTAMPTZ,
  final_date TIMESTAMPTZ,
  main_goal TEXT NOT NULL,
  intermediate_goals TEXT[]
);

-- 4. Tracking Modules (Single Table Inheritance)
CREATE TABLE tracking_modules (
  id SERIAL PRIMARY KEY,
  module_type TEXT NOT NULL, -- 'BASIC', 'ADDITIONAL', 'SELF_ASSESSMENT', 'SMART_DEVICE', 'MEDICAL_DEVICE'
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT true,
  
  -- Polymorphic Sub-fields
  device_id TEXT, -- Used by SMART_DEVICE and MEDICAL_DEVICE
  device_type TEXT, -- Used by SMART_DEVICE
  medical_metric_type TEXT, -- Used by MEDICAL_DEVICE
  
  -- Foreign Keys (At least one should be present)
  fitness_program_id INTEGER REFERENCES fitness_programs(id) ON DELETE CASCADE,
  improv_program_id INTEGER REFERENCES improv_programs(id) ON DELETE CASCADE,
  improv_path_id INTEGER REFERENCES improv_paths(id) ON DELETE CASCADE
);

CREATE TABLE tracking_measurements (
  id SERIAL PRIMARY KEY,
  tracking_module_id INTEGER REFERENCES tracking_modules(id) ON DELETE CASCADE,
  date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  value DOUBLE PRECISION NOT NULL,
  notes TEXT
);

-- 5. Fitness Specific Workouts & Plans
CREATE TABLE workout_plans (
  id SERIAL PRIMARY KEY,
  fitness_program_id INTEGER REFERENCES fitness_programs(id) ON DELETE CASCADE,
  name TEXT NOT NULL
);

CREATE TABLE workouts (
  id SERIAL PRIMARY KEY,
  workout_plan_id INTEGER REFERENCES workout_plans(id) ON DELETE CASCADE,
  fitness_program_id INTEGER REFERENCES fitness_programs(id) ON DELETE CASCADE,
  name TEXT NOT NULL
);

-- Join table for Workout Tags
CREATE TABLE workout_tags (
  workout_id INTEGER REFERENCES workouts(id) ON DELETE CASCADE,
  tag_id INTEGER REFERENCES tags(id) ON DELETE CASCADE,
  PRIMARY KEY (workout_id, tag_id)
);

-- 6. Activities & Habits (JSONB for Media)
CREATE TABLE activities (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  recommended_date TIMESTAMPTZ,
  media JSONB, -- e.g., {"type": "video", "url": "...", "thumbnailUrl": "..."}
  
  -- Foreign Keys
  fitness_program_id INTEGER REFERENCES fitness_programs(id) ON DELETE CASCADE,
  improv_program_id INTEGER REFERENCES improv_programs(id) ON DELETE CASCADE,
  improv_path_id INTEGER REFERENCES improv_paths(id) ON DELETE CASCADE,
  workout_plan_id INTEGER REFERENCES workout_plans(id) ON DELETE CASCADE,
  workout_id INTEGER REFERENCES workouts(id) ON DELETE CASCADE
);

CREATE TABLE habits (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  recommended_date TIMESTAMPTZ,
  media JSONB,
  
  -- Foreign Keys
  fitness_program_id INTEGER REFERENCES fitness_programs(id) ON DELETE CASCADE,
  improv_program_id INTEGER REFERENCES improv_programs(id) ON DELETE CASCADE,
  improv_path_id INTEGER REFERENCES improv_paths(id) ON DELETE CASCADE
);

-- 7. Exercise Definitions & Prescriptions
CREATE TABLE exercise_definitions (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  movement_pattern TEXT NOT NULL,
  primary_goal TEXT NOT NULL,
  difficulty_level TEXT NOT NULL, -- Enum stored as text
  instructions TEXT NOT NULL,
  default_resistance_type TEXT,
  recommended_date TIMESTAMPTZ,
  media JSONB
);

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

-- Create Indexes for faster Joins
CREATE INDEX idx_fitness_program_category ON fitness_programs(category_id);
CREATE INDEX idx_improv_program_category ON improv_programs(category_id);
CREATE INDEX idx_improv_path_category ON improv_paths(category_id);
CREATE INDEX idx_workout_plans_fitness ON workout_plans(fitness_program_id);
CREATE INDEX idx_workouts_plan ON workouts(workout_plan_id);
CREATE INDEX idx_prescriptions_workout ON exercise_prescriptions(workout_id);
CREATE INDEX idx_tracking_measurements_module ON tracking_measurements(tracking_module_id);
