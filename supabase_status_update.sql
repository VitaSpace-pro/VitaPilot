-- 1. Add execution_status to user_fitness_programs junction table
ALTER TABLE public.user_fitness_programs
ADD COLUMN execution_status text DEFAULT 'not_started';

-- (Optional) If you have user_improv_programs or user_improv_paths tables, you should add it to them too:
-- ALTER TABLE public.user_improv_programs ADD COLUMN execution_status text DEFAULT 'not_started';
-- ALTER TABLE public.user_improv_paths ADD COLUMN execution_status text DEFAULT 'not_started';
