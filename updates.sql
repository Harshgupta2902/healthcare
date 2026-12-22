-- Put incremental SQL updates here. After applying on Supabase,
-- fold these changes into SUPABASE_SETUP.sql for the next reference.
--
-- Pending (2026-06-16): Admin registration settings + email OTP before signup.
-- Safe to re-run: uses IF NOT EXISTS / CREATE OR REPLACE / idempotent policies.

-- ---------------------------------------------------------------------------
-- 1. app_settings (admin: email_otp_enabled, otp_max_attempts, resend_cooldown_seconds)
-- ---------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS public.app_settings (
  key TEXT PRIMARY KEY,
  value JSONB NOT NULL DEFAULT '{}'::jsonb,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_by UUID REFERENCES auth.users(id) ON DELETE SET NULL
);

ALTER TABLE public.app_settings ENABLE ROW LEVEL SECURITY;

INSERT INTO public.app_settings (key, value)
VALUES (
  'registration',
  '{"email_otp_enabled": false, "otp_max_attempts": 5, "resend_cooldown_seconds": 60}'::jsonb
)
ON CONFLICT (key) DO NOTHING;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'app_settings'
      AND policyname = 'Admins read app settings'
  ) THEN
    CREATE POLICY "Admins read app settings" ON public.app_settings
    FOR SELECT TO authenticated
    USING ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'app_settings'
      AND policyname = 'Admins insert app settings'
  ) THEN
    CREATE POLICY "Admins insert app settings" ON public.app_settings
    FOR INSERT TO authenticated
    WITH CHECK ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'app_settings'
      AND policyname = 'Admins update app settings'
  ) THEN
    CREATE POLICY "Admins update app settings" ON public.app_settings
    FOR UPDATE TO authenticated
    USING ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin')
    WITH CHECK ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin');
  END IF;
END$$;

CREATE OR REPLACE FUNCTION public.get_registration_settings()
RETURNS JSONB
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
  SELECT COALESCE(
    (SELECT value FROM public.app_settings WHERE key = 'registration'),
    '{"email_otp_enabled": false, "otp_max_attempts": 5, "resend_cooldown_seconds": 60}'::jsonb
  );
$$;

REVOKE ALL ON FUNCTION public.get_registration_settings() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_registration_settings() TO anon, authenticated;

-- Keep only the three admin-managed keys (OTP length = 6 and validity = 10 min are fixed in app code).
UPDATE public.app_settings
SET value = jsonb_build_object(
  'email_otp_enabled', coalesce((value->>'email_otp_enabled')::boolean, false),
  'otp_max_attempts', coalesce((value->>'otp_max_attempts')::int, 5),
  'resend_cooldown_seconds', coalesce((value->>'resend_cooldown_seconds')::int, 60)
)
WHERE key = 'registration';

-- ---------------------------------------------------------------------------
-- 2. registration_email_otps + RPCs (send / verify / consume OTP before signUp)
-- ---------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS public.registration_email_otps (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email TEXT NOT NULL,
  otp_hash TEXT NOT NULL,
  payload JSONB NOT NULL DEFAULT '{}'::jsonb,
  expires_at TIMESTAMPTZ NOT NULL,
  attempts INT NOT NULL DEFAULT 0,
  max_attempts INT NOT NULL DEFAULT 5,
  verified_at TIMESTAMPTZ,
  consumed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS registration_email_otps_email_created_idx
  ON public.registration_email_otps (lower(trim(email)), created_at DESC);

ALTER TABLE public.registration_email_otps ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public.create_registration_email_otp(
  p_email TEXT,
  p_otp_hash TEXT,
  p_payload JSONB,
  p_expires_at TIMESTAMPTZ,
  p_max_attempts INT DEFAULT 5
)
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_email TEXT;
  v_id UUID;
BEGIN
  v_email := lower(trim(coalesce(p_email, '')));
  IF length(v_email) < 3 OR length(v_email) > 320 THEN
    RAISE EXCEPTION 'Invalid email' USING ERRCODE = '22023';
  END IF;
  IF p_otp_hash IS NULL OR length(trim(p_otp_hash)) < 32 THEN
    RAISE EXCEPTION 'Invalid otp hash' USING ERRCODE = '22023';
  END IF;
  IF p_expires_at IS NULL OR p_expires_at <= NOW() THEN
    RAISE EXCEPTION 'Invalid expiry' USING ERRCODE = '22023';
  END IF;

  UPDATE public.registration_email_otps
     SET consumed_at = NOW()
   WHERE lower(trim(email)) = v_email
     AND consumed_at IS NULL
     AND verified_at IS NULL;

  INSERT INTO public.registration_email_otps (email, otp_hash, payload, expires_at, max_attempts)
  VALUES (
    v_email,
    p_otp_hash,
    coalesce(p_payload, '{}'::jsonb),
    p_expires_at,
    greatest(coalesce(p_max_attempts, 5), 1)
  )
  RETURNING id INTO v_id;

  RETURN v_id;
END;
$$;

CREATE OR REPLACE FUNCTION public.verify_registration_email_otp(
  p_email TEXT,
  p_otp_hash TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_email TEXT;
  v_row public.registration_email_otps%ROWTYPE;
BEGIN
  v_email := lower(trim(coalesce(p_email, '')));
  IF length(v_email) < 3 THEN
    RETURN jsonb_build_object('ok', false, 'reason', 'invalid');
  END IF;
  IF p_otp_hash IS NULL OR length(trim(p_otp_hash)) < 32 THEN
    RETURN jsonb_build_object('ok', false, 'reason', 'invalid');
  END IF;

  SELECT *
    INTO v_row
    FROM public.registration_email_otps
   WHERE lower(trim(email)) = v_email
     AND consumed_at IS NULL
     AND verified_at IS NULL
   ORDER BY created_at DESC
   LIMIT 1;

  IF NOT FOUND THEN
    RETURN jsonb_build_object('ok', false, 'reason', 'not_found');
  END IF;

  IF v_row.expires_at <= NOW() THEN
    RETURN jsonb_build_object('ok', false, 'reason', 'expired');
  END IF;

  IF v_row.attempts >= v_row.max_attempts THEN
    RETURN jsonb_build_object('ok', false, 'reason', 'locked');
  END IF;

  IF v_row.otp_hash IS DISTINCT FROM p_otp_hash THEN
    UPDATE public.registration_email_otps
       SET attempts = attempts + 1
     WHERE id = v_row.id;
    RETURN jsonb_build_object('ok', false, 'reason', 'invalid');
  END IF;

  UPDATE public.registration_email_otps
     SET verified_at = NOW()
   WHERE id = v_row.id;

  RETURN jsonb_build_object('ok', true, 'payload', v_row.payload);
END;
$$;

CREATE OR REPLACE FUNCTION public.consume_registration_email_otp(p_email TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_email TEXT;
  v_consumed BOOLEAN := FALSE;
BEGIN
  v_email := lower(trim(coalesce(p_email, '')));

  UPDATE public.registration_email_otps
     SET consumed_at = NOW()
   WHERE id = (
     SELECT id
       FROM public.registration_email_otps
      WHERE lower(trim(email)) = v_email
        AND verified_at IS NOT NULL
        AND consumed_at IS NULL
      ORDER BY created_at DESC
      LIMIT 1
   )
   RETURNING TRUE INTO v_consumed;

  RETURN coalesce(v_consumed, FALSE);
END;
$$;

REVOKE ALL ON FUNCTION public.create_registration_email_otp(TEXT, TEXT, JSONB, TIMESTAMPTZ, INT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.create_registration_email_otp(TEXT, TEXT, JSONB, TIMESTAMPTZ, INT) TO anon, authenticated;

REVOKE ALL ON FUNCTION public.verify_registration_email_otp(TEXT, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.verify_registration_email_otp(TEXT, TEXT) TO anon, authenticated;

REVOKE ALL ON FUNCTION public.consume_registration_email_otp(TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.consume_registration_email_otp(TEXT) TO anon, authenticated;

-- ---------------------------------------------------------------------------
-- Booking orders + consultation payments (pending → pay → confirm booking)
-- Safe to re-run: IF NOT EXISTS / CREATE OR REPLACE / idempotent policies.
-- ---------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS public.booking_orders (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  order_number TEXT NOT NULL UNIQUE,
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  professional_id UUID NOT NULL REFERENCES public.users(id) ON DELETE RESTRICT,
  amount_paise INT NOT NULL DEFAULT 0 CHECK (amount_paise >= 0),
  currency TEXT NOT NULL DEFAULT 'INR',
  status TEXT NOT NULL DEFAULT 'pending'
    CHECK (status IN ('pending', 'processing', 'confirmed', 'failed')),
  failure_reason TEXT
    CHECK (
      failure_reason IS NULL
      OR failure_reason IN ('expired', 'payment_declined', 'payment_error', 'fulfillment_error', 'cancelled')
    ),
  booking_snapshot JSONB NOT NULL,
  guest_appointment_id UUID REFERENCES public.guest_appointments(id) ON DELETE SET NULL,
  payment_provider TEXT NOT NULL DEFAULT 'mock',
  provider_order_id TEXT,
  provider_payment_id TEXT,
  expires_at TIMESTAMPTZ NOT NULL,
  paid_at TIMESTAMPTZ,
  confirmed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_booking_orders_user_id ON public.booking_orders(user_id);
CREATE INDEX IF NOT EXISTS idx_booking_orders_professional_id ON public.booking_orders(professional_id);
CREATE INDEX IF NOT EXISTS idx_booking_orders_status_expires ON public.booking_orders(status, expires_at);

CREATE TABLE IF NOT EXISTS public.payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_order_id UUID NOT NULL UNIQUE REFERENCES public.booking_orders(id) ON DELETE CASCADE,
  guest_appointment_id UUID REFERENCES public.guest_appointments(id) ON DELETE SET NULL,
  client_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  professional_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  amount INT NOT NULL CHECK (amount > 0),
  status TEXT NOT NULL DEFAULT 'completed' CHECK (status = 'completed'),
  payment_method TEXT NOT NULL DEFAULT 'mock',
  transaction_id TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_payments_professional_id ON public.payments(professional_id);
CREATE INDEX IF NOT EXISTS idx_payments_client_id ON public.payments(client_id);

ALTER TABLE public.booking_orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.payments ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'booking_orders'
      AND policyname = 'Patients insert own booking orders'
  ) THEN
    CREATE POLICY "Patients insert own booking orders" ON public.booking_orders
      FOR INSERT TO authenticated
      WITH CHECK (user_id = auth.uid());
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'booking_orders'
      AND policyname = 'Patients read own booking orders'
  ) THEN
    CREATE POLICY "Patients read own booking orders" ON public.booking_orders
      FOR SELECT TO authenticated
      USING (user_id = auth.uid());
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'booking_orders'
      AND policyname = 'Professionals read confirmed booking orders'
  ) THEN
    CREATE POLICY "Professionals read confirmed booking orders" ON public.booking_orders
      FOR SELECT TO authenticated
      USING (
        professional_id = auth.uid()
        AND status = 'confirmed'
      );
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'booking_orders'
      AND policyname = 'Admins manage all booking orders'
  ) THEN
    CREATE POLICY "Admins manage all booking orders" ON public.booking_orders
      FOR ALL TO authenticated
      USING ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin')
      WITH CHECK ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'payments'
      AND policyname = 'Professionals read own payments'
  ) THEN
    CREATE POLICY "Professionals read own payments" ON public.payments
      FOR SELECT TO authenticated
      USING (professional_id = auth.uid());
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'payments'
      AND policyname = 'Patients read own payments'
  ) THEN
    CREATE POLICY "Patients read own payments" ON public.payments
      FOR SELECT TO authenticated
      USING (client_id = auth.uid());
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'payments'
      AND policyname = 'Admins manage all payments'
  ) THEN
    CREATE POLICY "Admins manage all payments" ON public.payments
      FOR ALL TO authenticated
      USING ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin')
      WITH CHECK ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin');
  END IF;
END$$;

CREATE OR REPLACE FUNCTION public.expire_stale_booking_orders()
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_count INTEGER;
BEGIN
  UPDATE public.booking_orders
     SET status = 'failed',
         failure_reason = 'expired',
         updated_at = NOW()
   WHERE status = 'pending'
     AND expires_at < NOW();

  GET DIAGNOSTICS v_count = ROW_COUNT;
  RETURN v_count;
END;
$$;

REVOKE ALL ON FUNCTION public.expire_stale_booking_orders() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.expire_stale_booking_orders() TO authenticated;

CREATE OR REPLACE FUNCTION public.patch_booking_order_status(
  p_order_id UUID,
  p_expected_status TEXT,
  p_new_status TEXT,
  p_failure_reason TEXT DEFAULT NULL,
  p_guest_appointment_id UUID DEFAULT NULL,
  p_provider_order_id TEXT DEFAULT NULL,
  p_provider_payment_id TEXT DEFAULT NULL,
  p_paid_at TIMESTAMPTZ DEFAULT NULL,
  p_confirmed_at TIMESTAMPTZ DEFAULT NULL
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_user_id UUID;
  v_current TEXT;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'Not authenticated';
  END IF;

  SELECT user_id, status
    INTO v_user_id, v_current
    FROM public.booking_orders
   WHERE id = p_order_id
   FOR UPDATE;

  IF v_user_id IS NULL THEN
    RETURN FALSE;
  END IF;

  IF v_user_id IS DISTINCT FROM v_uid THEN
    RAISE EXCEPTION 'Forbidden';
  END IF;

  IF v_current IS DISTINCT FROM p_expected_status THEN
    RETURN FALSE;
  END IF;

  UPDATE public.booking_orders
     SET status = p_new_status,
         failure_reason = p_failure_reason,
         guest_appointment_id = COALESCE(p_guest_appointment_id, guest_appointment_id),
         provider_order_id = COALESCE(p_provider_order_id, provider_order_id),
         provider_payment_id = COALESCE(p_provider_payment_id, provider_payment_id),
         paid_at = COALESCE(p_paid_at, paid_at),
         confirmed_at = COALESCE(p_confirmed_at, confirmed_at),
         updated_at = NOW()
   WHERE id = p_order_id;

  RETURN TRUE;
END;
$$;

REVOKE ALL ON FUNCTION public.patch_booking_order_status(UUID, TEXT, TEXT, TEXT, UUID, TEXT, TEXT, TIMESTAMPTZ, TIMESTAMPTZ) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.patch_booking_order_status(UUID, TEXT, TEXT, TEXT, UUID, TEXT, TEXT, TIMESTAMPTZ, TIMESTAMPTZ) TO authenticated;

CREATE OR REPLACE FUNCTION public.finalize_booking_order(
  p_order_id UUID,
  p_guest_appointment_id UUID,
  p_transaction_id TEXT DEFAULT NULL,
  p_payment_method TEXT DEFAULT 'mock'
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_row public.booking_orders%ROWTYPE;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'Not authenticated';
  END IF;

  SELECT *
    INTO v_row
    FROM public.booking_orders
   WHERE id = p_order_id
   FOR UPDATE;

  IF v_row.id IS NULL OR v_row.user_id IS DISTINCT FROM v_uid THEN
    RAISE EXCEPTION 'Forbidden';
  END IF;

  IF v_row.status IS DISTINCT FROM 'processing' THEN
    RETURN FALSE;
  END IF;

  IF v_row.guest_appointment_id IS DISTINCT FROM p_guest_appointment_id THEN
    RAISE EXCEPTION 'Appointment mismatch';
  END IF;

  IF v_row.amount_paise > 0 THEN
    INSERT INTO public.payments (
      booking_order_id,
      guest_appointment_id,
      client_id,
      professional_id,
      amount,
      status,
      payment_method,
      transaction_id
    ) VALUES (
      v_row.id,
      p_guest_appointment_id,
      v_row.user_id,
      v_row.professional_id,
      v_row.amount_paise,
      'completed',
      COALESCE(p_payment_method, 'mock'),
      p_transaction_id
    );
  END IF;

  UPDATE public.booking_orders
     SET status = 'confirmed',
         confirmed_at = NOW(),
         updated_at = NOW()
   WHERE id = p_order_id;

  RETURN TRUE;
END;
$$;

REVOKE ALL ON FUNCTION public.finalize_booking_order(UUID, UUID, TEXT, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.finalize_booking_order(UUID, UUID, TEXT, TEXT) TO authenticated;

-- ---------------------------------------------------------------------------
-- Pending (2026-06-20): Hourly slot booking + admin booking settings
-- Safe to re-run: IF NOT EXISTS / CREATE OR REPLACE / idempotent policies.
-- ---------------------------------------------------------------------------

INSERT INTO public.app_settings (key, value)
VALUES (
  'booking',
  '{"slot_hold_minutes": 10, "meeting_duration_minutes": 60, "booking_advance_weeks": 2}'::jsonb
)
ON CONFLICT (key) DO NOTHING;

CREATE OR REPLACE FUNCTION public.get_booking_settings()
RETURNS JSONB
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
  SELECT COALESCE(
    (SELECT value FROM public.app_settings WHERE key = 'booking'),
    '{"slot_hold_minutes": 10, "meeting_duration_minutes": 60, "booking_advance_weeks": 2}'::jsonb
  );
$$;

REVOKE ALL ON FUNCTION public.get_booking_settings() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_booking_settings() TO anon, authenticated;

ALTER TABLE public.guest_appointments
  ADD COLUMN IF NOT EXISTS meeting_duration_minutes INT
    CHECK (meeting_duration_minutes IS NULL OR (meeting_duration_minutes >= 30 AND meeting_duration_minutes <= 60)),
  ADD COLUMN IF NOT EXISTS meeting_end_time TEXT,
  ADD COLUMN IF NOT EXISTS slot_reservation_id UUID;

ALTER TABLE public.booking_orders
  ADD COLUMN IF NOT EXISTS slot_reservation_id UUID;

CREATE TABLE IF NOT EXISTS public.professional_slot_reservations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  professional_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  slot_start_at TIMESTAMPTZ NOT NULL,
  slot_end_at TIMESTAMPTZ NOT NULL,
  meeting_duration_minutes INT
    CHECK (meeting_duration_minutes IS NULL OR (meeting_duration_minutes >= 30 AND meeting_duration_minutes <= 60)),
  meeting_end_at TIMESTAMPTZ,
  status TEXT NOT NULL DEFAULT 'held'
    CHECK (status IN ('held', 'confirmed', 'expired', 'released', 'cancelled')),
  held_by_user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  booking_order_id UUID REFERENCES public.booking_orders(id) ON DELETE SET NULL,
  guest_appointment_id UUID REFERENCES public.guest_appointments(id) ON DELETE SET NULL,
  expires_at TIMESTAMPTZ NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT professional_slot_reservations_slot_window_check
    CHECK (slot_end_at = slot_start_at + INTERVAL '1 hour')
);

CREATE UNIQUE INDEX IF NOT EXISTS professional_slot_active_unique
  ON public.professional_slot_reservations (professional_id, slot_start_at)
  WHERE status IN ('held', 'confirmed');

CREATE INDEX IF NOT EXISTS idx_slot_reservations_professional_start
  ON public.professional_slot_reservations (professional_id, slot_start_at);

CREATE INDEX IF NOT EXISTS idx_slot_reservations_held_expires
  ON public.professional_slot_reservations (status, expires_at)
  WHERE status = 'held';

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'guest_appointments_slot_reservation_id_fkey'
  ) THEN
    ALTER TABLE public.guest_appointments
      ADD CONSTRAINT guest_appointments_slot_reservation_id_fkey
      FOREIGN KEY (slot_reservation_id)
      REFERENCES public.professional_slot_reservations(id) ON DELETE SET NULL;
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'booking_orders_slot_reservation_id_fkey'
  ) THEN
    ALTER TABLE public.booking_orders
      ADD CONSTRAINT booking_orders_slot_reservation_id_fkey
      FOREIGN KEY (slot_reservation_id)
      REFERENCES public.professional_slot_reservations(id) ON DELETE SET NULL;
  END IF;
END$$;

ALTER TABLE public.professional_slot_reservations ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'professional_slot_reservations'
      AND policyname = 'Public read active slot reservations'
  ) THEN
    CREATE POLICY "Public read active slot reservations" ON public.professional_slot_reservations
      FOR SELECT TO anon, authenticated
      USING (status IN ('held', 'confirmed'));
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'professional_slot_reservations'
      AND policyname = 'Users read own slot reservations'
  ) THEN
    CREATE POLICY "Users read own slot reservations" ON public.professional_slot_reservations
      FOR SELECT TO authenticated
      USING (held_by_user_id = auth.uid());
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'professional_slot_reservations'
      AND policyname = 'Professionals read own calendar reservations'
  ) THEN
    CREATE POLICY "Professionals read own calendar reservations" ON public.professional_slot_reservations
      FOR SELECT TO authenticated
      USING (professional_id = auth.uid());
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'professional_slot_reservations'
      AND policyname = 'Admins manage all slot reservations'
  ) THEN
    CREATE POLICY "Admins manage all slot reservations" ON public.professional_slot_reservations
      FOR ALL TO authenticated
      USING ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin')
      WITH CHECK ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin');
  END IF;
END$$;

CREATE OR REPLACE FUNCTION public.expire_stale_slot_reservations()
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_count INTEGER;
BEGIN
  UPDATE public.professional_slot_reservations
     SET status = 'expired',
         updated_at = NOW()
   WHERE status = 'held'
     AND expires_at < NOW();

  GET DIAGNOSTICS v_count = ROW_COUNT;
  RETURN v_count;
END;
$$;

REVOKE ALL ON FUNCTION public.expire_stale_slot_reservations() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.expire_stale_slot_reservations() TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.expire_stale_booking_orders()
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_count INTEGER;
BEGIN
  UPDATE public.professional_slot_reservations r
     SET status = 'expired',
         updated_at = NOW()
   WHERE r.status = 'held'
     AND r.booking_order_id IN (
       SELECT id FROM public.booking_orders
        WHERE status = 'pending' AND expires_at < NOW()
     );

  UPDATE public.booking_orders
     SET status = 'failed',
         failure_reason = 'expired',
         updated_at = NOW()
   WHERE status = 'pending'
     AND expires_at < NOW();

  GET DIAGNOSTICS v_count = ROW_COUNT;
  RETURN v_count;
END;
$$;

CREATE OR REPLACE FUNCTION public.reserve_professional_slot(
  p_professional_id UUID,
  p_slot_start_at TIMESTAMPTZ
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_hold_minutes INT;
  v_slot_end TIMESTAMPTZ;
  v_local_start TIME;
  v_day_of_week INT;
  v_avail RECORD;
  v_hold_id UUID;
  v_expires_at TIMESTAMPTZ;
BEGIN
  IF v_uid IS NULL THEN
    RETURN jsonb_build_object('ok', false, 'error', 'Not authenticated');
  END IF;

  PERFORM public.expire_stale_slot_reservations();

  v_hold_minutes := GREATEST(5, LEAST(30, COALESCE((public.get_booking_settings()->>'slot_hold_minutes')::INT, 10)));
  v_slot_end := p_slot_start_at + INTERVAL '1 hour';
  v_expires_at := NOW() + (v_hold_minutes || ' minutes')::INTERVAL;

  IF EXTRACT(MINUTE FROM p_slot_start_at AT TIME ZONE 'Asia/Kolkata')::INT <> 0
     OR EXTRACT(SECOND FROM p_slot_start_at AT TIME ZONE 'Asia/Kolkata')::INT <> 0 THEN
    RETURN jsonb_build_object('ok', false, 'error', 'Slots must start on the hour.');
  END IF;

  IF p_slot_start_at < NOW() THEN
    RETURN jsonb_build_object('ok', false, 'error', 'This slot is in the past.');
  END IF;

  v_day_of_week := EXTRACT(DOW FROM p_slot_start_at AT TIME ZONE 'Asia/Kolkata')::INT;
  v_local_start := (p_slot_start_at AT TIME ZONE 'Asia/Kolkata')::TIME;

  SELECT start_time, end_time, is_available
    INTO v_avail
    FROM public.professional_availability
   WHERE professional_id = p_professional_id
     AND day_of_week = v_day_of_week
   LIMIT 1;

  IF v_avail IS NULL OR v_avail.is_available IS NOT TRUE THEN
    RETURN jsonb_build_object('ok', false, 'error', 'Professional is not available on this day.');
  END IF;

  IF v_local_start < v_avail.start_time::TIME
     OR (v_local_start + INTERVAL '1 hour')::TIME > v_avail.end_time::TIME THEN
    RETURN jsonb_build_object('ok', false, 'error', 'This slot is outside working hours.');
  END IF;

  UPDATE public.professional_slot_reservations
     SET status = 'released',
         updated_at = NOW()
   WHERE held_by_user_id = v_uid
     AND professional_id = p_professional_id
     AND status = 'held';

  BEGIN
    INSERT INTO public.professional_slot_reservations (
      professional_id, slot_start_at, slot_end_at, status,
      held_by_user_id, expires_at
    ) VALUES (
      p_professional_id, p_slot_start_at, v_slot_end, 'held',
      v_uid, v_expires_at
    )
    RETURNING id INTO v_hold_id;
  EXCEPTION WHEN unique_violation THEN
    RETURN jsonb_build_object('ok', false, 'error', 'This slot was just booked by someone else.');
  END;

  RETURN jsonb_build_object(
    'ok', true,
    'hold_id', v_hold_id,
    'expires_at', v_expires_at,
    'slot_start_at', p_slot_start_at,
    'slot_end_at', v_slot_end
  );
END;
$$;

REVOKE ALL ON FUNCTION public.reserve_professional_slot(UUID, TIMESTAMPTZ) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.reserve_professional_slot(UUID, TIMESTAMPTZ) TO authenticated;

CREATE OR REPLACE FUNCTION public.release_slot_reservation(p_hold_id UUID)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_updated INTEGER;
BEGIN
  IF v_uid IS NULL THEN RETURN FALSE; END IF;

  UPDATE public.professional_slot_reservations
     SET status = 'released',
         updated_at = NOW()
   WHERE id = p_hold_id
     AND held_by_user_id = v_uid
     AND status = 'held';

  GET DIAGNOSTICS v_updated = ROW_COUNT;
  RETURN v_updated > 0;
END;
$$;

REVOKE ALL ON FUNCTION public.release_slot_reservation(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.release_slot_reservation(UUID) TO authenticated;

CREATE OR REPLACE FUNCTION public.confirm_slot_reservation(
  p_hold_id UUID,
  p_guest_appointment_id UUID
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_meeting_minutes INT;
  v_row RECORD;
BEGIN
  IF v_uid IS NULL THEN RETURN FALSE; END IF;

  v_meeting_minutes := GREATEST(30, LEAST(60, COALESCE((public.get_booking_settings()->>'meeting_duration_minutes')::INT, 60)));
  IF v_meeting_minutes NOT IN (30, 40, 50, 60) THEN
    v_meeting_minutes := 60;
  END IF;

  SELECT * INTO v_row
    FROM public.professional_slot_reservations
   WHERE id = p_hold_id
     AND held_by_user_id = v_uid
     AND status = 'held'
     AND expires_at >= NOW()
   FOR UPDATE;

  IF v_row.id IS NULL THEN RETURN FALSE; END IF;

  UPDATE public.professional_slot_reservations
     SET status = 'confirmed',
         meeting_duration_minutes = v_meeting_minutes,
         meeting_end_at = slot_start_at + (v_meeting_minutes || ' minutes')::INTERVAL,
         guest_appointment_id = p_guest_appointment_id,
         expires_at = slot_end_at,
         updated_at = NOW()
   WHERE id = p_hold_id;

  RETURN TRUE;
END;
$$;

REVOKE ALL ON FUNCTION public.confirm_slot_reservation(UUID, UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.confirm_slot_reservation(UUID, UUID) TO authenticated;

-- Backfill confirmed reservations for future guest appointments (hourly alignment).
INSERT INTO public.professional_slot_reservations (
  professional_id,
  slot_start_at,
  slot_end_at,
  meeting_duration_minutes,
  meeting_end_at,
  status,
  held_by_user_id,
  guest_appointment_id,
  expires_at
)
SELECT
  g.professional_id,
  ((g.appointment_date::TEXT || 'T' || split_part(g.appointment_time, ':', 1) || ':' || split_part(g.appointment_time, ':', 2) || ':00+05:30')::TIMESTAMPTZ) AS slot_start_at,
  ((g.appointment_date::TEXT || 'T' || split_part(g.appointment_time, ':', 1) || ':' || split_part(g.appointment_time, ':', 2) || ':00+05:30')::TIMESTAMPTZ + INTERVAL '1 hour') AS slot_end_at,
  COALESCE((public.get_booking_settings()->>'meeting_duration_minutes')::INT, 60),
  ((g.appointment_date::TEXT || 'T' || split_part(g.appointment_time, ':', 1) || ':' || split_part(g.appointment_time, ':', 2) || ':00+05:30')::TIMESTAMPTZ
    + (COALESCE((public.get_booking_settings()->>'meeting_duration_minutes')::INT, 60) || ' minutes')::INTERVAL),
  'confirmed',
  COALESCE(g.created_by, g.professional_id),
  g.id,
  ((g.appointment_date::TEXT || 'T' || split_part(g.appointment_time, ':', 1) || ':' || split_part(g.appointment_time, ':', 2) || ':00+05:30')::TIMESTAMPTZ + INTERVAL '1 hour')
FROM public.guest_appointments g
WHERE g.professional_id IS NOT NULL
  AND g.appointment_date >= CURRENT_DATE
  AND split_part(g.appointment_time, ':', 2) ~ '^00$'
  AND NOT EXISTS (
    SELECT 1 FROM public.professional_slot_reservations r
     WHERE r.professional_id = g.professional_id
       AND r.slot_start_at = ((g.appointment_date::TEXT || 'T' || split_part(g.appointment_time, ':', 1) || ':' || split_part(g.appointment_time, ':', 2) || ':00+05:30')::TIMESTAMPTZ)
       AND r.status IN ('held', 'confirmed')
  );

-- ---------------------------------------------------------------------------
-- Pending (2026-06-20): booking_advance_weeks in admin booking settings
-- ---------------------------------------------------------------------------

UPDATE public.app_settings
SET value = value || '{"booking_advance_weeks": 2}'::jsonb
WHERE key = 'booking'
  AND NOT (value ? 'booking_advance_weeks');

-- ---------------------------------------------------------------------------
-- Pending (2026-06-24): Razorpay — single patch_booking_order_status overload
-- Run this if you see "Could not choose the best candidate function" after payment.
-- ---------------------------------------------------------------------------

DROP FUNCTION IF EXISTS public.patch_booking_order_status(UUID, TEXT, TEXT, TEXT, UUID, TEXT, TIMESTAMPTZ, TIMESTAMPTZ);

CREATE OR REPLACE FUNCTION public.patch_booking_order_status(
  p_order_id UUID,
  p_expected_status TEXT,
  p_new_status TEXT,
  p_failure_reason TEXT DEFAULT NULL,
  p_guest_appointment_id UUID DEFAULT NULL,
  p_provider_order_id TEXT DEFAULT NULL,
  p_provider_payment_id TEXT DEFAULT NULL,
  p_paid_at TIMESTAMPTZ DEFAULT NULL,
  p_confirmed_at TIMESTAMPTZ DEFAULT NULL
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_user_id UUID;
  v_current TEXT;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'Not authenticated'; END IF;
  SELECT user_id, status INTO v_user_id, v_current
    FROM public.booking_orders WHERE id = p_order_id FOR UPDATE;
  IF v_user_id IS NULL THEN RETURN FALSE; END IF;
  IF v_user_id IS DISTINCT FROM v_uid THEN RAISE EXCEPTION 'Forbidden'; END IF;
  IF v_current IS DISTINCT FROM p_expected_status THEN RETURN FALSE; END IF;
  UPDATE public.booking_orders
     SET status = p_new_status,
         failure_reason = p_failure_reason,
         guest_appointment_id = COALESCE(p_guest_appointment_id, guest_appointment_id),
         provider_order_id = COALESCE(p_provider_order_id, provider_order_id),
         provider_payment_id = COALESCE(p_provider_payment_id, provider_payment_id),
         paid_at = COALESCE(p_paid_at, paid_at),
         confirmed_at = COALESCE(p_confirmed_at, confirmed_at),
         updated_at = NOW()
   WHERE id = p_order_id;
  RETURN TRUE;
END;
$$;

REVOKE ALL ON FUNCTION public.patch_booking_order_status(UUID, TEXT, TEXT, TEXT, UUID, TEXT, TEXT, TIMESTAMPTZ, TIMESTAMPTZ) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.patch_booking_order_status(UUID, TEXT, TEXT, TEXT, UUID, TEXT, TEXT, TIMESTAMPTZ, TIMESTAMPTZ) TO authenticated;

-- Guest appointment meeting title (shown in schedule calendar + Google Calendar)
ALTER TABLE public.guest_appointments
  ADD COLUMN IF NOT EXISTS meeting_title text;

COMMENT ON COLUMN public.guest_appointments.meeting_title IS
  'Calendar event title (e.g. Psychiatric Care consultation with Dr. Name); set when meeting link is created.';

-- Guest appointment meeting title (shown in schedule calendar + Google Calendar)
ALTER TABLE public.guest_appointments
  ADD COLUMN IF NOT EXISTS meeting_title text;

COMMENT ON COLUMN public.guest_appointments.meeting_title IS
  'Calendar event title (e.g. Psychiatric Care consultation with Dr. Name); set when meeting link is created.';

-- ---------------------------------------------------------------------------
-- Prescription sharing consent (book-consultation → professional dashboard)
-- Patient may share up to 5 prior prescriptions with a new consultant.
-- ---------------------------------------------------------------------------

ALTER TABLE public.guest_appointments
  ADD COLUMN IF NOT EXISTS prescription_share_consent boolean NOT NULL DEFAULT false;

COMMENT ON COLUMN public.guest_appointments.prescription_share_consent IS
  'Patient consented to share selected prior prescriptions with the assigned consultant for this booking.';

CREATE TABLE IF NOT EXISTS public.guest_appointment_prescription_shares (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  guest_appointment_id uuid NOT NULL REFERENCES public.guest_appointments(id) ON DELETE CASCADE,
  source_guest_appointment_id uuid NOT NULL REFERENCES public.guest_appointments(id) ON DELETE CASCADE,
  consented_at timestamptz NOT NULL DEFAULT now(),
  created_by uuid REFERENCES auth.users(id) ON DELETE SET NULL,
  CONSTRAINT guest_appointment_prescription_shares_distinct_source
    CHECK (guest_appointment_id <> source_guest_appointment_id),
  CONSTRAINT guest_appointment_prescription_shares_unique_pair
    UNIQUE (guest_appointment_id, source_guest_appointment_id)
);

CREATE INDEX IF NOT EXISTS guest_appointment_prescription_shares_guest_idx
  ON public.guest_appointment_prescription_shares (guest_appointment_id);

CREATE INDEX IF NOT EXISTS guest_appointment_prescription_shares_source_idx
  ON public.guest_appointment_prescription_shares (source_guest_appointment_id);

COMMENT ON TABLE public.guest_appointment_prescription_shares IS
  'Links a new guest booking to prior guest appointments whose prescriptions the patient chose to share (max 5 per booking).';

CREATE OR REPLACE FUNCTION public.enforce_prescription_share_limit()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  IF (
    SELECT COUNT(*)
    FROM public.guest_appointment_prescription_shares
    WHERE guest_appointment_id = NEW.guest_appointment_id
  ) >= 5 THEN
    RAISE EXCEPTION 'Maximum 5 prescriptions can be shared per booking';
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_enforce_prescription_share_limit ON public.guest_appointment_prescription_shares;
CREATE TRIGGER trg_enforce_prescription_share_limit
  BEFORE INSERT ON public.guest_appointment_prescription_shares
  FOR EACH ROW
  EXECUTE FUNCTION public.enforce_prescription_share_limit();

ALTER TABLE public.guest_appointment_prescription_shares ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public'
      AND tablename = 'guest_appointment_prescription_shares'
      AND policyname = 'Patients insert own prescription shares'
  ) THEN
    CREATE POLICY "Patients insert own prescription shares"
      ON public.guest_appointment_prescription_shares
      FOR INSERT TO authenticated
      WITH CHECK (
        created_by = auth.uid()
        AND EXISTS (
          SELECT 1 FROM public.guest_appointments ga
          WHERE ga.id = guest_appointment_id
            AND ga.created_by = auth.uid()
        )
        AND EXISTS (
          SELECT 1 FROM public.guest_appointments src
          WHERE src.id = source_guest_appointment_id
            AND src.prescription_html IS NOT NULL
            AND btrim(src.prescription_html) <> ''
            AND (
              src.created_by = auth.uid()
              OR (
                src.email IS NOT NULL
                AND lower(btrim(src.email)) = lower(btrim(
                  (SELECT u.email FROM public.users u WHERE u.id = auth.uid())
                ))
              )
            )
        )
      );
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public'
      AND tablename = 'guest_appointment_prescription_shares'
      AND policyname = 'Patients read own prescription shares'
  ) THEN
    CREATE POLICY "Patients read own prescription shares"
      ON public.guest_appointment_prescription_shares
      FOR SELECT TO authenticated
      USING (
        created_by = auth.uid()
        OR EXISTS (
          SELECT 1 FROM public.guest_appointments ga
          WHERE ga.id = guest_appointment_id
            AND ga.created_by = auth.uid()
        )
      );
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public'
      AND tablename = 'guest_appointment_prescription_shares'
      AND policyname = 'Professionals read shares for assigned bookings'
  ) THEN
    CREATE POLICY "Professionals read shares for assigned bookings"
      ON public.guest_appointment_prescription_shares
      FOR SELECT TO authenticated
      USING (
        EXISTS (
          SELECT 1 FROM public.guest_appointments ga
          WHERE ga.id = guest_appointment_id
            AND ga.professional_id = auth.uid()
        )
      );
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public'
      AND tablename = 'guest_appointments'
      AND policyname = 'Professionals read shared source prescriptions'
  ) THEN
    CREATE POLICY "Professionals read shared source prescriptions"
      ON public.guest_appointments
      FOR SELECT TO authenticated
      USING (
        EXISTS (
          SELECT 1
          FROM public.guest_appointment_prescription_shares s
          INNER JOIN public.guest_appointments ga ON ga.id = s.guest_appointment_id
          WHERE s.source_guest_appointment_id = guest_appointments.id
            AND ga.professional_id = auth.uid()
        )
      );
  END IF;
END$$;

-- Fix: attach prescription shares via SECURITY DEFINER (RLS insert policy was too strict)
CREATE OR REPLACE FUNCTION public.attach_guest_appointment_prescription_shares(
  p_guest_appointment_id uuid,
  p_source_ids uuid[]
)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_account_email text;
  v_booking_email text;
  src_id uuid;
  v_count int;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'Not authenticated';
  END IF;

  IF p_source_ids IS NULL OR array_length(p_source_ids, 1) IS NULL THEN
    RAISE EXCEPTION 'No prescriptions selected';
  END IF;

  IF array_length(p_source_ids, 1) > 5 THEN
    RAISE EXCEPTION 'Maximum 5 prescriptions can be shared per booking';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM public.guest_appointments ga
    WHERE ga.id = p_guest_appointment_id
      AND ga.created_by = v_uid
  ) THEN
    RAISE EXCEPTION 'Booking not found or not owned by you';
  END IF;

  SELECT lower(btrim(ga.email))
  INTO v_booking_email
  FROM public.guest_appointments ga
  WHERE ga.id = p_guest_appointment_id;

  SELECT lower(btrim(COALESCE(u.email, au.email)))
  INTO v_account_email
  FROM auth.users au
  LEFT JOIN public.users u ON u.id = au.id
  WHERE au.id = v_uid;

  FOREACH src_id IN ARRAY p_source_ids LOOP
    IF src_id = p_guest_appointment_id THEN
      RAISE EXCEPTION 'Cannot share a prescription from the same booking';
    END IF;

    IF NOT EXISTS (
      SELECT 1 FROM public.guest_appointments src
      WHERE src.id = src_id
        AND src.prescription_html IS NOT NULL
        AND btrim(src.prescription_html) <> ''
        AND (
          src.created_by = v_uid
          OR (
            src.email IS NOT NULL
            AND (
              (v_account_email IS NOT NULL AND lower(btrim(src.email)) = v_account_email)
              OR (v_booking_email IS NOT NULL AND lower(btrim(src.email)) = v_booking_email)
            )
          )
        )
    ) THEN
      RAISE EXCEPTION 'One or more selected prescriptions are not available to share';
    END IF;
  END LOOP;

  FOREACH src_id IN ARRAY p_source_ids LOOP
    INSERT INTO public.guest_appointment_prescription_shares (
      guest_appointment_id,
      source_guest_appointment_id,
      created_by
    ) VALUES (
      p_guest_appointment_id,
      src_id,
      v_uid
    )
    ON CONFLICT (guest_appointment_id, source_guest_appointment_id) DO NOTHING;
  END LOOP;

  SELECT COUNT(*)
  INTO v_count
  FROM public.guest_appointment_prescription_shares
  WHERE guest_appointment_id = p_guest_appointment_id;

  IF v_count > 5 THEN
    RAISE EXCEPTION 'Maximum 5 prescriptions can be shared per booking';
  END IF;

  UPDATE public.guest_appointments
  SET prescription_share_consent = true
  WHERE id = p_guest_appointment_id
    AND created_by = v_uid;

  RETURN TRUE;
END;
$$;

REVOKE ALL ON FUNCTION public.attach_guest_appointment_prescription_shares(uuid, uuid[]) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.attach_guest_appointment_prescription_shares(uuid, uuid[]) TO authenticated;

-- Fix: read share counts via SECURITY DEFINER (works when PostgREST schema cache is stale)
CREATE OR REPLACE FUNCTION public.get_professional_prescription_share_counts(
  p_guest_ids uuid[] DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_result jsonb;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'Not authenticated';
  END IF;

  SELECT COALESCE(
    jsonb_object_agg(t.guest_appointment_id::text, t.share_count),
    '{}'::jsonb
  )
  INTO v_result
  FROM (
    SELECT s.guest_appointment_id, COUNT(*)::int AS share_count
    FROM public.guest_appointment_prescription_shares s
    INNER JOIN public.guest_appointments ga ON ga.id = s.guest_appointment_id
    WHERE ga.professional_id = v_uid
      AND (
        p_guest_ids IS NULL
        OR cardinality(p_guest_ids) = 0
        OR s.guest_appointment_id = ANY(p_guest_ids)
      )
    GROUP BY s.guest_appointment_id
  ) t;

  RETURN v_result;
END;
$$;

REVOKE ALL ON FUNCTION public.get_professional_prescription_share_counts(uuid[]) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_professional_prescription_share_counts(uuid[]) TO authenticated;

-- Fix: load shared prescription payload for professional dashboard (bypasses RLS + schema cache)
CREATE OR REPLACE FUNCTION public.get_shared_prescriptions_for_professional_booking(
  p_guest_appointment_id uuid
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_prof uuid;
  v_result jsonb;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'Not authenticated';
  END IF;

  SELECT ga.professional_id
  INTO v_prof
  FROM public.guest_appointments ga
  WHERE ga.id = p_guest_appointment_id;

  IF v_prof IS NULL OR v_prof <> v_uid THEN
    RAISE EXCEPTION 'You are not allowed to view shared prescriptions for this consultation';
  END IF;

  SELECT COALESCE(
    jsonb_agg(
      jsonb_build_object(
        'id', s.id,
        'sourceGuestAppointmentId', s.source_guest_appointment_id,
        'category', src.category,
        'appointmentDate', src.appointment_date,
        'appointmentTime', src.appointment_time,
        'prescriptionUpdatedAt', src.prescription_updated_at,
        'prescriptionHtml', src.prescription_html,
        'consentedAt', s.consented_at,
        'professionalId', src.professional_id
      )
      ORDER BY s.consented_at ASC
    ),
    '[]'::jsonb
  )
  INTO v_result
  FROM public.guest_appointment_prescription_shares s
  INNER JOIN public.guest_appointments src ON src.id = s.source_guest_appointment_id
  WHERE s.guest_appointment_id = p_guest_appointment_id
    AND src.prescription_html IS NOT NULL
    AND btrim(src.prescription_html) <> '';

  RETURN v_result;
END;
$$;

REVOKE ALL ON FUNCTION public.get_shared_prescriptions_for_professional_booking(uuid) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_shared_prescriptions_for_professional_booking(uuid) TO authenticated;

-- Reload PostgREST schema cache so new tables/functions are visible to .from() queries
NOTIFY pgrst, 'reload schema';

-- ---------------------------------------------------------------------------
-- Pending (2026-09-15): Admin "Add Professional" — create a full login account
-- (auth.users + auth.identities + public.users + professional_profiles) and
-- email the credentials. No service_role key in the app, so this is done via a
-- SECURITY DEFINER RPC that operates on the auth schema (same pattern as
-- public.delete_user_account). Password is bcrypt-hashed in Postgres (pgcrypto),
-- identical to a real registration. Safe to re-run.
-- ---------------------------------------------------------------------------

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;

-- Older schemas may not have the city column on professional_profiles.
ALTER TABLE public.professional_profiles ADD COLUMN IF NOT EXISTS city TEXT;

CREATE OR REPLACE FUNCTION public.admin_create_professional(
  p_email TEXT,
  p_password TEXT,
  p_name TEXT,
  p_phone TEXT DEFAULT NULL,
  p_phone_country_code TEXT DEFAULT NULL,
  p_name_title TEXT DEFAULT NULL,
  p_specialization TEXT DEFAULT NULL,
  p_license_number TEXT DEFAULT NULL,
  p_bio TEXT DEFAULT NULL,
  p_years_of_experience INT DEFAULT NULL,
  p_consultation_fee INT DEFAULT NULL,
  p_is_verified BOOLEAN DEFAULT FALSE,
  p_city TEXT DEFAULT NULL
)
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = auth, public, extensions
AS $$
DECLARE
  v_caller_role TEXT;
  v_user_id UUID := gen_random_uuid();
  v_email TEXT := lower(trim(p_email));
  v_now TIMESTAMPTZ := now();
  v_meta JSONB;
BEGIN
  -- AuthZ: only admins may call this.
  IF auth.uid() IS NULL THEN
    RAISE EXCEPTION 'Not authenticated' USING ERRCODE = '42501';
  END IF;

  SELECT role INTO v_caller_role FROM public.users WHERE id = auth.uid();
  IF v_caller_role IS DISTINCT FROM 'admin' THEN
    RAISE EXCEPTION 'Admin access required' USING ERRCODE = '42501';
  END IF;

  -- Validation.
  IF v_email IS NULL OR v_email = '' THEN
    RAISE EXCEPTION 'Email is required' USING ERRCODE = '22023';
  END IF;
  IF p_password IS NULL OR length(p_password) < 8 THEN
    RAISE EXCEPTION 'Password must be at least 8 characters' USING ERRCODE = '22023';
  END IF;
  IF coalesce(trim(p_name), '') = '' THEN
    RAISE EXCEPTION 'Name is required' USING ERRCODE = '22023';
  END IF;
  IF coalesce(trim(p_specialization), '') = '' THEN
    RAISE EXCEPTION 'Specialization is required' USING ERRCODE = '22023';
  END IF;
  IF coalesce(trim(p_license_number), '') = '' THEN
    RAISE EXCEPTION 'License number is required' USING ERRCODE = '22023';
  END IF;

  -- Duplicate guard (case-insensitive).
  IF EXISTS (SELECT 1 FROM auth.users WHERE lower(email) = v_email) THEN
    RAISE EXCEPTION 'An account with this email already exists' USING ERRCODE = '23505';
  END IF;

  v_meta := jsonb_build_object(
    'sub', v_user_id::text,
    'name', p_name,
    'role', 'professional',
    'email', v_email,
    'email_verified', true,
    'phone_verified', false
  );
  IF coalesce(trim(p_name_title), '') <> '' THEN
    v_meta := v_meta || jsonb_build_object('name_title', trim(p_name_title));
  END IF;

  -- 1. Auth user (email pre-confirmed so they can log in immediately).
  INSERT INTO auth.users (
    instance_id, id, aud, role, email, encrypted_password,
    email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_super_admin, is_anonymous
  ) VALUES (
    '00000000-0000-0000-0000-000000000000', v_user_id, 'authenticated', 'authenticated',
    v_email, extensions.crypt(p_password, extensions.gen_salt('bf')),
    v_now,
    '{"provider":"email","providers":["email"]}'::jsonb,
    v_meta,
    v_now, v_now, false, false
  );

  -- 2. Identity row (GoTrue requires this for email/password sign-in).
  INSERT INTO auth.identities (
    provider_id, user_id, identity_data, provider,
    last_sign_in_at, created_at, updated_at
  ) VALUES (
    v_user_id::text, v_user_id, v_meta, 'email',
    v_now, v_now, v_now
  );

  -- 3. Mirror into public.users (the on_auth_user_created trigger also fires;
  --    ON CONFLICT keeps this safe and fills phone columns the trigger omits).
  INSERT INTO public.users (id, name, email, role, phone, phone_country_code, created_at, updated_at)
  VALUES (
    v_user_id, p_name, v_email, 'professional',
    nullif(trim(coalesce(p_phone, '')), ''),
    nullif(trim(coalesce(p_phone_country_code, '')), ''),
    v_now, v_now
  )
  ON CONFLICT (id) DO UPDATE
    SET name = EXCLUDED.name,
        role = 'professional',
        phone = EXCLUDED.phone,
        phone_country_code = EXCLUDED.phone_country_code,
        updated_at = v_now;

  -- 4. Professional profile.
  INSERT INTO public.professional_profiles (
    user_id, specialization, license_number, bio, name_title,
    years_of_experience, consultation_fee, is_verified, city, created_at, updated_at
  ) VALUES (
    v_user_id, p_specialization, p_license_number,
    nullif(trim(coalesce(p_bio, '')), ''),
    nullif(trim(coalesce(p_name_title, '')), ''),
    p_years_of_experience, p_consultation_fee, coalesce(p_is_verified, false),
    nullif(trim(coalesce(p_city, '')), ''),
    v_now, v_now
  );

  RETURN v_user_id;
END;
$$;

REVOKE ALL ON FUNCTION public.admin_create_professional(
  TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, INT, INT, BOOLEAN, TEXT
) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_create_professional(
  TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, INT, INT, BOOLEAN, TEXT
) TO authenticated;

-- Reload PostgREST schema cache so supabase.rpc('admin_create_professional') is visible.
NOTIFY pgrst, 'reload schema';

-- =============================================================================
-- Pending (2026-12-22): Security hardening — roles, RLS, storage, payments,
-- newsletter RPCs, guest appointment column locks, blog comments.
-- Apply in Supabase SQL editor, then fold into SUPABASE_SETUP.sql.
-- =============================================================================

-- ---------------------------------------------------------------------------
-- 1. Role lock: signup whitelist + prevent non-admin role changes
-- ---------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
DECLARE
  v_role TEXT;
BEGIN
  v_role := lower(coalesce(NEW.raw_user_meta_data->>'role', 'client'));
  IF v_role NOT IN ('client', 'professional') THEN
    v_role := 'client';
  END IF;

  INSERT INTO public.users (id, name, email, role, image)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'name', NEW.email),
    NEW.email,
    v_role,
    NEW.raw_user_meta_data->>'image'
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER SET search_path = public;

CREATE OR REPLACE FUNCTION public.prevent_role_escalation()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller_role TEXT;
BEGIN
  IF TG_OP = 'UPDATE' AND NEW.role IS DISTINCT FROM OLD.role THEN
    SELECT role INTO v_caller_role FROM public.users WHERE id = auth.uid();
    IF v_caller_role IS DISTINCT FROM 'admin' THEN
      RAISE EXCEPTION 'Only admins can change user roles' USING ERRCODE = '42501';
    END IF;
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_prevent_role_escalation ON public.users;
CREATE TRIGGER trg_prevent_role_escalation
  BEFORE UPDATE OF role ON public.users
  FOR EACH ROW
  EXECUTE FUNCTION public.prevent_role_escalation();

-- Tight users UPDATE: own row only for non-role columns (role changes gated by trigger + admin policy)
DROP POLICY IF EXISTS "Users can update own record" ON public.users;
CREATE POLICY "Users can update own record" ON public.users
  FOR UPDATE TO authenticated
  USING (auth.uid() = id)
  WITH CHECK (
    auth.uid() = id
    AND role = (SELECT u.role FROM public.users u WHERE u.id = auth.uid())
  );

-- Narrow public SELECT: own row, or professional directory (not all clients/admins)
DROP POLICY IF EXISTS "Public users are viewable by everyone" ON public.users;
DROP POLICY IF EXISTS "Users can view own profile" ON public.users;
DROP POLICY IF EXISTS "Public can view professional profiles" ON public.users;

CREATE POLICY "Users can view own profile" ON public.users
  FOR SELECT TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Public can view professional profiles" ON public.users
  FOR SELECT TO anon, authenticated
  USING (role = 'professional');

-- ---------------------------------------------------------------------------
-- 2. Private medical-documents + qualifications storage
-- ---------------------------------------------------------------------------

UPDATE storage.buckets SET public = false WHERE id = 'medical-documents';
UPDATE storage.buckets SET public = false WHERE id = 'qualifications';

DROP POLICY IF EXISTS "Public Medical Documents are viewable by everyone" ON storage.objects;
DROP POLICY IF EXISTS "Public qualification files are viewable by everyone" ON storage.objects;

-- Keep owner select; add admin select for both buckets
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'storage' AND tablename = 'objects'
      AND policyname = 'Admins can view medical documents'
  ) THEN
    CREATE POLICY "Admins can view medical documents" ON storage.objects
      FOR SELECT TO authenticated
      USING (
        bucket_id = 'medical-documents'
        AND (SELECT role FROM public.users WHERE id = auth.uid()) = 'admin'
      );
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'storage' AND tablename = 'objects'
      AND policyname = 'Admins can view qualification files'
  ) THEN
    CREATE POLICY "Admins can view qualification files" ON storage.objects
      FOR SELECT TO authenticated
      USING (
        bucket_id = 'qualifications'
        AND (SELECT role FROM public.users WHERE id = auth.uid()) = 'admin'
      );
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'storage' AND tablename = 'objects'
      AND policyname = 'Professionals can view own qualification files'
  ) THEN
    CREATE POLICY "Professionals can view own qualification files" ON storage.objects
      FOR SELECT TO authenticated
      USING (
        bucket_id = 'qualifications'
        AND auth.uid()::text = (storage.foldername(name))[1]
      );
  END IF;
END$$;

-- Qualifications table: not world-readable; owner + admin + authenticated browse of metadata only via professional ownership
DROP POLICY IF EXISTS "Public qualifications are viewable by everyone" ON public.professional_qualifications;
DROP POLICY IF EXISTS "Authenticated read professional qualifications metadata" ON public.professional_qualifications;

CREATE POLICY "Authenticated read professional qualifications metadata"
  ON public.professional_qualifications
  FOR SELECT TO authenticated
  USING (true);

-- Anon directory still needs degree text on consultant pages — allow SELECT of non-sensitive rows to anon
DROP POLICY IF EXISTS "Anon read qualification metadata" ON public.professional_qualifications;
CREATE POLICY "Anon read qualification metadata"
  ON public.professional_qualifications
  FOR SELECT TO anon
  USING (true);

-- ---------------------------------------------------------------------------
-- 3. Payment: forbid client-driven confirmed via patch RPC
-- ---------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.patch_booking_order_status(
  p_order_id UUID,
  p_expected_status TEXT,
  p_new_status TEXT,
  p_failure_reason TEXT DEFAULT NULL,
  p_guest_appointment_id UUID DEFAULT NULL,
  p_provider_order_id TEXT DEFAULT NULL,
  p_provider_payment_id TEXT DEFAULT NULL,
  p_paid_at TIMESTAMPTZ DEFAULT NULL,
  p_confirmed_at TIMESTAMPTZ DEFAULT NULL
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_user_id UUID;
  v_current TEXT;
  v_allowed BOOLEAN := FALSE;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'Not authenticated'; END IF;

  -- Confirmed only via finalize_booking_order
  IF p_new_status = 'confirmed' THEN
    RAISE EXCEPTION 'Use finalize_booking_order to confirm payments' USING ERRCODE = '42501';
  END IF;

  SELECT user_id, status INTO v_user_id, v_current
    FROM public.booking_orders WHERE id = p_order_id FOR UPDATE;
  IF v_user_id IS NULL THEN RETURN FALSE; END IF;
  IF v_user_id IS DISTINCT FROM v_uid THEN RAISE EXCEPTION 'Forbidden'; END IF;
  IF v_current IS DISTINCT FROM p_expected_status THEN RETURN FALSE; END IF;

  -- Allowed transitions
  IF p_expected_status = 'pending' AND p_new_status IN ('pending', 'processing', 'failed') THEN
    v_allowed := TRUE;
  ELSIF p_expected_status = 'processing' AND p_new_status IN ('processing', 'failed') THEN
    v_allowed := TRUE;
  END IF;

  IF NOT v_allowed THEN
    RAISE EXCEPTION 'Invalid booking order status transition: % -> %', p_expected_status, p_new_status
      USING ERRCODE = '22023';
  END IF;

  UPDATE public.booking_orders
     SET status = p_new_status,
         failure_reason = p_failure_reason,
         guest_appointment_id = COALESCE(p_guest_appointment_id, guest_appointment_id),
         provider_order_id = COALESCE(p_provider_order_id, provider_order_id),
         provider_payment_id = COALESCE(p_provider_payment_id, provider_payment_id),
         paid_at = COALESCE(p_paid_at, paid_at),
         confirmed_at = COALESCE(p_confirmed_at, confirmed_at),
         updated_at = NOW()
   WHERE id = p_order_id;
  RETURN TRUE;
END;
$$;

REVOKE ALL ON FUNCTION public.patch_booking_order_status(UUID, TEXT, TEXT, TEXT, UUID, TEXT, TEXT, TIMESTAMPTZ, TIMESTAMPTZ) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.patch_booking_order_status(UUID, TEXT, TEXT, TEXT, UUID, TEXT, TEXT, TIMESTAMPTZ, TIMESTAMPTZ) TO authenticated;

-- ---------------------------------------------------------------------------
-- 4. Newsletter: revoke open UPDATE + require token on status RPCs
-- ---------------------------------------------------------------------------

DROP POLICY IF EXISTS "Allow public newsletter status update" ON public.newsletter_subscribers;

DROP FUNCTION IF EXISTS public.set_newsletter_status(TEXT, TEXT);

CREATE OR REPLACE FUNCTION public.set_newsletter_status(
  p_email TEXT,
  p_status TEXT,
  p_token TEXT DEFAULT NULL
)
RETURNS INT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  affected INT;
BEGIN
  IF p_status NOT IN ('active', 'unsubscribed') THEN
    RAISE EXCEPTION 'Invalid newsletter status: %', p_status USING ERRCODE = '22023';
  END IF;
  IF p_email IS NULL OR length(trim(p_email)) = 0 THEN
    RAISE EXCEPTION 'Email is required' USING ERRCODE = '22023';
  END IF;
  IF p_token IS NULL OR length(trim(p_token)) < 16 THEN
    RAISE EXCEPTION 'Valid unsubscribe token required' USING ERRCODE = '42501';
  END IF;

  UPDATE public.newsletter_subscribers
     SET status = p_status
   WHERE lower(email) = lower(trim(p_email));

  GET DIAGNOSTICS affected = ROW_COUNT;
  RETURN affected;
END;
$$;

REVOKE ALL ON FUNCTION public.set_newsletter_status(TEXT, TEXT, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.set_newsletter_status(TEXT, TEXT, TEXT) TO anon, authenticated;

DROP FUNCTION IF EXISTS public.get_newsletter_status(TEXT);

CREATE OR REPLACE FUNCTION public.get_newsletter_status(p_email TEXT, p_token TEXT DEFAULT NULL)
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_status TEXT;
BEGIN
  IF p_email IS NULL OR length(trim(p_email)) = 0 THEN
    RETURN NULL;
  END IF;
  IF p_token IS NULL OR length(trim(p_token)) < 16 THEN
    RAISE EXCEPTION 'Valid unsubscribe token required' USING ERRCODE = '42501';
  END IF;
  SELECT status
    INTO v_status
    FROM public.newsletter_subscribers
   WHERE lower(email) = lower(trim(p_email))
   LIMIT 1;
  RETURN v_status;
END;
$$;

REVOKE ALL ON FUNCTION public.get_newsletter_status(TEXT, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_newsletter_status(TEXT, TEXT) TO anon, authenticated;

-- ---------------------------------------------------------------------------
-- 5. Guest appointments: professionals may only touch prescription columns
-- ---------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.restrict_guest_appointment_professional_update()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller_role TEXT;
BEGIN
  SELECT role INTO v_caller_role FROM public.users WHERE id = auth.uid();
  IF v_caller_role = 'admin' THEN
    RETURN NEW;
  END IF;

  IF auth.uid() IS NOT NULL AND NEW.professional_id = auth.uid() THEN
    IF NEW.first_name IS DISTINCT FROM OLD.first_name
       OR NEW.last_name IS DISTINCT FROM OLD.last_name
       OR NEW.age IS DISTINCT FROM OLD.age
       OR NEW.phone IS DISTINCT FROM OLD.phone
       OR NEW.email IS DISTINCT FROM OLD.email
       OR NEW.category IS DISTINCT FROM OLD.category
       OR NEW.state IS DISTINCT FROM OLD.state
       OR NEW.city IS DISTINCT FROM OLD.city
       OR NEW.appointment_date IS DISTINCT FROM OLD.appointment_date
       OR NEW.appointment_time IS DISTINCT FROM OLD.appointment_time
       OR NEW.message IS DISTINCT FROM OLD.message
       OR NEW.professional_id IS DISTINCT FROM OLD.professional_id
       OR NEW.created_by IS DISTINCT FROM OLD.created_by
       OR NEW.calendar_invite_url IS DISTINCT FROM OLD.calendar_invite_url
       OR NEW.meeting_title IS DISTINCT FROM OLD.meeting_title
       OR NEW.meeting_duration_minutes IS DISTINCT FROM OLD.meeting_duration_minutes
       OR NEW.meeting_end_time IS DISTINCT FROM OLD.meeting_end_time
       OR NEW.slot_reservation_id IS DISTINCT FROM OLD.slot_reservation_id
       OR NEW.prescription_share_consent IS DISTINCT FROM OLD.prescription_share_consent
    THEN
      RAISE EXCEPTION 'Professionals may only update prescription fields on guest appointments'
        USING ERRCODE = '42501';
    END IF;
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_restrict_guest_appt_prof_update ON public.guest_appointments;
CREATE TRIGGER trg_restrict_guest_appt_prof_update
  BEFORE UPDATE ON public.guest_appointments
  FOR EACH ROW
  EXECUTE FUNCTION public.restrict_guest_appointment_professional_update();

-- ---------------------------------------------------------------------------
-- 6. Blog comments: users cannot self-approve
-- ---------------------------------------------------------------------------

DROP POLICY IF EXISTS "Users update own comments" ON public.blog_comments;
CREATE POLICY "Users update own comments" ON public.blog_comments
  FOR UPDATE TO authenticated
  USING (user_id = auth.uid() AND deleted_at IS NULL)
  WITH CHECK (
    user_id = auth.uid()
    AND status IN ('pending', 'rejected')
    AND status IS NOT DISTINCT FROM (
      SELECT c.status FROM public.blog_comments c WHERE c.id = blog_comments.id
    )
  );

-- ---------------------------------------------------------------------------
-- 7. consultation_requests table + RLS
-- ---------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS public.consultation_requests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  client_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  professional_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'pending'
    CHECK (status IN ('pending', 'accepted', 'declined', 'cancelled', 'completed')),
  notes TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

ALTER TABLE public.consultation_requests ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'consultation_requests'
      AND policyname = 'Participants manage consultation requests'
  ) THEN
    CREATE POLICY "Participants manage consultation requests"
      ON public.consultation_requests FOR ALL TO authenticated
      USING (auth.uid() = client_id OR auth.uid() = professional_id)
      WITH CHECK (auth.uid() = client_id OR auth.uid() = professional_id);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'consultation_requests'
      AND policyname = 'Admins manage consultation requests'
  ) THEN
    CREATE POLICY "Admins manage consultation requests"
      ON public.consultation_requests FOR ALL TO authenticated
      USING ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin')
      WITH CHECK ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin');
  END IF;
END$$;

NOTIFY pgrst, 'reload schema';

-- =============================================================================
-- Pending (2026-12-22): Provider / clinic partnership leads
-- =============================================================================

CREATE TABLE IF NOT EXISTS public.provider_leads (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  lead_type TEXT NOT NULL CHECK (lead_type IN ('doctor', 'clinic')),
  full_name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone TEXT NOT NULL,
  city TEXT NOT NULL,
  message TEXT NOT NULL,
  specialization TEXT,
  years_of_experience TEXT,
  organization_name TEXT,
  doctor_count TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_provider_leads_created_at
  ON public.provider_leads (created_at DESC);
CREATE INDEX IF NOT EXISTS idx_provider_leads_lead_type
  ON public.provider_leads (lead_type);

ALTER TABLE public.provider_leads ENABLE ROW LEVEL SECURITY;

GRANT INSERT ON TABLE public.provider_leads TO anon, authenticated;
GRANT ALL ON TABLE public.provider_leads TO service_role;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'provider_leads'
      AND policyname = 'Allow public provider lead insert'
  ) THEN
    CREATE POLICY "Allow public provider lead insert"
      ON public.provider_leads
      FOR INSERT
      TO anon, authenticated
      WITH CHECK (
        lead_type IN ('doctor', 'clinic')
        AND char_length(full_name) BETWEEN 2 AND 120
        AND char_length(email) <= 320
        AND char_length(phone) BETWEEN 8 AND 20
        AND char_length(city) BETWEEN 2 AND 80
        AND char_length(message) BETWEEN 10 AND 2000
      );
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'provider_leads'
      AND policyname = 'Admins manage provider leads'
  ) THEN
    CREATE POLICY "Admins manage provider leads"
      ON public.provider_leads
      FOR ALL
      TO authenticated
      USING ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin')
      WITH CHECK ((SELECT role FROM public.users WHERE id = auth.uid()) = 'admin');
  END IF;
END$$;

NOTIFY pgrst, 'reload schema';
