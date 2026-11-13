-- ==============================================================================
-- Schema: In-App Program Promotions (VitaSpace Programs Discovery)
-- Table: public.program_promotions
-- Date: 2026-11-05
-- ==============================================================================

-- 1. Create Table: program_promotions
CREATE TABLE IF NOT EXISTS public.program_promotions (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    program_id BIGINT NOT NULL,
    dimension_id BIGINT NOT NULL REFERENCES public.dimensions(id) ON DELETE CASCADE,
    title_key TEXT NOT NULL,
    description_key TEXT NOT NULL,
    image_url TEXT,
    priority INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT true,
    start_date TIMESTAMP WITH TIME ZONE,
    end_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 2. Indexes for fast retrieval by dimension and active priority
CREATE INDEX IF NOT EXISTS idx_program_promotions_query 
ON public.program_promotions (dimension_id, is_active, priority DESC);

-- 3. Row Level Security (RLS) disabled during Phase 1 testing
ALTER TABLE public.program_promotions DISABLE ROW LEVEL SECURITY;

-- 5. Seed Data Examples (2 for Vita-Mental, 2 for Vita-Fitness)
INSERT INTO public.program_promotions (program_id, dimension_id, title_key, description_key, priority, is_active)
VALUES
    (101, 1, 'Mindful Focus Mastery', 'Cultivate deep calm, sharper focus, and mental resilience with 21 guided practices.', 10, true),
    (102, 1, 'Emotional Resilience 360', 'Learn practical cognitive reframing and daily stress-reduction habits.', 5, true),
    (201, 2, 'Full Body HIIT Conditioning', 'Accelerate stamina and burn calories efficiently with structured high-intensity sessions.', 10, true),
    (202, 2, '30-Day Strength & Mobility', 'Build foundational athletic power and joint longevity with targeted resistance routines.', 5, true)
ON CONFLICT DO NOTHING;

