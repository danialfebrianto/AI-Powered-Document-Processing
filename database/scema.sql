
-- =====================================================
-- INTELLIDOCS AI
-- Database Schema
-- PostgreSQL / Supabase
-- =====================================================

-- =====================================================
-- 1. INVOICES TABLE
-- Stores extracted invoice information
-- =====================================================

CREATE TABLE IF NOT EXISTS public.invoices (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),

    invoice_number text,
    supplier text,

    invoice_date date,
    due_date date,

    total_amount numeric,
    currency text,
    tax_amount numeric,

    payment_status text,

    validation_status text,
    validation_errors jsonb,

    requires_human_review boolean DEFAULT false,

    approval_status text DEFAULT 'pending_review',

    reviewer text,
    review_note text,
    reviewed_at timestamptz,

    created_at timestamptz DEFAULT now()
);

-- Support existing installations and older schemas

ALTER TABLE public.invoices
ADD COLUMN IF NOT EXISTS approval_status text DEFAULT 'pending_review',
ADD COLUMN IF NOT EXISTS reviewer text,
ADD COLUMN IF NOT EXISTS review_note text,
ADD COLUMN IF NOT EXISTS reviewed_at timestamptz,
ADD COLUMN IF NOT EXISTS validation_errors jsonb,
ADD COLUMN IF NOT EXISTS requires_human_review boolean DEFAULT false;

-- Allow incomplete invoices to be stored for manual review

ALTER TABLE public.invoices
ALTER COLUMN invoice_number DROP NOT NULL,
ALTER COLUMN supplier DROP NOT NULL;


-- =====================================================
-- 2. INVOICE NOTIFICATIONS TABLE
-- Stores finance notification history
-- =====================================================

CREATE TABLE IF NOT EXISTS public.invoice_notifications (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),

    invoice_id uuid REFERENCES public.invoices(id)
        ON DELETE SET NULL,

    notification_type text NOT NULL,

    notification_status text NOT NULL,

    alert_message text,

    created_at timestamptz DEFAULT now()
);


-- =====================================================
-- 3. INDEXES
-- Improve database lookup performance
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_invoices_invoice_number
ON public.invoices(invoice_number);

CREATE INDEX IF NOT EXISTS idx_invoices_approval_status
ON public.invoices(approval_status);

CREATE INDEX IF NOT EXISTS idx_invoices_validation_status
ON public.invoices(validation_status);

CREATE INDEX IF NOT EXISTS idx_invoice_notifications_invoice_id
ON public.invoice_notifications(invoice_id);


-- =====================================================
-- 4. DATABASE PERMISSIONS
-- For backend automation using n8n service_role
-- =====================================================

GRANT USAGE ON SCHEMA public TO service_role;

GRANT SELECT, INSERT, UPDATE
ON TABLE public.invoices
TO service_role;

GRANT SELECT, INSERT
ON TABLE public.invoice_notifications
TO service_role;


-- =====================================================
-- END OF INTELLIDOCS AI DATABASE SCHEMA
-- =====================================================
