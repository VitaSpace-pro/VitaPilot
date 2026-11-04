-- VITA-PILOT SEED DATA
-- Auto-generated from CSV files

-- Table: dimensions
INSERT INTO dimensions (id, name, description) VALUES
  (1, 'Mental', 'Mental goals'),
  (2, 'Fitness', 'Fitness goals');

-- Table: categories
INSERT INTO categories (id, dimension_id) VALUES
  (1, 2),
  (2, 2);

-- Table: category_translations
INSERT INTO category_translations (id, category_id, language_code, name) VALUES
  (1, 1, 'es', 'Bajar peso'),
  (2, 1, 'en', '[EN] Bajar peso'),
  (3, 2, 'es', 'Aumentar músculos'),
  (4, 2, 'en', '[EN] Aumentar músculos');

-- Table: tags
INSERT INTO tags (id, type, icon_url) VALUES
  (1, 'BodyPart', NULL),
  (2, 'BodyPart', NULL),
  (3, 'BodyPart', NULL),
  (4, 'BodyPart', NULL),
  (5, 'Location', NULL),
  (6, 'Location', NULL),
  (7, 'Location', NULL),
  (8, 'Location', NULL),
  (9, 'Equipment', NULL),
  (10, 'Equipment', NULL),
  (11, 'Equipment', NULL),
  (12, 'Equipment', NULL),
  (13, 'Equipment', NULL),
  (14, 'WorkoutType', NULL),
  (15, 'WorkoutType', NULL),
  (16, 'WorkoutType', NULL);

-- Table: tag_translations
INSERT INTO tag_translations (id, tag_id, language_code, name) VALUES
  (1, 1, 'es', 'Brazos'),
  (2, 1, 'en', '[EN] Brazos'),
  (3, 2, 'es', 'Abdomen'),
  (4, 2, 'en', '[EN] Abdomen'),
  (5, 3, 'es', 'Pecho'),
  (6, 3, 'en', '[EN] Pecho'),
  (7, 4, 'es', 'espalda'),
  (8, 4, 'en', '[EN] espalda'),
  (9, 5, 'es', 'Gimnasio'),
  (10, 5, 'en', '[EN] Gimnasio'),
  (11, 6, 'es', 'Casa'),
  (12, 6, 'en', '[EN] Casa'),
  (13, 7, 'es', 'Aire Libre'),
  (14, 7, 'en', '[EN] Aire Libre'),
  (15, 8, 'es', 'Oficina'),
  (16, 8, 'en', '[EN] Oficina'),
  (17, 9, 'es', 'Pesas'),
  (18, 9, 'en', '[EN] Pesas'),
  (19, 10, 'es', 'Mancornas'),
  (20, 10, 'en', '[EN] Mancornas'),
  (21, 11, 'es', 'Lazo'),
  (22, 11, 'en', '[EN] Lazo'),
  (23, 12, 'es', 'Escalera'),
  (24, 12, 'en', '[EN] Escalera'),
  (25, 13, 'es', 'Silla'),
  (26, 13, 'en', '[EN] Silla'),
  (27, 14, 'es', 'Strength'),
  (28, 14, 'en', '[EN] Strength'),
  (29, 15, 'es', 'HIIT'),
  (30, 15, 'en', '[EN] HIIT'),
  (31, 16, 'es', 'Stretching'),
  (32, 16, 'en', '[EN] Stretching');

-- Table: fitness_programs
INSERT INTO fitness_programs (id, category_id, status, initiation_date, final_date) VALUES
  (1, 1, 'active', '9/22/2026 14:30', '10/22/2026 14:30'),
  (2, 1, 'active', '9/22/2026 15:30', '10/22/2026 15:30'),
  (3, 2, 'active', '9/23/2026 14:30', '10/23/2026 14:30'),
  (4, 2, 'active', '9/23/2026 14:30', '10/23/2026 14:30'),
  (5, 1, 'not_started', '9/22/2026 14:30', '10/22/2026 14:30'),
  (6, 1, 'not_started', '9/22/2026 15:30', '10/22/2026 15:30'),
  (7, 2, 'not_started', '9/23/2026 14:30', '10/23/2026 14:30'),
  (8, 2, 'not_started', '9/23/2026 14:30', '10/23/2026 14:30');

-- Table: fitness_program_translations
INSERT INTO fitness_program_translations (id, fitness_program_id, language_code, name, level, main_goal, intermediate_goals) VALUES
  (1, 1, 'es', 'Bajar grasa abdominal', 'intermediate', 'Bajar grasa abdominal', 'Realizar 2 workouts semanal, reducir ingesta 200 kcal cada dia'),
  (2, 1, 'en', '[EN] Bajar grasa abdominal', 'intermediate', '[EN] Bajar grasa abdominal', '[EN] Realizar 2 workouts semanal, reducir ingesta 200 kcal cada dia'),
  (3, 2, 'es', 'Bajar grasa de la espalda', 'intermediate', 'Bajar grasa de la espalda', 'Realizar 3 workouts semanal, reducir ingesta 300 kcal cada dia.'),
  (4, 2, 'en', '[EN] Bajar grasa de la espalda', 'intermediate', '[EN] Bajar grasa de la espalda', '[EN] Realizar 3 workouts semanal, reducir ingesta 300 kcal cada dia.'),
  (5, 3, 'es', 'Aumentar musculos pectorales', 'intermediate', 'Aumentar musculos pectorales', 'Realizar 4 workouts semanal, aumentar ingesta de 400 gramos de proteina cada dia'),
  (6, 3, 'en', '[EN] Aumentar musculos pectorales', 'intermediate', '[EN] Aumentar musculos pectorales', '[EN] Realizar 4 workouts semanal, aumentar ingesta de 400 gramos de proteina cada dia'),
  (7, 4, 'es', 'Aumentar musculos bisceps', 'advanced', 'Aumentar musculos bisceps', 'Realizar 5 workouts semanal, aumentar ingesta de 500 gramos de proteina cada dia'),
  (8, 4, 'en', '[EN] Aumentar musculos bisceps', 'advanced', '[EN] Aumentar musculos bisceps', '[EN] Realizar 5 workouts semanal, aumentar ingesta de 500 gramos de proteina cada dia'),
  (9, 5, 'es', 'Comprar bajar grasaAb', 'beginner', 'Bajar grasa abdominal', 'Realizar 2 workouts semanal, reducir ingesta 200 kcal cada dia'),
  (10, 5, 'en', '[EN] Comprar bajar grasaAb', 'beginner', '[EN] Bajar grasa abdominal', '[EN] Realizar 2 workouts semanal, reducir ingesta 200 kcal cada dia'),
  (11, 6, 'es', 'Comprar bajar grasaEsp', 'beginner', 'Bajar grasa de la espalda', 'Realizar 3 workouts semanal, reducir ingesta 300 kcal cada dia.'),
  (12, 6, 'en', '[EN] Comprar bajar grasaEsp', 'beginner', '[EN] Bajar grasa de la espalda', '[EN] Realizar 3 workouts semanal, reducir ingesta 300 kcal cada dia.'),
  (13, 7, 'es', 'Comprar aumentar muscPecto', 'intermediate', 'Aumentar musculos pectorales', 'Realizar 4 workouts semanal, aumentar ingesta de 400 gramos de proteina cada dia'),
  (14, 7, 'en', '[EN] Comprar aumentar muscPecto', 'intermediate', '[EN] Aumentar musculos pectorales', '[EN] Realizar 4 workouts semanal, aumentar ingesta de 400 gramos de proteina cada dia'),
  (15, 8, 'es', 'Comprar aumentar muscBisceps', 'advanced', 'Aumentar musculos bisceps', 'Realizar 5 workouts semanal, aumentar ingesta de 500 gramos de proteina cada dia'),
  (16, 8, 'en', '[EN] Comprar aumentar muscBisceps', 'advanced', '[EN] Aumentar musculos bisceps', '[EN] Realizar 5 workouts semanal, aumentar ingesta de 500 gramos de proteina cada dia');

-- Table: tracking_modules
INSERT INTO tracking_modules (id, module_type, is_active, device_id, device_type, medical_metric_type, fitness_program_id, improv_program_id, improv_path_id) VALUES
  (1, 'BasicTrackingModule', 'yes', NULL, NULL, NULL, 1, NULL, NULL),
  (2, 'SelfAssessment', 'yes', NULL, NULL, NULL, 2, NULL, NULL);

-- Table: tracking_module_translations
INSERT INTO tracking_module_translations (id, tracking_module_id, language_code, name, description) VALUES
  (1, 1, 'es', 'CalorieCounter', 'registra calorias ingeridas'),
  (2, 1, 'en', '[EN] CalorieCounter', '[EN] registra calorias ingeridas'),
  (3, 2, 'es', 'RestLogger', 'registra tiempo diario de sueño'),
  (4, 2, 'en', '[EN] RestLogger', '[EN] registra tiempo diario de sueño');

-- Table: tracking_measurements
INSERT INTO tracking_measurements (id, tracking_module_id, date, value, notes) VALUES
  (1, 1, '9/24/2026 0:00', 1800, NULL),
  (2, 1, '9/25/2026 0:00', 1700, NULL),
  (3, 1, '9/26/2026 0:00', 1600, NULL),
  (4, 1, '9/27/2026 0:00', 1500, NULL),
  (5, 1, '9/28/2026 0:00', 1400, NULL),
  (6, 2, '9/24/2026 0:00', 6, NULL),
  (7, 2, '9/25/2026 0:00', 6.5, NULL),
  (8, 2, '9/26/2026 0:00', 7, NULL),
  (9, 2, '9/27/2026 0:00', 7.5, NULL),
  (10, 2, '9/28/2026 0:00', 8, NULL);

-- Table: workout_plans
INSERT INTO workout_plans (id, fitness_program_id) VALUES
  (1, 1),
  (2, 1),
  (3, 3),
  (4, 3),
  (5, 5),
  (6, 5),
  (7, 7),
  (8, 7);

-- Table: workout_plan_translations
INSERT INTO workout_plan_translations (id, workout_plan_id, language_code, name) VALUES
  (1, 1, 'es', 'WkOutPlan-GrasaAb1'),
  (2, 1, 'en', '[EN] WkOutPlan-GrasaAb1'),
  (3, 2, 'es', 'WkOutPlan-GrasaAb2'),
  (4, 2, 'en', '[EN] WkOutPlan-GrasaAb2'),
  (5, 3, 'es', 'WkOutPlan-muscPectoral1'),
  (6, 3, 'en', '[EN] WkOutPlan-muscPectoral1'),
  (7, 4, 'es', 'WkOutPlan-muscPectoral2'),
  (8, 4, 'en', '[EN] WkOutPlan-muscPectoral2'),
  (9, 5, 'es', 'WkOutPlan-GrasaAb1'),
  (10, 5, 'en', '[EN] WkOutPlan-GrasaAb1'),
  (11, 6, 'es', 'WkOutPlan-GrasaAb2'),
  (12, 6, 'en', '[EN] WkOutPlan-GrasaAb2'),
  (13, 7, 'es', 'WkOutPlan-muscPectoral1'),
  (14, 7, 'en', '[EN] WkOutPlan-muscPectoral1'),
  (15, 8, 'es', 'WkOutPlan-muscPectoral2'),
  (16, 8, 'en', '[EN] WkOutPlan-muscPectoral2');

-- Table: workouts
INSERT INTO workouts (id, workout_plan_id, fitness_program_id) VALUES
  (1, 1, 1),
  (2, 2, 1),
  (3, 3, 3),
  (4, 4, 3),
  (5, 5, 5),
  (6, 6, 5),
  (7, 7, 7),
  (8, 8, 7);

-- Table: workout_translations
INSERT INTO workout_translations (id, workout_id, language_code, name) VALUES
  (1, 1, 'es', 'WkOut-GrasaAb1'),
  (2, 1, 'en', '[EN] WkOut-GrasaAb1'),
  (3, 2, 'es', 'WkOut-GrasaAb2'),
  (4, 2, 'en', '[EN] WkOut-GrasaAb2'),
  (5, 3, 'es', 'WkOut-muscPectoral1'),
  (6, 3, 'en', '[EN] WkOut-muscPectoral1'),
  (7, 4, 'es', 'WkOut-muscPectoral2'),
  (8, 4, 'en', '[EN] WkOut-muscPectoral2'),
  (9, 5, 'es', 'WkOut-GrasaAb1'),
  (10, 5, 'en', '[EN] WkOut-GrasaAb1'),
  (11, 6, 'es', 'WkOut-GrasaAb2'),
  (12, 6, 'en', '[EN] WkOut-GrasaAb2'),
  (13, 7, 'es', 'WkOut-muscPectoral1'),
  (14, 7, 'en', '[EN] WkOut-muscPectoral1'),
  (15, 8, 'es', 'WkOut-muscPectoral2'),
  (16, 8, 'en', '[EN] WkOut-muscPectoral2');

-- Table: activities
INSERT INTO activities (id, recommended_date, media, fitness_program_id, improv_program_id, improv_path_id, workout_plan_id, workout_id) VALUES
  (1, '10/6/2026 14:30', NULL, 1, NULL, NULL, NULL, NULL),
  (2, '10/7/2026 14:30', NULL, 2, NULL, NULL, NULL, NULL);

-- Table: activity_translations
INSERT INTO activity_translations (id, activity_id, language_code, name, description) VALUES
  (1, 1, 'es', 'AutoEval', 'Auto Evaluarse'),
  (2, 1, 'en', '[EN] AutoEval', '[EN] Auto Evaluarse'),
  (3, 2, 'es', 'REg1', 'Registrar constancia'),
  (4, 2, 'en', '[EN] REg1', '[EN] Registrar constancia');

-- Table: habits
INSERT INTO habits (id, recommended_date, media, fitness_program_id, improv_program_id, improv_path_id) VALUES
  (1, '9/24/2026 14:30', NULL, 1, NULL, NULL),
  (2, '9/25/2026 14:30', NULL, 1, NULL, NULL);

-- Table: habit_translations
INSERT INTO habit_translations (id, habit_id, language_code, name, description) VALUES
  (1, 1, 'es', 'MedirIngesta1', 'Medir ingesta de calorias diarias'),
  (2, 1, 'en', '[EN] MedirIngesta1', '[EN] Medir ingesta de calorias diarias'),
  (3, 2, 'es', 'MedirDescanso1', 'Medir tiempo de descanso'),
  (4, 2, 'en', '[EN] MedirDescanso1', '[EN] Medir tiempo de descanso');

-- Table: exercise_definitions
INSERT INTO exercise_definitions (id, movement_pattern, primary_goal, default_resistance_type, recommended_date, media) VALUES
  (1, 'lineal', 'Bajar grasa abdominal', 'sólo el cuerpo', '10/24/2026 14:30', NULL),
  (2, 'circular', 'Bajar grasa de la espalda', 'sólo el cuerpo', '10/24/2026 16:30', NULL),
  (3, 'lineal', 'Aumentar musculos pectorales', 'barra con pesas', '10/25/2026 16:30', NULL),
  (4, 'lineal', 'Aumentar musculos bisceps', 'mancornas pesadas', '10/25/2026 15:30', NULL),
  (5, 'lineal', 'Bajar grasa abdominal', 'sólo el cuerpo', '10/24/2026 14:30', NULL),
  (6, 'circular', 'Bajar grasa de la espalda', 'sólo el cuerpo', '10/24/2026 16:30', NULL),
  (7, 'lineal', 'Aumentar musculos pectorales', 'barra con pesas', '10/25/2026 16:30', NULL),
  (8, 'lineal', 'Aumentar musculos bisceps', 'mancornas pesadas', '10/25/2026 15:30', NULL);

-- Table: exercise_definition_translations
INSERT INTO exercise_definition_translations (id, exercise_definition_id, language_code, name, description, instructions, level) VALUES
  (1, 1, 'es', 'abdoSilla', 'Abdominales en silla', 'sentado en una silla, subir las piernas, sostener 10 segundos, bajar', 'intermediate'),
  (2, 1, 'en', '[EN] abdoSilla', '[EN] Abdominales en silla', '[EN] sentado en una silla, subir las piernas, sostener 10 segundos, bajar', 'intermediate'),
  (3, 2, 'es', 'RotaBrazos', 'Rotación de brazos', 'Parado, rotar los brazos en circulos durante 3 minutos', 'intermediate'),
  (4, 2, 'en', '[EN] RotaBrazos', '[EN] Rotación de brazos', '[EN] Parado, rotar los brazos en circulos durante 3 minutos', 'intermediate'),
  (5, 3, 'es', 'SubePesas', 'Levantar pesas', 'cargar una barra con 10 kgs de peso, subirla y sostenerla 1 minuto, bajar', 'intermediate'),
  (6, 3, 'en', '[EN] SubePesas', '[EN] Levantar pesas', '[EN] cargar una barra con 10 kgs de peso, subirla y sostenerla 1 minuto, bajar', 'intermediate'),
  (7, 4, 'es', 'SubeMancornas', 'subir mancornas', 'tomar una mancorna de 2 kgs en cada mano, subir y sostener 1 minuto, bajar', 'advanced'),
  (8, 4, 'en', '[EN] SubeMancornas', '[EN] subir mancornas', '[EN] tomar una mancorna de 2 kgs en cada mano, subir y sostener 1 minuto, bajar', 'advanced'),
  (9, 5, 'es', 'abdoSilla', 'Abdominales en silla', 'sentado en una silla, subir las piernas, sostener 10 segundos, bajar', 'intermediate'),
  (10, 5, 'en', '[EN] abdoSilla', '[EN] Abdominales en silla', '[EN] sentado en una silla, subir las piernas, sostener 10 segundos, bajar', 'intermediate'),
  (11, 6, 'es', 'RotaBrazos', 'Rotación de brazos', 'Parado, rotar los brazos en circulos durante 3 minutos', 'intermediate'),
  (12, 6, 'en', '[EN] RotaBrazos', '[EN] Rotación de brazos', '[EN] Parado, rotar los brazos en circulos durante 3 minutos', 'intermediate'),
  (13, 7, 'es', 'SubePesas', 'Levantar pesas', 'cargar una barra con 10 kgs de peso, subirla y sostenerla 1 minuto, bajar', 'intermediate'),
  (14, 7, 'en', '[EN] SubePesas', '[EN] Levantar pesas', '[EN] cargar una barra con 10 kgs de peso, subirla y sostenerla 1 minuto, bajar', 'intermediate'),
  (15, 8, 'es', 'SubeMancornas', 'subir mancornas', 'tomar una mancorna de 2 kgs en cada mano, subir y sostener 1 minuto, bajar', 'advanced'),
  (16, 8, 'en', '[EN] SubeMancornas', '[EN] subir mancornas', '[EN] tomar una mancorna de 2 kgs en cada mano, subir y sostener 1 minuto, bajar', 'advanced');

-- Table: exercise_definition_tags
INSERT INTO exercise_definition_tags (exercise_definition_id, tag_id) VALUES
  (1, 2),
  (1, 13),
  (2, 1),
  (2, 7),
  (2, 15),
  (3, 1),
  (3, 3),
  (3, 4),
  (3, 5),
  (3, 6),
  (3, 9),
  (3, 14),
  (4, 1),
  (4, 5),
  (4, 6),
  (4, 10),
  (4, 14),
  (5, 2),
  (5, 13),
  (6, 1),
  (6, 7),
  (6, 15),
  (7, 1),
  (7, 3),
  (7, 4),
  (7, 5),
  (7, 6),
  (7, 9),
  (7, 14),
  (8, 1),
  (8, 5),
  (8, 6),
  (8, 10),
  (8, 14);

-- Table: exercise_prescriptions
INSERT INTO exercise_prescriptions (id, workout_id, exercise_definition_id, sets, repetitions, duration_seconds, rest_seconds, distance, load, load_unit, tempo, intensity_rpe, intensity_rir, cadence, frequency, calories_burned, resistance_type, resistance_quantity, resistance_value, resistance_unit, resistance_side, resistance_equipment_id, resistance_configuration) VALUES
  (1, 1, 1, 3, 5, 20, 20, 0, 0, 'Kg', 'normal', 0, 0, 0, 0, 200, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  (2, 1, 2, 3, 5, 180, 30, 0, 0, 'Kg', 'normal', 0, 0, 0, 0, 300, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  (3, 3, 3, 6, 10, 80, 40, 0, 10, 'Kg', 0, 0, 0, 0, 0, 500, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  (4, 3, 4, 6, 10, 80, 50, 0, 2, 'Kg', 0, 0, 0, 0, 0, 800, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  (5, 5, 5, 3, 5, 20, 20, 0, 0, 'Kg', 'normal', 0, 0, 0, 0, 1200, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  (6, 6, 6, 3, 5, 180, 30, 0, 0, 'Kg', 'normal', 0, 0, 0, 0, 1300, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  (7, 7, 7, 6, 10, 80, 40, 0, 10, 'Kg', 0, 0, 0, 0, 0, 1500, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  (8, 8, 8, 6, 10, 80, 50, 0, 2, 'Kg', 0, 0, 0, 0, 0, 1800, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

