-- ==============================================================================
-- Migration: Add acquisition_type to activation_codes
-- Values: 'purchased' (default), 'gift', 'free'
-- Date: 2026-11-05
-- ==============================================================================

-- 1. Add acquisition_type column if it doesn't already exist
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 
        FROM information_schema.columns 
        WHERE table_schema = 'public' 
          AND table_name = 'activation_codes' 
          AND column_name = 'acquisition_type'
    ) THEN
        ALTER TABLE public.activation_codes 
        ADD COLUMN acquisition_type TEXT NOT NULL DEFAULT 'purchased'
        CHECK (acquisition_type IN ('purchased', 'gift', 'free'));
    END IF;
END $$;

-- 2. Disable RLS during Phase 1 per project rules
ALTER TABLE public.activation_codes DISABLE ROW LEVEL SECURITY;

-- 2.1 Sync identity sequence to the highest existing id
SELECT setval(
    pg_get_serial_sequence('public.activation_codes', 'id'),
    COALESCE((SELECT MAX(id) FROM public.activation_codes), 0) + 1,
    false
);

-- 3. Insert or update test activation codes with different acquisition types
INSERT INTO public.activation_codes (code, item_id, item_type, recipient_email, status, acquisition_type)
VALUES 
    ('PAID-FITNESS-001', 1, 'catalog_fitness_programs', 'buyer@example.com', 'pending', 'purchased'),
    ('GIFT-FITNESS-002', 1, 'catalog_fitness_programs', 'friend@example.com', 'pending', 'gift'),
    ('FREE-FITNESS-003', 1, 'catalog_fitness_programs', 'freeuser@example.com', 'pending', 'free')
ON CONFLICT (code) DO UPDATE 
SET acquisition_type = EXCLUDED.acquisition_type;

