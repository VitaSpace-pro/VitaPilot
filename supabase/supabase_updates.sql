-- 1. Modify exercise_definitions table
ALTER TABLE public.exercise_definitions
DROP COLUMN IF EXISTS recommended_date,
ADD COLUMN order_index integer;

-- 2. Modify workouts table
ALTER TABLE public.workouts
ADD COLUMN offset_days integer;

-- 3. Modify fitness_programs table (Master)
ALTER TABLE public.fitness_programs
DROP COLUMN IF EXISTS initiation_date,
DROP COLUMN IF EXISTS final_date,
ADD COLUMN duration_in_days integer;

-- 4. Create user_fitness_programs junction table
CREATE TABLE public.user_fitness_programs (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  fitness_program_id bigint NOT NULL REFERENCES public.fitness_programs(id) ON DELETE CASCADE,
  start_date timestamp with time zone,
  final_date timestamp with time zone,
  created_at timestamp with time zone DEFAULT now()
);

-- Enable Row Level Security (RLS) on the new table to protect user data
ALTER TABLE public.user_fitness_programs ENABLE ROW LEVEL SECURITY;

-- Create RLS policies so users can only access their own purchased programs
CREATE POLICY "Users can view their own purchased programs"
ON public.user_fitness_programs FOR SELECT
USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own purchased programs"
ON public.user_fitness_programs FOR INSERT
WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own purchased programs"
ON public.user_fitness_programs FOR UPDATE
USING (auth.uid() = user_id);
