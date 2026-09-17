--
-- PostgreSQL database dump
--

\restrict w6zYmcIUmMmKhJgzpDiptslCLUGP3o5cYSFIKH3mMH00caSidjYayX2iUMbZ3CX

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.11

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP EVENT TRIGGER IF EXISTS pgrst_drop_watch;
DROP EVENT TRIGGER IF EXISTS pgrst_ddl_watch;
DROP EVENT TRIGGER IF EXISTS issue_pg_net_access;
DROP EVENT TRIGGER IF EXISTS issue_pg_graphql_access;
DROP EVENT TRIGGER IF EXISTS issue_pg_cron_access;
DROP EVENT TRIGGER IF EXISTS issue_graphql_placeholder;
DROP EVENT TRIGGER IF EXISTS ensure_rls;
DROP PUBLICATION IF EXISTS supabase_realtime;
DROP POLICY IF EXISTS "Users can view own medical documents" ON storage.objects;
DROP POLICY IF EXISTS "Users can upload their own profile image" ON storage.objects;
DROP POLICY IF EXISTS "Users can upload own medical documents" ON storage.objects;
DROP POLICY IF EXISTS "Users can update their own profile image" ON storage.objects;
DROP POLICY IF EXISTS "Users can delete their own profile image" ON storage.objects;
DROP POLICY IF EXISTS "Users can delete own medical documents" ON storage.objects;
DROP POLICY IF EXISTS "Public qualification files are viewable by everyone" ON storage.objects;
DROP POLICY IF EXISTS "Public blog cover images are viewable by everyone" ON storage.objects;
DROP POLICY IF EXISTS "Public Profiles are viewable by everyone" ON storage.objects;
DROP POLICY IF EXISTS "Professionals can upload own qualification documents" ON storage.objects;
DROP POLICY IF EXISTS "Professionals can update own qualification documents" ON storage.objects;
DROP POLICY IF EXISTS "Professionals can delete own qualification documents" ON storage.objects;
DROP POLICY IF EXISTS "Blog authors upload own blog cover images" ON storage.objects;
DROP POLICY IF EXISTS "Blog authors update own blog cover images" ON storage.objects;
DROP POLICY IF EXISTS "Blog authors delete own blog cover images" ON storage.objects;
DROP POLICY IF EXISTS "Admins manage all blog cover images" ON storage.objects;
DROP POLICY IF EXISTS guest_appointments_insert_all ON public.guest_appointments;
DROP POLICY IF EXISTS "Users update own comments" ON public.blog_comments;
DROP POLICY IF EXISTS "Users read own slot reservations" ON public.professional_slot_reservations;
DROP POLICY IF EXISTS "Users read own pending comments" ON public.blog_comments;
DROP POLICY IF EXISTS "Users insert own admin notification rows" ON public.admin_notifications;
DROP POLICY IF EXISTS "Users can view own medications" ON public.medications;
DROP POLICY IF EXISTS "Users can view own medical info" ON public.client_medical_profiles;
DROP POLICY IF EXISTS "Users can view own history" ON public.medical_history;
DROP POLICY IF EXISTS "Users can view own documents" ON public.medical_documents;
DROP POLICY IF EXISTS "Users can view own appointments" ON public.appointments;
DROP POLICY IF EXISTS "Users can update own record" ON public.users;
DROP POLICY IF EXISTS "Users can manage own insurance" ON public.insurance;
DROP POLICY IF EXISTS "Select own" ON public.guest_appointments;
DROP POLICY IF EXISTS "Select guest bookings matching patient email" ON public.guest_appointments;
DROP POLICY IF EXISTS "Read likes on published posts" ON public.blog_post_likes;
DROP POLICY IF EXISTS "Read approved comments on published posts" ON public.blog_comments;
DROP POLICY IF EXISTS "Public users are viewable by everyone" ON public.users;
DROP POLICY IF EXISTS "Public read published blog posts" ON public.blog_posts;
DROP POLICY IF EXISTS "Public read active slot reservations" ON public.professional_slot_reservations;
DROP POLICY IF EXISTS "Public read active blog categories" ON public.blog_categories;
DROP POLICY IF EXISTS "Public qualifications are viewable by everyone" ON public.professional_qualifications;
DROP POLICY IF EXISTS "Public profiles are viewable by everyone" ON public.professional_profiles;
DROP POLICY IF EXISTS "Public availability is viewable by everyone" ON public.professional_availability;
DROP POLICY IF EXISTS "Professionals update own guest bookings" ON public.guest_appointments;
DROP POLICY IF EXISTS "Professionals read own payments" ON public.payments;
DROP POLICY IF EXISTS "Professionals read own calendar reservations" ON public.professional_slot_reservations;
DROP POLICY IF EXISTS "Professionals read guest bookings assigned to them" ON public.guest_appointments;
DROP POLICY IF EXISTS "Professionals read confirmed booking orders" ON public.booking_orders;
DROP POLICY IF EXISTS "Professionals can manage own qualifications" ON public.professional_qualifications;
DROP POLICY IF EXISTS "Professionals can manage own profile" ON public.professional_profiles;
DROP POLICY IF EXISTS "Professionals can manage own availability" ON public.professional_availability;
DROP POLICY IF EXISTS "Patients read own payments" ON public.payments;
DROP POLICY IF EXISTS "Patients read own booking orders" ON public.booking_orders;
DROP POLICY IF EXISTS "Patients insert own booking orders" ON public.booking_orders;
DROP POLICY IF EXISTS "Engagement users manage own likes" ON public.blog_post_likes;
DROP POLICY IF EXISTS "Engagement users insert comments" ON public.blog_comments;
DROP POLICY IF EXISTS "Authors update own blog posts" ON public.blog_posts;
DROP POLICY IF EXISTS "Authors read own blog posts" ON public.blog_posts;
DROP POLICY IF EXISTS "Authors insert own blog posts" ON public.blog_posts;
DROP POLICY IF EXISTS "Anyone can insert contact messages" ON public.contact_messages;
DROP POLICY IF EXISTS "Allow trigger insert" ON public.users;
DROP POLICY IF EXISTS "Allow signup insert" ON public.users;
DROP POLICY IF EXISTS "Allow select for authenticated" ON public.guest_appointments;
DROP POLICY IF EXISTS "Allow public newsletter status update" ON public.newsletter_subscribers;
DROP POLICY IF EXISTS "Allow public newsletter signup" ON public.newsletter_subscribers;
DROP POLICY IF EXISTS "Allow public insert" ON public.guest_appointments;
DROP POLICY IF EXISTS "Allow public contact message insert" ON public.contact_messages;
DROP POLICY IF EXISTS "Allow auth trigger insert" ON public.users;
DROP POLICY IF EXISTS "Admins update app settings" ON public.app_settings;
DROP POLICY IF EXISTS "Admins store own Google calendar tokens" ON public.google_calendar_connections;
DROP POLICY IF EXISTS "Admins read app settings" ON public.app_settings;
DROP POLICY IF EXISTS "Admins manage blog posts" ON public.blog_posts;
DROP POLICY IF EXISTS "Admins manage blog categories" ON public.blog_categories;
DROP POLICY IF EXISTS "Admins manage all slot reservations" ON public.professional_slot_reservations;
DROP POLICY IF EXISTS "Admins manage all payments" ON public.payments;
DROP POLICY IF EXISTS "Admins manage all newsletter campaigns" ON public.newsletter_campaigns;
DROP POLICY IF EXISTS "Admins manage all booking orders" ON public.booking_orders;
DROP POLICY IF EXISTS "Admins manage all blog comments" ON public.blog_comments;
DROP POLICY IF EXISTS "Admins insert app settings" ON public.app_settings;
DROP POLICY IF EXISTS "Admins can update notifications" ON public.admin_notifications;
DROP POLICY IF EXISTS "Admins can read notifications" ON public.admin_notifications;
DROP POLICY IF EXISTS "Admins can manage all users" ON public.users;
DROP POLICY IF EXISTS "Admins can manage all subscribers" ON public.newsletter_subscribers;
DROP POLICY IF EXISTS "Admins can manage all qualifications" ON public.professional_qualifications;
DROP POLICY IF EXISTS "Admins can manage all professional profiles" ON public.professional_profiles;
DROP POLICY IF EXISTS "Admins can manage all medications" ON public.medications;
DROP POLICY IF EXISTS "Admins can manage all medical profiles" ON public.client_medical_profiles;
DROP POLICY IF EXISTS "Admins can manage all medical history" ON public.medical_history;
DROP POLICY IF EXISTS "Admins can manage all insurance" ON public.insurance;
DROP POLICY IF EXISTS "Admins can manage all guest appointments" ON public.guest_appointments;
DROP POLICY IF EXISTS "Admins can manage all google meet events" ON public.google_meet_events;
DROP POLICY IF EXISTS "Admins can manage all documents" ON public.medical_documents;
DROP POLICY IF EXISTS "Admins can manage all contact messages" ON public.contact_messages;
DROP POLICY IF EXISTS "Admins can manage all availability" ON public.professional_availability;
DROP POLICY IF EXISTS "Admins can manage all appointments" ON public.appointments;
ALTER TABLE IF EXISTS ONLY storage.vector_indexes DROP CONSTRAINT IF EXISTS vector_indexes_bucket_id_fkey;
ALTER TABLE IF EXISTS ONLY storage.s3_multipart_uploads_parts DROP CONSTRAINT IF EXISTS s3_multipart_uploads_parts_upload_id_fkey;
ALTER TABLE IF EXISTS ONLY storage.s3_multipart_uploads_parts DROP CONSTRAINT IF EXISTS s3_multipart_uploads_parts_bucket_id_fkey;
ALTER TABLE IF EXISTS ONLY storage.s3_multipart_uploads DROP CONSTRAINT IF EXISTS s3_multipart_uploads_bucket_id_fkey;
ALTER TABLE IF EXISTS ONLY storage.objects DROP CONSTRAINT IF EXISTS "objects_bucketId_fkey";
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_id_fkey;
ALTER TABLE IF EXISTS ONLY public.professional_slot_reservations DROP CONSTRAINT IF EXISTS professional_slot_reservations_professional_id_fkey;
ALTER TABLE IF EXISTS ONLY public.professional_slot_reservations DROP CONSTRAINT IF EXISTS professional_slot_reservations_held_by_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.professional_slot_reservations DROP CONSTRAINT IF EXISTS professional_slot_reservations_guest_appointment_id_fkey;
ALTER TABLE IF EXISTS ONLY public.professional_slot_reservations DROP CONSTRAINT IF EXISTS professional_slot_reservations_booking_order_id_fkey;
ALTER TABLE IF EXISTS ONLY public.professional_qualifications DROP CONSTRAINT IF EXISTS professional_qualifications_professional_id_fkey;
ALTER TABLE IF EXISTS ONLY public.professional_profiles DROP CONSTRAINT IF EXISTS professional_profiles_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.professional_availability DROP CONSTRAINT IF EXISTS professional_availability_professional_id_fkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_professional_id_fkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_guest_appointment_id_fkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_client_id_fkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_booking_order_id_fkey;
ALTER TABLE IF EXISTS ONLY public.newsletter_campaigns DROP CONSTRAINT IF EXISTS newsletter_campaigns_sent_by_fkey;
ALTER TABLE IF EXISTS ONLY public.medications DROP CONSTRAINT IF EXISTS medications_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.medical_history DROP CONSTRAINT IF EXISTS medical_history_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.medical_documents DROP CONSTRAINT IF EXISTS medical_documents_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.insurance DROP CONSTRAINT IF EXISTS insurance_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.guest_appointments DROP CONSTRAINT IF EXISTS guest_appointments_slot_reservation_id_fkey;
ALTER TABLE IF EXISTS ONLY public.guest_appointments DROP CONSTRAINT IF EXISTS guest_appointments_professional_id_fkey;
ALTER TABLE IF EXISTS ONLY public.guest_appointment_prescription_shares DROP CONSTRAINT IF EXISTS guest_appointment_prescription_source_guest_appointment_id_fkey;
ALTER TABLE IF EXISTS ONLY public.guest_appointment_prescription_shares DROP CONSTRAINT IF EXISTS guest_appointment_prescription_shares_guest_appointment_id_fkey;
ALTER TABLE IF EXISTS ONLY public.guest_appointment_prescription_shares DROP CONSTRAINT IF EXISTS guest_appointment_prescription_shares_created_by_fkey;
ALTER TABLE IF EXISTS ONLY public.google_meet_events DROP CONSTRAINT IF EXISTS google_meet_events_created_by_fkey;
ALTER TABLE IF EXISTS ONLY public.google_calendar_connections DROP CONSTRAINT IF EXISTS google_calendar_connections_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.client_medical_profiles DROP CONSTRAINT IF EXISTS client_medical_profiles_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.booking_orders DROP CONSTRAINT IF EXISTS booking_orders_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.booking_orders DROP CONSTRAINT IF EXISTS booking_orders_slot_reservation_id_fkey;
ALTER TABLE IF EXISTS ONLY public.booking_orders DROP CONSTRAINT IF EXISTS booking_orders_professional_id_fkey;
ALTER TABLE IF EXISTS ONLY public.booking_orders DROP CONSTRAINT IF EXISTS booking_orders_guest_appointment_id_fkey;
ALTER TABLE IF EXISTS ONLY public.blog_posts DROP CONSTRAINT IF EXISTS blog_posts_reviewed_by_fkey;
ALTER TABLE IF EXISTS ONLY public.blog_posts DROP CONSTRAINT IF EXISTS blog_posts_category_id_fkey;
ALTER TABLE IF EXISTS ONLY public.blog_posts DROP CONSTRAINT IF EXISTS blog_posts_author_id_fkey;
ALTER TABLE IF EXISTS ONLY public.blog_post_views DROP CONSTRAINT IF EXISTS blog_post_views_post_id_fkey;
ALTER TABLE IF EXISTS ONLY public.blog_post_likes DROP CONSTRAINT IF EXISTS blog_post_likes_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.blog_post_likes DROP CONSTRAINT IF EXISTS blog_post_likes_post_id_fkey;
ALTER TABLE IF EXISTS ONLY public.blog_comments DROP CONSTRAINT IF EXISTS blog_comments_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.blog_comments DROP CONSTRAINT IF EXISTS blog_comments_reviewed_by_fkey;
ALTER TABLE IF EXISTS ONLY public.blog_comments DROP CONSTRAINT IF EXISTS blog_comments_post_id_fkey;
ALTER TABLE IF EXISTS ONLY public.blog_comments DROP CONSTRAINT IF EXISTS blog_comments_parent_id_fkey;
ALTER TABLE IF EXISTS ONLY public.appointments DROP CONSTRAINT IF EXISTS appointments_professional_id_fkey;
ALTER TABLE IF EXISTS ONLY public.appointments DROP CONSTRAINT IF EXISTS appointments_client_id_fkey;
ALTER TABLE IF EXISTS ONLY public.app_settings DROP CONSTRAINT IF EXISTS app_settings_updated_by_fkey;
ALTER TABLE IF EXISTS ONLY public.admin_notifications DROP CONSTRAINT IF EXISTS admin_notifications_actor_user_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.webauthn_credentials DROP CONSTRAINT IF EXISTS webauthn_credentials_user_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.webauthn_challenges DROP CONSTRAINT IF EXISTS webauthn_challenges_user_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.sso_domains DROP CONSTRAINT IF EXISTS sso_domains_sso_provider_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.sessions DROP CONSTRAINT IF EXISTS sessions_user_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.sessions DROP CONSTRAINT IF EXISTS sessions_oauth_client_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.scim_users DROP CONSTRAINT IF EXISTS scim_users_user_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.scim_users DROP CONSTRAINT IF EXISTS scim_users_sso_provider_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.scim_tokens DROP CONSTRAINT IF EXISTS scim_tokens_sso_provider_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.saml_relay_states DROP CONSTRAINT IF EXISTS saml_relay_states_sso_provider_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.saml_relay_states DROP CONSTRAINT IF EXISTS saml_relay_states_flow_state_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.saml_providers DROP CONSTRAINT IF EXISTS saml_providers_sso_provider_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.refresh_tokens DROP CONSTRAINT IF EXISTS refresh_tokens_session_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.one_time_tokens DROP CONSTRAINT IF EXISTS one_time_tokens_user_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.oauth_consents DROP CONSTRAINT IF EXISTS oauth_consents_user_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.oauth_consents DROP CONSTRAINT IF EXISTS oauth_consents_client_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.oauth_authorizations DROP CONSTRAINT IF EXISTS oauth_authorizations_user_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.oauth_authorizations DROP CONSTRAINT IF EXISTS oauth_authorizations_client_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_recovery_codes DROP CONSTRAINT IF EXISTS mfa_recovery_codes_mfa_recovery_code_set_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_recovery_code_sets DROP CONSTRAINT IF EXISTS mfa_recovery_code_sets_user_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_recovery_code_sets DROP CONSTRAINT IF EXISTS mfa_recovery_code_sets_mfa_factor_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_factors DROP CONSTRAINT IF EXISTS mfa_factors_user_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_challenges DROP CONSTRAINT IF EXISTS mfa_challenges_auth_factor_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_amr_claims DROP CONSTRAINT IF EXISTS mfa_amr_claims_session_id_fkey;
ALTER TABLE IF EXISTS ONLY auth.identities DROP CONSTRAINT IF EXISTS identities_user_id_fkey;
DROP TRIGGER IF EXISTS update_objects_updated_at ON storage.objects;
DROP TRIGGER IF EXISTS protect_objects_delete ON storage.objects;
DROP TRIGGER IF EXISTS protect_buckets_delete ON storage.buckets;
DROP TRIGGER IF EXISTS enforce_bucket_name_length_trigger ON storage.buckets;
DROP TRIGGER IF EXISTS tr_check_filters ON realtime.subscription;
DROP TRIGGER IF EXISTS trg_refresh_blog_comment_count ON public.blog_comments;
DROP TRIGGER IF EXISTS trg_enforce_prescription_share_limit ON public.guest_appointment_prescription_shares;
DROP TRIGGER IF EXISTS trg_blog_posts_enforce_publish_rules ON public.blog_posts;
DROP TRIGGER IF EXISTS trg_blog_comments_enforce_status_rules ON public.blog_comments;
DROP TRIGGER IF EXISTS trg_admin_notify_newsletter_change ON public.newsletter_subscribers;
DROP TRIGGER IF EXISTS trg_admin_notify_new_user ON public.users;
DROP TRIGGER IF EXISTS trg_admin_notify_guest_appointment ON public.guest_appointments;
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
DROP INDEX IF EXISTS storage.vector_indexes_name_bucket_id_idx;
DROP INDEX IF EXISTS storage.objects_bucket_id_name_version_key;
DROP INDEX IF EXISTS storage.name_prefix_search;
DROP INDEX IF EXISTS storage.idx_objects_null_version;
DROP INDEX IF EXISTS storage.idx_objects_current_version;
DROP INDEX IF EXISTS storage.idx_objects_bucket_id_name_lower;
DROP INDEX IF EXISTS storage.idx_objects_bucket_id_name;
DROP INDEX IF EXISTS storage.idx_multipart_uploads_list;
DROP INDEX IF EXISTS storage.buckets_analytics_unique_name_idx;
DROP INDEX IF EXISTS storage.bucketid_objname;
DROP INDEX IF EXISTS storage.bname;
DROP INDEX IF EXISTS realtime.subscription_subscription_id_entity_filters_action_filter_selec;
DROP INDEX IF EXISTS realtime.messages_inserted_at_topic_index;
DROP INDEX IF EXISTS realtime.ix_realtime_subscription_entity;
DROP INDEX IF EXISTS public.registration_email_otps_email_created_idx;
DROP INDEX IF EXISTS public.professional_slot_active_unique;
DROP INDEX IF EXISTS public.professional_availability_professional_day_unique;
DROP INDEX IF EXISTS public.newsletter_subscribers_email_lower_uidx;
DROP INDEX IF EXISTS public.idx_slot_reservations_professional_start;
DROP INDEX IF EXISTS public.idx_slot_reservations_held_expires;
DROP INDEX IF EXISTS public.idx_payments_professional_id;
DROP INDEX IF EXISTS public.idx_payments_client_id;
DROP INDEX IF EXISTS public.idx_newsletter_campaigns_created_at;
DROP INDEX IF EXISTS public.idx_booking_orders_user_id;
DROP INDEX IF EXISTS public.idx_booking_orders_status_expires;
DROP INDEX IF EXISTS public.idx_booking_orders_professional_id;
DROP INDEX IF EXISTS public.idx_admin_notifications_unread;
DROP INDEX IF EXISTS public.idx_admin_notifications_created_at;
DROP INDEX IF EXISTS public.guest_appointment_prescription_shares_source_idx;
DROP INDEX IF EXISTS public.guest_appointment_prescription_shares_guest_idx;
DROP INDEX IF EXISTS public.blog_posts_status_published_at_idx;
DROP INDEX IF EXISTS public.blog_posts_category_id_idx;
DROP INDEX IF EXISTS public.blog_comments_post_created_idx;
DROP INDEX IF EXISTS public.blog_comments_parent_id_idx;
DROP INDEX IF EXISTS auth.webauthn_credentials_user_id_idx;
DROP INDEX IF EXISTS auth.webauthn_credentials_credential_id_key;
DROP INDEX IF EXISTS auth.webauthn_challenges_user_id_idx;
DROP INDEX IF EXISTS auth.webauthn_challenges_expires_at_idx;
DROP INDEX IF EXISTS auth.users_is_anonymous_idx;
DROP INDEX IF EXISTS auth.users_instance_id_idx;
DROP INDEX IF EXISTS auth.users_instance_id_email_idx;
DROP INDEX IF EXISTS auth.users_email_partial_key;
DROP INDEX IF EXISTS auth.user_id_created_at_idx;
DROP INDEX IF EXISTS auth.unique_phone_factor_per_user;
DROP INDEX IF EXISTS auth.sso_providers_resource_id_pattern_idx;
DROP INDEX IF EXISTS auth.sso_providers_resource_id_idx;
DROP INDEX IF EXISTS auth.sso_domains_sso_provider_id_idx;
DROP INDEX IF EXISTS auth.sso_domains_domain_idx;
DROP INDEX IF EXISTS auth.sessions_user_id_idx;
DROP INDEX IF EXISTS auth.sessions_oauth_client_id_idx;
DROP INDEX IF EXISTS auth.sessions_not_after_idx;
DROP INDEX IF EXISTS auth.scim_users_user_name_key;
DROP INDEX IF EXISTS auth.scim_users_user_name_idx;
DROP INDEX IF EXISTS auth.scim_users_user_id_idx;
DROP INDEX IF EXISTS auth.scim_users_updated_at_idx;
DROP INDEX IF EXISTS auth.scim_users_sso_provider_id_idx;
DROP INDEX IF EXISTS auth.scim_users_id_idx;
DROP INDEX IF EXISTS auth.scim_users_external_id_key;
DROP INDEX IF EXISTS auth.scim_users_deleted_at_idx;
DROP INDEX IF EXISTS auth.scim_users_created_at_idx;
DROP INDEX IF EXISTS auth.scim_tokens_token_hash_key;
DROP INDEX IF EXISTS auth.scim_tokens_sso_provider_id_idx;
DROP INDEX IF EXISTS auth.scim_tokens_revoked_at_idx;
DROP INDEX IF EXISTS auth.scim_tokens_expires_at_idx;
DROP INDEX IF EXISTS auth.saml_relay_states_sso_provider_id_idx;
DROP INDEX IF EXISTS auth.saml_relay_states_for_email_idx;
DROP INDEX IF EXISTS auth.saml_relay_states_created_at_idx;
DROP INDEX IF EXISTS auth.saml_providers_sso_provider_id_idx;
DROP INDEX IF EXISTS auth.refresh_tokens_updated_at_idx;
DROP INDEX IF EXISTS auth.refresh_tokens_session_id_revoked_idx;
DROP INDEX IF EXISTS auth.refresh_tokens_parent_idx;
DROP INDEX IF EXISTS auth.refresh_tokens_instance_id_user_id_idx;
DROP INDEX IF EXISTS auth.refresh_tokens_instance_id_idx;
DROP INDEX IF EXISTS auth.recovery_token_idx;
DROP INDEX IF EXISTS auth.reauthentication_token_idx;
DROP INDEX IF EXISTS auth.one_time_tokens_user_id_token_type_key;
DROP INDEX IF EXISTS auth.one_time_tokens_token_hash_hash_idx;
DROP INDEX IF EXISTS auth.one_time_tokens_relates_to_hash_idx;
DROP INDEX IF EXISTS auth.oauth_consents_user_order_idx;
DROP INDEX IF EXISTS auth.oauth_consents_active_user_client_idx;
DROP INDEX IF EXISTS auth.oauth_consents_active_client_idx;
DROP INDEX IF EXISTS auth.oauth_clients_deleted_at_idx;
DROP INDEX IF EXISTS auth.oauth_auth_pending_exp_idx;
DROP INDEX IF EXISTS auth.mfa_recovery_codes_set_id_idx;
DROP INDEX IF EXISTS auth.mfa_factors_user_id_idx;
DROP INDEX IF EXISTS auth.mfa_factors_user_friendly_name_unique;
DROP INDEX IF EXISTS auth.mfa_challenge_created_at_idx;
DROP INDEX IF EXISTS auth.idx_user_id_auth_method;
DROP INDEX IF EXISTS auth.idx_oauth_client_states_created_at;
DROP INDEX IF EXISTS auth.idx_auth_code;
DROP INDEX IF EXISTS auth.identities_user_id_idx;
DROP INDEX IF EXISTS auth.identities_email_idx;
DROP INDEX IF EXISTS auth.flow_state_created_at_idx;
DROP INDEX IF EXISTS auth.factor_id_created_at_idx;
DROP INDEX IF EXISTS auth.email_change_token_new_idx;
DROP INDEX IF EXISTS auth.email_change_token_current_idx;
DROP INDEX IF EXISTS auth.custom_oauth_providers_provider_type_idx;
DROP INDEX IF EXISTS auth.custom_oauth_providers_identifier_idx;
DROP INDEX IF EXISTS auth.custom_oauth_providers_enabled_idx;
DROP INDEX IF EXISTS auth.custom_oauth_providers_created_at_idx;
DROP INDEX IF EXISTS auth.confirmation_token_idx;
DROP INDEX IF EXISTS auth.audit_logs_instance_id_idx;
ALTER TABLE IF EXISTS ONLY storage.vector_indexes DROP CONSTRAINT IF EXISTS vector_indexes_pkey;
ALTER TABLE IF EXISTS ONLY storage.s3_multipart_uploads DROP CONSTRAINT IF EXISTS s3_multipart_uploads_pkey;
ALTER TABLE IF EXISTS ONLY storage.s3_multipart_uploads_parts DROP CONSTRAINT IF EXISTS s3_multipart_uploads_parts_pkey;
ALTER TABLE IF EXISTS ONLY storage.objects DROP CONSTRAINT IF EXISTS objects_pkey;
ALTER TABLE IF EXISTS ONLY storage.migrations DROP CONSTRAINT IF EXISTS migrations_pkey;
ALTER TABLE IF EXISTS ONLY storage.migrations DROP CONSTRAINT IF EXISTS migrations_name_key;
ALTER TABLE IF EXISTS ONLY storage.buckets_vectors DROP CONSTRAINT IF EXISTS buckets_vectors_pkey;
ALTER TABLE IF EXISTS ONLY storage.buckets DROP CONSTRAINT IF EXISTS buckets_pkey;
ALTER TABLE IF EXISTS ONLY storage.buckets_analytics DROP CONSTRAINT IF EXISTS buckets_analytics_pkey;
ALTER TABLE IF EXISTS ONLY realtime.schema_migrations DROP CONSTRAINT IF EXISTS schema_migrations_pkey;
ALTER TABLE IF EXISTS ONLY realtime.subscription DROP CONSTRAINT IF EXISTS pk_subscription;
ALTER TABLE IF EXISTS ONLY realtime.messages DROP CONSTRAINT IF EXISTS messages_pkey;
ALTER TABLE IF EXISTS realtime.messages DROP CONSTRAINT IF EXISTS messages_payload_exclusive;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_email_key;
ALTER TABLE IF EXISTS ONLY public.registration_email_otps DROP CONSTRAINT IF EXISTS registration_email_otps_pkey;
ALTER TABLE IF EXISTS ONLY public.professional_slot_reservations DROP CONSTRAINT IF EXISTS professional_slot_reservations_pkey;
ALTER TABLE IF EXISTS ONLY public.professional_qualifications DROP CONSTRAINT IF EXISTS professional_qualifications_pkey;
ALTER TABLE IF EXISTS ONLY public.professional_profiles DROP CONSTRAINT IF EXISTS professional_profiles_user_id_key;
ALTER TABLE IF EXISTS ONLY public.professional_profiles DROP CONSTRAINT IF EXISTS professional_profiles_pkey;
ALTER TABLE IF EXISTS ONLY public.professional_availability DROP CONSTRAINT IF EXISTS professional_availability_pkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_pkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_booking_order_id_key;
ALTER TABLE IF EXISTS ONLY public.newsletter_subscribers DROP CONSTRAINT IF EXISTS newsletter_subscribers_pkey;
ALTER TABLE IF EXISTS ONLY public.newsletter_subscribers DROP CONSTRAINT IF EXISTS newsletter_subscribers_email_key;
ALTER TABLE IF EXISTS ONLY public.newsletter_rate_limits DROP CONSTRAINT IF EXISTS newsletter_rate_limits_pkey;
ALTER TABLE IF EXISTS ONLY public.newsletter_campaigns DROP CONSTRAINT IF EXISTS newsletter_campaigns_pkey;
ALTER TABLE IF EXISTS ONLY public.medications DROP CONSTRAINT IF EXISTS medications_pkey;
ALTER TABLE IF EXISTS ONLY public.medical_history DROP CONSTRAINT IF EXISTS medical_history_pkey;
ALTER TABLE IF EXISTS ONLY public.medical_documents DROP CONSTRAINT IF EXISTS medical_documents_pkey;
ALTER TABLE IF EXISTS ONLY public.insurance DROP CONSTRAINT IF EXISTS insurance_pkey;
ALTER TABLE IF EXISTS ONLY public.guest_appointments DROP CONSTRAINT IF EXISTS guest_appointments_pkey;
ALTER TABLE IF EXISTS ONLY public.guest_appointment_prescription_shares DROP CONSTRAINT IF EXISTS guest_appointment_prescription_shares_unique_pair;
ALTER TABLE IF EXISTS ONLY public.guest_appointment_prescription_shares DROP CONSTRAINT IF EXISTS guest_appointment_prescription_shares_pkey;
ALTER TABLE IF EXISTS ONLY public.google_meet_events DROP CONSTRAINT IF EXISTS google_meet_events_pkey;
ALTER TABLE IF EXISTS ONLY public.google_calendar_connections DROP CONSTRAINT IF EXISTS google_calendar_connections_pkey;
ALTER TABLE IF EXISTS ONLY public.contact_messages DROP CONSTRAINT IF EXISTS contact_messages_pkey;
ALTER TABLE IF EXISTS ONLY public.client_medical_profiles DROP CONSTRAINT IF EXISTS client_medical_profiles_user_id_key;
ALTER TABLE IF EXISTS ONLY public.client_medical_profiles DROP CONSTRAINT IF EXISTS client_medical_profiles_pkey;
ALTER TABLE IF EXISTS ONLY public.booking_orders DROP CONSTRAINT IF EXISTS booking_orders_pkey;
ALTER TABLE IF EXISTS ONLY public.booking_orders DROP CONSTRAINT IF EXISTS booking_orders_order_number_key;
ALTER TABLE IF EXISTS ONLY public.blog_posts DROP CONSTRAINT IF EXISTS blog_posts_slug_key;
ALTER TABLE IF EXISTS ONLY public.blog_posts DROP CONSTRAINT IF EXISTS blog_posts_pkey;
ALTER TABLE IF EXISTS ONLY public.blog_post_views DROP CONSTRAINT IF EXISTS blog_post_views_post_id_viewer_key_key;
ALTER TABLE IF EXISTS ONLY public.blog_post_views DROP CONSTRAINT IF EXISTS blog_post_views_pkey;
ALTER TABLE IF EXISTS ONLY public.blog_post_likes DROP CONSTRAINT IF EXISTS blog_post_likes_pkey;
ALTER TABLE IF EXISTS ONLY public.blog_comments DROP CONSTRAINT IF EXISTS blog_comments_pkey;
ALTER TABLE IF EXISTS ONLY public.blog_categories DROP CONSTRAINT IF EXISTS blog_categories_slug_key;
ALTER TABLE IF EXISTS ONLY public.blog_categories DROP CONSTRAINT IF EXISTS blog_categories_pkey;
ALTER TABLE IF EXISTS ONLY public.appointments DROP CONSTRAINT IF EXISTS appointments_pkey;
ALTER TABLE IF EXISTS ONLY public.app_settings DROP CONSTRAINT IF EXISTS app_settings_pkey;
ALTER TABLE IF EXISTS ONLY public.admin_notifications DROP CONSTRAINT IF EXISTS admin_notifications_pkey;
ALTER TABLE IF EXISTS ONLY auth.webauthn_credentials DROP CONSTRAINT IF EXISTS webauthn_credentials_pkey;
ALTER TABLE IF EXISTS ONLY auth.webauthn_challenges DROP CONSTRAINT IF EXISTS webauthn_challenges_pkey;
ALTER TABLE IF EXISTS ONLY auth.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY auth.users DROP CONSTRAINT IF EXISTS users_phone_key;
ALTER TABLE IF EXISTS ONLY auth.sso_providers DROP CONSTRAINT IF EXISTS sso_providers_pkey;
ALTER TABLE IF EXISTS ONLY auth.sso_domains DROP CONSTRAINT IF EXISTS sso_domains_pkey;
ALTER TABLE IF EXISTS ONLY auth.sessions DROP CONSTRAINT IF EXISTS sessions_pkey;
ALTER TABLE IF EXISTS ONLY auth.scim_users DROP CONSTRAINT IF EXISTS scim_users_pkey;
ALTER TABLE IF EXISTS ONLY auth.scim_tokens DROP CONSTRAINT IF EXISTS scim_tokens_pkey;
ALTER TABLE IF EXISTS ONLY auth.schema_migrations DROP CONSTRAINT IF EXISTS schema_migrations_pkey;
ALTER TABLE IF EXISTS ONLY auth.saml_relay_states DROP CONSTRAINT IF EXISTS saml_relay_states_pkey;
ALTER TABLE IF EXISTS ONLY auth.saml_providers DROP CONSTRAINT IF EXISTS saml_providers_pkey;
ALTER TABLE IF EXISTS ONLY auth.saml_providers DROP CONSTRAINT IF EXISTS saml_providers_entity_id_key;
ALTER TABLE IF EXISTS ONLY auth.refresh_tokens DROP CONSTRAINT IF EXISTS refresh_tokens_token_unique;
ALTER TABLE IF EXISTS ONLY auth.refresh_tokens DROP CONSTRAINT IF EXISTS refresh_tokens_pkey;
ALTER TABLE IF EXISTS ONLY auth.one_time_tokens DROP CONSTRAINT IF EXISTS one_time_tokens_pkey;
ALTER TABLE IF EXISTS ONLY auth.oauth_consents DROP CONSTRAINT IF EXISTS oauth_consents_user_client_unique;
ALTER TABLE IF EXISTS ONLY auth.oauth_consents DROP CONSTRAINT IF EXISTS oauth_consents_pkey;
ALTER TABLE IF EXISTS ONLY auth.oauth_clients DROP CONSTRAINT IF EXISTS oauth_clients_pkey;
ALTER TABLE IF EXISTS ONLY auth.oauth_client_states DROP CONSTRAINT IF EXISTS oauth_client_states_pkey;
ALTER TABLE IF EXISTS ONLY auth.oauth_authorizations DROP CONSTRAINT IF EXISTS oauth_authorizations_pkey;
ALTER TABLE IF EXISTS ONLY auth.oauth_authorizations DROP CONSTRAINT IF EXISTS oauth_authorizations_authorization_id_key;
ALTER TABLE IF EXISTS ONLY auth.oauth_authorizations DROP CONSTRAINT IF EXISTS oauth_authorizations_authorization_code_key;
ALTER TABLE IF EXISTS ONLY auth.mfa_recovery_codes DROP CONSTRAINT IF EXISTS mfa_recovery_codes_pkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_recovery_code_sets DROP CONSTRAINT IF EXISTS mfa_recovery_code_sets_user_id_key;
ALTER TABLE IF EXISTS ONLY auth.mfa_recovery_code_sets DROP CONSTRAINT IF EXISTS mfa_recovery_code_sets_pkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_recovery_code_sets DROP CONSTRAINT IF EXISTS mfa_recovery_code_sets_mfa_factor_id_key;
ALTER TABLE IF EXISTS ONLY auth.mfa_factors DROP CONSTRAINT IF EXISTS mfa_factors_pkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_factors DROP CONSTRAINT IF EXISTS mfa_factors_last_challenged_at_key;
ALTER TABLE IF EXISTS ONLY auth.mfa_challenges DROP CONSTRAINT IF EXISTS mfa_challenges_pkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_amr_claims DROP CONSTRAINT IF EXISTS mfa_amr_claims_session_id_authentication_method_pkey;
ALTER TABLE IF EXISTS ONLY auth.instances DROP CONSTRAINT IF EXISTS instances_pkey;
ALTER TABLE IF EXISTS ONLY auth.identities DROP CONSTRAINT IF EXISTS identities_provider_id_provider_unique;
ALTER TABLE IF EXISTS ONLY auth.identities DROP CONSTRAINT IF EXISTS identities_pkey;
ALTER TABLE IF EXISTS ONLY auth.flow_state DROP CONSTRAINT IF EXISTS flow_state_pkey;
ALTER TABLE IF EXISTS ONLY auth.custom_oauth_providers DROP CONSTRAINT IF EXISTS custom_oauth_providers_pkey;
ALTER TABLE IF EXISTS ONLY auth.custom_oauth_providers DROP CONSTRAINT IF EXISTS custom_oauth_providers_identifier_key;
ALTER TABLE IF EXISTS ONLY auth.audit_log_entries DROP CONSTRAINT IF EXISTS audit_log_entries_pkey;
ALTER TABLE IF EXISTS ONLY auth.mfa_amr_claims DROP CONSTRAINT IF EXISTS amr_id_pk;
ALTER TABLE IF EXISTS public.blog_post_views ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS auth.refresh_tokens ALTER COLUMN id DROP DEFAULT;
DROP TABLE IF EXISTS storage.vector_indexes;
DROP TABLE IF EXISTS storage.s3_multipart_uploads_parts;
DROP TABLE IF EXISTS storage.s3_multipart_uploads;
DROP TABLE IF EXISTS storage.objects;
DROP TABLE IF EXISTS storage.migrations;
DROP TABLE IF EXISTS storage.buckets_vectors;
DROP TABLE IF EXISTS storage.buckets_analytics;
DROP TABLE IF EXISTS storage.buckets;
DROP TABLE IF EXISTS realtime.subscription;
DROP TABLE IF EXISTS realtime.schema_migrations;
DROP TABLE IF EXISTS realtime.messages;
DROP TABLE IF EXISTS public.users;
DROP TABLE IF EXISTS public.registration_email_otps;
DROP TABLE IF EXISTS public.professional_slot_reservations;
DROP TABLE IF EXISTS public.professional_qualifications;
DROP TABLE IF EXISTS public.professional_profiles;
DROP TABLE IF EXISTS public.professional_availability;
DROP TABLE IF EXISTS public.payments;
DROP TABLE IF EXISTS public.newsletter_subscribers;
DROP TABLE IF EXISTS public.newsletter_rate_limits;
DROP TABLE IF EXISTS public.newsletter_campaigns;
DROP TABLE IF EXISTS public.medications;
DROP TABLE IF EXISTS public.medical_history;
DROP TABLE IF EXISTS public.medical_documents;
DROP TABLE IF EXISTS public.insurance;
DROP TABLE IF EXISTS public.guest_appointments;
DROP TABLE IF EXISTS public.guest_appointment_prescription_shares;
DROP TABLE IF EXISTS public.google_meet_events;
DROP TABLE IF EXISTS public.google_calendar_connections;
DROP TABLE IF EXISTS public.contact_messages;
DROP TABLE IF EXISTS public.client_medical_profiles;
DROP TABLE IF EXISTS public.booking_orders;
DROP TABLE IF EXISTS public.blog_posts;
DROP SEQUENCE IF EXISTS public.blog_post_views_id_seq;
DROP TABLE IF EXISTS public.blog_post_views;
DROP TABLE IF EXISTS public.blog_post_likes;
DROP TABLE IF EXISTS public.blog_comments;
DROP TABLE IF EXISTS public.blog_categories;
DROP TABLE IF EXISTS public.appointments;
DROP TABLE IF EXISTS public.app_settings;
DROP TABLE IF EXISTS public.admin_notifications;
DROP TABLE IF EXISTS auth.webauthn_credentials;
DROP TABLE IF EXISTS auth.webauthn_challenges;
DROP TABLE IF EXISTS auth.users;
DROP TABLE IF EXISTS auth.sso_providers;
DROP TABLE IF EXISTS auth.sso_domains;
DROP TABLE IF EXISTS auth.sessions;
DROP TABLE IF EXISTS auth.scim_users;
DROP TABLE IF EXISTS auth.scim_tokens;
DROP TABLE IF EXISTS auth.schema_migrations;
DROP TABLE IF EXISTS auth.saml_relay_states;
DROP TABLE IF EXISTS auth.saml_providers;
DROP SEQUENCE IF EXISTS auth.refresh_tokens_id_seq;
DROP TABLE IF EXISTS auth.refresh_tokens;
DROP TABLE IF EXISTS auth.one_time_tokens;
DROP TABLE IF EXISTS auth.oauth_consents;
DROP TABLE IF EXISTS auth.oauth_clients;
DROP TABLE IF EXISTS auth.oauth_client_states;
DROP TABLE IF EXISTS auth.oauth_authorizations;
DROP TABLE IF EXISTS auth.mfa_recovery_codes;
DROP TABLE IF EXISTS auth.mfa_recovery_code_sets;
DROP TABLE IF EXISTS auth.mfa_factors;
DROP TABLE IF EXISTS auth.mfa_challenges;
DROP TABLE IF EXISTS auth.mfa_amr_claims;
DROP TABLE IF EXISTS auth.instances;
DROP TABLE IF EXISTS auth.identities;
DROP TABLE IF EXISTS auth.flow_state;
DROP TABLE IF EXISTS auth.custom_oauth_providers;
DROP TABLE IF EXISTS auth.audit_log_entries;
DROP FUNCTION IF EXISTS storage.update_updated_at_column();
DROP FUNCTION IF EXISTS storage.search_v2(prefix text, bucket_name text, limits integer, levels integer, start_after text, sort_order text, sort_column text, sort_column_after text);
DROP FUNCTION IF EXISTS storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text);
DROP FUNCTION IF EXISTS storage.search(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text);
DROP FUNCTION IF EXISTS storage.protect_delete();
DROP FUNCTION IF EXISTS storage.operation();
DROP FUNCTION IF EXISTS storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer, start_after text, next_token text, sort_order text);
DROP FUNCTION IF EXISTS storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, next_key_token text, next_upload_token text);
DROP FUNCTION IF EXISTS storage.get_size_by_bucket();
DROP FUNCTION IF EXISTS storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text);
DROP FUNCTION IF EXISTS storage.foldername(name text);
DROP FUNCTION IF EXISTS storage.filename(name text);
DROP FUNCTION IF EXISTS storage.extension(name text);
DROP FUNCTION IF EXISTS storage.enforce_bucket_name_length();
DROP FUNCTION IF EXISTS storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb);
DROP FUNCTION IF EXISTS storage.allow_only_operation(expected_operation text);
DROP FUNCTION IF EXISTS storage.allow_any_operation(expected_operations text[]);
DROP FUNCTION IF EXISTS realtime.wal2json_escape_identifier(name text);
DROP FUNCTION IF EXISTS realtime.topic();
DROP FUNCTION IF EXISTS realtime.to_regrole(role_name text);
DROP FUNCTION IF EXISTS realtime.subscription_check_filters();
DROP FUNCTION IF EXISTS realtime.send_binary(payload bytea, event text, topic text, private boolean);
DROP FUNCTION IF EXISTS realtime.send(payload jsonb, event text, topic text, private boolean);
DROP FUNCTION IF EXISTS realtime.quote_wal2json(entity regclass);
DROP FUNCTION IF EXISTS realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer);
DROP FUNCTION IF EXISTS realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]);
DROP FUNCTION IF EXISTS realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean);
DROP FUNCTION IF EXISTS realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text);
DROP FUNCTION IF EXISTS realtime."cast"(val text, type_ regtype);
DROP FUNCTION IF EXISTS realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]);
DROP FUNCTION IF EXISTS realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text);
DROP FUNCTION IF EXISTS realtime.apply_rls(wal jsonb, max_record_bytes integer);
DROP FUNCTION IF EXISTS public.verify_registration_email_otp(p_email text, p_otp_hash text);
DROP FUNCTION IF EXISTS public.try_newsletter_rate_limit(p_bucket_key text, p_max_attempts integer, p_window_seconds integer);
DROP FUNCTION IF EXISTS public.toggle_blog_post_like(p_post_id uuid, p_user_id uuid);
DROP FUNCTION IF EXISTS public.subscribe_newsletter(p_email text);
DROP FUNCTION IF EXISTS public.set_newsletter_status(p_email text, p_status text);
DROP FUNCTION IF EXISTS public.rls_auto_enable();
DROP FUNCTION IF EXISTS public.reserve_professional_slot(p_professional_id uuid, p_slot_start_at timestamp with time zone);
DROP FUNCTION IF EXISTS public.release_slot_reservation(p_hold_id uuid);
DROP FUNCTION IF EXISTS public.refresh_blog_comment_count();
DROP FUNCTION IF EXISTS public.patch_booking_order_status(p_order_id uuid, p_expected_status text, p_new_status text, p_failure_reason text, p_guest_appointment_id uuid, p_provider_order_id text, p_provider_payment_id text, p_paid_at timestamp with time zone, p_confirmed_at timestamp with time zone);
DROP FUNCTION IF EXISTS public.increment_blog_post_view(p_post_id uuid, p_viewer_key text);
DROP FUNCTION IF EXISTS public.handle_new_user();
DROP FUNCTION IF EXISTS public.get_shared_prescriptions_for_professional_booking(p_guest_appointment_id uuid);
DROP FUNCTION IF EXISTS public.get_registration_settings();
DROP FUNCTION IF EXISTS public.get_professional_prescription_share_counts(p_guest_ids uuid[]);
DROP FUNCTION IF EXISTS public.get_newsletter_status(p_email text);
DROP FUNCTION IF EXISTS public.get_guest_appointment_confirmation(p_id uuid);
DROP FUNCTION IF EXISTS public.get_booking_settings();
DROP FUNCTION IF EXISTS public.finalize_booking_order(p_order_id uuid, p_guest_appointment_id uuid, p_transaction_id text, p_payment_method text);
DROP FUNCTION IF EXISTS public.expire_stale_slot_reservations();
DROP FUNCTION IF EXISTS public.expire_stale_booking_orders();
DROP FUNCTION IF EXISTS public.enforce_prescription_share_limit();
DROP FUNCTION IF EXISTS public.delete_user_account(p_user_id uuid);
DROP FUNCTION IF EXISTS public.create_registration_email_otp(p_email text, p_otp_hash text, p_payload jsonb, p_expires_at timestamp with time zone, p_max_attempts integer);
DROP FUNCTION IF EXISTS public.consume_registration_email_otp(p_email text);
DROP FUNCTION IF EXISTS public.confirm_slot_reservation(p_hold_id uuid, p_guest_appointment_id uuid);
DROP FUNCTION IF EXISTS public.blog_posts_enforce_publish_rules();
DROP FUNCTION IF EXISTS public.blog_comments_enforce_status_rules();
DROP FUNCTION IF EXISTS public.attach_guest_appointment_prescription_shares(p_guest_appointment_id uuid, p_source_ids uuid[]);
DROP FUNCTION IF EXISTS public.admin_notify_on_user_insert();
DROP FUNCTION IF EXISTS public.admin_notify_on_newsletter_change();
DROP FUNCTION IF EXISTS public.admin_notify_on_guest_appointment_insert();
DROP FUNCTION IF EXISTS public.admin_create_professional(p_email text, p_password text, p_name text, p_phone text, p_phone_country_code text, p_name_title text, p_specialization text, p_license_number text, p_bio text, p_years_of_experience integer, p_consultation_fee integer, p_is_verified boolean, p_city text);
DROP FUNCTION IF EXISTS pgbouncer.get_auth(p_usename text);
DROP FUNCTION IF EXISTS graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb);
DROP FUNCTION IF EXISTS extensions.set_graphql_placeholder();
DROP FUNCTION IF EXISTS extensions.pgrst_drop_watch();
DROP FUNCTION IF EXISTS extensions.pgrst_ddl_watch();
DROP FUNCTION IF EXISTS extensions.grant_pg_net_access();
DROP FUNCTION IF EXISTS extensions.grant_pg_graphql_access();
DROP FUNCTION IF EXISTS extensions.grant_pg_cron_access();
DROP FUNCTION IF EXISTS auth.uid();
DROP FUNCTION IF EXISTS auth.role();
DROP FUNCTION IF EXISTS auth.jwt();
DROP FUNCTION IF EXISTS auth.email();
DROP TYPE IF EXISTS storage.buckettype;
DROP TYPE IF EXISTS realtime.wal_rls;
DROP TYPE IF EXISTS realtime.wal_column;
DROP TYPE IF EXISTS realtime.user_defined_filter;
DROP TYPE IF EXISTS realtime.equality_op;
DROP TYPE IF EXISTS realtime.action;
DROP TYPE IF EXISTS auth.one_time_token_type;
DROP TYPE IF EXISTS auth.oauth_response_type;
DROP TYPE IF EXISTS auth.oauth_registration_type;
DROP TYPE IF EXISTS auth.oauth_client_type;
DROP TYPE IF EXISTS auth.oauth_authorization_status;
DROP TYPE IF EXISTS auth.factor_type;
DROP TYPE IF EXISTS auth.factor_status;
DROP TYPE IF EXISTS auth.code_challenge_method;
DROP TYPE IF EXISTS auth.aal_level;
DROP EXTENSION IF EXISTS "uuid-ossp";
DROP EXTENSION IF EXISTS supabase_vault;
DROP EXTENSION IF EXISTS pgcrypto;
DROP EXTENSION IF EXISTS pg_stat_statements;
DROP SCHEMA IF EXISTS vault;
DROP SCHEMA IF EXISTS storage;
DROP SCHEMA IF EXISTS realtime;
DROP SCHEMA IF EXISTS pgbouncer;
DROP SCHEMA IF EXISTS graphql_public;
DROP SCHEMA IF EXISTS graphql;
DROP SCHEMA IF EXISTS extensions;
DROP SCHEMA IF EXISTS auth;
--
-- Name: auth; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA auth;


--
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA extensions;


--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA graphql;


--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA graphql_public;


--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA pgbouncer;


--
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA realtime;


--
-- Name: storage; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA storage;


--
-- Name: vault; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA vault;


--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


--
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


--
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


--
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone',
    'recovery_code'
);


--
-- Name: oauth_authorization_status; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.oauth_authorization_status AS ENUM (
    'pending',
    'approved',
    'denied',
    'expired'
);


--
-- Name: oauth_client_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.oauth_client_type AS ENUM (
    'public',
    'confidential'
);


--
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


--
-- Name: oauth_response_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.oauth_response_type AS ENUM (
    'code'
);


--
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


--
-- Name: action; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


--
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.equality_op AS ENUM (
    'eq',
    'neq',
    'lt',
    'lte',
    'gt',
    'gte',
    'in',
    'like',
    'ilike',
    'is',
    'match',
    'imatch',
    'isdistinct'
);


--
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text,
	negate boolean
);


--
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


--
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


--
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: -
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS',
    'VECTOR'
);


--
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.email() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.email', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email')
  )::text
$$;


--
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.jwt() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select 
    coalesce(
        nullif(current_setting('request.jwt.claim', true), ''),
        nullif(current_setting('request.jwt.claims', true), '')
    )::jsonb
$$;


--
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.role() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.role', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'role')
  )::text
$$;


--
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.uid() RETURNS uuid
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.sub', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
  )::uuid
$$;


--
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.grant_pg_cron_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
BEGIN
  IF EXISTS (
    SELECT
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_cron'
  )
  THEN
    grant usage on schema cron to postgres with grant option;

    alter default privileges in schema cron grant all on tables to postgres with grant option;
    alter default privileges in schema cron grant all on functions to postgres with grant option;
    alter default privileges in schema cron grant all on sequences to postgres with grant option;

    alter default privileges for user supabase_admin in schema cron grant all
        on sequences to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on tables to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on functions to postgres with grant option;

    grant all privileges on all tables in schema cron to postgres with grant option;
    revoke all on table cron.job from postgres;
    grant select on table cron.job to postgres with grant option;
    revoke trigger on cron.job_run_details from postgres;
  END IF;
END;
$$;


--
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.grant_pg_graphql_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $_$
begin
    if not exists (
        select 1
        from pg_catalog.pg_event_trigger_ddl_commands() ev
        join pg_catalog.pg_extension e on ev.objid = e.oid
        where e.extname = 'pg_graphql'
    ) then
        return;
    end if;

    drop function if exists graphql_public.graphql;
    create or replace function graphql_public.graphql(
        "operationName" text default null,
        query text default null,
        variables jsonb default null,
        extensions jsonb default null
    )
        returns jsonb
        language sql
    as $$
        select graphql.resolve(
            query := query,
            variables := coalesce(variables, '{}'),
            "operationName" := "operationName",
            extensions := extensions
        );
    $$;

    -- Attach the wrapper to the extension so DROP EXTENSION cascades to it,
    -- which in turn triggers set_graphql_placeholder to reinstall the "not enabled" stub.
    alter extension pg_graphql add function graphql_public.graphql(text, text, jsonb, jsonb);

    grant usage on schema graphql to postgres, anon, authenticated, service_role;
    grant execute on function graphql.resolve to postgres, anon, authenticated, service_role;
    grant usage on schema graphql to postgres with grant option;
    grant usage on schema graphql_public to postgres with grant option;
end;
$_$;


--
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.grant_pg_net_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_net'
  )
  THEN
    IF NOT EXISTS (
      SELECT 1
      FROM pg_roles
      WHERE rolname = 'supabase_functions_admin'
    )
    THEN
      CREATE USER supabase_functions_admin NOINHERIT CREATEROLE LOGIN NOREPLICATION;
    END IF;

    GRANT USAGE ON SCHEMA net TO supabase_functions_admin, postgres, anon, authenticated, service_role;

    IF EXISTS (
      SELECT FROM pg_extension
      WHERE extname = 'pg_net'
      -- all versions in use on existing projects as of 2025-02-20
      -- version 0.12.0 onwards don't need these applied
      AND extversion IN ('0.2', '0.6', '0.7', '0.7.1', '0.8.0', '0.10.0', '0.11.0')
    ) THEN
      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;

      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;

      REVOKE ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
      REVOKE ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;

      GRANT EXECUTE ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
      GRANT EXECUTE ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
    END IF;
  END IF;
END;
$$;


--
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.pgrst_ddl_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
  LOOP
    IF cmd.command_tag IN (
      'CREATE SCHEMA', 'ALTER SCHEMA'
    , 'CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO', 'ALTER TABLE'
    , 'CREATE FOREIGN TABLE', 'ALTER FOREIGN TABLE'
    , 'CREATE VIEW', 'ALTER VIEW'
    , 'CREATE MATERIALIZED VIEW', 'ALTER MATERIALIZED VIEW'
    , 'CREATE FUNCTION', 'ALTER FUNCTION'
    , 'CREATE TRIGGER'
    , 'CREATE TYPE', 'ALTER TYPE'
    , 'CREATE RULE'
    , 'COMMENT'
    )
    -- don't notify in case of CREATE TEMP table or other objects created on pg_temp
    AND cmd.schema_name is distinct from 'pg_temp'
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


--
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.pgrst_drop_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
DECLARE
  obj record;
BEGIN
  FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
  LOOP
    IF obj.object_type IN (
      'schema'
    , 'table'
    , 'foreign table'
    , 'view'
    , 'materialized view'
    , 'function'
    , 'trigger'
    , 'type'
    , 'rule'
    )
    AND obj.is_temporary IS false -- no pg_temp objects
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


--
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.set_graphql_placeholder() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $_$
    DECLARE
    graphql_is_dropped bool;
    BEGIN
    graphql_is_dropped = (
        SELECT ev.schema_name = 'graphql_public'
        FROM pg_event_trigger_dropped_objects() AS ev
        WHERE ev.schema_name = 'graphql_public'
    );

    IF graphql_is_dropped
    THEN
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language plpgsql
            set search_path to ''
        as $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;
    END IF;

    END;
$_$;


--
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- Name: graphql(text, text, jsonb, jsonb); Type: FUNCTION; Schema: graphql_public; Owner: -
--

CREATE FUNCTION graphql_public.graphql("operationName" text DEFAULT NULL::text, query text DEFAULT NULL::text, variables jsonb DEFAULT NULL::jsonb, extensions jsonb DEFAULT NULL::jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;


--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: -
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
  BEGIN
      RAISE DEBUG 'PgBouncer auth request: %', p_usename;

      RETURN QUERY
      SELECT
          rolname::text,
          CASE WHEN rolvaliduntil < now()
              THEN null
              ELSE rolpassword::text
          END
      FROM pg_authid
      WHERE rolname=$1 and rolcanlogin;
  END;
  $_$;


--
-- Name: admin_create_professional(text, text, text, text, text, text, text, text, text, integer, integer, boolean, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.admin_create_professional(p_email text, p_password text, p_name text, p_phone text DEFAULT NULL::text, p_phone_country_code text DEFAULT NULL::text, p_name_title text DEFAULT NULL::text, p_specialization text DEFAULT NULL::text, p_license_number text DEFAULT NULL::text, p_bio text DEFAULT NULL::text, p_years_of_experience integer DEFAULT NULL::integer, p_consultation_fee integer DEFAULT NULL::integer, p_is_verified boolean DEFAULT false, p_city text DEFAULT NULL::text) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'auth', 'public', 'extensions'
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


--
-- Name: admin_notify_on_guest_appointment_insert(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.admin_notify_on_guest_appointment_insert() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
BEGIN
  INSERT INTO public.admin_notifications (type, title, body, actor_user_id, metadata)
  VALUES (
    'guest.appointment_request',
    'Guest consultation request',
    concat(trim(NEW.first_name), ' ', trim(NEW.last_name), ' — ', to_char(NEW.appointment_date, 'YYYY-MM-DD'), ' ', NEW.appointment_time),
    NEW.created_by,
    jsonb_build_object(
      'guest_appointment_id', NEW.id,
      'email', NEW.email,
      'city', NEW.city,
      'state', NEW.state,
      'category', NEW.category,
      'professional_id', NEW.professional_id
    )
  );
  RETURN NEW;
END;
$$;


--
-- Name: admin_notify_on_newsletter_change(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.admin_notify_on_newsletter_change() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  v_type TEXT;
  v_title TEXT;
  v_body TEXT;
  v_actor UUID := auth.uid();
  v_prev TEXT := CASE WHEN TG_OP = 'UPDATE' THEN OLD.status ELSE NULL END;
BEGIN
  -- actor_user_id FKs public.users; clear it when no app-level row exists for the auth user.
  IF v_actor IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.users WHERE id = v_actor) THEN
    v_actor := NULL;
  END IF;

  IF TG_OP = 'INSERT' THEN
    v_type := 'newsletter.subscribed';
    v_title := 'New newsletter subscription';
    v_body := NEW.email || ' subscribed to the newsletter.';
  ELSIF TG_OP = 'UPDATE' THEN
    IF NEW.status IS NOT DISTINCT FROM OLD.status THEN
      RETURN NEW;
    END IF;
    IF NEW.status = 'unsubscribed' THEN
      v_type := 'newsletter.unsubscribed';
      v_title := 'Newsletter unsubscribe';
      v_body := NEW.email || ' unsubscribed from the newsletter.';
    ELSIF NEW.status = 'resubscribed' THEN
      v_type := 'newsletter.resubscribed';
      v_title := 'Newsletter resubscribe';
      v_body := NEW.email || ' resubscribed to the newsletter.';
    ELSIF NEW.status = 'active' AND OLD.status IN ('unsubscribed', 'resubscribed') THEN
      v_type := 'newsletter.resubscribed';
      v_title := 'Newsletter reactivated';
      v_body := NEW.email || ' was reactivated.';
    ELSE
      RETURN NEW;
    END IF;
  ELSE
    RETURN NEW;
  END IF;

  INSERT INTO public.admin_notifications (type, title, body, actor_user_id, metadata)
  VALUES (
    v_type,
    v_title,
    v_body,
    v_actor,
    jsonb_build_object(
      'subscriber_id', NEW.id,
      'email', NEW.email,
      'status', NEW.status,
      'previous_status', v_prev
    )
  );
  RETURN NEW;
END;
$$;


--
-- Name: admin_notify_on_user_insert(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.admin_notify_on_user_insert() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
BEGIN
  IF NEW.role = 'admin' THEN
    RETURN NEW;
  END IF;
  INSERT INTO public.admin_notifications (type, title, body, actor_user_id, metadata)
  VALUES (
    'user.registered',
    'New user registered',
    concat(NEW.name, ' (', NEW.role, ')'),
    NEW.id,
    jsonb_build_object('user_id', NEW.id, 'email', NEW.email, 'role', NEW.role)
  );
  RETURN NEW;
END;
$$;


--
-- Name: attach_guest_appointment_prescription_shares(uuid, uuid[]); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.attach_guest_appointment_prescription_shares(p_guest_appointment_id uuid, p_source_ids uuid[]) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: blog_comments_enforce_status_rules(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.blog_comments_enforce_status_rules() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  v_role TEXT;
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW.status IS DISTINCT FROM 'pending' THEN
      SELECT role INTO v_role FROM public.users WHERE id = auth.uid();
      IF v_role IS DISTINCT FROM 'admin' THEN
        NEW.status := 'pending';
      END IF;
    END IF;
    RETURN NEW;
  END IF;

  IF TG_OP = 'UPDATE' AND OLD.status IS DISTINCT FROM NEW.status THEN
    SELECT role INTO v_role FROM public.users WHERE id = auth.uid();
    IF v_role IS DISTINCT FROM 'admin' THEN
      RAISE EXCEPTION 'Only admins can approve or reject comments.';
    END IF;
  END IF;

  RETURN NEW;
END;
$$;


--
-- Name: blog_posts_enforce_publish_rules(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.blog_posts_enforce_publish_rules() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  v_role TEXT;
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW.status = 'published' OR NEW.published_at IS NOT NULL THEN
      SELECT role INTO v_role FROM public.users WHERE id = auth.uid();
      IF v_role IS DISTINCT FROM 'admin' THEN
        RAISE EXCEPTION 'Only admins can publish blog posts.';
      END IF;
    END IF;
    IF NEW.status = 'published' AND NEW.published_at IS NULL THEN
      NEW.published_at := NOW();
    END IF;
    IF NEW.status IN ('draft', 'pending_review') THEN
      NEW.published_at := NULL;
    END IF;
    RETURN NEW;
  END IF;

  IF NEW.status IS DISTINCT FROM OLD.status OR NEW.published_at IS DISTINCT FROM OLD.published_at THEN
    IF NEW.status = 'published' OR NEW.published_at IS NOT NULL THEN
      SELECT role INTO v_role FROM public.users WHERE id = auth.uid();
      IF v_role IS DISTINCT FROM 'admin' THEN
        RAISE EXCEPTION 'Only admins can publish blog posts.';
      END IF;
    END IF;
    IF NEW.status = 'published' AND NEW.published_at IS NULL THEN
      NEW.published_at := NOW();
    END IF;
    IF NEW.status IN ('draft', 'pending_review') THEN
      NEW.published_at := NULL;
    END IF;
  END IF;

  RETURN NEW;
END;
$$;


--
-- Name: confirm_slot_reservation(uuid, uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.confirm_slot_reservation(p_hold_id uuid, p_guest_appointment_id uuid) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: consume_registration_email_otp(text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.consume_registration_email_otp(p_email text) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: create_registration_email_otp(text, text, jsonb, timestamp with time zone, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.create_registration_email_otp(p_email text, p_otp_hash text, p_payload jsonb, p_expires_at timestamp with time zone, p_max_attempts integer DEFAULT 5) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: delete_user_account(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.delete_user_account(p_user_id uuid) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'auth', 'public'
    AS $$
DECLARE
  v_caller_role TEXT;
BEGIN
  IF p_user_id IS NULL THEN
    RAISE EXCEPTION 'User id is required' USING ERRCODE = '22023';
  END IF;

  IF auth.uid() IS NULL THEN
    RAISE EXCEPTION 'Not authenticated' USING ERRCODE = '42501';
  END IF;

  IF auth.uid() = p_user_id THEN
    RAISE EXCEPTION 'You cannot delete your own account' USING ERRCODE = '42501';
  END IF;

  SELECT role INTO v_caller_role FROM public.users WHERE id = auth.uid();
  IF v_caller_role IS DISTINCT FROM 'admin' THEN
    RAISE EXCEPTION 'Admin access required' USING ERRCODE = '42501';
  END IF;

  DELETE FROM auth.users WHERE id = p_user_id;

  IF NOT FOUND THEN
    DELETE FROM public.users WHERE id = p_user_id;
  END IF;
END;
$$;


--
-- Name: enforce_prescription_share_limit(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.enforce_prescription_share_limit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF (SELECT COUNT(*) FROM public.guest_appointment_prescription_shares
      WHERE guest_appointment_id = NEW.guest_appointment_id) >= 5 THEN
    RAISE EXCEPTION 'Maximum 5 prescriptions can be shared per booking';
  END IF;
  RETURN NEW;
END;
$$;


--
-- Name: expire_stale_booking_orders(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.expire_stale_booking_orders() RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: expire_stale_slot_reservations(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.expire_stale_slot_reservations() RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: finalize_booking_order(uuid, uuid, text, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.finalize_booking_order(p_order_id uuid, p_guest_appointment_id uuid, p_transaction_id text DEFAULT NULL::text, p_payment_method text DEFAULT 'mock'::text) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: get_booking_settings(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_booking_settings() RETURNS jsonb
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  SELECT COALESCE(
    (SELECT value FROM public.app_settings WHERE key = 'booking'),
    '{"slot_hold_minutes": 10, "meeting_duration_minutes": 60, "booking_advance_weeks": 2}'::jsonb
  );
$$;


--
-- Name: get_guest_appointment_confirmation(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_guest_appointment_confirmation(p_id uuid) RETURNS json
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  SELECT json_build_object(
    'id', g.id,
    'category', g.category,
    'appointment_date', g.appointment_date,
    'appointment_time', g.appointment_time,
    'professional_id', g.professional_id
  )
  FROM public.guest_appointments g
  WHERE g.id = p_id
  LIMIT 1;
$$;


--
-- Name: get_newsletter_status(text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_newsletter_status(p_email text) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  v_status TEXT;
BEGIN
  IF p_email IS NULL OR length(trim(p_email)) = 0 THEN
    RETURN NULL;
  END IF;
  SELECT status
    INTO v_status
    FROM public.newsletter_subscribers
   WHERE lower(email) = lower(trim(p_email))
   LIMIT 1;
  RETURN v_status;
END;
$$;


--
-- Name: get_professional_prescription_share_counts(uuid[]); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_professional_prescription_share_counts(p_guest_ids uuid[] DEFAULT NULL::uuid[]) RETURNS jsonb
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: get_registration_settings(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_registration_settings() RETURNS jsonb
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  SELECT COALESCE(
    (SELECT value FROM public.app_settings WHERE key = 'registration'),
    '{"email_otp_enabled": false, "otp_max_attempts": 5, "resend_cooldown_seconds": 60}'::jsonb
  );
$$;


--
-- Name: get_shared_prescriptions_for_professional_booking(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_shared_prescriptions_for_professional_booking(p_guest_appointment_id uuid) RETURNS jsonb
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: handle_new_user(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.handle_new_user() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
begin
  insert into public.users (
    id,
    name,
    email,
    role,
    created_at,
    updated_at
  )
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'name','User'),
    new.email,
    coalesce(new.raw_user_meta_data->>'role','client'),
    now(),
    now()
  )
  on conflict (id) do nothing;

  return new;
end;
$$;


--
-- Name: increment_blog_post_view(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.increment_blog_post_view(p_post_id uuid, p_viewer_key text) RETURNS bigint
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  v_inserted BOOLEAN := FALSE;
  v_count BIGINT;
BEGIN
  IF p_viewer_key IS NULL OR length(trim(p_viewer_key)) < 8 THEN
    SELECT view_count INTO v_count FROM public.blog_posts WHERE id = p_post_id AND status = 'published';
    RETURN COALESCE(v_count, 0);
  END IF;

  INSERT INTO public.blog_post_views (post_id, viewer_key)
  VALUES (p_post_id, p_viewer_key)
  ON CONFLICT (post_id, viewer_key) DO NOTHING;

  GET DIAGNOSTICS v_inserted = ROW_COUNT;
  IF v_inserted THEN
    UPDATE public.blog_posts
       SET view_count = view_count + 1
     WHERE id = p_post_id AND status = 'published';
  END IF;

  SELECT view_count INTO v_count FROM public.blog_posts WHERE id = p_post_id AND status = 'published';
  RETURN COALESCE(v_count, 0);
END;
$$;


--
-- Name: patch_booking_order_status(uuid, text, text, text, uuid, text, text, timestamp with time zone, timestamp with time zone); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.patch_booking_order_status(p_order_id uuid, p_expected_status text, p_new_status text, p_failure_reason text DEFAULT NULL::text, p_guest_appointment_id uuid DEFAULT NULL::uuid, p_provider_order_id text DEFAULT NULL::text, p_provider_payment_id text DEFAULT NULL::text, p_paid_at timestamp with time zone DEFAULT NULL::timestamp with time zone, p_confirmed_at timestamp with time zone DEFAULT NULL::timestamp with time zone) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: refresh_blog_comment_count(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.refresh_blog_comment_count() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  v_post_id UUID;
BEGIN
  v_post_id := COALESCE(NEW.post_id, OLD.post_id);
  UPDATE public.blog_posts
     SET comment_count = (
       SELECT COUNT(*)::BIGINT FROM public.blog_comments
       WHERE post_id = v_post_id AND deleted_at IS NULL AND status = 'approved'
     )
   WHERE id = v_post_id;
  RETURN COALESCE(NEW, OLD);
END;
$$;


--
-- Name: release_slot_reservation(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.release_slot_reservation(p_hold_id uuid) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: reserve_professional_slot(uuid, timestamp with time zone); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.reserve_professional_slot(p_professional_id uuid, p_slot_start_at timestamp with time zone) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: rls_auto_enable(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.rls_auto_enable() RETURNS event_trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN
    SELECT *
    FROM pg_event_trigger_ddl_commands()
    WHERE command_tag IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
      AND object_type IN ('table','partitioned table')
  LOOP
     IF cmd.schema_name IS NOT NULL AND cmd.schema_name IN ('public') AND cmd.schema_name NOT IN ('pg_catalog','information_schema') AND cmd.schema_name NOT LIKE 'pg_toast%' AND cmd.schema_name NOT LIKE 'pg_temp%' THEN
      BEGIN
        EXECUTE format('alter table if exists %s enable row level security', cmd.object_identity);
        RAISE LOG 'rls_auto_enable: enabled RLS on %', cmd.object_identity;
      EXCEPTION
        WHEN OTHERS THEN
          RAISE LOG 'rls_auto_enable: failed to enable RLS on %', cmd.object_identity;
      END;
     ELSE
        RAISE LOG 'rls_auto_enable: skip % (either system schema or not in enforced list: %.)', cmd.object_identity, cmd.schema_name;
     END IF;
  END LOOP;
END;
$$;


--
-- Name: set_newsletter_status(text, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.set_newsletter_status(p_email text, p_status text) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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

  UPDATE public.newsletter_subscribers
     SET status = p_status
   WHERE lower(email) = lower(trim(p_email));

  GET DIAGNOSTICS affected = ROW_COUNT;
  RETURN affected;
END;
$$;


--
-- Name: subscribe_newsletter(text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.subscribe_newsletter(p_email text) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $_$
DECLARE
  v_normalized TEXT;
  v_existing_status TEXT;
BEGIN
  v_normalized := lower(trim(coalesce(p_email, '')));

  IF length(v_normalized) = 0 OR length(v_normalized) > 320 THEN
    RAISE EXCEPTION 'Invalid email' USING ERRCODE = '22023';
  END IF;
  IF v_normalized !~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' THEN
    RAISE EXCEPTION 'Invalid email' USING ERRCODE = '22023';
  END IF;

  SELECT status
    INTO v_existing_status
    FROM public.newsletter_subscribers
   WHERE lower(email) = v_normalized
   LIMIT 1;

  IF v_existing_status IN ('active', 'resubscribed') THEN
    RETURN 'already_active';
  ELSIF v_existing_status = 'unsubscribed' THEN
    UPDATE public.newsletter_subscribers
       SET status = 'resubscribed',
           subscribed_at = NOW()
     WHERE lower(email) = v_normalized;
    RETURN 'resubscribed';
  ELSE
    INSERT INTO public.newsletter_subscribers (email, status, subscribed_at)
    VALUES (v_normalized, 'active', NOW());
    RETURN 'subscribed';
  END IF;
END;
$_$;


--
-- Name: toggle_blog_post_like(uuid, uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.toggle_blog_post_like(p_post_id uuid, p_user_id uuid) RETURNS json
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  v_liked BOOLEAN := FALSE;
  v_count BIGINT;
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM public.users u
    WHERE u.id = p_user_id AND u.role IN ('client', 'professional')
  ) THEN
    RAISE EXCEPTION 'Only patients and consultants can like posts.';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.blog_posts WHERE id = p_post_id AND status = 'published') THEN
    RAISE EXCEPTION 'Post not found or not published.';
  END IF;

  IF EXISTS (SELECT 1 FROM public.blog_post_likes WHERE post_id = p_post_id AND user_id = p_user_id) THEN
    DELETE FROM public.blog_post_likes WHERE post_id = p_post_id AND user_id = p_user_id;
    UPDATE public.blog_posts SET like_count = GREATEST(like_count - 1, 0) WHERE id = p_post_id;
    v_liked := FALSE;
  ELSE
    INSERT INTO public.blog_post_likes (post_id, user_id) VALUES (p_post_id, p_user_id);
    UPDATE public.blog_posts SET like_count = like_count + 1 WHERE id = p_post_id;
    v_liked := TRUE;
  END IF;

  SELECT like_count INTO v_count FROM public.blog_posts WHERE id = p_post_id;
  RETURN json_build_object('liked', v_liked, 'likeCount', COALESCE(v_count, 0));
END;
$$;


--
-- Name: try_newsletter_rate_limit(text, integer, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.try_newsletter_rate_limit(p_bucket_key text, p_max_attempts integer, p_window_seconds integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  v_count INT;
  v_window_start TIMESTAMPTZ;
  v_now TIMESTAMPTZ := NOW();
BEGIN
  IF p_bucket_key IS NULL OR length(trim(p_bucket_key)) = 0 THEN
    RETURN FALSE;
  END IF;
  IF p_max_attempts IS NULL OR p_max_attempts < 1 OR p_window_seconds IS NULL OR p_window_seconds < 1 THEN
    RAISE EXCEPTION 'Invalid rate limit parameters' USING ERRCODE = '22023';
  END IF;

  SELECT attempt_count, window_start
    INTO v_count, v_window_start
    FROM public.newsletter_rate_limits
   WHERE bucket_key = p_bucket_key
   FOR UPDATE;

  IF NOT FOUND THEN
    INSERT INTO public.newsletter_rate_limits (bucket_key, attempt_count, window_start)
    VALUES (p_bucket_key, 1, v_now);
    RETURN TRUE;
  END IF;

  IF v_window_start + (p_window_seconds || ' seconds')::INTERVAL <= v_now THEN
    UPDATE public.newsletter_rate_limits
       SET attempt_count = 1,
           window_start = v_now
     WHERE bucket_key = p_bucket_key;
    RETURN TRUE;
  END IF;

  IF v_count >= p_max_attempts THEN
    RETURN FALSE;
  END IF;

  UPDATE public.newsletter_rate_limits
     SET attempt_count = attempt_count + 1
   WHERE bucket_key = p_bucket_key;

  RETURN TRUE;
END;
$$;


--
-- Name: verify_registration_email_otp(text, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.verify_registration_email_otp(p_email text, p_otp_hash text) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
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


--
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer DEFAULT (1024 * 1024)) RETURNS SETOF realtime.wal_rls
    LANGUAGE plpgsql
    AS $$
declare
    -- Regclass of the table e.g. public.notes
    entity_ regclass = (quote_ident(wal ->> 'schema') || '.' || quote_ident(wal ->> 'table'))::regclass;

    -- I, U, D, T: insert, update ...
    action realtime.action = (
        case wal ->> 'action'
            when 'I' then 'INSERT'
            when 'U' then 'UPDATE'
            when 'D' then 'DELETE'
            else 'ERROR'
        end
    );

    -- Is row level security enabled for the table
    is_rls_enabled bool = relrowsecurity from pg_class where oid = entity_;

    subscriptions realtime.subscription[] = array_agg(subs)
        from
            realtime.subscription subs
        where
            subs.entity = entity_
            -- Filter by action early - only get subscriptions interested in this action
            -- action_filter column can be: '*' (all), 'INSERT', 'UPDATE', or 'DELETE'
            and (subs.action_filter = '*' or subs.action_filter = action::text);

    -- Subscription vars
    working_role regrole;
    working_selected_columns text[];
    claimed_role regrole;
    claims jsonb;

    subscription_id uuid;
    subscription_has_access bool;
    visible_to_subscription_ids uuid[] = '{}';

    -- structured info for wal's columns
    columns realtime.wal_column[];
    -- previous identity values for update/delete
    old_columns realtime.wal_column[];

    error_record_exceeds_max_size boolean = octet_length(wal::text) > max_record_bytes;

    -- Primary jsonb output for record
    output jsonb;

    -- Loop record for iterating unique roles (outer loop)
    role_record record;
    -- Loop record for iterating unique selected_columns within a role (inner loop)
    cols_record record;
    -- Subscription ids visible at the role level (before fanning out by selected_columns)
    visible_role_sub_ids uuid[] = '{}';

begin
    perform set_config('role', null, true);

    columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'columns') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    old_columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'identity') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    for role_record in
        select claims_role
        from (select distinct claims_role from unnest(subscriptions)) t
        order by claims_role::text
    loop
        working_role := role_record.claims_role;

        -- Update `is_selectable` for columns and old_columns (once per role)
        columns =
            array_agg(
                (
                    c.name,
                    c.type_name,
                    c.type_oid,
                    c.value,
                    c.is_pkey,
                    pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                )::realtime.wal_column
            )
            from
                unnest(columns) c;

        old_columns =
                array_agg(
                    (
                        c.name,
                        c.type_name,
                        c.type_oid,
                        c.value,
                        c.is_pkey,
                        pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                    )::realtime.wal_column
                )
                from
                    unnest(old_columns) c;

        if action <> 'DELETE' and count(1) = 0 from unnest(columns) c where c.is_pkey then
            -- Fan out 400 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 400: Bad Request, no primary key']
                )::realtime.wal_rls;
            end loop;

        -- The claims role does not have SELECT permission to the primary key of entity
        elsif action <> 'DELETE' and sum(c.is_selectable::int) <> count(1) from unnest(columns) c where c.is_pkey then
            -- Fan out 401 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 401: Unauthorized']
                )::realtime.wal_rls;
            end loop;

        else
            -- Create the prepared statement (once per role)
            if is_rls_enabled and action <> 'DELETE' then
                if (select 1 from pg_prepared_statements where name = 'walrus_rls_stmt' limit 1) > 0 then
                    deallocate walrus_rls_stmt;
                end if;
                execute realtime.build_prepared_statement_sql('walrus_rls_stmt', entity_, columns);
            end if;

            -- Collect all visible subscription IDs for this role (filter check + RLS check)
            visible_role_sub_ids = '{}';

            for subscription_id, claims in (
                    select
                        subs.subscription_id,
                        subs.claims
                    from
                        unnest(subscriptions) subs
                    where
                        subs.entity = entity_
                        and subs.claims_role = working_role
                        and (
                            realtime.is_visible_through_filters(columns, subs.filters)
                            or (
                              action = 'DELETE'
                              and realtime.is_visible_through_filters(old_columns, subs.filters)
                            )
                        )
            ) loop

                if not is_rls_enabled or action = 'DELETE' then
                    visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                else
                    -- Check if RLS allows the role to see the record
                    perform
                        -- Trim leading and trailing quotes from working_role because set_config
                        -- doesn't recognize the role as valid if they are included
                        set_config('role', trim(both '"' from working_role::text), true),
                        set_config('request.jwt.claims', claims::text, true);

                    execute 'execute walrus_rls_stmt' into subscription_has_access;

                    -- Reset the role on every FOR..LOOP batch execution.
                    -- The first batch of 10 rows is pre-fetched using the current connection role (PG internal behaviour)
                    -- then we have to reset it again otherwise it would use the role defined in the `set_config` above
                    -- to fetch the remaining rows when rows>10, which could be a user-defined role that lacks execution grants.
                    -- The flow is:
                    --   1. run batch with conn role
                    --   2. set_config working_role
                    --   3. execute walrus
                    --   4. reset role (revert)
                    --   5. repeat
                    perform set_config('role', null, true);

                    if subscription_has_access then
                        visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                    end if;
                end if;
            end loop;

            perform set_config('role', null, true);

            -- Inner loop: per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;

                output = jsonb_build_object(
                    'schema', wal ->> 'schema',
                    'table', wal ->> 'table',
                    'type', action,
                    'commit_timestamp', to_char(
                        ((wal ->> 'timestamp')::timestamptz at time zone 'utc'),
                        'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'
                    ),
                    'columns', (
                        select
                            jsonb_agg(
                                jsonb_build_object(
                                    'name', pa.attname,
                                    'type', pt.typname
                                )
                                order by pa.attnum asc
                            )
                        from
                            pg_attribute pa
                            join pg_type pt
                                on pa.atttypid = pt.oid
                            left join (
                                select unnest(conkey) as pkey_attnum
                                from pg_constraint
                                where conrelid = entity_ and contype = 'p'
                            ) pk on pk.pkey_attnum = pa.attnum
                        where
                            attrelid = entity_
                            and attnum > 0
                            and pg_catalog.has_column_privilege(working_role, entity_, pa.attname, 'SELECT')
                            and (working_selected_columns is null or pa.attname = any(working_selected_columns) or pk.pkey_attnum is not null)
                    )
                )
                -- Add "record" key for insert and update
                || case
                    when action in ('INSERT', 'UPDATE') then
                        jsonb_build_object(
                            'record',
                            (
                                select
                                    jsonb_object_agg(
                                        -- if unchanged toast, get column name and value from old record
                                        coalesce((c).name, (oc).name),
                                        case
                                            when (c).name is null then (oc).value
                                            else (c).value
                                        end
                                    )
                                from
                                    unnest(columns) c
                                    full outer join unnest(old_columns) oc
                                        on (c).name = (oc).name
                                where
                                    coalesce((c).is_selectable, (oc).is_selectable)
                                    and (working_selected_columns is null or coalesce((c).name, (oc).name) = any(working_selected_columns) or coalesce((c).is_pkey, (oc).is_pkey))
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                            )
                        )
                    else '{}'::jsonb
                end
                -- Add "old_record" key for update and delete
                || case
                    when action = 'UPDATE' then
                        jsonb_build_object(
                                'old_record',
                                (
                                    select jsonb_object_agg((c).name, (c).value)
                                    from unnest(old_columns) c
                                    where
                                        (c).is_selectable
                                        and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                        and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                )
                            )
                    when action = 'DELETE' then
                        jsonb_build_object(
                            'old_record',
                            (
                                select jsonb_object_agg((c).name, (c).value)
                                from unnest(old_columns) c
                                where
                                    (c).is_selectable
                                    and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                    and ( not is_rls_enabled or (c).is_pkey ) -- if RLS enabled, we can't secure deletes so filter to pkey
                            )
                        )
                    else '{}'::jsonb
                end;

                -- Filter visible_role_sub_ids to those matching the current selected_columns group
                visible_to_subscription_ids = coalesce(
                    (
                        select array_agg(s.subscription_id)
                        from unnest(subscriptions) s
                        where s.claims_role = working_role
                          and (s.selected_columns is not distinct from working_selected_columns)
                          and s.subscription_id = any(visible_role_sub_ids)
                    ),
                    '{}'::uuid[]
                );

                return next (
                    output,
                    is_rls_enabled,
                    visible_to_subscription_ids,
                    case
                        when error_record_exceeds_max_size then array['Error 413: Payload Too Large']
                        else '{}'
                    end
                )::realtime.wal_rls;
            end loop;

        end if;
    end loop;

    perform set_config('role', null, true);
end;
$$;


--
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text DEFAULT 'ROW'::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Declare a variable to hold the JSONB representation of the row
    row_data jsonb := '{}'::jsonb;
BEGIN
    IF level = 'STATEMENT' THEN
        RAISE EXCEPTION 'function can only be triggered for each row, not for each statement';
    END IF;
    -- Check the operation type and handle accordingly
    IF operation = 'INSERT' OR operation = 'UPDATE' OR operation = 'DELETE' THEN
        row_data := jsonb_build_object('old_record', OLD, 'record', NEW, 'operation', operation, 'table', table_name, 'schema', table_schema);
        PERFORM realtime.send (row_data, event_name, topic_name);
    ELSE
        RAISE EXCEPTION 'Unexpected operation type: %', operation;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Failed to process the row: %', SQLERRM;
END;

$$;


--
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) RETURNS text
    LANGUAGE sql
    AS $$
      /*
      Builds a sql string that, if executed, creates a prepared statement to
      tests retrive a row from *entity* by its primary key columns.
      Example
          select realtime.build_prepared_statement_sql('public.notes', '{"id"}'::text[], '{"bigint"}'::text[])
      */
          select
      'prepare ' || prepared_statement_name || ' as
          select
              exists(
                  select
                      1
                  from
                      ' || entity || '
                  where
                      ' || string_agg(quote_ident(pkc.name) || '=' || quote_nullable(pkc.value #>> '{}') , ' and ') || '
              )'
          from
              unnest(columns) pkc
          where
              pkc.is_pkey
          group by
              entity
      $$;


--
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime."cast"(val text, type_ regtype) RETURNS jsonb
    LANGUAGE plpgsql IMMUTABLE
    AS $$
declare
  res jsonb;
begin
  if type_::text = 'bytea' then
    return to_jsonb(val);
  end if;
  execute format('select to_jsonb(%L::'|| type_::text || ')', val) into res;
  return res;
end
$$;


--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) RETURNS boolean
    LANGUAGE plpgsql IMMUTABLE
    AS $$
/*
Casts *val_1* and *val_2* as type *type_* and check the *op* condition for truthiness
*/
declare
    op_symbol text = (
        case
            when op = 'eq' then '='
            when op = 'neq' then '!='
            when op = 'lt' then '<'
            when op = 'lte' then '<='
            when op = 'gt' then '>'
            when op = 'gte' then '>='
            when op = 'in' then '= any'
            else 'UNKNOWN OP'
        end
    );
    res boolean;
begin
    execute format(
        'select %L::'|| type_::text || ' ' || op_symbol
        || ' ( %L::'
        || (
            case
                when op = 'in' then type_::text || '[]'
                else type_::text end
        )
        || ')', val_1, val_2) into res;
    return res;
end;
$$;


--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) RETURNS boolean
    LANGUAGE plpgsql STABLE
    AS $$
declare
    op_symbol text;
    res boolean;
begin
    -- IS DISTINCT FROM / IS NOT DISTINCT FROM: infix, both sides typed literals
    if op = 'isdistinct' then
        execute format(
            'select %L::%s %s %L::%s',
            val_1,
            type_::text,
            case when negate then 'IS NOT DISTINCT FROM' else 'IS DISTINCT FROM' end,
            val_2,
            type_::text
        ) into res;
        return res;
    end if;

    -- IS requires a keyword RHS (NULL, TRUE, FALSE, UNKNOWN), not a typed literal
    if op = 'is' then
        if val_2 not in ('null', 'true', 'false', 'unknown') then
            raise exception 'invalid value for is filter: must be null, true, false, or unknown';
        end if;
        execute format(
            'select %L::%s %s %s',
            val_1,
            type_::text,
            case when negate then 'IS NOT' else 'IS' end,
            upper(val_2)
        ) into res;
        return res;
    end if;

    op_symbol = case
        when op = 'eq'    then '='
        when op = 'neq'   then '!='
        when op = 'lt'    then '<'
        when op = 'lte'   then '<='
        when op = 'gt'    then '>'
        when op = 'gte'   then '>='
        when op = 'in'    then '= any'
        when op = 'like'   then 'LIKE'
        when op = 'ilike'  then 'ILIKE'
        when op = 'match'  then '~'
        when op = 'imatch' then '~*'
        else null
    end;

    if op_symbol is null then
        raise exception 'unsupported equality operator: %', op::text;
    end if;

    execute format(
        'select %L::%s %s (%L::%s)',
        val_1,
        type_::text,
        op_symbol,
        val_2,
        case when op = 'in' then type_::text || '[]' else type_::text end
    ) into res;

    return case when negate then not res else res end;
end;
$$;


--
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
    select
        filters is null
        or array_length(filters, 1) is null
        or coalesce(
            count(col.name) = count(1)
            and sum(
                realtime.check_equality_op(
                    op:=f.op,
                    type_:=coalesce(col.type_oid::regtype, col.type_name::regtype),
                    val_1:=col.value #>> '{}',
                    val_2:=f.value,
                    negate:=coalesce(f.negate, false)
                )::int
            ) filter (where col.name is not null) = count(col.name),
            false
        )
    from
        unnest(filters) f
        left join unnest(columns) col
            on f.column_name = col.name;
$$;


--
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS TABLE(wal jsonb, is_rls_enabled boolean, subscription_ids uuid[], errors text[], slot_changes_count bigint)
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
  WITH pub AS (
    SELECT
      concat_ws(
        ',',
        CASE WHEN bool_or(pubinsert) THEN 'insert' ELSE NULL END,
        CASE WHEN bool_or(pubupdate) THEN 'update' ELSE NULL END,
        CASE WHEN bool_or(pubdelete) THEN 'delete' ELSE NULL END
      ) AS w2j_actions,
      coalesce(
        string_agg(
          realtime.quote_wal2json(format('%I.%I', schemaname, tablename)::regclass),
          ','
        ) filter (WHERE ppt.tablename IS NOT NULL),
        ''
      ) AS w2j_add_tables
    FROM pg_publication pp
    LEFT JOIN pg_publication_tables ppt ON pp.pubname = ppt.pubname
    WHERE pp.pubname = publication
    GROUP BY pp.pubname
    LIMIT 1
  ),
  -- MATERIALIZED ensures pg_logical_slot_get_changes is called exactly once
  w2j AS MATERIALIZED (
    SELECT x.*, pub.w2j_add_tables
    FROM pub,
         pg_logical_slot_get_changes(
           slot_name, null, max_changes,
           'include-pk', 'true',
           'include-transaction', 'false',
           'include-timestamp', 'true',
           'include-type-oids', 'true',
           'format-version', '2',
           'actions', pub.w2j_actions,
           'add-tables', pub.w2j_add_tables
         ) x
  ),
  slot_count AS (
    SELECT count(*)::bigint AS cnt
    FROM w2j
    WHERE w2j.w2j_add_tables <> ''
  ),
  rls_filtered AS (
    SELECT xyz.wal, xyz.is_rls_enabled, xyz.subscription_ids, xyz.errors
    FROM w2j,
         realtime.apply_rls(
           wal := w2j.data::jsonb,
           max_record_bytes := max_record_bytes
         ) xyz(wal, is_rls_enabled, subscription_ids, errors)
    WHERE w2j.w2j_add_tables <> ''
      AND xyz.subscription_ids[1] IS NOT NULL
  )
  SELECT rf.wal, rf.is_rls_enabled, rf.subscription_ids, rf.errors, sc.cnt
  FROM rls_filtered rf, slot_count sc

  UNION ALL

  SELECT null, null, null, null, sc.cnt
  FROM slot_count sc
  WHERE NOT EXISTS (SELECT 1 FROM rls_filtered)
$$;


--
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.quote_wal2json(entity regclass) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  SELECT
    realtime.wal2json_escape_identifier(nsp.nspname::text)
    || '.'
    || realtime.wal2json_escape_identifier(pc.relname::text)
  FROM pg_class pc
  JOIN pg_namespace nsp ON pc.relnamespace = nsp.oid
  WHERE pc.oid = entity
$$;


--
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
  final_payload jsonb;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    -- Check if payload has an 'id' key, if not, add the generated UUID
    IF payload ? 'id' THEN
      final_payload := payload;
    ELSE
      final_payload := jsonb_set(payload, '{id}', to_jsonb(generated_id));
    END IF;

    -- Set the topic configuration
    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, payload, event, topic, private, extension)
    VALUES (generated_id, final_payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


--
-- Name: send_binary(bytea, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, binary_payload, event, topic, private, extension)
    VALUES (generated_id, payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


--
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.subscription_check_filters() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
declare
    col_names text[] = coalesce(
            array_agg(a.attname order by a.attnum),
            '{}'::text[]
        )
        from
            pg_catalog.pg_attribute a
        where
            a.attrelid = new.entity
            and a.attnum > 0
            and not a.attisdropped
            and pg_catalog.has_column_privilege(
                (new.claims ->> 'role'),
                a.attrelid,
                a.attnum,
                'SELECT'
            );
    filter realtime.user_defined_filter;
    col_type regtype;
    in_val jsonb;
    selected_col text;
begin
    for filter in select * from unnest(new.filters) loop
        if not filter.column_name = any(col_names) then
            raise exception 'invalid column for filter %', filter.column_name;
        end if;

        col_type = (
            select atttypid::regtype
            from pg_catalog.pg_attribute
            where attrelid = new.entity
                  and attname = filter.column_name
        );
        if col_type is null then
            raise exception 'failed to lookup type for column %', filter.column_name;
        end if;

        if filter.op = 'in'::realtime.equality_op then
            in_val = realtime.cast(filter.value, (col_type::text || '[]')::regtype);
            if coalesce(jsonb_array_length(in_val), 0) > 100 then
                raise exception 'too many values for `in` filter. Maximum 100';
            end if;
        elsif filter.op = 'is'::realtime.equality_op then
            -- `is` requires a keyword RHS rather than a typed literal
            if filter.value not in ('null', 'true', 'false', 'unknown') then
                raise exception 'invalid value for is filter: must be null, true, false, or unknown';
            end if;
            -- IS NULL works for any type, but IS TRUE/FALSE/UNKNOWN require a boolean
            -- operand. Reject the non-null keywords on non-boolean columns here so they
            -- don't abort apply_rls at WAL time.
            if filter.value <> 'null' and col_type <> 'boolean'::regtype then
                raise exception 'is % filter requires a boolean column, got %', filter.value, col_type::text;
            end if;
        elsif filter.op in ('like'::realtime.equality_op, 'ilike'::realtime.equality_op) then
            -- like/ilike apply the text pattern operator (~~); reject column types that
            -- have no such operator instead of failing at WAL time
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = '~~' and oprleft = col_type
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
        elsif filter.op in ('match'::realtime.equality_op, 'imatch'::realtime.equality_op) then
            -- match/imatch apply the regex operators ~ / ~*; reject column types that have
            -- no such operator (e.g. integer) instead of failing at WAL time, mirroring the
            -- like/ilike guard above.
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = case when filter.op = 'imatch'::realtime.equality_op then '~*' else '~' end
                  and oprleft = col_type
                  and oprright = col_type
                  and oprresult = 'boolean'::regtype
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
            -- validate the regex eagerly so a bad pattern is rejected here, not inside
            -- apply_rls where it would abort the WAL stream for the entity
            begin
                perform '' ~ filter.value;
            exception when others then
                raise exception 'invalid regular expression for % filter: %', filter.op::text, sqlerrm;
            end;
        else
            -- eq/neq/lt/lte/gt/gte: value must be coercable to the type
            perform realtime.cast(filter.value, col_type);
        end if;
    end loop;

    if new.selected_columns is not null then
        for selected_col in select * from unnest(new.selected_columns) loop
            if not selected_col = any(col_names) then
                raise exception 'invalid column for select %', selected_col;
            end if;
        end loop;
    end if;

    -- Apply consistent order to filters so the unique constraint can't be tricked by a
    -- different filter order. negate is part of the sort key.
    new.filters = coalesce(
        array_agg(f order by f.column_name, f.op, f.value, f.negate),
        '{}'
    ) from unnest(new.filters) f;

    -- Normalize selected_columns order so ARRAY['a','b'] and ARRAY['b','a'] are treated
    -- as the same subscription group in apply_rls. Preserve an empty array as '{}'
    -- ("primary keys only") so it stays distinct from NULL ("all columns"); array_agg
    -- over an empty set would otherwise collapse '{}' back to NULL.
    if new.selected_columns is not null then
        new.selected_columns = coalesce(
            (
                select array_agg(c order by c)
                from unnest(new.selected_columns) c
            ),
            '{}'::text[]
        );
    end if;

    return new;
end;
$$;


--
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


--
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


--
-- Name: wal2json_escape_identifier(text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.wal2json_escape_identifier(name text) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  -- Prefix `\`, `,`, `.`, and any whitespace with `\`
  SELECT regexp_replace(name, '([\\,.[:space:]])', '\\\1', 'g')
$$;


--
-- Name: allow_any_operation(text[]); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.allow_any_operation(expected_operations text[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT CASE
      WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
      ELSE raw_operation
    END AS current_operation
    FROM current_operation
  )
  SELECT EXISTS (
    SELECT 1
    FROM normalized n
    CROSS JOIN LATERAL unnest(expected_operations) AS expected_operation
    WHERE expected_operation IS NOT NULL
      AND expected_operation <> ''
      AND n.current_operation = CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END
  );
$$;


--
-- Name: allow_only_operation(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.allow_only_operation(expected_operation text) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT
      CASE
        WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
        ELSE raw_operation
      END AS current_operation,
      CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END AS requested_operation
    FROM current_operation
  )
  SELECT CASE
    WHEN requested_operation IS NULL OR requested_operation = '' THEN FALSE
    ELSE COALESCE(current_operation = requested_operation, FALSE)
  END
  FROM normalized;
$$;


--
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO "storage"."objects" ("bucket_id", "name", "owner", "metadata") VALUES (bucketid, name, owner, metadata);
  -- hack to rollback the successful insert
  RAISE sqlstate 'PT200' using
  message = 'ROLLBACK',
  detail = 'rollback successful insert';
END
$$;


--
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.enforce_bucket_name_length() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
    if length(new.name) > 100 then
        raise exception 'bucket name "%" is too long (% characters). Max is 100.', new.name, length(new.name);
    end if;
    return new;
end;
$$;


--
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.extension(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
    _filename text;
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Get the last path segment (the actual filename)
    SELECT _parts[array_length(_parts, 1)] INTO _filename;
    -- Extract extension: reverse, split on '.', then reverse again
    RETURN reverse(split_part(reverse(_filename), '.', 1));
END
$$;


--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    SELECT string_to_array(name, '/') INTO _parts;
    RETURN _parts[array_length(_parts, 1)];
END
$$;


--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Return everything except the last segment
    RETURN _parts[1 : array_length(_parts,1) - 1];
END
$$;


--
-- Name: get_common_prefix(text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
SELECT CASE
    WHEN position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)) > 0
    THEN left(p_key, length(p_prefix) + position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)))
    ELSE NULL
END;
$$;


--
-- Name: get_size_by_bucket(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.get_size_by_bucket() RETURNS TABLE(size bigint, bucket_id text)
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    return query
        select sum((metadata->>'size')::bigint)::bigint as size, obj.bucket_id
        from "storage".objects as obj
        group by obj.bucket_id;
END
$$;


--
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, next_key_token text DEFAULT ''::text, next_upload_token text DEFAULT ''::text) RETURNS TABLE(key text, id text, created_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $_$
BEGIN
    RETURN QUERY EXECUTE
        'SELECT DISTINCT ON(key COLLATE "C") * from (
            SELECT
                CASE
                    WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                        substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1)))
                    ELSE
                        key
                END AS key, id, created_at
            FROM
                storage.s3_multipart_uploads
            WHERE
                bucket_id = $5 AND
                key ILIKE $1 || ''%'' AND
                CASE
                    WHEN $4 != '''' AND $6 = '''' THEN
                        CASE
                            WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                                substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1))) COLLATE "C" > $4
                            ELSE
                                key COLLATE "C" > $4
                            END
                    ELSE
                        true
                END AND
                CASE
                    WHEN $6 != '''' THEN
                        id COLLATE "C" > $6
                    ELSE
                        true
                    END
            ORDER BY
                key COLLATE "C" ASC, created_at ASC) as e order by key COLLATE "C" LIMIT $3'
        USING prefix_param, delimiter_param, max_keys, next_key_token, bucket_id, next_upload_token;
END;
$_$;


--
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, start_after text DEFAULT ''::text, next_token text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, metadata jsonb, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;

    -- Configuration
    v_is_asc BOOLEAN;
    v_prefix TEXT;
    v_start TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_is_asc := lower(coalesce(sort_order, 'asc')) = 'asc';
    v_prefix := coalesce(prefix_param, '');
    v_start := CASE WHEN coalesce(next_token, '') <> '' THEN next_token ELSE coalesce(start_after, '') END;
    v_file_batch_size := LEAST(GREATEST(max_keys * 2, 100), 1000);

    -- Calculate upper bound for prefix filtering (bytewise, using COLLATE "C")
    IF v_prefix = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix, 1) = delimiter_param THEN
        v_upper_bound := left(v_prefix, -1) || chr(ascii(delimiter_param) + 1);
    ELSE
        v_upper_bound := left(v_prefix, -1) || chr(ascii(right(v_prefix, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'AND o.name COLLATE "C" < $3 ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'AND o.name COLLATE "C" >= $3 ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- ========================================================================
    -- SEEK INITIALIZATION: Determine starting position
    -- ========================================================================
    IF v_start = '' THEN
        IF v_is_asc THEN
            v_next_seek := v_prefix;
        ELSE
            -- DESC without cursor: find the last item in range
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;

            IF v_next_seek IS NOT NULL THEN
                v_next_seek := v_next_seek || delimiter_param;
            ELSE
                RETURN;
            END IF;
        END IF;
    ELSE
        -- Cursor provided: determine if it refers to a folder or leaf
        IF EXISTS (
            SELECT 1 FROM storage.objects o
            WHERE o.bucket_id = _bucket_id
              AND o.name COLLATE "C" LIKE v_start || delimiter_param || '%'
            LIMIT 1
        ) THEN
            -- Cursor refers to a folder
            IF v_is_asc THEN
                v_next_seek := v_start || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_start || delimiter_param;
            END IF;
        ELSE
            -- Cursor refers to a leaf object
            IF v_is_asc THEN
                v_next_seek := v_start || delimiter_param;
            ELSE
                v_next_seek := v_start;
            END IF;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= max_keys;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(v_peek_name, v_prefix, delimiter_param);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Emit and skip to next folder (no heap access needed)
            name := rtrim(v_common_prefix, delimiter_param);
            id := NULL;
            updated_at := NULL;
            created_at := NULL;
            last_accessed_at := NULL;
            metadata := NULL;
            RETURN NEXT;
            v_count := v_count + 1;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := left(v_common_prefix, -1) || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_common_prefix;
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query USING _bucket_id, v_next_seek,
                CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix) ELSE v_prefix END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(v_current.name, v_prefix, delimiter_param);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := v_current.name;
                    EXIT;
                END IF;

                -- Emit file
                name := v_current.name;
                id := v_current.id;
                updated_at := v_current.updated_at;
                created_at := v_current.created_at;
                last_accessed_at := v_current.last_accessed_at;
                metadata := v_current.metadata;
                RETURN NEXT;
                v_count := v_count + 1;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := v_current.name || delimiter_param;
                ELSE
                    v_next_seek := v_current.name;
                END IF;

                EXIT WHEN v_count >= max_keys;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


--
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


--
-- Name: protect_delete(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.protect_delete() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Check if storage.allow_delete_query is set to 'true'
    IF COALESCE(current_setting('storage.allow_delete_query', true), 'false') != 'true' THEN
        RAISE EXCEPTION 'Direct deletion from storage tables is not allowed. Use the Storage API instead.'
            USING HINT = 'This prevents accidental data loss from orphaned objects.',
                  ERRCODE = '42501';
    END IF;
    RETURN NULL;
END;
$$;


--
-- Name: search(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.search(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;
    v_delimiter CONSTANT TEXT := '/';

    -- Configuration
    v_limit INT;
    v_prefix TEXT;
    v_prefix_lower TEXT;
    v_prefix_len INT;
    v_prefix_start INT;
    v_combined_levels INT;
    v_is_asc BOOLEAN;
    v_order_by TEXT;
    v_sort_order TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;
    v_skipped INT := 0;
BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_limit := LEAST(coalesce(limits, 100), 1500);
    v_prefix := coalesce(prefix, '') || coalesce(search, '');
    v_prefix_lower := lower(v_prefix);
    v_prefix_len := length(coalesce(prefix, ''));
    v_prefix_start := coalesce(array_length(string_to_array(coalesce(prefix, ''), v_delimiter), 1), 1);
    v_combined_levels := coalesce(array_length(string_to_array(v_prefix, v_delimiter), 1), 1);
    v_is_asc := lower(coalesce(sortorder, 'asc')) = 'asc';
    v_file_batch_size := LEAST(GREATEST(v_limit * 2, 100), 1000);

    -- Validate sort column
    CASE lower(coalesce(sortcolumn, 'name'))
        WHEN 'name' THEN v_order_by := 'name';
        WHEN 'updated_at' THEN v_order_by := 'updated_at';
        WHEN 'created_at' THEN v_order_by := 'created_at';
        WHEN 'last_accessed_at' THEN v_order_by := 'last_accessed_at';
        ELSE v_order_by := 'name';
    END CASE;

    v_sort_order := CASE WHEN v_is_asc THEN 'asc' ELSE 'desc' END;

    -- ========================================================================
    -- NON-NAME SORTING: Use path_tokens approach
    -- ========================================================================
    IF v_order_by != 'name' THEN
        RETURN QUERY EXECUTE format(
            $sql$
            WITH folders AS (
                SELECT array_to_string(path_tokens[$1:$2], '/') AS folder
                FROM storage.objects
                WHERE objects.name ILIKE $3 || '%%'
                  AND bucket_id = $4
                  AND array_length(objects.path_tokens, 1) <> $2
                GROUP BY folder
                ORDER BY folder %s
            )
            (SELECT folder AS "name",
                   NULL::uuid AS id,
                   NULL::timestamptz AS updated_at,
                   NULL::timestamptz AS created_at,
                   NULL::timestamptz AS last_accessed_at,
                   NULL::jsonb AS metadata FROM folders)
            UNION ALL
            (SELECT array_to_string(path_tokens[$1:$2], '/') AS "name",
                   id, updated_at, created_at, last_accessed_at, metadata
             FROM storage.objects
             WHERE objects.name ILIKE $3 || '%%'
               AND bucket_id = $4
               AND array_length(objects.path_tokens, 1) = $2
             ORDER BY %I %s)
            LIMIT $5 OFFSET $6
            $sql$, v_sort_order, v_order_by, v_sort_order
        ) USING v_prefix_start, v_combined_levels, v_prefix, bucketname, v_limit, offsets;
        RETURN;
    END IF;

    -- ========================================================================
    -- NAME SORTING: Hybrid skip-scan with batch optimization
    -- ========================================================================

    -- Calculate upper bound for prefix filtering
    IF v_prefix_lower = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix_lower, 1) = v_delimiter THEN
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(v_delimiter) + 1);
    ELSE
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(right(v_prefix_lower, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'AND lower(o.name) COLLATE "C" < $3 ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'AND lower(o.name) COLLATE "C" >= $3 ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- Initialize seek position
    IF v_is_asc THEN
        v_next_seek := v_prefix_lower;
    ELSE
        -- DESC: find the last item in range first (static SQL)
        IF v_upper_bound IS NOT NULL THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower AND lower(o.name) COLLATE "C" < v_upper_bound
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSIF v_prefix_lower <> '' THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSE
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        END IF;

        IF v_peek_name IS NOT NULL THEN
            v_next_seek := lower(v_peek_name) || v_delimiter;
        ELSE
            RETURN;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= v_limit;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix_lower <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(lower(v_peek_name), v_prefix_lower, v_delimiter);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Handle offset, emit if needed, skip to next folder
            IF v_skipped < offsets THEN
                v_skipped := v_skipped + 1;
            ELSE
                name := substring(rtrim(storage.get_common_prefix(v_peek_name, v_prefix, v_delimiter), v_delimiter) from v_prefix_len + 1);
                id := NULL;
                updated_at := NULL;
                created_at := NULL;
                last_accessed_at := NULL;
                metadata := NULL;
                RETURN NEXT;
                v_count := v_count + 1;
            END IF;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := lower(left(v_common_prefix, -1)) || chr(ascii(v_delimiter) + 1);
            ELSE
                v_next_seek := lower(v_common_prefix);
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix_lower is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query
                USING bucketname, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix_lower) ELSE v_prefix_lower END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(lower(v_current.name), v_prefix_lower, v_delimiter);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := lower(v_current.name);
                    EXIT;
                END IF;

                -- Handle offset skipping
                IF v_skipped < offsets THEN
                    v_skipped := v_skipped + 1;
                ELSE
                    -- Emit file
                    name := substring(v_current.name from v_prefix_len + 1);
                    id := v_current.id;
                    updated_at := v_current.updated_at;
                    created_at := v_current.created_at;
                    last_accessed_at := v_current.last_accessed_at;
                    metadata := v_current.metadata;
                    RETURN NEXT;
                    v_count := v_count + 1;
                END IF;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := lower(v_current.name) || v_delimiter;
                ELSE
                    v_next_seek := lower(v_current.name);
                END IF;

                EXIT WHEN v_count >= v_limit;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


--
-- Name: search_by_timestamp(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_cursor_op text;
    v_query text;
    v_prefix text;
    v_sort_order text;
    v_sort_column text;
BEGIN
    v_prefix := coalesce(p_prefix, '');

    -- Defense-in-depth: this function is independently reachable and must
    -- not trust p_sort_order/p_sort_column to already be validated by a
    -- caller. Normalize to the same strict allow-list storage.search_v2
    -- uses before interpolating anything into dynamic SQL below.
    v_sort_order := lower(coalesce(p_sort_order, 'asc'));
    IF v_sort_order NOT IN ('asc', 'desc') THEN
        v_sort_order := 'asc';
    END IF;

    v_sort_column := lower(coalesce(p_sort_column, 'updated_at'));
    IF v_sort_column NOT IN ('updated_at', 'created_at') THEN
        v_sort_column := 'updated_at';
    END IF;

    IF v_sort_order = 'asc' THEN
        v_cursor_op := '>';
    ELSE
        v_cursor_op := '<';
    END IF;

    v_query := format($sql$
        WITH raw_objects AS (
            SELECT
                o.name AS obj_name,
                o.id AS obj_id,
                o.updated_at AS obj_updated_at,
                o.created_at AS obj_created_at,
                o.last_accessed_at AS obj_last_accessed_at,
                o.metadata AS obj_metadata,
                storage.get_common_prefix(o.name, $1, '/') AS common_prefix
            FROM storage.objects o
            WHERE o.bucket_id = $2
              AND o.name COLLATE "C" LIKE $1 || '%%'
        ),
        -- Aggregate common prefixes (folders)
        -- Both created_at and updated_at use MIN(obj_created_at) to match the old prefixes table behavior
        aggregated_prefixes AS (
            SELECT
                rtrim(common_prefix, '/') AS name,
                NULL::uuid AS id,
                MIN(obj_created_at) AS updated_at,
                MIN(obj_created_at) AS created_at,
                NULL::timestamptz AS last_accessed_at,
                NULL::jsonb AS metadata,
                TRUE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NOT NULL
            GROUP BY common_prefix
        ),
        leaf_objects AS (
            SELECT
                obj_name AS name,
                obj_id AS id,
                obj_updated_at AS updated_at,
                obj_created_at AS created_at,
                obj_last_accessed_at AS last_accessed_at,
                obj_metadata AS metadata,
                FALSE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NULL
        ),
        combined AS (
            SELECT * FROM aggregated_prefixes
            UNION ALL
            SELECT * FROM leaf_objects
        ),
        filtered AS (
            SELECT *
            FROM combined
            WHERE (
                $5 = ''
                OR ROW(
                    date_trunc('milliseconds', %I),
                    name COLLATE "C"
                ) %s ROW(
                    COALESCE(NULLIF($6, '')::timestamptz, 'epoch'::timestamptz),
                    $5
                )
            )
        )
        SELECT
            split_part(name, '/', $3) AS key,
            name,
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata
        FROM filtered
        ORDER BY
            COALESCE(date_trunc('milliseconds', %I), 'epoch'::timestamptz) %s,
            name COLLATE "C" %s
        LIMIT $4
    $sql$,
        v_sort_column,
        v_cursor_op,
        v_sort_column,
        v_sort_order,
        v_sort_order
    );

    RETURN QUERY EXECUTE v_query
    USING v_prefix, p_bucket_id, p_level, p_limit, p_start_after, p_sort_column_after;
END;
$_$;


--
-- Name: search_v2(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer DEFAULT 100, levels integer DEFAULT 1, start_after text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, sort_column text DEFAULT 'name'::text, sort_column_after text DEFAULT ''::text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $$
DECLARE
    v_sort_col text;
    v_sort_ord text;
    v_limit int;
BEGIN
    -- Cap limit to maximum of 1500 records
    v_limit := LEAST(coalesce(limits, 100), 1500);

    -- Validate and normalize sort_order
    v_sort_ord := lower(coalesce(sort_order, 'asc'));
    IF v_sort_ord NOT IN ('asc', 'desc') THEN
        v_sort_ord := 'asc';
    END IF;

    -- Validate and normalize sort_column
    v_sort_col := lower(coalesce(sort_column, 'name'));
    IF v_sort_col NOT IN ('name', 'updated_at', 'created_at') THEN
        v_sort_col := 'name';
    END IF;

    -- Route to appropriate implementation
    IF v_sort_col = 'name' THEN
        -- Use list_objects_with_delimiter for name sorting (most efficient: O(k * log n))
        RETURN QUERY
        SELECT
            split_part(l.name, '/', levels) AS key,
            l.name AS name,
            l.id,
            l.updated_at,
            l.created_at,
            l.last_accessed_at,
            l.metadata
        FROM storage.list_objects_with_delimiter(
            bucket_name,
            coalesce(prefix, ''),
            '/',
            v_limit,
            start_after,
            '',
            v_sort_ord
        ) l;
    ELSE
        -- Use aggregation approach for timestamp sorting
        -- Not efficient for large datasets but supports correct pagination
        RETURN QUERY SELECT * FROM storage.search_by_timestamp(
            prefix, bucket_name, v_limit, levels, start_after,
            v_sort_ord, v_sort_col, sort_column_after
        );
    END IF;
END;
$$;


--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW; 
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


--
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- Name: custom_oauth_providers; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.custom_oauth_providers (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    provider_type text NOT NULL,
    identifier text NOT NULL,
    name text NOT NULL,
    client_id text NOT NULL,
    client_secret text NOT NULL,
    acceptable_client_ids text[] DEFAULT '{}'::text[] NOT NULL,
    scopes text[] DEFAULT '{}'::text[] NOT NULL,
    pkce_enabled boolean DEFAULT true NOT NULL,
    attribute_mapping jsonb DEFAULT '{}'::jsonb NOT NULL,
    authorization_params jsonb DEFAULT '{}'::jsonb NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    email_optional boolean DEFAULT false NOT NULL,
    issuer text,
    discovery_url text,
    skip_nonce_check boolean DEFAULT false NOT NULL,
    cached_discovery jsonb,
    discovery_cached_at timestamp with time zone,
    authorization_url text,
    token_url text,
    userinfo_url text,
    jwks_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    custom_claims_allowlist text[] DEFAULT '{}'::text[] NOT NULL,
    CONSTRAINT custom_oauth_providers_authorization_url_https CHECK (((authorization_url IS NULL) OR (authorization_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_authorization_url_length CHECK (((authorization_url IS NULL) OR (char_length(authorization_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_client_id_length CHECK (((char_length(client_id) >= 1) AND (char_length(client_id) <= 512))),
    CONSTRAINT custom_oauth_providers_discovery_url_length CHECK (((discovery_url IS NULL) OR (char_length(discovery_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_identifier_format CHECK ((identifier ~ '^[a-z0-9][a-z0-9:-]{0,48}[a-z0-9]$'::text)),
    CONSTRAINT custom_oauth_providers_issuer_length CHECK (((issuer IS NULL) OR ((char_length(issuer) >= 1) AND (char_length(issuer) <= 2048)))),
    CONSTRAINT custom_oauth_providers_jwks_uri_https CHECK (((jwks_uri IS NULL) OR (jwks_uri ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_jwks_uri_length CHECK (((jwks_uri IS NULL) OR (char_length(jwks_uri) <= 2048))),
    CONSTRAINT custom_oauth_providers_name_length CHECK (((char_length(name) >= 1) AND (char_length(name) <= 100))),
    CONSTRAINT custom_oauth_providers_oauth2_requires_endpoints CHECK (((provider_type <> 'oauth2'::text) OR ((authorization_url IS NOT NULL) AND (token_url IS NOT NULL) AND (userinfo_url IS NOT NULL)))),
    CONSTRAINT custom_oauth_providers_oidc_discovery_url_https CHECK (((provider_type <> 'oidc'::text) OR (discovery_url IS NULL) OR (discovery_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_issuer_https CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NULL) OR (issuer ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_requires_issuer CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NOT NULL))),
    CONSTRAINT custom_oauth_providers_provider_type_check CHECK ((provider_type = ANY (ARRAY['oauth2'::text, 'oidc'::text]))),
    CONSTRAINT custom_oauth_providers_token_url_https CHECK (((token_url IS NULL) OR (token_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_token_url_length CHECK (((token_url IS NULL) OR (char_length(token_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_userinfo_url_https CHECK (((userinfo_url IS NULL) OR (userinfo_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_userinfo_url_length CHECK (((userinfo_url IS NULL) OR (char_length(userinfo_url) <= 2048)))
);


--
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.flow_state (
    id uuid NOT NULL,
    user_id uuid,
    auth_code text,
    code_challenge_method auth.code_challenge_method,
    code_challenge text,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone,
    invite_token text,
    referrer text,
    oauth_client_state_id uuid,
    linking_target_id uuid,
    email_optional boolean DEFAULT false NOT NULL
);


--
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.flow_state IS 'Stores metadata for all OAuth/SSO login flows';


--
-- Name: identities; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    email text GENERATED ALWAYS AS (lower((identity_data ->> 'email'::text))) STORED,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


--
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- Name: instances; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


--
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


--
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_challenges (
    id uuid NOT NULL,
    factor_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    verified_at timestamp with time zone,
    ip_address inet NOT NULL,
    otp_code text,
    web_authn_session_data jsonb
);


--
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_factors (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    friendly_name text,
    factor_type auth.factor_type NOT NULL,
    status auth.factor_status NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid,
    last_webauthn_challenge_data jsonb
);


--
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- Name: COLUMN mfa_factors.last_webauthn_challenge_data; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.mfa_factors.last_webauthn_challenge_data IS 'Stores the latest WebAuthn challenge data including attestation/assertion for customer verification';


--
-- Name: mfa_recovery_code_sets; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_recovery_code_sets (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    mfa_factor_id uuid NOT NULL,
    failed_verification_count integer DEFAULT 0 NOT NULL,
    verification_locked_until timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT mfa_recovery_code_sets_failed_verification_count_check CHECK ((failed_verification_count >= 0))
);


--
-- Name: mfa_recovery_codes; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_recovery_codes (
    id uuid NOT NULL,
    mfa_recovery_code_set_id uuid NOT NULL,
    code_hash text NOT NULL,
    consumed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: oauth_authorizations; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.oauth_authorizations (
    id uuid NOT NULL,
    authorization_id text NOT NULL,
    client_id uuid NOT NULL,
    user_id uuid,
    redirect_uri text NOT NULL,
    scope text NOT NULL,
    state text,
    resource text,
    code_challenge text,
    code_challenge_method auth.code_challenge_method,
    response_type auth.oauth_response_type DEFAULT 'code'::auth.oauth_response_type NOT NULL,
    status auth.oauth_authorization_status DEFAULT 'pending'::auth.oauth_authorization_status NOT NULL,
    authorization_code text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone DEFAULT (now() + '00:03:00'::interval) NOT NULL,
    approved_at timestamp with time zone,
    nonce text,
    CONSTRAINT oauth_authorizations_authorization_code_length CHECK ((char_length(authorization_code) <= 255)),
    CONSTRAINT oauth_authorizations_code_challenge_length CHECK ((char_length(code_challenge) <= 128)),
    CONSTRAINT oauth_authorizations_expires_at_future CHECK ((expires_at > created_at)),
    CONSTRAINT oauth_authorizations_nonce_length CHECK ((char_length(nonce) <= 255)),
    CONSTRAINT oauth_authorizations_redirect_uri_length CHECK ((char_length(redirect_uri) <= 2048)),
    CONSTRAINT oauth_authorizations_resource_length CHECK ((char_length(resource) <= 2048)),
    CONSTRAINT oauth_authorizations_scope_length CHECK ((char_length(scope) <= 4096)),
    CONSTRAINT oauth_authorizations_state_length CHECK ((char_length(state) <= 4096))
);


--
-- Name: oauth_client_states; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.oauth_client_states (
    id uuid NOT NULL,
    provider_type text NOT NULL,
    code_verifier text,
    created_at timestamp with time zone NOT NULL
);


--
-- Name: TABLE oauth_client_states; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.oauth_client_states IS 'Stores OAuth states for third-party provider authentication flows where Supabase acts as the OAuth client.';


--
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.oauth_clients (
    id uuid NOT NULL,
    client_secret_hash text,
    registration_type auth.oauth_registration_type NOT NULL,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    client_name text,
    client_uri text,
    logo_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    client_type auth.oauth_client_type DEFAULT 'confidential'::auth.oauth_client_type NOT NULL,
    token_endpoint_auth_method text NOT NULL,
    CONSTRAINT oauth_clients_client_name_length CHECK ((char_length(client_name) <= 1024)),
    CONSTRAINT oauth_clients_client_uri_length CHECK ((char_length(client_uri) <= 2048)),
    CONSTRAINT oauth_clients_logo_uri_length CHECK ((char_length(logo_uri) <= 2048)),
    CONSTRAINT oauth_clients_token_endpoint_auth_method_check CHECK ((token_endpoint_auth_method = ANY (ARRAY['client_secret_basic'::text, 'client_secret_post'::text, 'none'::text])))
);


--
-- Name: oauth_consents; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.oauth_consents (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    client_id uuid NOT NULL,
    scopes text NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT oauth_consents_revoked_after_granted CHECK (((revoked_at IS NULL) OR (revoked_at >= granted_at))),
    CONSTRAINT oauth_consents_scopes_length CHECK ((char_length(scopes) <= 2048)),
    CONSTRAINT oauth_consents_scopes_not_empty CHECK ((char_length(TRIM(BOTH FROM scopes)) > 0))
);


--
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.one_time_tokens (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    token_type auth.one_time_token_type NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone,
    CONSTRAINT one_time_tokens_token_hash_check CHECK ((char_length(token_hash) > 0))
);


--
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.refresh_tokens (
    instance_id uuid,
    id bigint NOT NULL,
    token character varying(255),
    user_id character varying(255),
    revoked boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    parent character varying(255),
    session_id uuid
);


--
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: -
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: -
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.saml_providers (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    name_id_format text,
    CONSTRAINT "entity_id not empty" CHECK ((char_length(entity_id) > 0)),
    CONSTRAINT "metadata_url not empty" CHECK (((metadata_url = NULL::text) OR (char_length(metadata_url) > 0))),
    CONSTRAINT "metadata_xml not empty" CHECK ((char_length(metadata_xml) > 0))
);


--
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.saml_relay_states (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    flow_state_id uuid,
    CONSTRAINT "request_id not empty" CHECK ((char_length(request_id) > 0))
);


--
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


--
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- Name: scim_tokens; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.scim_tokens (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    token_hash text NOT NULL,
    prefix text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone,
    revoked_at timestamp with time zone,
    last_used_at timestamp with time zone,
    CONSTRAINT scim_tokens_expires_at_future CHECK (((expires_at IS NULL) OR (expires_at > created_at))),
    CONSTRAINT scim_tokens_revoked_after_created CHECK (((revoked_at IS NULL) OR (revoked_at >= created_at))),
    CONSTRAINT scim_tokens_token_hash_check CHECK ((token_hash ~ '^[0-9a-f]{64}$'::text))
);


--
-- Name: scim_users; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.scim_users (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    user_id uuid,
    resource jsonb NOT NULL,
    user_name text GENERATED ALWAYS AS (lower((resource ->> 'userName'::text))) STORED NOT NULL,
    external_id text GENERATED ALWAYS AS ((resource ->> 'externalId'::text)) STORED,
    active boolean GENERATED ALWAYS AS (COALESCE(((resource ->> 'active'::text))::boolean, true)) STORED NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone
);


--
-- Name: sessions; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    factor_id uuid,
    aal auth.aal_level,
    not_after timestamp with time zone,
    refreshed_at timestamp without time zone,
    user_agent text,
    ip inet,
    tag text,
    oauth_client_id uuid,
    refresh_token_hmac_key text,
    refresh_token_counter bigint,
    scopes text,
    CONSTRAINT sessions_scopes_length CHECK ((char_length(scopes) <= 4096))
);


--
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- Name: COLUMN sessions.refresh_token_hmac_key; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.sessions.refresh_token_hmac_key IS 'Holds a HMAC-SHA256 key used to sign refresh tokens for this session.';


--
-- Name: COLUMN sessions.refresh_token_counter; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.sessions.refresh_token_counter IS 'Holds the ID (counter) of the last issued refresh token.';


--
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


--
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


--
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- Name: users; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.users (
    instance_id uuid,
    id uuid NOT NULL,
    aud character varying(255),
    role character varying(255),
    email character varying(255),
    encrypted_password character varying(255),
    email_confirmed_at timestamp with time zone,
    invited_at timestamp with time zone,
    confirmation_token character varying(255),
    confirmation_sent_at timestamp with time zone,
    recovery_token character varying(255),
    recovery_sent_at timestamp with time zone,
    email_change_token_new character varying(255),
    email_change character varying(255),
    email_change_sent_at timestamp with time zone,
    last_sign_in_at timestamp with time zone,
    raw_app_meta_data jsonb,
    raw_user_meta_data jsonb,
    is_super_admin boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    phone text DEFAULT NULL::character varying,
    phone_confirmed_at timestamp with time zone,
    phone_change text DEFAULT ''::character varying,
    phone_change_token character varying(255) DEFAULT ''::character varying,
    phone_change_sent_at timestamp with time zone,
    confirmed_at timestamp with time zone GENERATED ALWAYS AS (LEAST(email_confirmed_at, phone_confirmed_at)) STORED,
    email_change_token_current character varying(255) DEFAULT ''::character varying,
    email_change_confirm_status smallint DEFAULT 0,
    banned_until timestamp with time zone,
    reauthentication_token character varying(255) DEFAULT ''::character varying,
    reauthentication_sent_at timestamp with time zone,
    is_sso_user boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    is_anonymous boolean DEFAULT false NOT NULL,
    CONSTRAINT users_email_change_confirm_status_check CHECK (((email_change_confirm_status >= 0) AND (email_change_confirm_status <= 2)))
);


--
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- Name: webauthn_challenges; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.webauthn_challenges (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    challenge_type text NOT NULL,
    session_data jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    CONSTRAINT webauthn_challenges_challenge_type_check CHECK ((challenge_type = ANY (ARRAY['signup'::text, 'registration'::text, 'authentication'::text])))
);


--
-- Name: webauthn_credentials; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.webauthn_credentials (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    credential_id bytea NOT NULL,
    public_key bytea NOT NULL,
    attestation_type text DEFAULT ''::text NOT NULL,
    aaguid uuid,
    sign_count bigint DEFAULT 0 NOT NULL,
    transports jsonb DEFAULT '[]'::jsonb NOT NULL,
    backup_eligible boolean DEFAULT false NOT NULL,
    backed_up boolean DEFAULT false NOT NULL,
    friendly_name text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    last_used_at timestamp with time zone
);


--
-- Name: admin_notifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.admin_notifications (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    type text NOT NULL,
    title text NOT NULL,
    body text,
    actor_user_id uuid,
    metadata jsonb DEFAULT '{}'::jsonb NOT NULL,
    read_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: app_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.app_settings (
    key text NOT NULL,
    value jsonb DEFAULT '{}'::jsonb NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_by uuid
);


--
-- Name: appointments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.appointments (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    client_id uuid NOT NULL,
    professional_id uuid NOT NULL,
    appointment_type text NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    start_time timestamp with time zone NOT NULL,
    end_time timestamp with time zone NOT NULL,
    notes text,
    meeting_url text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: blog_categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.blog_categories (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    slug text NOT NULL,
    description text,
    sort_order integer DEFAULT 0 NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: blog_comments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.blog_comments (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    post_id uuid NOT NULL,
    user_id uuid NOT NULL,
    body text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    parent_id uuid,
    status text DEFAULT 'pending'::text NOT NULL,
    reviewed_at timestamp with time zone,
    reviewed_by uuid,
    CONSTRAINT blog_comments_body_check CHECK (((char_length(body) >= 1) AND (char_length(body) <= 2000))),
    CONSTRAINT blog_comments_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'approved'::text, 'rejected'::text])))
);


--
-- Name: blog_post_likes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.blog_post_likes (
    post_id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: blog_post_views; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.blog_post_views (
    id bigint NOT NULL,
    post_id uuid NOT NULL,
    viewer_key text NOT NULL,
    viewed_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: blog_post_views_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.blog_post_views_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: blog_post_views_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.blog_post_views_id_seq OWNED BY public.blog_post_views.id;


--
-- Name: blog_posts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.blog_posts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    slug text NOT NULL,
    title text NOT NULL,
    excerpt text,
    content_html text NOT NULL,
    cover_image_url text,
    category_id uuid,
    author_id uuid,
    status text DEFAULT 'draft'::text NOT NULL,
    published_at timestamp with time zone,
    meta_title text,
    meta_description text,
    tags text[] DEFAULT '{}'::text[] NOT NULL,
    view_count bigint DEFAULT 0 NOT NULL,
    like_count bigint DEFAULT 0 NOT NULL,
    comment_count bigint DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    submitted_at timestamp with time zone,
    reviewed_at timestamp with time zone,
    reviewed_by uuid,
    CONSTRAINT blog_posts_published_requires_category CHECK (((status <> ALL (ARRAY['published'::text, 'pending_review'::text])) OR (category_id IS NOT NULL))),
    CONSTRAINT blog_posts_status_check CHECK ((status = ANY (ARRAY['draft'::text, 'pending_review'::text, 'published'::text, 'archived'::text])))
);


--
-- Name: booking_orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.booking_orders (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    order_number text NOT NULL,
    user_id uuid NOT NULL,
    professional_id uuid NOT NULL,
    amount_paise integer DEFAULT 0 NOT NULL,
    currency text DEFAULT 'INR'::text NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    failure_reason text,
    booking_snapshot jsonb NOT NULL,
    guest_appointment_id uuid,
    payment_provider text DEFAULT 'mock'::text NOT NULL,
    provider_order_id text,
    provider_payment_id text,
    expires_at timestamp with time zone NOT NULL,
    paid_at timestamp with time zone,
    confirmed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    slot_reservation_id uuid,
    CONSTRAINT booking_orders_amount_paise_check CHECK ((amount_paise >= 0)),
    CONSTRAINT booking_orders_failure_reason_check CHECK (((failure_reason IS NULL) OR (failure_reason = ANY (ARRAY['expired'::text, 'payment_declined'::text, 'payment_error'::text, 'fulfillment_error'::text, 'cancelled'::text])))),
    CONSTRAINT booking_orders_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'processing'::text, 'confirmed'::text, 'failed'::text])))
);


--
-- Name: client_medical_profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.client_medical_profiles (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    date_of_birth text,
    gender text,
    blood_type text,
    height text,
    weight text,
    address text,
    city text,
    state text,
    postal_code text,
    emergency_contact_name text,
    emergency_contact_phone text,
    emergency_contact_relationship text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: contact_messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contact_messages (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    email text NOT NULL,
    subject text NOT NULL,
    message text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: google_calendar_connections; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.google_calendar_connections (
    user_id uuid NOT NULL,
    refresh_token text NOT NULL,
    access_token text,
    token_expires_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: google_meet_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.google_meet_events (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    created_by uuid NOT NULL,
    google_event_id text NOT NULL,
    meet_link text NOT NULL,
    html_link text,
    start_time timestamp with time zone NOT NULL,
    end_time timestamp with time zone NOT NULL,
    attendee_emails text[] DEFAULT '{}'::text[] NOT NULL,
    guest_appointment_ids uuid[] DEFAULT '{}'::uuid[] NOT NULL,
    summary text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: guest_appointment_prescription_shares; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.guest_appointment_prescription_shares (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    guest_appointment_id uuid NOT NULL,
    source_guest_appointment_id uuid NOT NULL,
    consented_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by uuid,
    CONSTRAINT guest_appointment_prescription_shares_distinct_source CHECK ((guest_appointment_id <> source_guest_appointment_id))
);


--
-- Name: guest_appointments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.guest_appointments (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    first_name text NOT NULL,
    last_name text NOT NULL,
    age integer NOT NULL,
    phone text NOT NULL,
    email text NOT NULL,
    category text NOT NULL,
    state text NOT NULL,
    city text NOT NULL,
    appointment_date date NOT NULL,
    appointment_time text NOT NULL,
    message text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by uuid,
    professional_id uuid,
    calendar_invite_url text,
    prescription_html text,
    prescription_updated_at timestamp with time zone,
    meeting_duration_minutes integer,
    meeting_end_time text,
    slot_reservation_id uuid,
    meeting_title text,
    prescription_share_consent boolean DEFAULT false NOT NULL,
    CONSTRAINT guest_appointments_age_check CHECK (((age >= 0) AND (age <= 120))),
    CONSTRAINT guest_appointments_meeting_duration_minutes_check CHECK (((meeting_duration_minutes IS NULL) OR ((meeting_duration_minutes >= 30) AND (meeting_duration_minutes <= 60))))
);


--
-- Name: COLUMN guest_appointments.professional_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.guest_appointments.professional_id IS 'Professional (users.id) the patient requested when booking via consultant deeplink; null for generic bookings.';


--
-- Name: COLUMN guest_appointments.calendar_invite_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.guest_appointments.calendar_invite_url IS 'Pre-built calendar.google.com TEMPLATE link; shown as copy-only once set.';


--
-- Name: COLUMN guest_appointments.prescription_html; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.guest_appointments.prescription_html IS 'Rich HTML prescription written by assigned professional.';


--
-- Name: COLUMN guest_appointments.prescription_updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.guest_appointments.prescription_updated_at IS 'Timestamp when prescription_html was last updated.';


--
-- Name: COLUMN guest_appointments.meeting_title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.guest_appointments.meeting_title IS 'Calendar event title (e.g. Psychiatric Care consultation with Dr. Name); set when meeting link is created.';


--
-- Name: COLUMN guest_appointments.prescription_share_consent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.guest_appointments.prescription_share_consent IS 'Patient consented to share selected prior prescriptions with the assigned consultant for this booking.';


--
-- Name: insurance; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.insurance (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    provider_name text NOT NULL,
    policy_number text NOT NULL,
    group_number text,
    policy_holder_name text NOT NULL,
    relationship_to_holder text,
    expiration_date text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    notes text
);


--
-- Name: medical_documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.medical_documents (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    document_name text NOT NULL,
    document_type text NOT NULL,
    file_url text NOT NULL,
    file_size integer,
    upload_date timestamp with time zone DEFAULT now() NOT NULL,
    notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: medical_history; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.medical_history (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    condition_name text NOT NULL,
    diagnosis_date text,
    status text DEFAULT 'active'::text NOT NULL,
    notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: medications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.medications (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    medication_name text NOT NULL,
    dosage text NOT NULL,
    frequency text NOT NULL,
    start_date text NOT NULL,
    end_date text,
    prescribing_doctor text,
    notes text,
    is_active boolean DEFAULT true,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: newsletter_campaigns; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.newsletter_campaigns (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    subject text NOT NULL,
    body_html text NOT NULL,
    sent_by uuid,
    recipient_ids integer[] DEFAULT '{}'::integer[] NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: newsletter_rate_limits; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.newsletter_rate_limits (
    bucket_key text NOT NULL,
    attempt_count integer DEFAULT 0 NOT NULL,
    window_start timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: newsletter_subscribers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.newsletter_subscribers (
    id integer NOT NULL,
    email text NOT NULL,
    subscribed_at timestamp with time zone DEFAULT now() NOT NULL,
    status text DEFAULT 'active'::text NOT NULL
);


--
-- Name: newsletter_subscribers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.newsletter_subscribers ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.newsletter_subscribers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: payments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.payments (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    booking_order_id uuid NOT NULL,
    guest_appointment_id uuid,
    client_id uuid NOT NULL,
    professional_id uuid NOT NULL,
    amount integer NOT NULL,
    status text DEFAULT 'completed'::text NOT NULL,
    payment_method text DEFAULT 'mock'::text NOT NULL,
    transaction_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT payments_amount_check CHECK ((amount > 0)),
    CONSTRAINT payments_status_check CHECK ((status = 'completed'::text))
);


--
-- Name: professional_availability; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.professional_availability (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    professional_id uuid NOT NULL,
    day_of_week integer NOT NULL,
    start_time text NOT NULL,
    end_time text NOT NULL,
    is_available boolean DEFAULT true,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: professional_profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.professional_profiles (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    specialization text NOT NULL,
    license_number text NOT NULL,
    bio text,
    years_of_experience integer,
    consultation_fee integer,
    is_verified boolean DEFAULT false,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    city text,
    name_title text
);


--
-- Name: COLUMN professional_profiles.name_title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.professional_profiles.name_title IS 'Salutation shown before legal name (e.g. Dr., Mr., Mrs.)';


--
-- Name: professional_qualifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.professional_qualifications (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    professional_id uuid NOT NULL,
    degree text NOT NULL,
    institution text NOT NULL,
    year integer,
    document_url text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    document_approved boolean
);


--
-- Name: COLUMN professional_qualifications.document_approved; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.professional_qualifications.document_approved IS 'NULL pending review; TRUE show verification link; FALSE not approved';


--
-- Name: professional_slot_reservations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.professional_slot_reservations (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    professional_id uuid NOT NULL,
    slot_start_at timestamp with time zone NOT NULL,
    slot_end_at timestamp with time zone NOT NULL,
    meeting_duration_minutes integer,
    meeting_end_at timestamp with time zone,
    status text DEFAULT 'held'::text NOT NULL,
    held_by_user_id uuid NOT NULL,
    booking_order_id uuid,
    guest_appointment_id uuid,
    expires_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT professional_slot_reservations_meeting_duration_minutes_check CHECK (((meeting_duration_minutes IS NULL) OR ((meeting_duration_minutes >= 30) AND (meeting_duration_minutes <= 60)))),
    CONSTRAINT professional_slot_reservations_slot_window_check CHECK ((slot_end_at = (slot_start_at + '01:00:00'::interval))),
    CONSTRAINT professional_slot_reservations_status_check CHECK ((status = ANY (ARRAY['held'::text, 'confirmed'::text, 'expired'::text, 'released'::text, 'cancelled'::text])))
);


--
-- Name: registration_email_otps; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.registration_email_otps (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    email text NOT NULL,
    otp_hash text NOT NULL,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    attempts integer DEFAULT 0 NOT NULL,
    max_attempts integer DEFAULT 5 NOT NULL,
    verified_at timestamp with time zone,
    consumed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id uuid NOT NULL,
    name text NOT NULL,
    email text NOT NULL,
    image text,
    role text DEFAULT 'client'::text NOT NULL,
    phone text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    phone_country_code text,
    CONSTRAINT users_role_check CHECK ((role = ANY (ARRAY['client'::text, 'professional'::text, 'admin'::text])))
);


--
-- Name: COLUMN users.phone; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.users.phone IS 'National subscriber number (digits only), without country code.';


--
-- Name: COLUMN users.phone_country_code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.users.phone_country_code IS 'E.164 dial prefix, e.g. +91; national number stored in phone.';


--
-- Name: messages; Type: TABLE; Schema: realtime; Owner: -
--

CREATE TABLE realtime.messages (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    skip_broadcast boolean DEFAULT false NOT NULL
)
PARTITION BY RANGE (inserted_at);


--
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: -
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone
);


--
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: -
--

CREATE TABLE realtime.subscription (
    id bigint NOT NULL,
    subscription_id uuid NOT NULL,
    entity regclass NOT NULL,
    filters realtime.user_defined_filter[] DEFAULT '{}'::realtime.user_defined_filter[] NOT NULL,
    claims jsonb NOT NULL,
    claims_role regrole GENERATED ALWAYS AS (realtime.to_regrole((claims ->> 'role'::text))) STORED NOT NULL,
    created_at timestamp without time zone DEFAULT timezone('utc'::text, now()) NOT NULL,
    action_filter text DEFAULT '*'::text,
    selected_columns text[],
    CONSTRAINT subscription_action_filter_check CHECK ((action_filter = ANY (ARRAY['*'::text, 'INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


--
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: -
--

ALTER TABLE realtime.subscription ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME realtime.subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: buckets; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.buckets (
    id text NOT NULL,
    name text NOT NULL,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    public boolean DEFAULT false,
    avif_autodetection boolean DEFAULT false,
    file_size_limit bigint,
    allowed_mime_types text[],
    owner_id text,
    type storage.buckettype DEFAULT 'STANDARD'::storage.buckettype NOT NULL,
    versioning_status text DEFAULT 'DISABLED'::text NOT NULL,
    CONSTRAINT buckets_versioning_dark_check CHECK ((versioning_status = 'DISABLED'::text)),
    CONSTRAINT buckets_versioning_standard_only_check CHECK (((type = 'STANDARD'::storage.buckettype) OR (versioning_status = 'DISABLED'::text))),
    CONSTRAINT buckets_versioning_status_check CHECK ((versioning_status = ANY (ARRAY['DISABLED'::text, 'ENABLED'::text, 'SUSPENDED'::text])))
);


--
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: -
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.buckets_analytics (
    name text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    deleted_at timestamp with time zone
);


--
-- Name: buckets_vectors; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.buckets_vectors (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'VECTOR'::storage.buckettype NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: migrations; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: objects; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.objects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_id text,
    name text,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_accessed_at timestamp with time zone DEFAULT now(),
    metadata jsonb,
    path_tokens text[] GENERATED ALWAYS AS (string_to_array(name, '/'::text)) STORED,
    version text,
    owner_id text,
    user_metadata jsonb,
    archived_at timestamp with time zone,
    is_delete_marker boolean DEFAULT false NOT NULL,
    is_versioned boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: -
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.s3_multipart_uploads (
    id text NOT NULL,
    in_progress_size bigint DEFAULT 0 NOT NULL,
    upload_signature text NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    version text NOT NULL,
    owner_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_metadata jsonb,
    metadata jsonb
);


--
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.s3_multipart_uploads_parts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    upload_id text NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    part_number integer NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    etag text NOT NULL,
    owner_id text,
    version text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: vector_indexes; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.vector_indexes (
    id text DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    bucket_id text NOT NULL,
    data_type text NOT NULL,
    dimension integer NOT NULL,
    distance_metric text NOT NULL,
    metadata_configuration jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- Name: blog_post_views id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_post_views ALTER COLUMN id SET DEFAULT nextval('public.blog_post_views_id_seq'::regclass);


--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.audit_log_entries (instance_id, id, payload, created_at, ip_address) FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.custom_oauth_providers (id, provider_type, identifier, name, client_id, client_secret, acceptable_client_ids, scopes, pkce_enabled, attribute_mapping, authorization_params, enabled, email_optional, issuer, discovery_url, skip_nonce_check, cached_discovery, discovery_cached_at, authorization_url, token_url, userinfo_url, jwks_uri, created_at, updated_at, custom_claims_allowlist) FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.flow_state (id, user_id, auth_code, code_challenge_method, code_challenge, provider_type, provider_access_token, provider_refresh_token, created_at, updated_at, authentication_method, auth_code_issued_at, invite_token, referrer, oauth_client_state_id, linking_target_id, email_optional) FROM stdin;
d1260aec-43b1-47d1-8dc3-754d1c1481bf	9510a2a3-8186-46b0-ac25-d3760612aabc	a3022d0a-6ed3-449b-a7fd-abecea177ad7	s256	X6cZew6jM3hvraK7_HWECIBpcLkmzIn0N4lqJ8Ram2Q	email			2026-03-02 07:41:00.386807+00	2026-03-02 07:41:11.431532+00	email/signup	2026-03-02 07:41:11.431474+00	\N	\N	\N	\N	f
a3c05e25-2d3e-44ab-8033-f15c778aebf1	b9d2077d-69b6-44ba-8c5b-34f960c795e3	d6ceb98e-cc18-41d1-8528-34e0d4cd00ab	s256	Wk7Sw7PqnHrjnHB5XCR0RLyK4rcCEDCbM6dI7I3gqF0	email			2026-04-04 10:53:15.133305+00	2026-04-04 10:54:09.413629+00	email/signup	2026-04-04 10:54:09.413555+00	\N	\N	\N	\N	f
b5575d35-bf81-4340-9cab-e480d1c37a10	05cbe7bb-2908-4619-8fc8-0e2c82c8d792	26ce7a03-7d14-45e8-8cc9-c0d13b3507ba	s256	pBbvre51unLE7YRAbafYRlqb4AIe2Yei5-snoE85jF8	email			2026-04-04 13:52:20.565188+00	2026-04-04 13:53:16.253546+00	email/signup	2026-04-04 13:53:16.253494+00	\N	\N	\N	\N	f
1f51abcf-0ad5-46d6-bb0b-e11f71785687	06db9b38-80e1-4933-b020-17d9c9dff899	1141eba8-0d9a-40f5-a537-236da66b584a	s256	6dGEJuYfT3pkd2gr1gJNfeTf5Dxq0t5ibAm1s1DixDw	email			2026-04-07 10:55:23.361424+00	2026-04-07 10:55:53.66822+00	email/signup	2026-04-07 10:55:53.667773+00	\N	\N	\N	\N	f
74f9dd1e-91d7-464f-bfc2-845e88839946	21ffa85f-d84e-49b0-be7f-062710fedf4f	06f465b6-d5c3-4285-9854-e93a1b706795	s256	aC02WpMuucL38CC-hT64vfXTptWCkVxHLB8EdcsGyR8	email			2026-05-01 10:28:13.302473+00	2026-05-01 10:36:18.678151+00	email/signup	2026-05-01 10:36:18.677452+00	\N	\N	\N	\N	f
5034c354-3e1e-45ea-a77e-9a1c05f58dba	cef0b74f-ea58-429f-b67a-7e3758d333e9	70ae86e1-0142-46ea-9f02-cb452b6ee7c6	s256	QBQPmWFtnlZJlTfwMTZarRK_o_LFZQcovuASiXGC-3w	email			2026-05-01 10:50:16.249706+00	2026-05-01 10:50:35.433215+00	email/signup	2026-05-01 10:50:35.433145+00	\N	\N	\N	\N	f
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.identities (provider_id, user_id, identity_data, provider, last_sign_in_at, created_at, updated_at, id) FROM stdin;
3bd77851-510e-469a-ab79-87d591d90cad	3bd77851-510e-469a-ab79-87d591d90cad	{"sub": "3bd77851-510e-469a-ab79-87d591d90cad", "name": "sgsgdsvybr", "role": "client", "email": "harsh.ixora@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-03-01 17:23:13.200889+00	2026-03-01 17:23:13.200951+00	2026-03-01 17:23:13.200951+00	6c309983-3f29-46f9-ae84-8cf75939ddcc
9510a2a3-8186-46b0-ac25-d3760612aabc	9510a2a3-8186-46b0-ac25-d3760612aabc	{"sub": "9510a2a3-8186-46b0-ac25-d3760612aabc", "name": "Harsh", "role": "professional", "email": "harsh1248gupta@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-03-02 07:41:00.380119+00	2026-03-02 07:41:00.380169+00	2026-03-02 07:41:00.380169+00	6ea5393c-f7c9-4406-9e3e-7426be494a45
cf2e5e84-fcde-4e13-936b-6ab146b8c638	cf2e5e84-fcde-4e13-936b-6ab146b8c638	{"sub": "cf2e5e84-fcde-4e13-936b-6ab146b8c638", "email": "admin@healthcare.com", "email_verified": false, "phone_verified": false}	email	2026-03-09 06:32:16.007702+00	2026-03-09 06:32:16.008239+00	2026-03-09 06:32:16.008239+00	bd12b77d-3a20-4118-a707-92d486414bd7
b9d2077d-69b6-44ba-8c5b-34f960c795e3	b9d2077d-69b6-44ba-8c5b-34f960c795e3	{"sub": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "name": "Vishal Gupta", "role": "professional", "email": "vishalcric.dav@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-04-04 10:53:15.117475+00	2026-04-04 10:53:15.117528+00	2026-04-04 10:53:15.117528+00	70d6f24a-b966-458c-aaa7-67a53f24469f
05cbe7bb-2908-4619-8fc8-0e2c82c8d792	05cbe7bb-2908-4619-8fc8-0e2c82c8d792	{"sub": "05cbe7bb-2908-4619-8fc8-0e2c82c8d792", "name": "Testing  news ", "role": "client", "email": "harsh2901.websenor@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-04-04 13:52:20.55898+00	2026-04-04 13:52:20.559043+00	2026-04-04 13:52:20.559043+00	cf69c84d-c674-42ef-8dac-1549df6a42ae
06db9b38-80e1-4933-b020-17d9c9dff899	06db9b38-80e1-4933-b020-17d9c9dff899	{"sub": "06db9b38-80e1-4933-b020-17d9c9dff899", "name": "Lisha Khatri", "role": "professional", "email": "mindfulhealiing@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-04-07 10:55:23.357639+00	2026-04-07 10:55:23.357686+00	2026-04-07 10:55:23.357686+00	f046eebb-a557-432c-adab-90393c86460b
21ffa85f-d84e-49b0-be7f-062710fedf4f	21ffa85f-d84e-49b0-be7f-062710fedf4f	{"sub": "21ffa85f-d84e-49b0-be7f-062710fedf4f", "name": "Aditya Jain", "role": "professional", "email": "aditya.jain00712@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-05-01 10:28:13.292422+00	2026-05-01 10:28:13.292881+00	2026-05-01 10:28:13.292881+00	c33ccf03-6570-458c-ad33-7474a563493f
cef0b74f-ea58-429f-b67a-7e3758d333e9	cef0b74f-ea58-429f-b67a-7e3758d333e9	{"sub": "cef0b74f-ea58-429f-b67a-7e3758d333e9", "name": "sdsdsdsdsddsd sdsddsd", "role": "professional", "email": "xagela3703@gixpos.com", "email_verified": true, "phone_verified": false}	email	2026-05-01 10:50:16.23477+00	2026-05-01 10:50:16.234823+00	2026-05-01 10:50:16.234823+00	be177d0e-4f12-44b1-aba3-4581700e84fe
6ee89e3c-d5cd-4788-a281-9459b6d4502d	6ee89e3c-d5cd-4788-a281-9459b6d4502d	{"sub": "6ee89e3c-d5cd-4788-a281-9459b6d4502d", "name": "Rishabh  Jain", "role": "professional", "email": "ujjaineye@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-05-20 07:18:12.090166+00	2026-05-20 07:18:12.090794+00	2026-05-20 07:18:12.090794+00	e280467a-9eb1-4ac2-a8f1-a54082a2eeba
278dd7ce-5591-458b-bde4-396e619ecc9f	278dd7ce-5591-458b-bde4-396e619ecc9f	{"sub": "278dd7ce-5591-458b-bde4-396e619ecc9f", "name": "Siddhant Mukherjee", "role": "professional", "email": "siddhant.sid1005@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-05-21 17:36:56.25143+00	2026-05-21 17:36:56.25148+00	2026-05-21 17:36:56.25148+00	b59cfdb0-69cb-4360-b239-3705d7d0dccb
180a8a45-6ab0-4caf-b724-7e5e85056ec4	180a8a45-6ab0-4caf-b724-7e5e85056ec4	{"sub": "180a8a45-6ab0-4caf-b724-7e5e85056ec4", "name": "Ronak  Gupta", "role": "client", "email": "secondronak@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-07-03 02:46:19.566349+00	2026-07-03 02:46:19.566769+00	2026-07-03 02:46:19.566769+00	f3bc1334-6169-471f-9a47-f56aefa8e4a0
c38b686a-a6f1-41ee-b7e2-5b7abb650fc5	c38b686a-a6f1-41ee-b7e2-5b7abb650fc5	{"sub": "c38b686a-a6f1-41ee-b7e2-5b7abb650fc5", "name": "Harsh  Testtttt", "role": "professional", "email": "harsh@yopmail.com", "email_verified": false, "phone_verified": false}	email	2026-08-30 12:57:06.411471+00	2026-08-30 12:57:06.411531+00	2026-08-30 12:57:06.411531+00	9ae5fb83-c4d1-45d1-bb02-bd26f3e6e806
aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"sub": "aa63a21c-bb5a-482a-9cc6-fbb4965c6da1", "name": "Dakshita Bhardwaj", "role": "professional", "email": "dakshita.aiesec@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-08-31 07:53:00.274251+00	2026-08-31 07:53:00.274902+00	2026-08-31 07:53:00.274902+00	73b8704b-fb67-410f-b40b-aece73bdd2e8
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.instances (id, uuid, raw_base_config, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_amr_claims (session_id, created_at, updated_at, authentication_method, id) FROM stdin;
aecc0ca5-d93a-456f-bf58-b6bf753dfff5	2026-04-04 13:53:39.337673+00	2026-04-04 13:53:39.337673+00	password	b8b6a73e-1cb7-44e3-87f9-12f930325d7a
502144ba-fa08-4844-856e-c96922bf4e41	2026-04-07 10:56:50.224896+00	2026-04-07 10:56:50.224896+00	password	250586df-0c75-4954-8918-db3123678ab0
ca1ce062-c27c-4cf0-9305-ce721b2fcf86	2026-05-20 07:18:12.153069+00	2026-05-20 07:18:12.153069+00	password	bc4f3f7d-7a3d-464e-a9db-259412e7d103
803e25b7-4d90-43ec-b762-f46f440ebf60	2026-05-21 17:36:56.308318+00	2026-05-21 17:36:56.308318+00	password	cd57bc69-9ca7-419a-954f-d2da80ac27e0
cb520683-2be7-4d90-b300-76aa28191bbc	2026-07-03 02:46:19.622288+00	2026-07-03 02:46:19.622288+00	password	5c48084e-07d2-4f9f-97e4-891ae4ce190d
3b39d11f-6c9e-4ca6-8a73-72eb06049b56	2026-07-03 03:29:43.292859+00	2026-07-03 03:29:43.292859+00	password	7919d902-1111-45f2-b5fd-14abfba577b6
74ef32bf-3e1a-4138-ab42-584db9cd76da	2026-09-15 15:23:55.265541+00	2026-09-15 15:23:55.265541+00	password	7a3dd409-9724-4258-9a9e-cc608dea4dfd
bf67fa74-0b8e-48a4-9fa7-1543064760d2	2026-09-15 16:58:54.982368+00	2026-09-15 16:58:54.982368+00	password	7ad30fd6-b571-42b8-a060-39c1eda83f35
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_challenges (id, factor_id, created_at, verified_at, ip_address, otp_code, web_authn_session_data) FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_factors (id, user_id, friendly_name, factor_type, status, created_at, updated_at, secret, phone, last_challenged_at, web_authn_credential, web_authn_aaguid, last_webauthn_challenge_data) FROM stdin;
\.


--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_recovery_code_sets (id, user_id, mfa_factor_id, failed_verification_count, verification_locked_until, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_recovery_codes (id, mfa_recovery_code_set_id, code_hash, consumed_at, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_authorizations (id, authorization_id, client_id, user_id, redirect_uri, scope, state, resource, code_challenge, code_challenge_method, response_type, status, authorization_code, created_at, expires_at, approved_at, nonce) FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_client_states (id, provider_type, code_verifier, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_clients (id, client_secret_hash, registration_type, redirect_uris, grant_types, client_name, client_uri, logo_uri, created_at, updated_at, deleted_at, client_type, token_endpoint_auth_method) FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_consents (id, user_id, client_id, scopes, granted_at, revoked_at) FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.one_time_tokens (id, user_id, token_type, token_hash, relates_to, created_at, updated_at, expires_at) FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.refresh_tokens (instance_id, id, token, user_id, revoked, created_at, updated_at, parent, session_id) FROM stdin;
00000000-0000-0000-0000-000000000000	51	rbry4gt7tgqx	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-13 08:01:20.195047+00	2026-04-13 09:07:18.536136+00	xerj5ozaglki	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	179	lom5cynhsp3q	6ee89e3c-d5cd-4788-a281-9459b6d4502d	t	2026-05-20 07:18:12.14076+00	2026-05-20 09:14:52.984457+00	\N	ca1ce062-c27c-4cf0-9305-ce721b2fcf86
00000000-0000-0000-0000-000000000000	53	uahgucixxfs6	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-13 09:07:18.551274+00	2026-04-13 11:49:38.504121+00	rbry4gt7tgqx	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	180	pccsto7kj2y7	6ee89e3c-d5cd-4788-a281-9459b6d4502d	t	2026-05-20 09:14:53.003998+00	2026-05-21 04:35:31.178963+00	lom5cynhsp3q	ca1ce062-c27c-4cf0-9305-ce721b2fcf86
00000000-0000-0000-0000-000000000000	190	k6fhzizcsvhg	278dd7ce-5591-458b-bde4-396e619ecc9f	f	2026-05-21 17:36:56.29579+00	2026-05-21 17:36:56.29579+00	\N	803e25b7-4d90-43ec-b762-f46f440ebf60
00000000-0000-0000-0000-000000000000	184	cg6dy3nazpmf	6ee89e3c-d5cd-4788-a281-9459b6d4502d	t	2026-05-21 04:35:31.194691+00	2026-05-21 18:12:02.406864+00	pccsto7kj2y7	ca1ce062-c27c-4cf0-9305-ce721b2fcf86
00000000-0000-0000-0000-000000000000	191	3outznunt3sb	6ee89e3c-d5cd-4788-a281-9459b6d4502d	t	2026-05-21 18:12:02.440133+00	2026-05-21 19:36:46.908803+00	cg6dy3nazpmf	ca1ce062-c27c-4cf0-9305-ce721b2fcf86
00000000-0000-0000-0000-000000000000	60	at5k3gu5fgey	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-13 11:49:38.516571+00	2026-04-19 08:50:04.361618+00	uahgucixxfs6	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	72	z4vo6ncuhlea	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-19 08:50:04.384141+00	2026-04-19 08:54:36.26992+00	at5k3gu5fgey	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	73	pzyanft7idd4	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-19 08:54:36.355511+00	2026-04-19 15:02:39.066297+00	z4vo6ncuhlea	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	74	syzzoyxoazx6	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-19 15:02:39.083753+00	2026-04-20 05:52:57.105779+00	pzyanft7idd4	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	75	rof4wbhthytp	06db9b38-80e1-4933-b020-17d9c9dff899	f	2026-04-20 05:52:57.127278+00	2026-04-20 05:52:57.127278+00	syzzoyxoazx6	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	195	l4p7tjh4sqme	6ee89e3c-d5cd-4788-a281-9459b6d4502d	t	2026-05-21 19:36:46.939649+00	2026-05-27 15:14:06.037885+00	3outznunt3sb	ca1ce062-c27c-4cf0-9305-ce721b2fcf86
00000000-0000-0000-0000-000000000000	197	rm6ovpwnnfoq	6ee89e3c-d5cd-4788-a281-9459b6d4502d	f	2026-05-27 15:14:06.06011+00	2026-05-27 15:14:06.06011+00	l4p7tjh4sqme	ca1ce062-c27c-4cf0-9305-ce721b2fcf86
00000000-0000-0000-0000-000000000000	40	wpxtkx4s2rle	05cbe7bb-2908-4619-8fc8-0e2c82c8d792	f	2026-04-04 13:53:39.33632+00	2026-04-04 13:53:39.33632+00	\N	aecc0ca5-d93a-456f-bf58-b6bf753dfff5
00000000-0000-0000-0000-000000000000	292	5whpudwmfjho	180a8a45-6ab0-4caf-b724-7e5e85056ec4	f	2026-07-03 02:46:19.607209+00	2026-07-03 02:46:19.607209+00	\N	cb520683-2be7-4d90-b300-76aa28191bbc
00000000-0000-0000-0000-000000000000	293	5lgafsimvsq5	180a8a45-6ab0-4caf-b724-7e5e85056ec4	t	2026-07-03 03:29:43.252411+00	2026-07-07 06:26:40.462759+00	\N	3b39d11f-6c9e-4ca6-8a73-72eb06049b56
00000000-0000-0000-0000-000000000000	42	gtjykquphwin	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-07 10:56:50.198595+00	2026-04-08 12:44:10.272334+00	\N	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	294	kpw6bf7dynrv	180a8a45-6ab0-4caf-b724-7e5e85056ec4	f	2026-07-07 06:26:40.482413+00	2026-07-07 06:26:40.482413+00	5lgafsimvsq5	3b39d11f-6c9e-4ca6-8a73-72eb06049b56
00000000-0000-0000-0000-000000000000	43	ozuopva5njhu	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-08 12:44:10.294443+00	2026-04-10 04:51:31.869472+00	gtjykquphwin	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	44	mgo2vgxh6wlv	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-10 04:51:31.905639+00	2026-04-13 05:17:25.036473+00	ozuopva5njhu	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	45	3icto2mn4phy	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-13 05:17:25.063251+00	2026-04-13 06:55:44.07482+00	mgo2vgxh6wlv	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	49	xerj5ozaglki	06db9b38-80e1-4933-b020-17d9c9dff899	t	2026-04-13 06:55:44.09289+00	2026-04-13 08:01:20.167805+00	3icto2mn4phy	502144ba-fa08-4844-856e-c96922bf4e41
00000000-0000-0000-0000-000000000000	323	br46h2a65f2x	cf2e5e84-fcde-4e13-936b-6ab146b8c638	t	2026-09-15 15:23:55.234952+00	2026-09-15 16:30:18.842411+00	\N	74ef32bf-3e1a-4138-ab42-584db9cd76da
00000000-0000-0000-0000-000000000000	324	x4rfdo34xp3q	cf2e5e84-fcde-4e13-936b-6ab146b8c638	f	2026-09-15 16:30:18.870791+00	2026-09-15 16:30:18.870791+00	br46h2a65f2x	74ef32bf-3e1a-4138-ab42-584db9cd76da
00000000-0000-0000-0000-000000000000	327	pkca5lcny7x6	cf2e5e84-fcde-4e13-936b-6ab146b8c638	t	2026-09-15 16:58:54.965541+00	2026-09-16 05:14:57.340791+00	\N	bf67fa74-0b8e-48a4-9fa7-1543064760d2
00000000-0000-0000-0000-000000000000	328	eshoc52pedm7	cf2e5e84-fcde-4e13-936b-6ab146b8c638	f	2026-09-16 05:14:57.362135+00	2026-09-16 05:14:57.362135+00	pkca5lcny7x6	bf67fa74-0b8e-48a4-9fa7-1543064760d2
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.saml_providers (id, sso_provider_id, entity_id, metadata_xml, metadata_url, attribute_mapping, created_at, updated_at, name_id_format) FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.saml_relay_states (id, sso_provider_id, request_id, for_email, redirect_to, created_at, updated_at, flow_state_id) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.schema_migrations (version) FROM stdin;
20171026211738
20171026211808
20171026211834
20180103212743
20180108183307
20180119214651
20180125194653
00
20210710035447
20210722035447
20210730183235
20210909172000
20210927181326
20211122151130
20211124214934
20211202183645
20220114185221
20220114185340
20220224000811
20220323170000
20220429102000
20220531120530
20220614074223
20220811173540
20221003041349
20221003041400
20221011041400
20221020193600
20221021073300
20221021082433
20221027105023
20221114143122
20221114143410
20221125140132
20221208132122
20221215195500
20221215195800
20221215195900
20230116124310
20230116124412
20230131181311
20230322519590
20230402418590
20230411005111
20230508135423
20230523124323
20230818113222
20230914180801
20231027141322
20231114161723
20231117164230
20240115144230
20240214120130
20240306115329
20240314092811
20240427152123
20240612123726
20240729123726
20240802193726
20240806073726
20241009103726
20250717082212
20250731150234
20250804100000
20250901200500
20250903112500
20250904133000
20250925093508
20251007112900
20251104100000
20251111201300
20251201000000
20260115000000
20260121000000
20260219120000
20260302000000
20260625000000
20260821000000
20260821010000
20260824000000
20260824000001
20260831180000
\.


--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.scim_tokens (id, sso_provider_id, token_hash, prefix, created_at, expires_at, revoked_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.scim_users (id, sso_provider_id, user_id, resource, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.sessions (id, user_id, created_at, updated_at, factor_id, aal, not_after, refreshed_at, user_agent, ip, tag, oauth_client_id, refresh_token_hmac_key, refresh_token_counter, scopes) FROM stdin;
cb520683-2be7-4d90-b300-76aa28191bbc	180a8a45-6ab0-4caf-b724-7e5e85056ec4	2026-07-03 02:46:19.589478+00	2026-07-03 02:46:19.589478+00	\N	aal1	\N	\N	node	54.242.211.216	\N	\N	\N	\N	\N
803e25b7-4d90-43ec-b762-f46f440ebf60	278dd7ce-5591-458b-bde4-396e619ecc9f	2026-05-21 17:36:56.283972+00	2026-05-21 17:36:56.283972+00	\N	aal1	\N	\N	node	32.198.88.220	\N	\N	\N	\N	\N
3b39d11f-6c9e-4ca6-8a73-72eb06049b56	180a8a45-6ab0-4caf-b724-7e5e85056ec4	2026-07-03 03:29:43.218101+00	2026-07-07 06:26:40.498271+00	\N	aal1	\N	2026-07-07 06:26:40.498161	Dart/3.10 (dart:io)	27.54.185.34	\N	\N	\N	\N	\N
502144ba-fa08-4844-856e-c96922bf4e41	06db9b38-80e1-4933-b020-17d9c9dff899	2026-04-07 10:56:50.175099+00	2026-04-20 05:53:02.931612+00	\N	aal1	\N	2026-04-20 05:53:02.931501	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36	49.36.177.39	\N	\N	\N	\N	\N
ca1ce062-c27c-4cf0-9305-ce721b2fcf86	6ee89e3c-d5cd-4788-a281-9459b6d4502d	2026-05-20 07:18:12.130086+00	2026-05-27 15:14:11.872886+00	\N	aal1	\N	2026-05-27 15:14:11.872224	node	3.215.73.149	\N	\N	\N	\N	\N
aecc0ca5-d93a-456f-bf58-b6bf753dfff5	05cbe7bb-2908-4619-8fc8-0e2c82c8d792	2026-04-04 13:53:39.331304+00	2026-04-04 13:53:39.331304+00	\N	aal1	\N	\N	node	122.168.84.84	\N	\N	\N	\N	\N
74ef32bf-3e1a-4138-ab42-584db9cd76da	cf2e5e84-fcde-4e13-936b-6ab146b8c638	2026-09-15 15:23:55.168927+00	2026-09-15 16:30:18.89151+00	\N	aal1	\N	2026-09-15 16:30:18.891407	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36	223.188.68.107	\N	\N	\N	\N	\N
bf67fa74-0b8e-48a4-9fa7-1543064760d2	cf2e5e84-fcde-4e13-936b-6ab146b8c638	2026-09-15 16:58:54.941295+00	2026-09-16 12:35:02.172091+00	\N	aal1	\N	2026-09-16 12:35:02.171996	node	98.93.185.21	\N	\N	\N	\N	\N
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.sso_domains (id, sso_provider_id, domain, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.sso_providers (id, resource_id, created_at, updated_at, disabled) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, invited_at, confirmation_token, confirmation_sent_at, recovery_token, recovery_sent_at, email_change_token_new, email_change, email_change_sent_at, last_sign_in_at, raw_app_meta_data, raw_user_meta_data, is_super_admin, created_at, updated_at, phone, phone_confirmed_at, phone_change, phone_change_token, phone_change_sent_at, email_change_token_current, email_change_confirm_status, banned_until, reauthentication_token, reauthentication_sent_at, is_sso_user, deleted_at, is_anonymous) FROM stdin;
00000000-0000-0000-0000-000000000000	3bd77851-510e-469a-ab79-87d591d90cad	authenticated	authenticated	harsh.ixora@gmail.com	$2a$10$eiu0wYqnQ164dx2zZKwOC.9y0oYlieH3RTrpp5NsOhx7Cyzs5FUd6	2026-03-01 17:27:48.849508+00	\N		2026-03-01 17:23:13.230507+00		\N			\N	2026-09-01 16:30:09.975421+00	{"provider": "email", "providers": ["email"]}	{"sub": "3bd77851-510e-469a-ab79-87d591d90cad", "name": "sgsgdsvybr", "role": "client", "email": "harsh.ixora@gmail.com", "image": "https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/profiles/3bd77851-510e-469a-ab79-87d591d90cad/1776086543948.webp", "email_verified": true, "phone_verified": false}	\N	2026-03-01 17:23:13.154971+00	2026-09-01 17:48:43.016187+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	c38b686a-a6f1-41ee-b7e2-5b7abb650fc5	authenticated	authenticated	harsh@yopmail.com	$2a$10$jVLaKo4hXBPkzT5.blapoubdHFvAVREi8ZpT/SoRa74pPX0j9OIT2	2026-08-30 12:57:06.42805+00	\N		\N		\N			\N	2026-08-30 12:57:18.664407+00	{"provider": "email", "providers": ["email"]}	{"sub": "c38b686a-a6f1-41ee-b7e2-5b7abb650fc5", "name": "Harsh  Testtttt", "role": "professional", "email": "harsh@yopmail.com", "email_verified": true, "phone_verified": false}	\N	2026-08-30 12:57:06.309772+00	2026-08-30 12:57:18.674017+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	9510a2a3-8186-46b0-ac25-d3760612aabc	authenticated	authenticated	harsh1248gupta@gmail.com	$2a$10$KXcnnJjmYDoG/roL4wbkJOErFuMD66NhEMZFaN9ZdN.lWSqZFV9q6	2026-03-02 07:41:11.393403+00	\N		2026-03-02 07:41:00.399569+00		\N			\N	2026-07-02 09:15:08.745636+00	{"provider": "email", "providers": ["email"]}	{"sub": "9510a2a3-8186-46b0-ac25-d3760612aabc", "name": "Harsh", "role": "professional", "email": "harsh1248gupta@gmail.com", "image": "https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/profiles/9510a2a3-8186-46b0-ac25-d3760612aabc/1776084934982.webp", "name_title": "Prof.", "email_verified": true, "phone_verified": false}	\N	2026-03-02 07:41:00.35222+00	2026-07-02 09:15:08.800862+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	b9d2077d-69b6-44ba-8c5b-34f960c795e3	authenticated	authenticated	vishalcric.dav@gmail.com	$2a$10$t/w4.UC1Ci.6ZpWexufgMO1LxYWsCszCXhRD0ByacFAaD.lIhOnFK	2026-04-04 10:54:09.312503+00	\N		2026-04-04 10:53:15.188963+00		\N			\N	2026-06-24 17:48:39.952934+00	{"provider": "email", "providers": ["email"]}	{"sub": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "name": "Vishal Gupta", "role": "professional", "email": "vishalcric.dav@gmail.com", "image": "https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/profiles/b9d2077d-69b6-44ba-8c5b-34f960c795e3/1777630856177.webp", "name_title": "Mr.", "email_verified": true, "phone_verified": false}	\N	2026-04-04 10:53:15.030113+00	2026-06-30 19:00:05.762796+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	180a8a45-6ab0-4caf-b724-7e5e85056ec4	authenticated	authenticated	secondronak@gmail.com	$2a$10$OqS6jE/fm9IfA20Q5Ww2R.TxkUSlWDVsNvX7uX5mfgV1EV5jRz2yi	2026-07-03 02:46:19.575033+00	\N		\N		\N			\N	2026-07-03 03:29:43.216798+00	{"provider": "email", "providers": ["email"]}	{"sub": "180a8a45-6ab0-4caf-b724-7e5e85056ec4", "name": "Ronak  Gupta", "role": "client", "email": "secondronak@gmail.com", "email_verified": true, "phone_verified": false}	\N	2026-07-03 02:46:19.517219+00	2026-07-07 06:26:40.490068+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	05cbe7bb-2908-4619-8fc8-0e2c82c8d792	authenticated	authenticated	harsh2901.websenor@gmail.com	$2a$10$uNjmy/DS4gjZgRhAbwmALuafjtcaadyNxK7UgqALKvwgltXBQtEzu	2026-04-04 13:53:16.240309+00	\N		2026-04-04 13:52:20.583033+00		\N			\N	2026-04-04 13:53:39.331215+00	{"provider": "email", "providers": ["email"]}	{"sub": "05cbe7bb-2908-4619-8fc8-0e2c82c8d792", "name": "Testing  news ", "role": "client", "email": "harsh2901.websenor@gmail.com", "email_verified": true, "phone_verified": false}	\N	2026-04-04 13:52:20.486304+00	2026-04-04 13:53:39.33732+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	cf2e5e84-fcde-4e13-936b-6ab146b8c638	authenticated	authenticated	admin@healthcare.com	$2a$10$SKsI5nauSDzMqNTSwCnTZ.UeKvgUq0M5HpMvLC0N18oILqJve5a3.	2026-03-09 06:32:16.012695+00	\N		\N		\N			\N	2026-09-15 16:58:54.94084+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-03-09 06:32:15.998703+00	2026-09-16 05:14:57.373082+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	06db9b38-80e1-4933-b020-17d9c9dff899	authenticated	authenticated	mindfulhealiing@gmail.com	$2a$10$2wtuB9N6dAufdfdW86hG9OzRD17s9HHVn.aW3v8oMK63THEaujywC	2026-04-07 10:55:53.639503+00	\N		2026-04-07 10:55:23.377783+00		\N			\N	2026-04-07 10:56:50.175004+00	{"provider": "email", "providers": ["email"]}	{"sub": "06db9b38-80e1-4933-b020-17d9c9dff899", "name": "Lisha Khatri", "role": "professional", "email": "mindfulhealiing@gmail.com", "image": "https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/profiles/06db9b38-80e1-4933-b020-17d9c9dff899/1775652368109.webp", "name_title": "Ms.", "email_verified": true, "phone_verified": false}	\N	2026-04-07 10:55:23.316713+00	2026-04-20 05:52:57.137124+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	21ffa85f-d84e-49b0-be7f-062710fedf4f	authenticated	authenticated	aditya.jain00712@gmail.com	$2a$10$eoMP5D5AX8fhiOYlTrm9S.VzetutvCBf3/R2Eq7E2u34SSQ79KgYa	2026-05-01 10:36:18.645718+00	\N		2026-05-01 10:28:13.317568+00		\N			\N	2026-05-20 07:14:52.567994+00	{"provider": "email", "providers": ["email"]}	{"sub": "21ffa85f-d84e-49b0-be7f-062710fedf4f", "name": "Aditya Jain", "role": "professional", "email": "aditya.jain00712@gmail.com", "name_title": "Dr.", "email_verified": true, "phone_verified": false}	\N	2026-05-01 10:28:13.254445+00	2026-05-20 07:14:52.614558+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	cef0b74f-ea58-429f-b67a-7e3758d333e9	authenticated	authenticated	xagela3703@gixpos.com	$2a$10$ccedI0fz1Z.NIgaCvC6esupafshZCeSeF.FWhwfWlq9/AMqATiM3C	2026-05-01 10:50:35.415384+00	\N		2026-05-01 10:50:16.265803+00		\N			\N	2026-05-18 08:00:04.48104+00	{"provider": "email", "providers": ["email"]}	{"sub": "cef0b74f-ea58-429f-b67a-7e3758d333e9", "name": "sdsdsdsdsddsd sdsddsd", "role": "professional", "email": "xagela3703@gixpos.com", "email_verified": true, "phone_verified": false}	\N	2026-05-01 10:50:16.128713+00	2026-05-18 08:00:04.536539+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	authenticated	authenticated	dakshita.aiesec@gmail.com	$2a$10$XyzG3goW.JLaTrTAWIzQCOtxnlTe0LnJOcY6GiZLuZkaRA7Kg8x3a	2026-08-31 07:53:00.29326+00	\N		\N		\N			\N	2026-09-01 04:34:01.395216+00	{"provider": "email", "providers": ["email"]}	{"sub": "aa63a21c-bb5a-482a-9cc6-fbb4965c6da1", "name": "Dakshita Bhardwaj", "role": "professional", "email": "dakshita.aiesec@gmail.com", "image": "https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/profiles/aa63a21c-bb5a-482a-9cc6-fbb4965c6da1/1788167178858.webp", "email_verified": true, "phone_verified": false}	\N	2026-08-31 07:53:00.187046+00	2026-09-01 05:52:57.870716+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	278dd7ce-5591-458b-bde4-396e619ecc9f	authenticated	authenticated	siddhant.sid1005@gmail.com	$2a$10$b2tEtzUOkkWSkpifYNxkJu0uQ9cmFkidBPo.KuxJPkyXj1kUiAyHK	2026-05-21 17:36:56.267801+00	\N		\N		\N			\N	2026-05-21 17:36:56.283879+00	{"provider": "email", "providers": ["email"]}	{"sub": "278dd7ce-5591-458b-bde4-396e619ecc9f", "name": "Siddhant Mukherjee", "role": "professional", "email": "siddhant.sid1005@gmail.com", "email_verified": true, "phone_verified": false}	\N	2026-05-21 17:36:56.18781+00	2026-05-21 17:36:56.307723+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	6ee89e3c-d5cd-4788-a281-9459b6d4502d	authenticated	authenticated	ujjaineye@gmail.com	$2a$10$XADD717BD5dhOhtfnLA68uONlq/9tRdSvSY.0LQeh4WIVTvmxRAeq	2026-05-20 07:18:12.107835+00	\N		\N		\N			\N	2026-05-20 07:18:12.129311+00	{"provider": "email", "providers": ["email"]}	{"sub": "6ee89e3c-d5cd-4788-a281-9459b6d4502d", "name": "Rishabh  Jain", "role": "professional", "email": "ujjaineye@gmail.com", "email_verified": true, "phone_verified": false}	\N	2026-05-20 07:18:11.995381+00	2026-05-27 15:14:06.076622+00	\N	\N			\N		0	\N		\N	f	\N	f
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.webauthn_challenges (id, user_id, challenge_type, session_data, created_at, expires_at) FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.webauthn_credentials (id, user_id, credential_id, public_key, attestation_type, aaguid, sign_count, transports, backup_eligible, backed_up, friendly_name, created_at, updated_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: admin_notifications; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.admin_notifications (id, type, title, body, actor_user_id, metadata, read_at, created_at) FROM stdin;
829986f3-7f3c-47eb-ba5f-773684754c72	professional.profile_updated	Professional: profile updated	Harsh has updated specialization from Neurologist to Psychiatrist.\nHarsh has updated name title (salutation) from Dr. to Prof..	9510a2a3-8186-46b0-ac25-d3760612aabc	{"changes": [{"to": "Psychiatrist", "from": "Neurologist", "label": "specialization"}, {"to": "Prof.", "from": "Dr.", "label": "name title (salutation)"}], "section": "profile", "actor_name": "Harsh", "actor_role": "professional"}	2026-05-01 13:55:48.065+00	2026-05-01 13:53:16.859502+00
63f20531-7c04-42f7-b7cb-4d60c8d2a7f8	newsletter.unsubscribed	Newsletter unsubscribe	harsh2902@gmail.com unsubscribed from the newsletter.	cf2e5e84-fcde-4e13-936b-6ab146b8c638	{"email": "harsh2902@gmail.com", "status": "unsubscribed", "subscriber_id": 8, "previous_status": "active"}	2026-05-11 08:27:33.513+00	2026-05-10 15:26:04.184369+00
e1e308f3-3242-4016-8c99-a7b67ea24b52	newsletter.unsubscribed	Newsletter unsubscribe	harsh.wooden@mail.com unsubscribed from the newsletter.	cf2e5e84-fcde-4e13-936b-6ab146b8c638	{"email": "harsh.wooden@mail.com", "status": "unsubscribed", "subscriber_id": 7, "previous_status": "resubscribed"}	2026-05-11 08:27:33.513+00	2026-05-10 15:26:09.015117+00
675882bd-847c-40e9-b2c7-2a366d29003b	newsletter.subscribed	New newsletter subscription	ipotech24@gmail.com subscribed to the newsletter.	\N	{"email": "ipotech24@gmail.com", "status": "active", "subscriber_id": 9, "previous_status": null}	2026-05-11 08:27:33.513+00	2026-05-11 05:33:00.552619+00
6e3f3cb4-e8b8-4ba4-8888-327d392ebae5	newsletter.unsubscribed	Newsletter unsubscribe	ipotech24@gmail.com unsubscribed from the newsletter.	cf2e5e84-fcde-4e13-936b-6ab146b8c638	{"email": "ipotech24@gmail.com", "status": "unsubscribed", "subscriber_id": 9, "previous_status": "active"}	2026-05-11 08:27:33.513+00	2026-05-11 05:37:24.110667+00
2797e290-142b-4c88-9d16-9536d9498287	newsletter.subscribed	New newsletter subscription	ipotech24@gmail.com subscribed to the newsletter.	\N	{"email": "ipotech24@gmail.com", "status": "active", "subscriber_id": 10, "previous_status": null}	2026-05-11 08:27:33.513+00	2026-05-11 05:37:43.435667+00
8c40eecb-ddb0-430e-955d-aff322473bbc	newsletter.resubscribed	Newsletter resubscribe	harsh.ixora@gmail.com resubscribed to the newsletter.	\N	{"email": "harsh.ixora@gmail.com", "status": "resubscribed", "subscriber_id": 3, "previous_status": "unsubscribed"}	2026-05-11 08:27:33.513+00	2026-05-11 05:43:20.788652+00
fe51c5a8-0274-4234-a9b7-dea2ee409ea7	newsletter.subscribed	New newsletter subscription	harsh.wooden@gmail.com subscribed to the newsletter.	\N	{"email": "harsh.wooden@gmail.com", "status": "active", "subscriber_id": 11, "previous_status": null}	2026-05-11 08:27:33.513+00	2026-05-11 05:45:00.588557+00
84d1f829-2d22-445a-9688-159de1ccfdd4	guest.appointment_request	Guest consultation request	Charchita Gupta — 2026-05-23 15:30	\N	{"city": "Indore", "email": "charchita1597@gmail.com", "state": "Madhya Pradesh", "category": "Women's Health", "professional_id": null, "guest_appointment_id": "95791710-98a1-4458-b211-c636d992833e"}	2026-05-16 09:06:01.028+00	2026-05-15 05:21:42.490288+00
e74c9c90-df1c-4978-8cf7-c9643db71460	guest.appointment_request	Guest consultation request	Charchita Gupta — 2026-05-23 15:30	\N	{"city": "Indore", "email": "charchita1597@gmail.com", "state": "Madhya Pradesh", "category": "Women's Health", "professional_id": null, "guest_appointment_id": "6fb3a098-a9d3-42f6-984c-6b9ffadc2997"}	2026-05-16 09:06:01.028+00	2026-05-15 05:21:43.691149+00
4a42b750-853d-4102-99f3-be674b2ed507	user.registered	New user registered	Mansi M (client)	\N	{"role": "client", "email": "mansimeena2326@gmail.com", "user_id": "8a5ec858-3b61-453a-aa19-008680673ebc"}	2026-05-07 19:01:26.363+00	2026-05-07 18:56:25.607723+00
a34f886f-4344-4bc7-8c75-c3954d2b2666	guest.appointment_request	Guest consultation request	Mansi Meena — 2026-05-08 11:00	\N	{"city": "Chandigarh", "email": "mansimeena2326@gmail.com", "state": "Chandigarh", "category": "Mental Health", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "8c8b430b-06d9-4e22-8122-5ea7514feed6"}	2026-05-07 19:01:29.178+00	2026-05-07 18:59:45.259668+00
61bcb9e9-93a3-44d3-8b30-c52697791bfb	guest.appointment_request	Guest consultation request	Mansi Meena — 2026-05-08 11:00	\N	{"city": "Chandigarh", "email": "mansimeena2326@gmail.com", "state": "Chandigarh", "category": "Mental Health", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "cd4ce140-0be5-40d3-87f7-0f556e5924bd"}	2026-05-07 19:01:31.503+00	2026-05-07 19:00:16.803107+00
bf368553-0b3a-4e9d-b8ff-fa96cdfe88fa	user.profile_image_updated	Profile photo updated	A user uploaded or changed their profile image.	\N	{}	2026-05-11 08:27:33.513+00	2026-05-10 18:55:01.766086+00
ea242ea5-1ecb-44b2-b9c8-dbe6a5ca54d1	newsletter.subscribed	New newsletter subscription	mansimeena2326@gmail.com subscribed to the newsletter.	\N	{"email": "mansimeena2326@gmail.com", "status": "active", "subscriber_id": 12, "previous_status": null}	2026-05-16 09:06:01.028+00	2026-05-15 14:56:40.594928+00
1d63f375-de73-4ea4-84ab-cd3bbc24811d	user.registered	New user registered	teset testes (client)	\N	{"role": "client", "email": "harsh.ixora@gmail.comg", "user_id": "522a7a77-91fe-4419-bdbf-8341d9bddfeb"}	2026-05-16 09:06:01.028+00	2026-05-14 11:16:53.925047+00
eb2452f2-605d-402a-b05f-79e1423ce762	user.registered	New user registered	sdsdsdsdsddsd sdsddsd (professional)	cef0b74f-ea58-429f-b67a-7e3758d333e9	{"role": "professional", "email": "xagela3703@gixpos.com", "user_id": "cef0b74f-ea58-429f-b67a-7e3758d333e9"}	2026-05-21 08:38:24.933+00	2026-05-16 11:00:23.553147+00
48785dce-9ce1-437e-99a7-3be88bd7a650	guest.appointment_request	Guest consultation request	sdsdsdsdsddsd sdsddsd — 2026-05-22 14:00	cef0b74f-ea58-429f-b67a-7e3758d333e9	{"city": "Ujjain", "email": "xagela3703@gixpos.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "eac11ef4-88e4-422f-a52b-7ecd0e4d9f9b"}	2026-05-21 08:38:24.933+00	2026-05-16 11:37:44.248022+00
609df667-e5d6-4f38-b9c7-af4ff7674067	guest.appointment_request	Guest consultation request	sdsdsdsdsddsd sdsddsd — 2026-05-29 14:00	cef0b74f-ea58-429f-b67a-7e3758d333e9	{"city": "Ujjain", "email": "xagela3703@gixpos.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "ef5bb75f-d628-4b2c-8c57-177f7f143296"}	2026-05-21 08:38:24.933+00	2026-05-16 11:42:35.051972+00
c2e97eb0-d7e7-4de0-8bfe-9f522a92b125	guest.appointment_request	Guest consultation request	Harsh Gupta — 2026-05-26 18:00	\N	{"city": "Indore", "email": "harsh.ixora@gmail.com", "state": "Madhya Pradesh", "category": "Mental Health", "professional_id": null, "guest_appointment_id": "8e929f26-402f-4fd2-845f-da7c2fd32bda"}	2026-05-21 08:38:24.933+00	2026-05-16 12:04:35.702595+00
88eb5989-c74f-4885-a2cc-5d6789c56f18	user.registered	New user registered	Rishabh  Jain (professional)	6ee89e3c-d5cd-4788-a281-9459b6d4502d	{"role": "professional", "email": "ujjaineye@gmail.com", "user_id": "6ee89e3c-d5cd-4788-a281-9459b6d4502d"}	2026-05-21 08:38:24.933+00	2026-05-20 07:18:11.991717+00
b2d6d207-eaf8-4eb0-b4da-ae63c020419c	newsletter.subscribed	New newsletter subscription	harsh.ixora@gmail.comaa subscribed to the newsletter.	\N	{"email": "harsh.ixora@gmail.comaa", "status": "active", "subscriber_id": 13, "previous_status": null}	2026-05-21 08:38:24.933+00	2026-05-20 15:22:50.1933+00
765a87d6-2d87-4407-a6b4-5671c054d5f2	newsletter.subscribed	New newsletter subscription	harsh.ixora@gmail.comhh subscribed to the newsletter.	\N	{"email": "harsh.ixora@gmail.comhh", "status": "active", "subscriber_id": 14, "previous_status": null}	2026-05-21 08:38:24.933+00	2026-05-20 15:23:17.890246+00
61177216-c5b2-43be-9c87-a2c7477282d7	newsletter.subscribed	New newsletter subscription	harsh.ixora@gmail.comas subscribed to the newsletter.	\N	{"email": "harsh.ixora@gmail.comas", "status": "active", "subscriber_id": 15, "previous_status": null}	2026-05-21 08:38:24.933+00	2026-05-20 15:23:27.890535+00
a09a2988-433c-4b5d-835b-67fa99cbab22	newsletter.subscribed	New newsletter subscription	harsh.ixora@gmail.comaai subscribed to the newsletter.	\N	{"email": "harsh.ixora@gmail.comaai", "status": "active", "subscriber_id": 16, "previous_status": null}	2026-05-21 08:38:24.933+00	2026-05-20 15:23:37.370557+00
4c500a2d-058b-45c4-9de1-ee39c32a28d8	professional.calendar_slot_removed	Calendar: weekly slot removed	Harsh removed Monday 09:00–17:00.	9510a2a3-8186-46b0-ac25-d3760612aabc	{"section": "calendar", "actor_name": "Harsh", "actor_role": "professional", "day_of_week": 1}	2026-05-21 08:38:24.933+00	2026-05-20 17:25:32.038758+00
34d6e777-c335-4ac3-97d6-a8c1e3082797	professional.calendar_slot_removed	Calendar: weekly slot removed	Harsh removed Monday 09:00–17:00.	9510a2a3-8186-46b0-ac25-d3760612aabc	{"section": "calendar", "actor_name": "Harsh", "actor_role": "professional", "day_of_week": 1}	2026-05-21 08:38:24.933+00	2026-05-20 17:25:34.791126+00
be53acef-c826-4ab9-bb3e-6cfd7c8eee25	user.registered	New user registered	Siddhant Mukherjee (professional)	278dd7ce-5591-458b-bde4-396e619ecc9f	{"role": "professional", "email": "siddhant.sid1005@gmail.com", "user_id": "278dd7ce-5591-458b-bde4-396e619ecc9f"}	2026-05-21 18:47:22.656+00	2026-05-21 17:36:56.186569+00
30528011-5854-4923-b025-ebdf3d805e67	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-06 10:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Ujjain", "email": "harsh.ixora@gmail.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "7df0864a-75d9-468a-ae06-db699483b0b5"}	2026-06-11 15:20:02.215+00	2026-06-05 15:24:14.75575+00
a7b32a81-8128-4fbe-80fc-6010eb4ecedf	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-09 10:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Delhi", "email": "harsh.ixora@gmail.com", "state": "Delhi", "category": "Rehabilitation counsellor", "professional_id": "06db9b38-80e1-4933-b020-17d9c9dff899", "guest_appointment_id": "9f751df1-09b2-4bb3-9fc6-51ae75307659"}	2026-06-11 15:20:03.675+00	2026-06-05 15:07:23.179747+00
795ca2ed-60d8-45ed-bcdf-10dc159d2ea8	user.registered	New user registered	sadasda asdasdadasd (client)	\N	{"role": "client", "email": "asdadasd@sdffg.sfgdfg", "user_id": "e2acc0b7-7c78-4079-835f-130b64df8a0b"}	\N	2026-06-16 11:55:29.828658+00
2cc4d7ee-59d3-4a95-a08d-3baa961fe003	user.registered	New user registered	sdfsdfsdf sdf sdfsdf (client)	\N	{"role": "client", "email": "fsfdfsdfsf@dsfd.sdf", "user_id": "6857823a-3d0f-4aa6-ae0c-696ec07fb2bb"}	\N	2026-06-16 10:40:23.994195+00
6f305764-b835-488e-bf93-a494603cf096	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-17 10:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Ujjain", "email": "harsh.ixora@gmail.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "bc46bbb0-929b-4f16-b07a-4aab889d22a6"}	\N	2026-06-16 12:39:14.186388+00
597976bd-8400-4cc9-9634-a633f4944280	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-25 14:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Delhi", "email": "harsh.ixora@gmail.com", "state": "Delhi", "category": "Rehabilitation counsellor", "professional_id": "06db9b38-80e1-4933-b020-17d9c9dff899", "guest_appointment_id": "6841214b-366d-4c05-b320-ea5a23af706c"}	\N	2026-06-24 10:01:12.071015+00
8ad0e308-6a3e-4805-a326-c55447421de8	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-27 13:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Ujjain", "email": "harsh.ixora@gmail.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "1dec4f1a-1269-4f0f-a3f3-a7a8b94d738e"}	\N	2026-06-24 10:37:48.623544+00
95bfaa00-1df2-4c6a-ab9b-fdca22dc33fb	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-25 11:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Ujjain", "email": "harsh.ixora@gmail.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "d7d2dd84-c97c-47a3-a648-21daa9eaff75"}	\N	2026-06-24 11:46:11.918819+00
92264689-a561-45fe-93c5-ed0298381f11	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-26 13:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Ujjain", "email": "harsh.ixora@gmail.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "369fdc87-35d5-4753-9cc4-7745ba148b3c"}	\N	2026-06-24 13:02:39.908319+00
224116a8-bb9f-4a34-8282-020a7e4ff95c	guest.appointment_request	Guest consultation request	Vishal Gupta — 2026-06-25 12:00	b9d2077d-69b6-44ba-8c5b-34f960c795e3	{"city": "Ujjain", "email": "vishalcric.dav@gmail.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "deefd759-2348-4736-8c63-fa64762e5c37"}	\N	2026-06-24 17:18:58.880479+00
ced62e9b-eb5a-4fc8-9764-0bd9000b1c8b	professional.calendar_slot_removed	Calendar: weekly slot removed	Harsh removed Tuesday 09:00–17:00.	9510a2a3-8186-46b0-ac25-d3760612aabc	{"section": "calendar", "actor_name": "Harsh", "actor_role": "professional", "day_of_week": 2}	\N	2026-06-25 11:39:15.459196+00
ea266b05-199e-421d-ac87-28448fb4bd75	professional.calendar_slot_removed	Calendar: weekly slot removed	Harsh removed Wednesday 09:00–17:00.	9510a2a3-8186-46b0-ac25-d3760612aabc	{"section": "calendar", "actor_name": "Harsh", "actor_role": "professional", "day_of_week": 3}	\N	2026-06-25 11:39:17.605984+00
0452eb8b-805c-4d2e-b90e-a488f9cec7a6	professional.calendar_slot_removed	Calendar: weekly slot removed	Harsh removed Thursday 09:00–17:58.	9510a2a3-8186-46b0-ac25-d3760612aabc	{"section": "calendar", "actor_name": "Harsh", "actor_role": "professional", "day_of_week": 4}	\N	2026-06-25 11:39:19.357007+00
c9385ea0-07d0-4c58-a054-12bc5000903c	professional.calendar_slot_added	Calendar: new weekly slot	Harsh has updated Calendar · Friday from — to 11:00–19:00.	9510a2a3-8186-46b0-ac25-d3760612aabc	{"changes": [{"to": "11:00–19:00", "from": "—", "label": "Calendar · Friday"}], "section": "calendar", "actor_name": "Harsh", "actor_role": "professional", "day_of_week": 5}	\N	2026-06-25 11:39:31.574824+00
da6970d6-a7b4-4d70-b9ed-9849ff47c9ad	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-27 11:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Ujjain", "email": "harsh.ixora@gmail.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "43e38d9c-0dea-4c8b-93e5-8b5090cc1a3e"}	\N	2026-06-25 14:40:51.391566+00
2f213c8c-8462-496a-809d-48a6524e92cd	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-26 15:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Ujjain", "email": "harsh.ixora@gmail.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "ebc782c6-cef4-4975-b9cd-c63337fba70a"}	\N	2026-06-25 14:42:47.750842+00
581c641e-aef9-49c1-94c5-a37b0e6d965c	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-26 11:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Ujjain", "email": "harsh.ixora@gmail.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "e1b6ccf7-3412-4427-a94d-58250aee8b22"}	\N	2026-06-25 14:48:22.247384+00
bccb342d-d9e6-401c-b714-95db39f594ec	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-26 15:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Online", "email": "harsh.ixora@gmail.com", "state": "Online", "category": "General practice", "professional_id": "9510a2a3-8186-46b0-ac25-d3760612aabc", "guest_appointment_id": "a6b6905b-d8c7-46d9-96bf-07ee63d30b8f"}	\N	2026-06-25 15:11:24.772072+00
d13fa0e4-1263-49da-bd0a-d7d1540f442d	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-06-26 12:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Hyderabad", "email": "harsh.ixora@gmail.com", "state": "Telangana", "category": "General practice", "professional_id": "9510a2a3-8186-46b0-ac25-d3760612aabc", "guest_appointment_id": "be8b6cf6-0a23-43fe-a67c-cc52167d9c7f"}	\N	2026-06-25 15:45:56.09002+00
1d4ab3e9-de82-4db9-9929-6308a15bba30	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-07-03 12:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Online", "email": "harsh.ixora@gmail.com", "state": "Online", "category": "General practice", "professional_id": "9510a2a3-8186-46b0-ac25-d3760612aabc", "guest_appointment_id": "d273e8ef-4b56-404c-82b5-be26d7341117"}	\N	2026-06-26 05:09:31.124016+00
6c01a967-322e-4527-b663-e66b7d3bbcdf	guest.appointment_request	Guest consultation request	sgsgdsvybr sgsgdsvybr — 2026-07-03 11:00	3bd77851-510e-469a-ab79-87d591d90cad	{"city": "Online", "email": "harsh.ixora@gmail.com", "state": "Online", "category": "General practice", "professional_id": "9510a2a3-8186-46b0-ac25-d3760612aabc", "guest_appointment_id": "9e1bdfdc-3c65-4273-a3d1-098c8dfde917"}	\N	2026-07-02 09:14:05.644475+00
e600d349-af6f-4758-8669-7cecea0195c8	newsletter.subscribed	New newsletter subscription	secondronak@gmail.com subscribed to the newsletter.	\N	{"email": "secondronak@gmail.com", "status": "active", "subscriber_id": 17, "previous_status": null}	\N	2026-07-03 02:44:55.086575+00
6a032715-9a0e-4593-83d5-1139e9ec4a18	user.registered	New user registered	Ronak  Gupta (client)	180a8a45-6ab0-4caf-b724-7e5e85056ec4	{"role": "client", "email": "secondronak@gmail.com", "user_id": "180a8a45-6ab0-4caf-b724-7e5e85056ec4"}	\N	2026-07-03 02:46:19.516452+00
53892ed6-445b-4eca-a02c-20fa9f263bcc	guest.appointment_request	Guest consultation request	Ronak Gupta — 2026-07-03 11:00	180a8a45-6ab0-4caf-b724-7e5e85056ec4	{"city": "Ujjain", "email": "secondronak@gmail.com", "state": "Ujjain", "category": "Rehabilitation counsellor", "professional_id": "b9d2077d-69b6-44ba-8c5b-34f960c795e3", "guest_appointment_id": "73b32cf7-cc93-49fc-a9e4-dcdc4f8e80d4"}	\N	2026-07-03 02:56:57.188598+00
c7546146-1274-42bc-8ab3-848a25484e67	user.registered	New user registered	Harsh  Testtttt (professional)	c38b686a-a6f1-41ee-b7e2-5b7abb650fc5	{"role": "professional", "email": "harsh@yopmail.com", "user_id": "c38b686a-a6f1-41ee-b7e2-5b7abb650fc5"}	\N	2026-08-30 12:57:06.305493+00
f8be6457-e7d3-485b-8266-0ba6e25c1caa	user.registered	New user registered	Dakshita Bhardwaj (professional)	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"role": "professional", "email": "dakshita.aiesec@gmail.com", "user_id": "aa63a21c-bb5a-482a-9cc6-fbb4965c6da1"}	2026-08-31 16:01:22.647+00	2026-08-31 07:53:00.18416+00
d36ccad3-6a01-4f21-878f-6659ac7f9071	user.profile_image_updated	Profile photo updated	A user uploaded or changed their profile image.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{}	2026-08-31 16:01:24.113+00	2026-08-31 09:06:22.797763+00
6a6961a1-f51d-4cc2-8354-0087bc8e061c	professional.profile_updated	Professional: profile updated	Dakshita Bhardwaj has updated specialization from — to Psychologist.\nDakshita Bhardwaj has updated license number from — to ..\nDakshita Bhardwaj has updated bio from — to I am a psychologist, counsellor, and psychology educator with experience supporting children, adolescents, young adults, parents, and educators. My expertise includes emotional and behavioural concerns, stress and anxiety, self-esteem, relationships, academic challenges, coping skills, and personal growth. I follow a warm, empathetic, non-judgmental, and client-centred approach, creating a safe space for individuals to feel heard, develop self-awareness, strengthen coping strategies, and work towards meaningful change..\nDakshita Bhardwaj has updated years of experience from — to 3.\nDakshita Bhardwaj has updated consultation fee from — to 100000.\nDakshita Bhardwaj has updated city from — to Chandigarh.\nDakshita Bhardwaj has updated phone from — to +91 9289730605.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"changes": [{"to": "Psychologist", "label": "specialization"}, {"to": ".", "label": "license number"}, {"to": "I am a psychologist, counsellor, and psychology educator with experience supporting children, adolescents, young adults, parents, and educators. My expertise includes emotional and behavioural concerns, stress and anxiety, self-esteem, relationships, academic challenges, coping skills, and personal growth. I follow a warm, empathetic, non-judgmental, and client-centred approach, creating a safe space for individuals to feel heard, develop self-awareness, strengthen coping strategies, and work towards meaningful change.", "label": "bio"}, {"to": 3, "label": "years of experience"}, {"to": 100000, "label": "consultation fee"}, {"to": "Chandigarh", "label": "city"}, {"to": "+91 9289730605", "from": "—", "label": "phone"}], "section": "profile", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional"}	2026-08-31 16:01:26.723+00	2026-08-31 09:16:27.978829+00
061903c4-d6eb-4ef7-9ba6-ab107b48158c	professional.calendar_slot_added	Calendar: new weekly slot	Dakshita Bhardwaj has updated Calendar · Monday from — to 18:00–20:00.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"changes": [{"to": "18:00–20:00", "from": "—", "label": "Calendar · Monday"}], "section": "calendar", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "day_of_week": 1}	\N	2026-09-01 04:35:47.496126+00
b3ef0e00-151e-43b4-af96-1a2e40097e1b	professional.calendar_slot_added	Calendar: new weekly slot	Dakshita Bhardwaj has updated Calendar · Tuesday from — to 16:00–20:00.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"changes": [{"to": "16:00–20:00", "from": "—", "label": "Calendar · Tuesday"}], "section": "calendar", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "day_of_week": 2}	\N	2026-09-01 04:56:31.006907+00
354989da-cc5d-41c3-88a4-731bd96efe08	professional.calendar_slot_added	Calendar: new weekly slot	Dakshita Bhardwaj has updated Calendar · Wednesday from — to 16:00–20:00.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"changes": [{"to": "16:00–20:00", "from": "—", "label": "Calendar · Wednesday"}], "section": "calendar", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "day_of_week": 3}	\N	2026-09-01 04:56:47.254929+00
f0955118-b90e-4bbc-a563-d4008eaf5ace	professional.calendar_slot_added	Calendar: new weekly slot	Dakshita Bhardwaj has updated Calendar · Thursday from — to 16:00–20:00.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"changes": [{"to": "16:00–20:00", "from": "—", "label": "Calendar · Thursday"}], "section": "calendar", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "day_of_week": 4}	\N	2026-09-01 04:57:00.898368+00
2fcace32-32dd-4a9e-bd82-34f6127e5157	professional.calendar_slot_added	Calendar: new weekly slot	Dakshita Bhardwaj has updated Calendar · Friday from — to 16:00–20:00.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"changes": [{"to": "16:00–20:00", "from": "—", "label": "Calendar · Friday"}], "section": "calendar", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "day_of_week": 5}	\N	2026-09-01 04:57:12.123667+00
1f62227d-702e-4450-a3c2-341f965d645d	professional.calendar_slot_added	Availability: weekly slot updated	Dakshita Bhardwaj has updated Availability · Tuesday from 16:00–20:00 to 18:00–20:00.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"changes": [{"to": "18:00–20:00", "from": "16:00–20:00", "label": "Availability · Tuesday"}], "section": "availability", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "day_of_week": 2}	\N	2026-09-01 04:57:26.429866+00
51e17ced-288d-479d-aa91-9e778c0b08e6	professional.calendar_slot_added	Availability: weekly slot updated	Dakshita Bhardwaj has updated Availability · Wednesday from 16:00–20:00 to 18:00–20:00.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"changes": [{"to": "18:00–20:00", "from": "16:00–20:00", "label": "Availability · Wednesday"}], "section": "availability", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "day_of_week": 3}	\N	2026-09-01 04:57:35.236285+00
3383a686-2a45-48c6-a288-93f22b9caaf1	professional.calendar_slot_added	Availability: weekly slot updated	Dakshita Bhardwaj has updated Availability · Thursday from 16:00–20:00 to 18:00–20:00.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"changes": [{"to": "18:00–20:00", "from": "16:00–20:00", "label": "Availability · Thursday"}], "section": "availability", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "day_of_week": 4}	\N	2026-09-01 04:57:43.184137+00
e36aaa25-b6f6-411d-9b4f-e262644c7120	professional.calendar_slot_added	Availability: weekly slot updated	Dakshita Bhardwaj has updated Availability · Friday from 16:00–20:00 to 18:00–20:00.	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"changes": [{"to": "18:00–20:00", "from": "16:00–20:00", "label": "Availability · Friday"}], "section": "availability", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "day_of_week": 5}	\N	2026-09-01 04:57:51.54982+00
810a64c0-08cc-4d3d-ac57-8a5b1b729e52	professional.qualification_uploaded	Credentials: new qualification	Dakshita Bhardwaj added a credential: B.A honours Applied Psychology — Amity University (2021).	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"year": 2021, "degree": "B.A honours Applied Psychology", "section": "credentials", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "institution": "Amity University"}	\N	2026-09-01 05:16:17.362218+00
6bc6ea35-aa79-4433-b63c-61a29cdfa33d	professional.qualification_uploaded	Credentials: new qualification	Dakshita Bhardwaj added a credential: M.A Psychology — Panjab University (2023).	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"year": 2023, "degree": "M.A Psychology", "section": "credentials", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "institution": "Panjab University"}	\N	2026-09-01 05:17:45.886769+00
ae6cd163-d289-4031-bfea-adf6fadc6098	professional.qualification_uploaded	Credentials: new qualification	Dakshita Bhardwaj added a credential: PG Diploma in Guidance and Counselling — Jamia Milia Islamia (2024).	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{"year": 2024, "degree": "PG Diploma in Guidance and Counselling", "section": "credentials", "actor_name": "Dakshita Bhardwaj", "actor_role": "professional", "institution": "Jamia Milia Islamia"}	\N	2026-09-01 05:56:57.155908+00
e3b4d16a-6ce9-46eb-99fe-618f60ed4ae3	user.registered	New user registered	Harsh Gupta (professional)	\N	{"role": "professional", "email": "harsh.gupta@kadellabs.com", "user_id": "f6ddcdfe-d34e-45c8-9385-dfe6087fb849"}	\N	2026-09-15 15:42:50.347771+00
18469dff-6e2b-4615-b180-a804fa5f1440	user.registered	New user registered	Harsh Gupta (professional)	\N	{"role": "professional", "email": "harsh.gupta@kadellabs.coma", "user_id": "a1e02a47-18f6-4a0c-acd7-fe861c0a8047"}	\N	2026-09-15 15:48:50.617665+00
ce9b3f01-c41c-4985-8f80-9596a3ac1d28	user.registered	New user registered	Harsh Gupta (professional)	\N	{"role": "professional", "email": "harsh.gupta@kadellabs.com", "user_id": "11f3ff66-f0a8-492b-9860-e75ab930b4c9"}	\N	2026-09-15 16:38:49.361247+00
\.


--
-- Data for Name: app_settings; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.app_settings (key, value, updated_at, updated_by) FROM stdin;
booking	{"slot_hold_minutes": 10, "booking_advance_weeks": 2, "meeting_duration_minutes": 60}	2026-06-20 15:13:40.955515+00	\N
registration	{"otp_max_attempts": 5, "email_otp_enabled": false, "resend_cooldown_seconds": 60}	2026-08-31 15:59:48.99+00	cf2e5e84-fcde-4e13-936b-6ab146b8c638
\.


--
-- Data for Name: appointments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.appointments (id, client_id, professional_id, appointment_type, status, start_time, end_time, notes, meeting_url, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: blog_categories; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.blog_categories (id, name, slug, description, sort_order, is_active, created_at, updated_at) FROM stdin;
e42d024e-52da-4acd-bea7-d15c2756ca13	Clinical Psychiatry & Diagnosis	clinical-psychiatry-diagnosis	Clinical Psychiatry & Diagnosis	1	t	2026-06-08 06:42:08.494531+00	2026-06-08 06:42:08.494531+00
28ea92ec-4e93-4a95-a325-a7ee8468c777	Mood & Anxiety Disorders	mood-anxiety-disorders	Mood & Anxiety Disorders	2	t	2026-06-08 06:42:21.439094+00	2026-06-08 06:42:21.439094+00
75ec0ae1-9811-4069-8e4f-96892a572a83	Psychotic & Severe Mental Illness	psychotic-severe-mental-illness	Psychotic & Severe Mental Illness	3	t	2026-06-08 06:42:31.999303+00	2026-06-08 06:42:31.999303+00
b5196d9a-228b-4917-bd24-2c822c3d3a5e	Child & Adolescent Mental Health	child-adolescent-mental-health	Child & Adolescent Mental Health	4	t	2026-06-08 06:42:43.609234+00	2026-06-08 06:42:43.609234+00
57442d56-e91e-412e-bdbf-9d17ed8c269c	Addiction Psychiatry & Dual Diagnosis	addiction-psychiatry-dual-diagnosis	Addiction Psychiatry & Dual Diagnosis	5	t	2026-06-08 06:42:56.322743+00	2026-06-08 06:42:56.322743+00
\.


--
-- Data for Name: blog_comments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.blog_comments (id, post_id, user_id, body, created_at, updated_at, deleted_at, parent_id, status, reviewed_at, reviewed_by) FROM stdin;
c854517f-971d-4ca5-a0f2-9394f4c7003f	bef19f46-935e-4499-a362-ed132e879c9f	3bd77851-510e-469a-ab79-87d591d90cad	nice blog looking gret	2026-06-08 06:47:59.708404+00	2026-06-08 06:47:59.708404+00	\N	\N	approved	\N	\N
\.


--
-- Data for Name: blog_post_likes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.blog_post_likes (post_id, user_id, created_at) FROM stdin;
bef19f46-935e-4499-a362-ed132e879c9f	3bd77851-510e-469a-ab79-87d591d90cad	2026-06-08 06:47:41.956102+00
\.


--
-- Data for Name: blog_post_views; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.blog_post_views (id, post_id, viewer_key, viewed_at) FROM stdin;
1	bef19f46-935e-4499-a362-ed132e879c9f	e026af0a283806f54880b614bfb2b91452a69b23ee2338cc40239239d2059ccf	2026-06-08 06:46:27.056777+00
23	06d4aa27-b24a-4dc6-96d0-2944695603d5	6f248d1e6b72893dddf9b0c2b2be1477f2f8c5d08a2ebf6cec57d475a5fe4ae6	2026-06-11 08:22:52.559248+00
\.


--
-- Data for Name: blog_posts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.blog_posts (id, slug, title, excerpt, content_html, cover_image_url, category_id, author_id, status, published_at, meta_title, meta_description, tags, view_count, like_count, comment_count, created_at, updated_at, submitted_at, reviewed_at, reviewed_by) FROM stdin;
bef19f46-935e-4499-a362-ed132e879c9f	clinical-psychiatry-diagnosis-understanding-mental-health-through-a-clinical-lens	Clinical Psychiatry & Diagnosis: Understanding Mental Health Through a Clinical Lens	\N	<p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Mental health is just as important as physical health — yet it is often misunderstood, overlooked, or stigmatized. Clinical psychiatry plays a crucial role in identifying, diagnosing, and treating mental health conditions using evidence-based medical approaches. This article explores what clinical psychiatry is, how psychiatric diagnoses are made, and why accurate diagnosis matters.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## What Is Clinical Psychiatry?</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Clinical psychiatry is a medical specialty focused on the assessment, diagnosis, treatment, and prevention of mental, emotional, and behavioral disorders. Unlike general counseling or therapy alone, psychiatry integrates:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Medical evaluation  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Psychological assessment  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Biological understanding of brain function  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Medication management  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Psychotherapy techniques  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Psychiatrists are licensed medical doctors (MD or DO) who can prescribe medications, interpret lab results, and evaluate how physical health conditions may affect mental health.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## The Importance of Accurate Diagnosis</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Accurate psychiatric diagnosis is essential because many mental health conditions share overlapping symptoms. For example:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Fatigue may be linked to depression, anxiety, or thyroid dysfunction  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Mood swings could indicate bipolar disorder or borderline personality disorder  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Concentration problems may stem from ADHD, anxiety, or trauma  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">A correct diagnosis ensures:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Proper treatment planning  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Reduced trial-and-error medication use  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Better long-term outcomes  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Improved quality of life  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## How Psychiatric Diagnosis Works</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Psychiatric diagnosis is a structured and comprehensive process. It typically includes:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### 1. Clinical Interview</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">The psychiatrist gathers detailed information about:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Current symptoms  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Duration and severity  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Personal and family history  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Medical conditions  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Substance use  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Social and occupational functioning  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### 2. Mental Status Examination (MSE)</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">The MSE evaluates:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Appearance and behavior  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Speech patterns  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Mood and affect  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Thought process and content  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Memory and cognition  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Insight and judgment  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### 3. Diagnostic Criteria</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Psychiatrists use standardized diagnostic guidelines such as the DSM-5-TR (Diagnostic and Statistical Manual of Mental Disorders) to ensure consistent and evidence-based classification of disorders.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### 4. Medical Evaluation</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Sometimes lab tests or imaging may be ordered to rule out:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Hormonal imbalances  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Neurological conditions  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Vitamin deficiencies  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Medication side effects  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## Common Psychiatric Disorders</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Clinical psychiatry addresses a wide range of conditions, including:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Major Depressive Disorder  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Generalized Anxiety Disorder  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Bipolar Disorder  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Schizophrenia and Psychotic Disorders  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Attention-Deficit/Hyperactivity Disorder (ADHD)  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Post-Traumatic Stress Disorder (PTSD)  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Obsessive-Compulsive Disorder (OCD)  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Personality Disorders  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Each condition requires a tailored treatment plan based on individual needs.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## Treatment Approaches in Clinical Psychiatry</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Treatment often combines multiple strategies:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### Medication Management</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Psychiatrists may prescribe:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Antidepressants  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Mood stabilizers  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Antipsychotics  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Anti-anxiety medications  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Stimulants  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### Psychotherapy</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Evidence-based therapies include:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Cognitive Behavioral Therapy (CBT)  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Dialectical Behavior Therapy (DBT)  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Psychodynamic Therapy  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Trauma-focused therapy  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### Lifestyle &amp; Holistic Interventions</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Sleep regulation  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Stress management  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Nutrition and exercise  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Social support systems  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## Challenges in Psychiatric Diagnosis</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Mental health diagnosis is complex because:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Symptoms are subjective  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Cultural factors influence expression of distress  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Stigma may prevent honest disclosure  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Co-occurring disorders are common  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">This makes clinical expertise and careful evaluation essential.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## The Future of Clinical Psychiatry</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Advancements in neuroscience, genetics, and digital health are transforming psychiatric care. Emerging tools include:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Brain imaging research  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Pharmacogenetic testing  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Telepsychiatry services  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- AI-assisted symptom monitoring  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">These innovations aim to improve diagnostic precision and personalize treatment strategies.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## Breaking the Stigma</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Seeking psychiatric help is a sign of strength — not weakness. Mental health conditions are medical conditions, and effective treatments are available. Early intervention often leads to better recovery outcomes.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## Final Thoughts</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Clinical psychiatry bridges medicine and mental health to provide comprehensive care for individuals experiencing psychological distress. Through accurate diagnosis, evidence-based treatment, and compassionate care, psychiatry helps individuals regain stability, clarity, and improved quality of life.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">If you or someone you know is struggling with mental health symptoms, consider consulting a qualified mental health professional. Timely diagnosis and support can make all the difference.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">*Author Note: This article is for educational purposes></p>	/uploads/blogs/0ed9d914-a802-4ff2-bf4b-b93e2a4d1727.png	e42d024e-52da-4acd-bea7-d15c2756ca13	cf2e5e84-fcde-4e13-936b-6ab146b8c638	published	2026-06-08 06:45:52.09+00	\N	Clinical Psychiatry & Diagnosis: Understanding Mental Health Through a Clinical Lens	{}	1	1	1	2026-06-08 06:45:52.312503+00	2026-06-08 06:45:52.09+00	\N	\N	\N
06d4aa27-b24a-4dc6-96d0-2944695603d5	understanding-mood-and-anxiety-disorders	Understanding Mood and Anxiety Disorders	\N	<p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;"># Understanding Mood and Anxiety Disorders  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">*Finding clarity, support, and hope in the midst of emotional challenges*</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Mood and anxiety disorders are among the most common mental health conditions worldwide. Yet despite how prevalent they are, many people struggle in silence—unsure whether what they’re feeling is “normal stress” or something that deserves professional attention.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">If you’ve ever felt persistently overwhelmed, deeply sad, restless, or constantly on edge, you’re not alone. This guide will help you understand what mood and anxiety disorders are, how they show up, and what steps you can take toward healing.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## What Are Mood Disorders?</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Mood disorders primarily affect a person’s emotional state. While everyone experiences ups and downs, mood disorders involve intense or prolonged emotional changes that interfere with daily life.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### Common Mood Disorders</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Major Depressive Disorder (Depression)**  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">  Persistent sadness, loss of interest in activities, fatigue, changes in appetite or sleep, and feelings of hopelessness.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Bipolar Disorder**  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">  Alternating episodes of depression and elevated mood (mania or hypomania), which may include impulsivity, high energy, and reduced need for sleep.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Persistent Depressive Disorder (Dysthymia)**  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">  Long-term, chronic low mood lasting two years or more.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### Signs You Shouldn’t Ignore</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Loss of interest in things you></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Feeling hopeless or worthless  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Changes in sleep or appetite  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Difficulty concentrating  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Thoughts of self-harm or suicide  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">If you are experiencing thoughts of self-harm or suicide, seek immediate help from a trusted professional or emergency service in your area.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## What Are Anxiety Disorders?</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Anxiety is a normal stress response. However, anxiety disorders involve excessive fear or worry that is difficult to control and affects daily functioning.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### Common Anxiety Disorders</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Generalized Anxiety Disorder (GAD)**  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">  Chronic, excessive worry about everyday issues.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Panic Disorder**  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">  Recurrent panic attacks accompanied by fear of future attacks.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Social Anxiety Disorder**  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">  Intense fear of social situations and being judged by others.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Specific Phobias**  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">  Strong fear of particular objects or situations (e.g., flying, heights, animals).</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### Physical Symptoms of Anxiety</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Anxiety doesn’t just affect the mind—it shows up in the body:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Rapid heartbeat  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Shortness of breath  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Sweating  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Trembling  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Stomach discomfort  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Muscle tension  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## Why Do Mood and Anxiety Disorders Develop?</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">There is no single cause. Instead, they often result from a combination of:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Biological factors** (genetics, brain chemistry)  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Life experiences** (trauma, loss, chronic stress)  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Personality traits** (perfectionism, high sensitivity)  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- **Environmental stressors** (work pressure, financial strain, social isolation)</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Understanding that these conditions are not personal failures is crucial. They are medical and psychological conditions—not weaknesses.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## Treatment Options</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">The good news? Mood and anxiety disorders are highly treatable.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### 1. Therapy</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Cognitive Behavioral Therapy (CBT)</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Acceptance and Commitment Therapy (ACT)</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Interpersonal Therapy (IPT)</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Trauma-focused therapies (when relevant)</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### 2. Medication</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Antidepressants, mood stabilizers, and anti-anxiety medications may be prescribed by qualified healthcare providers.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">### 3. Lifestyle Support</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Regular exercise  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Balanced nutrition  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Consistent sleep schedule  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Mindfulness and relaxation techniques  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Social connection  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Often, a combination of therapy, medication, and lifestyle adjustments leads to the best outcomes.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## When to Seek Help</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Consider reaching out to a professional if:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Symptoms persist for more than two weeks  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Daily responsibilities become difficult to manage  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- You avoid situations due to fear or sadness  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- You feel emotionally numb or constantly overwhelmed  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Early intervention often leads to faster recovery.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## Reducing Stigma Around Mental Health</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">One of the biggest barriers to treatment is stigma. Many people fear being labeled as “weak” or “dramatic.” In reality, seeking help is an act of strength.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Talking openly about mood and anxiety disorders:</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Encourages others to seek support  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Reduces shame  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Promotes community understanding  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">- Saves lives  </span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">## Final Thoughts</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Mood and anxiety disorders can feel isolating, but they are treatable—and recovery is possible. Whether through therapy, medication, lifestyle changes, or a combination of approaches, many people go on to live full, meaningful lives.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">If this article resonates with you, consider taking></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">---</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">*If you are in immediate crisis or experiencing suicidal thoughts, please contact your local emergency number or a mental health crisis hotline in your country.*</span></p>	/uploads/blogs/a672b457-ac98-47f8-994a-220f37d62888.png	28ea92ec-4e93-4a95-a325-a7ee8468c777	3bd77851-510e-469a-ab79-87d591d90cad	published	2026-06-08 10:12:30.146+00	\N	\N	{}	1	0	0	2026-06-08 10:09:48.128045+00	2026-06-08 10:12:30.146+00	2026-06-08 10:09:47.824+00	2026-06-08 10:12:30.146+00	cf2e5e84-fcde-4e13-936b-6ab146b8c638
\.


--
-- Data for Name: booking_orders; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.booking_orders (id, order_number, user_id, professional_id, amount_paise, currency, status, failure_reason, booking_snapshot, guest_appointment_id, payment_provider, provider_order_id, provider_payment_id, expires_at, paid_at, confirmed_at, created_at, updated_at, slot_reservation_id) FROM stdin;
057b0817-e864-4adb-a580-4e57befa107e	HH-20260616-TX8PNZ	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	confirmed	\N	{"age": 23, "city": "Ujjain", "date": "2026-06-17", "time": "10:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "testing with payment", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "13890c8c24edf56136caed3229b58b81e35223da06cea5541c4685cb885bb60f"}	bc46bbb0-929b-4f16-b07a-4aab889d22a6	mock	\N	mock_057b0817e864_1781613553883	2026-06-16 12:48:42.125+00	2026-06-16 12:39:13.883+00	2026-06-16 12:39:28.396553+00	2026-06-16 12:38:42.229463+00	2026-06-16 12:39:28.396553+00	\N
417e1f0a-d495-49a2-9c40-9be87f9f1683	HH-20260621-ZDNP6J	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	failed	expired	{"age": 0, "city": "Ujjain", "date": "2026-06-23", "time": "15:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "4b064da56d595cbeabcaa80fdbf349375a08c256237a165b2c119261bac6977a"}	\N	mock	\N	\N	2026-06-21 14:24:37.538813+00	\N	\N	2026-06-21 14:14:44.696681+00	2026-06-22 12:43:50.248248+00	9bf1065f-e7fe-48bf-900c-cd9aa3bf3fb0
d9629ca1-d58a-4566-956c-a5694b180592	HH-20260624-SJ82JE	3bd77851-510e-469a-ab79-87d591d90cad	06db9b38-80e1-4933-b020-17d9c9dff899	150000	INR	confirmed	\N	{"age": 0, "city": "Delhi", "date": "2026-06-25", "time": "14:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Delhi", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "d258c9c053af8617d048b50b664ee81b59b3c690dfb56fceada2cb9a96794374"}	6841214b-366d-4c05-b320-ea5a23af706c	razorpay	order_T5QaStJCakmw6r	pay_T5QaY1xo4ELlu2	2026-06-24 10:08:18.876976+00	2026-06-24 10:01:13.204+00	2026-06-24 10:01:30.343456+00	2026-06-24 09:58:22.122519+00	2026-06-24 10:01:30.343456+00	4a741a11-96e6-4686-ab7d-fffba6fb0461
b93155bf-b78a-4d1c-935e-db816d79db5d	HH-20260624-YAE5QR	3bd77851-510e-469a-ab79-87d591d90cad	06db9b38-80e1-4933-b020-17d9c9dff899	150000	INR	failed	expired	{"age": 0, "city": "Delhi", "date": "2026-06-25", "time": "13:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Delhi", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "d258c9c053af8617d048b50b664ee81b59b3c690dfb56fceada2cb9a96794374"}	\N	razorpay	order_T5QJ98EBfSYpp5	\N	2026-06-24 09:50:39.220038+00	\N	\N	2026-06-24 09:40:46.706596+00	2026-06-24 09:50:39.453139+00	b248f8f3-961f-4492-8fa3-14f42f5c6de6
db493319-637c-497b-8acf-eee5acc59105	HH-20260624-T2PBLE	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	failed	expired	{"age": 0, "city": "Ujjain", "date": "2026-06-26", "time": "12:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "d258c9c053af8617d048b50b664ee81b59b3c690dfb56fceada2cb9a96794374"}	\N	razorpay	order_T5R1fvOAJotPQr	\N	2026-06-24 10:36:22.132543+00	\N	\N	2026-06-24 10:26:27.73934+00	2026-06-24 10:37:23.695631+00	916cfed6-fa50-46b1-bc52-0004a698d919
b28cf4da-368f-43a3-ab05-2a40fc56d59a	HH-20260624-TXN4ST	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	confirmed	\N	{"age": 0, "city": "Ujjain", "date": "2026-06-27", "time": "13:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "d258c9c053af8617d048b50b664ee81b59b3c690dfb56fceada2cb9a96794374"}	1dec4f1a-1269-4f0f-a3f3-a7a8b94d738e	razorpay	order_T5RDD0nwyaDtpb	pay_T5RDL6bt8g9vhM	2026-06-24 10:47:17.920354+00	2026-06-24 10:37:49.631+00	2026-06-24 10:38:04.160228+00	2026-06-24 10:37:22.808709+00	2026-06-24 10:38:04.160228+00	e02205f8-5483-4df3-b04f-dcb25cef3ccb
ed70f4d8-ce65-4571-a62c-12042efd88f7	HH-20260624-ZH7SYA	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	failed	expired	{"age": 0, "city": "Ujjain", "date": "2026-06-25", "time": "11:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "0ac75d0766b59acffdc729a155508f38283f50dd25f3ce27703cd2bf7d8a2c3e"}	\N	razorpay	\N	\N	2026-06-24 11:23:08.250664+00	\N	\N	2026-06-24 11:13:12.969994+00	2026-06-24 11:45:43.127596+00	6f1eca20-9485-4337-8361-43b434155e2f
ed3ecace-3d49-42a7-b2f7-f890f3e2e466	HH-20260624-2X0N3S	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	failed	expired	{"age": 0, "city": "Ujjain", "date": "2026-06-25", "time": "11:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "0ac75d0766b59acffdc729a155508f38283f50dd25f3ce27703cd2bf7d8a2c3e"}	\N	razorpay	\N	\N	2026-06-24 11:23:08.250664+00	\N	\N	2026-06-24 11:14:18.436066+00	2026-06-24 11:45:43.127596+00	6f1eca20-9485-4337-8361-43b434155e2f
089316d9-4e8a-44e9-8fe4-ddce4584b479	HH-20260624-F32DIN	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	failed	expired	{"age": 0, "city": "Ujjain", "date": "2026-06-25", "time": "11:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "0ac75d0766b59acffdc729a155508f38283f50dd25f3ce27703cd2bf7d8a2c3e"}	\N	razorpay	\N	\N	2026-06-24 11:23:08.250664+00	\N	\N	2026-06-24 11:17:51.568099+00	2026-06-24 11:45:43.127596+00	6f1eca20-9485-4337-8361-43b434155e2f
10183549-a96f-479b-84e8-73adbffda9dd	HH-20260624-NHAVDB	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	failed	expired	{"age": 0, "city": "Ujjain", "date": "2026-06-26", "time": "12:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "d258c9c053af8617d048b50b664ee81b59b3c690dfb56fceada2cb9a96794374"}	\N	razorpay	\N	\N	2026-06-24 11:39:36.134582+00	\N	\N	2026-06-24 11:29:39.673311+00	2026-06-24 11:45:43.127596+00	a308522d-b084-46e3-8bfa-58de28e8c5b7
3eaf87b5-7875-443b-86eb-7e1251366666	HH-20260624-1JR853	b9d2077d-69b6-44ba-8c5b-34f960c795e3	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	confirmed	\N	{"age": 26, "city": "Ujjain", "date": "2026-06-25", "time": "12:00", "email": "vishalcric.dav@gmail.com", "phone": "9981322736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "Gupta", "firstName": "Vishal", "deviceHash": "6f248d1e6b72893dddf9b0c2b2be1477f2f8c5d08a2ebf6cec57d475a5fe4ae6"}	deefd759-2348-4736-8c63-fa64762e5c37	razorpay	order_T5Y2dDjaKxkOZQ	pay_T5Y31FM3N7kXRP	2026-06-24 17:28:06.628989+00	2026-06-24 17:18:57.613+00	2026-06-24 17:19:15.456994+00	2026-06-24 17:18:12.952447+00	2026-06-24 17:19:15.456994+00	55f324d5-e5fa-492c-af4b-e85d25827a3f
e8132c34-2159-4515-9cd4-3438e931ec14	HH-20260624-2P93ZG	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	confirmed	\N	{"age": 0, "city": "Ujjain", "date": "2026-06-25", "time": "11:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "e04991207777b5f0235851d0f2ac3ea868fd2ecfcb53eac0c142427ac5bcbfda"}	d7d2dd84-c97c-47a3-a648-21daa9eaff75	razorpay	order_T5SNNlugSCoJvP	pay_T5SNWvHhKPXUGU	2026-06-24 11:55:38.53408+00	2026-06-24 11:46:12.702+00	2026-06-24 11:46:24.788775+00	2026-06-24 11:45:42.432787+00	2026-06-24 11:46:24.788775+00	d63fec37-77a3-43eb-b0b9-e6217bc0b5d2
5d375d57-4592-4d06-9579-68ff5871ab85	HH-20260624-ALBLGK	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	confirmed	\N	{"age": 0, "city": "Ujjain", "date": "2026-06-26", "time": "13:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "52a30ca2e0f4fd70724d1d90fbbfd0be49eeec09e617a54508a453845e7bf039"}	369fdc87-35d5-4753-9cc4-7745ba148b3c	razorpay	order_T5TgENnVOwypE7	pay_T5TgM2qpggzvfs	2026-06-24 13:12:09.515403+00	2026-06-24 13:02:39.228+00	2026-06-24 13:02:53.191802+00	2026-06-24 13:02:13.944419+00	2026-06-24 13:02:53.191802+00	3f2ab259-79d5-446b-bd18-ffde787dd5da
fc74d6a9-8be7-485d-a3cc-1748da0e7cb1	HH-20260625-RPW1J3	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	failed	fulfillment_error	{"age": 0, "city": "Ujjain", "date": "2026-06-27", "time": "11:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "tested", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "57a3e9cb7be4a4b9fbfed180769bed0c5909fd4d5d112f1298192363e8ea44a1", "sharedPrescriptionIds": ["19ed1951-c426-4ebd-bbf0-3d459cb03089"], "sharePrescriptionsConsent": true}	\N	razorpay	order_T5tt00eOEW1hDJ	pay_T5ttADjuifsHB3	2026-06-25 14:50:10.221931+00	2026-06-25 14:40:53.004+00	\N	2026-06-25 14:40:21.408159+00	2026-06-25 14:40:53.038361+00	8e89aa8d-7843-4cb1-b7c0-850663edcb22
52fdd06d-09b7-4910-b961-513287f7c366	HH-20260625-H6FGUX	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	failed	fulfillment_error	{"age": 0, "city": "Ujjain", "date": "2026-06-26", "time": "15:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "57a3e9cb7be4a4b9fbfed180769bed0c5909fd4d5d112f1298192363e8ea44a1", "sharedPrescriptionIds": ["19ed1951-c426-4ebd-bbf0-3d459cb03089"], "sharePrescriptionsConsent": true}	\N	razorpay	order_T5tv61nRL8GZok	pay_T5tvBzhWPGzYga	2026-06-25 14:52:13.220975+00	2026-06-25 14:42:49.113+00	\N	2026-06-25 14:42:20.637619+00	2026-06-25 14:42:49.882346+00	6e7a30a1-e789-4cfd-8a2e-377ac27afa0a
f06df669-b813-4dae-a766-9a95671c5b1d	HH-20260625-Q6QG2L	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	confirmed	\N	{"age": 0, "city": "Ujjain", "date": "2026-06-26", "time": "11:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Ujjain", "message": "", "category": "Rehabilitation counsellor", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "57a3e9cb7be4a4b9fbfed180769bed0c5909fd4d5d112f1298192363e8ea44a1", "sharedPrescriptionIds": ["19ed1951-c426-4ebd-bbf0-3d459cb03089"], "sharePrescriptionsConsent": true}	e1b6ccf7-3412-4427-a94d-58250aee8b22	razorpay	order_T5u11nwWgZZ2dZ	pay_T5u18tawsOJxP3	2026-06-25 14:57:47.663718+00	2026-06-25 14:48:24.113+00	2026-06-25 14:49:29.672934+00	2026-06-25 14:47:57.3264+00	2026-06-25 14:49:29.672934+00	831a9447-bacf-4e83-be37-20dd5ac871fd
d41edd92-4ac8-4f89-92b4-c3a881e2da09	HH-20260625-U0USNS	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	50000	INR	confirmed	\N	{"age": 0, "city": "Online", "date": "2026-06-26", "time": "15:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Online", "message": "", "category": "General practice", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "57a3e9cb7be4a4b9fbfed180769bed0c5909fd4d5d112f1298192363e8ea44a1", "sharedPrescriptionIds": ["19ed1951-c426-4ebd-bbf0-3d459cb03089"], "sharePrescriptionsConsent": true}	a6b6905b-d8c7-46d9-96bf-07ee63d30b8f	razorpay	order_T5uPC9sriFnz6x	pay_T5uPOim3ZnNT7P	2026-06-25 15:20:45.873197+00	2026-06-25 15:11:26.246+00	2026-06-25 15:12:40.544291+00	2026-06-25 15:10:50.297866+00	2026-06-25 15:12:40.544291+00	44d18145-c849-4cdc-ae30-e5f3cb09fec5
76c1c9f8-fee1-4a5b-84ea-09a2ff219fb6	HH-20260625-W5F5D3	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	50000	INR	failed	fulfillment_error	{"age": 56, "city": "Hyderabad", "date": "2026-06-26", "time": "12:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Telangana", "message": "", "category": "General practice", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "01f6d066e955ec7733b26c56bd00fbc30284ea4340b5d393081aa987e6d14e8e", "sharedPrescriptionIds": ["19ed1951-c426-4ebd-bbf0-3d459cb03089"], "sharePrescriptionsConsent": true}	\N	razorpay	order_T5uzp1lbyHyDVX	pay_T5uzvXvgsgc1Ob	2026-06-25 15:55:21.730101+00	2026-06-25 15:45:55.073+00	\N	2026-06-25 15:45:29.941049+00	2026-06-25 15:45:58.257263+00	342e1b8e-82b1-45f2-b4e3-bdbd087f0bae
cc5d68a9-33a6-4a84-b285-d59fb9570309	HH-20260626-DO4XMM	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	50000	INR	confirmed	\N	{"age": 0, "city": "Online", "date": "2026-07-03", "time": "12:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Online", "message": "", "category": "General practice", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "d258c9c053af8617d048b50b664ee81b59b3c690dfb56fceada2cb9a96794374", "sharedPrescriptionIds": ["19ed1951-c426-4ebd-bbf0-3d459cb03089"], "sharePrescriptionsConsent": true}	d273e8ef-4b56-404c-82b5-be26d7341117	razorpay	order_T68gZKTdwsQdNq	pay_T68giio1QXZSHX	2026-06-26 05:18:52.41276+00	2026-06-26 05:09:30.923+00	2026-06-26 05:09:55.395975+00	2026-06-26 05:08:59.535289+00	2026-06-26 05:09:55.395975+00	896b6098-bf02-462e-93f8-01d42151c1a1
0968b18a-ab83-4078-9d0c-bc69a9e9ac13	HH-20260702-9123E6	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	50000	INR	confirmed	\N	{"age": 0, "city": "Online", "date": "2026-07-03", "time": "11:00", "email": "harsh.ixora@gmail.com", "phone": "7673648736", "state": "Online", "message": "", "category": "General practice", "lastName": "sgsgdsvybr", "firstName": "sgsgdsvybr", "deviceHash": "0ac75d0766b59acffdc729a155508f38283f50dd25f3ce27703cd2bf7d8a2c3e", "sharedPrescriptionIds": ["19ed1951-c426-4ebd-bbf0-3d459cb03089"], "sharePrescriptionsConsent": true}	9e1bdfdc-3c65-4273-a3d1-098c8dfde917	razorpay	order_T8a3hwKpEizweK	pay_T8a3r3HC8JLV5o	2026-07-02 09:23:31.293376+00	2026-07-02 09:14:04.661+00	2026-07-02 09:14:20.32204+00	2026-07-02 09:13:37.189538+00	2026-07-02 09:14:20.32204+00	75aa0a26-3d04-469f-a473-3bf0465e3522
829a71ea-ca8f-46ab-9066-363680f822b6	HH-20260703-9TIJ66	180a8a45-6ab0-4caf-b724-7e5e85056ec4	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	INR	confirmed	\N	{"age": 0, "city": "Ujjain", "date": "2026-07-03", "time": "11:00", "email": "secondronak@gmail.com", "phone": "7605993665", "state": "Ujjain", "message": "Helloooo bhai log ", "category": "Rehabilitation counsellor", "lastName": "Gupta", "firstName": "Ronak", "deviceHash": "2730e81b6022c16ea5526af84ab33bd9c35fd49eecc85cad4ecc9c18ab8ad4c3", "sharedPrescriptionIds": [], "sharePrescriptionsConsent": false}	73b32cf7-cc93-49fc-a9e4-dcdc4f8e80d4	razorpay	order_T8sALKeswFy5WA	pay_T8sAXA2iADNgsX	2026-07-03 03:06:03.664138+00	2026-07-03 02:56:55.75+00	2026-07-03 02:57:09.287696+00	2026-07-03 02:56:22.350318+00	2026-07-03 02:57:09.287696+00	13090a3c-bccc-4e38-84dc-779b9716f1ff
\.


--
-- Data for Name: client_medical_profiles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.client_medical_profiles (id, user_id, date_of_birth, gender, blood_type, height, weight, address, city, state, postal_code, emergency_contact_name, emergency_contact_phone, emergency_contact_relationship, created_at, updated_at) FROM stdin;
40e2d981-7755-46cc-93a8-6439b5b0291f	3bd77851-510e-469a-ab79-87d591d90cad	2026-05-01	male	A-	567	78	tes	ttr	tttftft	5436545	ggcfgh	675767556556776566	sterytuwru	2026-05-12 09:50:03.791546+00	2026-05-12 09:50:03.553+00
\.


--
-- Data for Name: contact_messages; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.contact_messages (id, email, subject, message, created_at) FROM stdin;
b60cef7f-d630-49f2-be6a-e76bfa61e1bd	harsh.ixora@gmail.com	Testing	Testing is the main	2026-03-02 10:47:42.312727+00
56399a6b-38de-441d-9283-786c9a671a67	fdfdfd@fdfdf.dfdf	fdfdfdff	dfdfdffdfdfdfdf	2026-03-28 15:19:54.697597+00
d5fc9abf-af47-47fe-866b-f7e5bd29e4c2	mansimeena2326@gmail.com	ABC	ABCDEFGHIJK	2026-05-07 19:08:34.727208+00
b7f91686-8a4a-4793-a779-b025d44533bb	harsh.ixora@gmail.com	sd sfsdfsdf sdfssdsd	sdfes tet esrt we	2026-05-08 05:26:47.026902+00
\.


--
-- Data for Name: google_calendar_connections; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.google_calendar_connections (user_id, refresh_token, access_token, token_expires_at, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: google_meet_events; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.google_meet_events (id, created_by, google_event_id, meet_link, html_link, start_time, end_time, attendee_emails, guest_appointment_ids, summary, created_at) FROM stdin;
\.


--
-- Data for Name: guest_appointment_prescription_shares; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.guest_appointment_prescription_shares (id, guest_appointment_id, source_guest_appointment_id, consented_at, created_by) FROM stdin;
25ccf77d-5631-49c9-ab69-a5b0a34dc4fe	e1b6ccf7-3412-4427-a94d-58250aee8b22	19ed1951-c426-4ebd-bbf0-3d459cb03089	2026-06-25 14:48:23.326731+00	3bd77851-510e-469a-ab79-87d591d90cad
92887644-0397-406d-bbf1-bc9f7c3aac9a	a6b6905b-d8c7-46d9-96bf-07ee63d30b8f	19ed1951-c426-4ebd-bbf0-3d459cb03089	2026-06-25 15:11:34.6698+00	3bd77851-510e-469a-ab79-87d591d90cad
c547fc06-9680-4606-92d5-31de49301261	be8b6cf6-0a23-43fe-a67c-cc52167d9c7f	19ed1951-c426-4ebd-bbf0-3d459cb03089	2026-06-25 15:45:57.348556+00	3bd77851-510e-469a-ab79-87d591d90cad
c7a46c40-ea41-43d7-bbfd-7037abe8bd3d	d273e8ef-4b56-404c-82b5-be26d7341117	19ed1951-c426-4ebd-bbf0-3d459cb03089	2026-06-26 05:09:32.945087+00	3bd77851-510e-469a-ab79-87d591d90cad
dd8a2502-9044-42f3-97ed-f1c2a0fa254a	9e1bdfdc-3c65-4273-a3d1-098c8dfde917	19ed1951-c426-4ebd-bbf0-3d459cb03089	2026-07-02 09:14:08.383876+00	3bd77851-510e-469a-ab79-87d591d90cad
\.


--
-- Data for Name: guest_appointments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.guest_appointments (id, first_name, last_name, age, phone, email, category, state, city, appointment_date, appointment_time, message, created_at, created_by, professional_id, calendar_invite_url, prescription_html, prescription_updated_at, meeting_duration_minutes, meeting_end_time, slot_reservation_id, meeting_title, prescription_share_consent) FROM stdin;
2ad25f25-c680-4e32-bf9d-0bdea013a313	Harsh	Gupta	43	8787878878	harsh.ixora@gmail.com	Mental Health	Rajasthan	Kota	2026-05-01	09:25	sdsddsdsdddsdsdsd	2026-04-30 15:52:33.787814+00	3bd77851-510e-469a-ab79-87d591d90cad	06db9b38-80e1-4933-b020-17d9c9dff899	https://calendar.google.com/calendar/render?action=TEMPLATE&text=Consultation+Meeting&dates=20260501T035500Z%2F20260501T045500Z&add=harsh.ixora%40gmail.com&add=mindfulhealiing%40gmail.com	\N	\N	\N	\N	\N	\N	f
2cde652d-e3ab-4404-a947-e7da58552670	Harsh	Gfdf 	34	4343434343	dkfkdf@fksefk.aaawea	Bone & Joint Pain	Rajasthan	Udaipur	2026-04-01	08:33	testing 	2026-03-29 12:01:15.808907+00	\N	06db9b38-80e1-4933-b020-17d9c9dff899	https://calendar.google.com/calendar/render?action=TEMPLATE&text=Consultation+Meeting&dates=20260401T030300Z%2F20260401T040300Z&add=dkfkdf%40fksefk.aaawea&add=mindfulhealiing%40gmail.com	\N	\N	\N	\N	\N	\N	f
bc46bbb0-929b-4f16-b07a-4aab889d22a6	sgsgdsvybr	sgsgdsvybr	23	7673648736	harsh.ixora@gmail.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-06-17	10:00	testing with payment	2026-06-16 12:39:14.186388+00	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	https://meet.jit.si/HealthHere-bc46bbb0929b	\N	\N	\N	\N	\N	\N	f
8c8b430b-06d9-4e22-8122-5ea7514feed6	Mansi	Meena	27	7988425220	mansimeena2326@gmail.com	Mental Health	Chandigarh	Chandigarh	2026-05-08	11:00		2026-05-07 18:59:45.259668+00	8a5ec858-3b61-453a-aa19-008680673ebc	b9d2077d-69b6-44ba-8c5b-34f960c795e3	https://calendar.google.com/calendar/render?action=TEMPLATE&text=Consultation+Meeting&dates=20260508T053000Z%2F20260508T063000Z&add=mansimeena2326%40gmail.com&add=vishalcric.dav%40gmail.com	\N	\N	\N	\N	\N	\N	f
cd4ce140-0be5-40d3-87f7-0f556e5924bd	Mansi	Meena	27	7988425220	mansimeena2326@gmail.com	Mental Health	Chandigarh	Chandigarh	2026-05-08	11:00		2026-05-07 19:00:16.803107+00	8a5ec858-3b61-453a-aa19-008680673ebc	b9d2077d-69b6-44ba-8c5b-34f960c795e3	https://calendar.google.com/calendar/render?action=TEMPLATE&text=Consultation+Meeting&dates=20260508T053000Z%2F20260508T063000Z&add=mansimeena2326%40gmail.com&add=vishalcric.dav%40gmail.com	\N	\N	\N	\N	\N	\N	f
6841214b-366d-4c05-b320-ea5a23af706c	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	Rehabilitation counsellor	Delhi	Delhi	2026-06-25	14:00	\N	2026-06-24 10:01:12.071015+00	3bd77851-510e-469a-ab79-87d591d90cad	06db9b38-80e1-4933-b020-17d9c9dff899	https://meet.jit.si/HealthHere-6841214b366d	\N	\N	60	15:00	4a741a11-96e6-4686-ab7d-fffba6fb0461	\N	f
95791710-98a1-4458-b211-c636d992833e	Charchita 	Gupta	28	9425962160	charchita1597@gmail.com	Women's Health	Madhya Pradesh	Indore	2026-05-23	15:30		2026-05-15 05:21:42.490288+00	\N	\N	\N	\N	\N	\N	\N	\N	\N	f
6fb3a098-a9d3-42f6-984c-6b9ffadc2997	Charchita 	Gupta	28	9425962160	charchita1597@gmail.com	Women's Health	Madhya Pradesh	Indore	2026-05-23	15:30		2026-05-15 05:21:43.691149+00	\N	\N	\N	\N	\N	\N	\N	\N	\N	f
eac11ef4-88e4-422f-a52b-7ecd0e4d9f9b	sdsdsdsdsddsd	sdsddsd	34	3434343434	xagela3703@gixpos.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-05-22	14:00	teefsfsdfd fbvdfvefe rfrrredg fdgdfg	2026-05-16 11:37:44.248022+00	cef0b74f-ea58-429f-b67a-7e3758d333e9	b9d2077d-69b6-44ba-8c5b-34f960c795e3	\N	\N	\N	\N	\N	\N	\N	f
1dec4f1a-1269-4f0f-a3f3-a7a8b94d738e	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-06-27	13:00	\N	2026-06-24 10:37:48.623544+00	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	https://meet.jit.si/HealthHere-1dec4f1a1269	\N	\N	60	14:00	e02205f8-5483-4df3-b04f-dcb25cef3ccb	\N	f
ef5bb75f-d628-4b2c-8c57-177f7f143296	sdsdsdsdsddsd	sdsddsd	23	2324342325	xagela3703@gixpos.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-05-29	14:00	ererer wer et ert er	2026-05-16 11:42:35.051972+00	cef0b74f-ea58-429f-b67a-7e3758d333e9	b9d2077d-69b6-44ba-8c5b-34f960c795e3	https://meet.jit.si/HealthHere-ef5bb75fd628	\N	\N	\N	\N	\N	\N	f
d7d2dd84-c97c-47a3-a648-21daa9eaff75	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-06-25	11:00	\N	2026-06-24 11:46:11.918819+00	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	https://meet.jit.si/HealthHere-d7d2dd84c97c	\N	\N	60	12:00	d63fec37-77a3-43eb-b0b9-e6217bc0b5d2	\N	f
19ed1951-c426-4ebd-bbf0-3d459cb03089	Harsh	Gupta	34	4344343444	harsh.ixora@gmail.com	Psychiatric Care	Rajasthan	Udaipur	2026-06-26	13:00	sdsdsd	2026-03-22 09:59:12.359493+00	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	https://meet.jit.si/HealthHere-19ed1951c426	<p class="mb-1 text-[14px] leading-relaxed text-slate-800" style="text-align: center;"><b><strong class="font-bold" style="white-space: pre-wrap;">Harsh Gupta</strong></b></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800" style="text-align: center;"><span style="white-space: pre-wrap;">33/515, Kotri, Kota, 324007 (Raj.)</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800" style="text-align: center;"><span style="white-space: pre-wrap;"> +91 8764485661  </span><a href="mailto:harsh1248gupta@gmail.com" class="text-indigo-600 underline underline-offset-2"><span style="white-space: pre-wrap;">harsh1248gupta@gmail.com  harsh29.vercel.app</span></a></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><h1 class="text-2xl font-bold mb-2 text-slate-900"><b><strong class="font-bold" style="white-space: pre-wrap;">SUMMARY</strong></b></h1><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Experienced Flutter Developer with 3 years of developing and deploying high- performance mobile applications for Android and iOS using Flutter, Dart, Java, Kotlin, and Swift. Skilled in MVVM, MVC, and multithreading for responsive and scalable apps.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800" style="text-align: justify;"><span style="white-space: pre-wrap;">Proficient in Flutter, Firebase, Android SDK, iOS SDK, and back-end technologies. Strong background in fintech, educational, and e-commerce applications, with a focus on clean, maintainable, and user-friendly solutions</span></p><h1 class="text-2xl font-bold mb-2 text-slate-900"><b><strong class="font-bold" style="white-space: pre-wrap;">EDUCATION</strong></b></h1><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><b><strong class="font-bold" style="white-space: pre-wrap;">CAREER POINT UNIVERSITY</strong></b><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">2019 - 2023</span></p><h2 class="text-xl font-bold mb-2 text-slate-900"><i><em class="italic" style="white-space: pre-wrap;">B. Tech. in Computer Science</em></i></h2><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Secured 8.2 CGPA</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><b><strong class="font-bold" style="white-space: pre-wrap;">SHREE RAM SR. SEC. SCHOOL, UDAIPUR (RAJ.)</strong></b><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">2018 - 2019</span></p><h2 class="text-xl font-bold mb-2 text-slate-900"><i><em class="italic" style="white-space: pre-wrap;">Higher Secondary Certificate in Science</em></i></h2><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">secured 61.40%</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><h1 class="text-2xl font-bold mb-2 text-slate-900"><b><strong class="font-bold" style="white-space: pre-wrap;">WORK EXPERIENCE</strong></b></h1><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><b><strong class="font-bold" style="white-space: pre-wrap;">GyaniTalk OPC PVT LTD</strong></b><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">Nov 2024 - Present</span></p><h2 class="text-xl font-bold mb-2 text-slate-900"><i><em class="italic" style="white-space: pre-wrap;">Senior Flutter Developer</em></i></h2><ul class="list-disc ml-6 mb-2"><li value="1" class="mb-0.5"><span style="white-space: pre-wrap;">Developing and maintaining high-performance Astrology Apps and handling Client Side Projects.</span></li><li value="2" class="mb-0.5"><span style="white-space: pre-wrap;">Enhancing and Optimising user experience and integrating new features for better engagement.</span></li></ul><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><b><strong class="font-bold" style="white-space: pre-wrap;">Cognus Technology (Gradding), WoodenStreet</strong></b><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">Sep 2023 - Oct 2024</span></p><h2 class="text-xl font-bold mb-2 text-slate-900"><i><em class="italic" style="white-space: pre-wrap;">Executive Flutter Developer</em></i></h2><ul class="list-disc ml-6 mb-2"><li value="1" class="mb-0.5"><span style="white-space: pre-wrap;">Developed and launched an educational app for international student consultations.</span></li><li value="2" class="mb-0.5"><span style="white-space: pre-wrap;">Improved app usability, boosting engagement and user satisfaction.</span></li></ul><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><b><strong class="font-bold" style="white-space: pre-wrap;">IXORA INFOTECH PVT. LTD., INDORE</strong></b><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">June 2023 - Sep 2023</span></p><h2 class="text-xl font-bold mb-2 text-slate-900"><i><em class="italic" style="white-space: pre-wrap;">Flutter Developer</em></i></h2><ul class="list-disc ml-6 mb-2"><li value="1" class="mb-0.5"><span style="white-space: pre-wrap;">Led development of App, managing the deployment of six Play Store apps.</span></li><li value="2" class="mb-0.5"><span style="white-space: pre-wrap;">Enhanced user engagement and app accessibility.</span></li></ul><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><b><strong class="font-bold" style="white-space: pre-wrap;">IXORA INFOTECH PVT. LTD., INDORE</strong></b><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">July 2022 - Sep 2022</span></p><h2 class="text-xl font-bold mb-2 text-slate-900"><i><em class="italic" style="white-space: pre-wrap;">InternShip</em></i></h2><ul class="list-disc ml-6 mb-2"><li value="1" class="mb-0.5"><span style="white-space: pre-wrap;">Contributed to Android and web project development and testing.</span></li><li value="2" class="mb-0.5"><span style="white-space: pre-wrap;">Gained hands-on experience in application lifecycle management.</span></li></ul><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><h1 class="text-2xl font-bold mb-2 text-slate-900"><b><strong class="font-bold" style="white-space: pre-wrap;">SKILLS</strong></b></h1><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Application Development</span><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">Flutter, Dart, Firebase, Java, Kotlin, Swift Frontend</span><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">Bootstrap, Tailwind, NextJs</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Backend</span><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">CodeIgniter3, MySQL, NodeJs, Prisma</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Development Tools</span><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">Android Studio, Xcode, Swagger APIs, VS Code Networking</span><span style="white-space: pre-wrap;">\t</span><span style="white-space: pre-wrap;">WebSockets, TCP/IP, Wi-Fi APIs</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br><br></p><h1 class="text-2xl font-bold mb-2 text-slate-900"><b><strong class="font-bold" style="white-space: pre-wrap;">PROJECTS</strong></b></h1><ol class="list-decimal ml-6 mb-2"><li value="1" class="mb-0.5"><b><strong class="font-bold" style="white-space: pre-wrap;">GyaniTalk</strong></b><span style="white-space: pre-wrap;">: Optimized the Astrology app by integrating Firebase for a smoother and more streamlined user experience. Added new features to improve real-time presence and keep users online within the app.</span></li><li value="2" class="mb-0.5"><b><strong class="font-bold" style="white-space: pre-wrap;">WoodenStreet</strong></b><span style="white-space: pre-wrap;">: Maintained and optimised an e-commerce app, enhancing user experience and integrating new features to improve performance and engagement.</span></li><li value="3" class="mb-0.5"><b><strong class="font-bold" style="white-space: pre-wrap;">IPO LIVE GMP</strong></b><span style="white-space: pre-wrap;">: Developed an app providing live IPO insights, GMP updates, and notifications to aid informed investments in Mainboard and SME IPOs.</span></li><li value="4" class="mb-0.5"><b><strong class="font-bold" style="white-space: pre-wrap;">Gradding</strong></b><span style="white-space: pre-wrap;">: Developed an educational app for international consultations, increasing client success rates.</span></li><li value="5" class="mb-0.5"><b><strong class="font-bold" style="white-space: pre-wrap;">Global Assignment Help</strong></b><span style="white-space: pre-wrap;">: Redesigned the assignment assistance platform and managed Play Store deployment.</span></li><li value="6" class="mb-0.5"><b><strong class="font-bold" style="white-space: pre-wrap;">MySIP Online</strong></b><span style="white-space: pre-wrap;">: Built a fintech platform to manage SIP and Lump Sum investments in mutual funds, improving investment tracking and user control.</span></li></ol>	2026-05-09 04:52:05.365+00	40	\N	\N	\N	f
369fdc87-35d5-4753-9cc4-7745ba148b3c	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-06-26	13:00	\N	2026-06-24 13:02:39.908319+00	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	https://meet.jit.si/HealthHere-369fdc8735d5	\N	\N	60	14:00	3f2ab259-79d5-446b-bd18-ffde787dd5da	\N	f
8e929f26-402f-4fd2-845f-da7c2fd32bda	Harsh	Gupta	34	2354234523	harsh.ixora@gmail.com	Mental Health	Madhya Pradesh	Indore	2026-06-26	18:00	this is the without login testing 	2026-05-16 12:04:35.702595+00	\N	9510a2a3-8186-46b0-ac25-d3760612aabc	https://meet.jit.si/HealthHere-8e929f26402f	\N	\N	40	\N	\N	\N	f
9f751df1-09b2-4bb3-9fc6-51ae75307659	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	Rehabilitation counsellor	Delhi	Delhi	2026-06-09	10:00	hjvhggvyulcuyvuy	2026-06-05 15:07:23.179747+00	3bd77851-510e-469a-ab79-87d591d90cad	06db9b38-80e1-4933-b020-17d9c9dff899	\N	\N	\N	\N	\N	\N	\N	f
7df0864a-75d9-468a-ae06-db699483b0b5	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-06-06	10:00	testing 	2026-06-05 15:24:14.75575+00	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	https://meet.jit.si/HealthHere-7df0864a75d9	\N	\N	\N	\N	\N	\N	f
deefd759-2348-4736-8c63-fa64762e5c37	Vishal	Gupta	26	9981322736	vishalcric.dav@gmail.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-06-25	12:00	\N	2026-06-24 17:18:58.880479+00	b9d2077d-69b6-44ba-8c5b-34f960c795e3	b9d2077d-69b6-44ba-8c5b-34f960c795e3	https://meet.jit.si/HealthHere-deefd7592348	\N	\N	60	13:00	55f324d5-e5fa-492c-af4b-e85d25827a3f	\N	f
43e38d9c-0dea-4c8b-93e5-8b5090cc1a3e	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-06-27	11:00	tested	2026-06-25 14:40:51.391566+00	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	\N	\N	\N	60	12:00	8e89aa8d-7843-4cb1-b7c0-850663edcb22	\N	f
e1b6ccf7-3412-4427-a94d-58250aee8b22	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-06-26	11:00	\N	2026-06-25 14:48:22.247384+00	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	https://meet.jit.si/HealthHere-e1b6ccf73412	\N	\N	60	12:00	831a9447-bacf-4e83-be37-20dd5ac871fd	Rehabilitation counsellor consultation with Vishal Gupta	t
be8b6cf6-0a23-43fe-a67c-cc52167d9c7f	sgsgdsvybr	sgsgdsvybr	56	7673648736	harsh.ixora@gmail.com	General practice	Telangana	Hyderabad	2026-06-26	12:00	\N	2026-06-25 15:45:56.09002+00	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	\N	\N	\N	60	13:00	342e1b8e-82b1-45f2-b4e3-bdbd087f0bae	\N	t
ebc782c6-cef4-4975-b9cd-c63337fba70a	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-06-26	15:00	\N	2026-06-25 14:42:47.750842+00	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	\N	\N	\N	60	16:00	6e7a30a1-e789-4cfd-8a2e-377ac27afa0a	\N	f
a6b6905b-d8c7-46d9-96bf-07ee63d30b8f	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	General practice	Online	Online	2026-06-26	15:00	\N	2026-06-25 15:11:24.772072+00	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	https://meet.jit.si/HealthHere-a6b6905bd8c7	\N	\N	60	16:00	44d18145-c849-4cdc-ae30-e5f3cb09fec5	General practice consultation with Harsh	t
d273e8ef-4b56-404c-82b5-be26d7341117	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	General practice	Online	Online	2026-07-03	12:00	\N	2026-06-26 05:09:31.124016+00	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	https://meet.jit.si/HealthHere-d273e8ef4b56	\N	\N	60	13:00	896b6098-bf02-462e-93f8-01d42151c1a1	General practice consultation with Harsh	t
9e1bdfdc-3c65-4273-a3d1-098c8dfde917	sgsgdsvybr	sgsgdsvybr	0	7673648736	harsh.ixora@gmail.com	General practice	Online	Online	2026-07-03	11:00	\N	2026-07-02 09:14:05.644475+00	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	https://meet.jit.si/HealthHere-9e1bdfdc3c65	\N	\N	60	12:00	75aa0a26-3d04-469f-a473-3bf0465e3522	General practice consultation with Harsh	t
73b32cf7-cc93-49fc-a9e4-dcdc4f8e80d4	Ronak	Gupta	0	7605993665	secondronak@gmail.com	Rehabilitation counsellor	Ujjain	Ujjain	2026-07-03	11:00	Helloooo bhai log	2026-07-03 02:56:57.188598+00	180a8a45-6ab0-4caf-b724-7e5e85056ec4	b9d2077d-69b6-44ba-8c5b-34f960c795e3	https://meet.jit.si/HealthHere-73b32cf7cc93	\N	\N	60	12:00	13090a3c-bccc-4e38-84dc-779b9716f1ff	Rehabilitation counsellor consultation with Vishal Gupta	f
\.


--
-- Data for Name: insurance; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.insurance (id, user_id, provider_name, policy_number, group_number, policy_holder_name, relationship_to_holder, expiration_date, created_at, updated_at, notes) FROM stdin;
76888c94-d50e-467d-bea4-8e2eba76471b	3bd77851-510e-469a-ab79-87d591d90cad	sf sf	sdfsf		sdf sf dsf		2026-05-08	2026-05-18 08:13:45.101458+00	2026-05-18 08:13:45.101458+00	
\.


--
-- Data for Name: medical_documents; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.medical_documents (id, user_id, document_name, document_type, file_url, file_size, upload_date, notes, created_at, updated_at) FROM stdin;
a687c497-5a63-453e-9aff-3874a26237f9	3bd77851-510e-469a-ab79-87d591d90cad	sddsdd	imaging	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/medical-documents/3bd77851-510e-469a-ab79-87d591d90cad/4c8bd52799facc0de694824471d01eab.webp	181342	2026-05-18 08:13:25.093089+00		2026-05-18 08:13:25.093089+00	2026-05-18 08:13:25.093089+00
\.


--
-- Data for Name: medical_history; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.medical_history (id, user_id, condition_name, diagnosis_date, status, notes, created_at, updated_at) FROM stdin;
92de9d42-cc05-426d-9a68-df64a86d3621	3bd77851-510e-469a-ab79-87d591d90cad	dsdsdsad	2026-05-08	managed	sdsdd	2026-05-18 08:12:22.351387+00	2026-05-18 08:12:22.351387+00
\.


--
-- Data for Name: medications; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.medications (id, user_id, medication_name, dosage, frequency, start_date, end_date, prescribing_doctor, notes, is_active, created_at, updated_at) FROM stdin;
8e6fa234-3ee4-45c0-9278-f7da0aeb5719	3bd77851-510e-469a-ab79-87d591d90cad	sdsds	sd	sd	2026-05-07				t	2026-05-18 08:12:42.410134+00	2026-05-18 08:12:42.410134+00
e94aed4f-20c4-4734-aefb-8d00bdcd7f6c	3bd77851-510e-469a-ab79-87d591d90cad	sdsdsdd	sdsd	sdsd	2026-05-01	2026-05-07			t	2026-05-18 08:12:53.585258+00	2026-05-18 08:12:53.585258+00
\.


--
-- Data for Name: newsletter_campaigns; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.newsletter_campaigns (id, subject, body_html, sent_by, recipient_ids, created_at) FROM stdin;
2b104a02-800f-4b7a-83bb-bebdd8dc3d18	Testing Newletter	<p class="mb-1 text-[14px] leading-relaxed text-slate-800"><b><strong class="font-bold" style="white-space: pre-wrap;">Caring for Your Health, Every Step of the Way</strong></b></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Hello [First Name],</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Welcome to this month’s healthcare newsletter. Here’s the latest health information, clinic updates, and wellness tips from our team.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><h2 class="text-xl font-bold mb-2 text-slate-900"><span style="white-space: pre-wrap;">🩺 Featured Health Topic</span></h2><h3 class="text-lg font-semibold mb-1 text-slate-900"><span style="white-space: pre-wrap;">[Headline Example: 5 Simple Ways to Improve Heart Health]</span></h3><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Brief introduction paragraph explaining why this topic matters to patients and families.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><b><strong class="font-bold" style="white-space: pre-wrap;">Quick Tips:</strong></b></p><ul class="list-disc ml-6 mb-2"><li value="1" class="mb-0.5"><span style="white-space: pre-wrap;">Eat more fruits and vegetables</span></li><li value="2" class="mb-0.5"><span style="white-space: pre-wrap;">Stay active for at least 30 minutes daily</span></li><li value="3" class="mb-0.5"><span style="white-space: pre-wrap;">Monitor blood pressure regularly</span></li><li value="4" class="mb-0.5"><span style="white-space: pre-wrap;">Reduce stress and improve sleep</span></li><li value="5" class="mb-0.5"><span style="white-space: pre-wrap;">Schedule preventive checkups</span></li></ul><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><b><strong class="font-bold" style="white-space: pre-wrap;">Learn More:</strong></b><br><span style="white-space: pre-wrap;">[Insert website or appointment link]</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><h2 class="text-xl font-bold mb-2 text-slate-900"><span style="white-space: pre-wrap;">📢 Clinic &amp; Hospital Updates</span></h2><ul class="list-disc ml-6 mb-2"><li value="1" class="mb-0.5"><span style="white-space: pre-wrap;">New specialist joining our team: Dr. [Name]</span></li><li value="2" class="mb-0.5"><span style="white-space: pre-wrap;">Extended clinic hours now available</span></li><li value="3" class="mb-0.5"><span style="white-space: pre-wrap;">New telehealth appointments offered</span></li><li value="4" class="mb-0.5"><span style="white-space: pre-wrap;">Upcoming vaccination drive on [Date]</span></li></ul><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><h2 class="text-xl font-bold mb-2 text-slate-900"><span style="white-space: pre-wrap;">💡 Wellness Corner</span></h2><h3 class="text-lg font-semibold mb-1 text-slate-900"><span style="white-space: pre-wrap;">Healthy Habit of the Month</span></h3><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Share one practical wellness recommendation.</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Example:</span></p><blockquote class="border-l-4 border-indigo-200 pl-3 italic text-slate-600"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Drinking enough water daily supports digestion, energy, and overall health.</span></p></blockquote><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><h2 class="text-xl font-bold mb-2 text-slate-900"><span style="white-space: pre-wrap;">📅 Upcoming Events</span></h2><table class="border-collapse w-full my-3 overflow-visible text-sm"><colgroup><col><col><col></colgroup><tbody><tr><th class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800 bg-slate-100 font-semibold text-slate-900" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start; background-color: rgb(242, 243, 245);"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Event</span></p></th><th class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800 bg-slate-100 font-semibold text-slate-900" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start; background-color: rgb(242, 243, 245);"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Date</span></p></th><th class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800 bg-slate-100 font-semibold text-slate-900" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start; background-color: rgb(242, 243, 245);"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Time</span></p></th></tr><tr><td class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start;"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Free Health Screening</span></p></td><td class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start;"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">June 12</span></p></td><td class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start;"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">10:00 AM</span></p></td></tr><tr><td class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start;"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Diabetes Awareness Webinar</span></p></td><td class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start;"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">June 18</span></p></td><td class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start;"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">5:00 PM</span></p></td></tr><tr><td class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start;"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Community Wellness Camp</span></p></td><td class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start;"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">June 25</span></p></td><td class="border border-slate-300 px-2 py-1.5 align-top min-w-[72px] text-slate-800" style="border: 1px solid black; width: 75px; vertical-align: top; text-align: start;"><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">9:00 AM</span></p></td></tr></tbody></table><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><h2 class="text-xl font-bold mb-2 text-slate-900"><span style="white-space: pre-wrap;">👩‍⚕️ Doctor’s Advice</span></h2><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">“Preventive care is the best way to detect health concerns early and maintain long-term wellness.”</span><br><span style="white-space: pre-wrap;">— Dr. [Name]</span></p><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><br></p><h2 class="text-xl font-bold mb-2 text-slate-900"><span style="white-space: pre-wrap;">📲 Stay Connected</span></h2><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Follow us for health tips and updates:</span></p><ul class="list-disc ml-6 mb-2"><li value="1" class="mb-0.5"><span style="white-space: pre-wrap;">Facebook</span></li><li value="2" class="mb-0.5"><span style="white-space: pre-wrap;">Instagram</span></li><li value="3" class="mb-0.5"><span style="white-space: pre-wrap;">LinkedIn</span></li></ul><p class="mb-1 text-[14px] leading-relaxed text-slate-800"><span style="white-space: pre-wrap;">Book appointments online or contact us at:</span></p><ul class="list-disc ml-6 mb-2"><li value="1" class="mb-0.5"><span style="white-space: pre-wrap;">Phone: [Phone Number]</span></li><li value="2" class="mb-0.5"><span style="white-space: pre-wrap;">Email: [Email Address]</span></li><li value="3" class="mb-0.5"><span style="white-space: pre-wrap;">Website: [Website]</span></li></ul>	cf2e5e84-fcde-4e13-936b-6ab146b8c638	{3,4,5,7,8}	2026-05-10 15:08:31.592198+00
\.


--
-- Data for Name: newsletter_rate_limits; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.newsletter_rate_limits (bucket_key, attempt_count, window_start) FROM stdin;
email:harsh.ixora@gmail.comaa	1	2026-05-20 15:22:49.690245+00
login_hour:49.43.1.193|51ed1ffe5f53a76a4bd5ed51c69c841ef86a31813fe6bbf5a4b936f2bd6077ec	1	2026-05-21 18:46:35.580921+00
email:harsh.ixora@gmail.comhh	1	2026-05-20 15:23:17.438565+00
register_otp_email_hour:asafasd@fdsfs.sdfdff	1	2026-06-16 10:44:45.724562+00
email:harsh.ixora@gmail.comas	1	2026-05-20 15:23:27.455565+00
register_minute:38.183.11.105|7585b130b9654fa906da83c1ed0320f26a4e0bbe43fc2df90548a46c430dcd48	1	2026-06-11 08:33:14.471955+00
ip:::1	5	2026-05-20 15:22:49.291555+00
email:harsh.ixora@gmail.comaai	1	2026-05-20 15:23:36.494965+00
device:aee5b8e3944cece720fa12827797a00059cf3b8d3c322c3ad7df13bb4e7bbeab	4	2026-05-20 15:22:49.944979+00
login_minute:::1|5e31fe8390d633bb263d8dba65bb76f0497d12d5c83ffe064b76dcc8aba88df4	1	2026-05-20 17:19:03.427519+00
login_hour:::1|5e31fe8390d633bb263d8dba65bb76f0497d12d5c83ffe064b76dcc8aba88df4	1	2026-05-20 17:19:03.988844+00
register_hour:38.183.11.105|7585b130b9654fa906da83c1ed0320f26a4e0bbe43fc2df90548a46c430dcd48	2	2026-06-11 08:22:14.176718+00
register_email_day:mansimeena2326@gmail.com	3	2026-06-11 08:19:36.081937+00
login_minute:223.178.208.5|b950cfbf0cf9306ec26fce3f2065aa564f106d41e469afe4b346b958ae0c1608	2	2026-06-11 14:01:52.708474+00
guest_booking_minute:::1|e026af0a283806f54880b614bfb2b91452a69b23ee2338cc40239239d2059ccf	1	2026-06-05 15:24:13.663512+00
login_minute:122.168.86.237|f681d24fdf22c259b1a394d89064931e119371c4402130a7be60bac7e624db3e	5	2026-05-20 17:45:30.207529+00
login_hour:122.168.86.237|f681d24fdf22c259b1a394d89064931e119371c4402130a7be60bac7e624db3e	5	2026-05-20 17:45:31.268552+00
guest_booking_hour:::1|e026af0a283806f54880b614bfb2b91452a69b23ee2338cc40239239d2059ccf	2	2026-06-05 15:07:22.488817+00
login_hour:223.178.208.5|b950cfbf0cf9306ec26fce3f2065aa564f106d41e469afe4b346b958ae0c1608	2	2026-06-11 14:01:53.540419+00
login_email_hour:mansimeena2326@gmail.com	2	2026-06-11 14:01:53.773284+00
login_hour:::1|4a21d3e32aa7a688529c73bdada8d7cac966aa81faf950eb914836b5aa4694ad	1	2026-06-16 12:54:06.930056+00
login_email_hour:harsah.ixora@gmail.com	1	2026-05-21 15:53:54.755988+00
login_minute:122.168.84.145|e9b78cc8b72fdf3d452c30baf533569418de2c0de0b18af9b98b5a16ae128776	3	2026-05-21 15:53:08.444526+00
login_hour:122.168.84.145|e9b78cc8b72fdf3d452c30baf533569418de2c0de0b18af9b98b5a16ae128776	3	2026-05-21 15:53:09.448077+00
register_minute:171.61.162.239|639308ab6186cee351692a97244c4c672448e659b669f0a9f20c1d84037a4283	1	2026-05-21 17:36:53.833828+00
register_hour:171.61.162.239|639308ab6186cee351692a97244c4c672448e659b669f0a9f20c1d84037a4283	1	2026-05-21 17:36:54.808261+00
register_email_day:siddhant.sid1005@gmail.com	1	2026-05-21 17:36:55.111034+00
login_hour:::1|d258c9c053af8617d048b50b664ee81b59b3c690dfb56fceada2cb9a96794374	3	2026-06-26 05:08:10.922796+00
login_email_hour:admin@healthcare.com	1	2026-09-15 16:58:54.207209+00
register_otp_email_hour:fsfdfsdfsf@dsfd.sdf	1	2026-06-16 10:39:49.093431+00
login_minute:::1|e026af0a283806f54880b614bfb2b91452a69b23ee2338cc40239239d2059ccf	1	2026-06-08 10:06:48.451037+00
login_hour:::1|e026af0a283806f54880b614bfb2b91452a69b23ee2338cc40239239d2059ccf	2	2026-06-08 10:01:50.281032+00
register_otp_minute:::1|13890c8c24edf56136caed3229b58b81e35223da06cea5541c4685cb885bb60f	1	2026-06-16 11:54:56.593399+00
login_minute:::1|9db94d0db0b1694f624dee4e5532b925f6b08229c9b83f3ad9391c59d847a794	1	2026-06-08 10:10:44.965444+00
login_minute:38.183.11.109|824db57f78d2f325dc64e95c79eb2f8f88e760c2b0ef4d3dc1c76ce201d55f64	2	2026-05-21 18:36:43.89577+00
login_hour:38.183.11.109|824db57f78d2f325dc64e95c79eb2f8f88e760c2b0ef4d3dc1c76ce201d55f64	6	2026-05-21 18:35:17.636045+00
register_otp_email_hour:harsh.ixora@gmail.comdsrwwer	1	2026-06-16 10:52:55.883733+00
login_minute:49.43.1.193|51ed1ffe5f53a76a4bd5ed51c69c841ef86a31813fe6bbf5a4b936f2bd6077ec	1	2026-05-21 18:46:35.018866+00
login_hour:::1|9db94d0db0b1694f624dee4e5532b925f6b08229c9b83f3ad9391c59d847a794	1	2026-06-08 10:10:45.387552+00
register_email_day:fsfdfsdfsf@dsfd.sdf	1	2026-06-16 10:40:23.597486+00
login_minute:117.99.94.144|957592e6f29eb975c6d9074dc2098c1350e7cdbf3570c2e560e34634e6d24a45	1	2026-06-10 16:03:18.322372+00
login_hour:117.99.94.144|957592e6f29eb975c6d9074dc2098c1350e7cdbf3570c2e560e34634e6d24a45	1	2026-06-10 16:03:19.270133+00
register_otp_hour:::1|13890c8c24edf56136caed3229b58b81e35223da06cea5541c4685cb885bb60f	1	2026-06-16 11:54:57.000093+00
login_minute:49.43.7.87|6f248d1e6b72893dddf9b0c2b2be1477f2f8c5d08a2ebf6cec57d475a5fe4ae6	1	2026-06-11 08:17:33.26866+00
login_hour:49.43.7.87|6f248d1e6b72893dddf9b0c2b2be1477f2f8c5d08a2ebf6cec57d475a5fe4ae6	1	2026-06-11 08:17:34.041273+00
register_minute:38.183.11.105|c3d2bc5d33d0f95797e336c5560c2e73c7d7be3f0bbad4d4a6006ecfff104065	1	2026-06-11 08:19:35.054546+00
register_hour:38.183.11.105|c3d2bc5d33d0f95797e336c5560c2e73c7d7be3f0bbad4d4a6006ecfff104065	1	2026-06-11 08:19:35.799675+00
register_otp_email_hour:asdadasd@sdffg.sfgdfg	1	2026-06-16 11:54:57.299906+00
register_minute:::1|13890c8c24edf56136caed3229b58b81e35223da06cea5541c4685cb885bb60f	1	2026-06-16 11:55:28.848447+00
register_hour:::1|13890c8c24edf56136caed3229b58b81e35223da06cea5541c4685cb885bb60f	1	2026-06-16 11:55:29.148188+00
register_email_day:asdadasd@sdffg.sfgdfg	1	2026-06-16 11:55:29.410785+00
login_minute:::1|13890c8c24edf56136caed3229b58b81e35223da06cea5541c4685cb885bb60f	1	2026-06-16 11:57:16.988169+00
login_minute:::1|edc5e3b51f31398ca960e88202c1869823c5b9e24b855cc7d1a731c3d54ca743	1	2026-06-20 16:09:21.799599+00
guest_booking_minute:::1|13890c8c24edf56136caed3229b58b81e35223da06cea5541c4685cb885bb60f	2	2026-06-16 12:37:56.68763+00
guest_booking_hour:::1|13890c8c24edf56136caed3229b58b81e35223da06cea5541c4685cb885bb60f	2	2026-06-16 12:37:57.074245+00
login_hour:::1|13890c8c24edf56136caed3229b58b81e35223da06cea5541c4685cb885bb60f	4	2026-06-16 11:46:27.162626+00
login_minute:::1|c8f5a2821c88a81803b3b7fc99c4f982406e4318a35011d04975d4112e8163cb	2	2026-06-20 16:02:51.712676+00
login_minute:::1|4a21d3e32aa7a688529c73bdada8d7cac966aa81faf950eb914836b5aa4694ad	1	2026-06-16 12:54:06.470957+00
login_email_hour:harsh1248gupta@gmail.com	1	2026-07-02 09:15:08.353677+00
login_minute:::1|d258c9c053af8617d048b50b664ee81b59b3c690dfb56fceada2cb9a96794374	1	2026-06-26 05:23:10.896661+00
login_hour:::1|c8f5a2821c88a81803b3b7fc99c4f982406e4318a35011d04975d4112e8163cb	2	2026-06-20 16:02:51.988987+00
login_minute:122.168.81.43|52a30ca2e0f4fd70724d1d90fbbfd0be49eeec09e617a54508a453845e7bf039	1	2026-06-21 03:27:01.427536+00
login_hour:::1|edc5e3b51f31398ca960e88202c1869823c5b9e24b855cc7d1a731c3d54ca743	1	2026-06-20 16:09:22.099868+00
login_minute:223.184.134.115|4b064da56d595cbeabcaa80fdbf349375a08c256237a165b2c119261bac6977a	1	2026-06-21 14:12:06.962368+00
login_hour:122.168.81.43|52a30ca2e0f4fd70724d1d90fbbfd0be49eeec09e617a54508a453845e7bf039	1	2026-06-21 03:27:02.162677+00
guest_booking_email_hour:harsh.ixora@gmail.com	1	2026-07-02 09:13:36.271355+00
login_hour:223.184.134.115|4b064da56d595cbeabcaa80fdbf349375a08c256237a165b2c119261bac6977a	1	2026-06-21 14:12:07.704221+00
guest_booking_minute:223.184.134.115|4b064da56d595cbeabcaa80fdbf349375a08c256237a165b2c119261bac6977a	1	2026-06-21 14:14:43.229026+00
login_email_hour:harsh.ixora@gmail.com	1	2026-09-01 16:30:09.470465+00
guest_booking_hour:223.184.134.115|4b064da56d595cbeabcaa80fdbf349375a08c256237a165b2c119261bac6977a	1	2026-06-21 14:14:43.492985+00
login_minute:::1|ba92507369a88ff125cd9835f1ae485845661c38f1fa5929fe97ca481b7f69ea	1	2026-06-22 12:34:02.960089+00
login_hour:::1|ba92507369a88ff125cd9835f1ae485845661c38f1fa5929fe97ca481b7f69ea	1	2026-06-22 12:34:03.275754+00
login_minute:122.168.86.89|0ac75d0766b59acffdc729a155508f38283f50dd25f3ce27703cd2bf7d8a2c3e	1	2026-06-22 12:43:42.719191+00
login_hour:122.168.86.89|0ac75d0766b59acffdc729a155508f38283f50dd25f3ce27703cd2bf7d8a2c3e	1	2026-06-22 12:43:43.511754+00
login_minute:::1|a30b8429fd20adf372b6ff170dbd74e7edb18bb355b10504cfa01cb8da8d909f	1	2026-06-22 13:03:29.971968+00
login_hour:::1|a30b8429fd20adf372b6ff170dbd74e7edb18bb355b10504cfa01cb8da8d909f	1	2026-06-22 13:03:30.389069+00
login_minute:::1|6ee027e5f88341c593ee15988790db4ee68e7a80fab9c355c956a49d357edaaa	1	2026-06-22 13:13:06.294871+00
login_hour:::1|6ee027e5f88341c593ee15988790db4ee68e7a80fab9c355c956a49d357edaaa	1	2026-06-22 13:13:06.882453+00
login_minute:223.184.130.76|8648bec59c9f3ba464686d13a208ab0660546d5fbf340df2f54d0dad872107d1	1	2026-06-22 13:36:30.80395+00
login_hour:223.184.130.76|8648bec59c9f3ba464686d13a208ab0660546d5fbf340df2f54d0dad872107d1	1	2026-06-22 13:36:31.902288+00
login_minute:::1|b2e009ea71802a178ceccc79dc9bb902e7116cbad81d35c3774bd47c10790cce	1	2026-06-24 09:47:22.769973+00
login_hour:::1|b2e009ea71802a178ceccc79dc9bb902e7116cbad81d35c3774bd47c10790cce	1	2026-06-24 09:47:23.070027+00
guest_booking_hour:::1|57a3e9cb7be4a4b9fbfed180769bed0c5909fd4d5d112f1298192363e8ea44a1	4	2026-06-25 14:40:20.334931+00
login_minute:122.168.80.77|01f6d066e955ec7733b26c56bd00fbc30284ea4340b5d393081aa987e6d14e8e	1	2026-06-25 15:43:59.21508+00
login_hour:122.168.80.77|01f6d066e955ec7733b26c56bd00fbc30284ea4340b5d393081aa987e6d14e8e	1	2026-06-25 15:43:59.636752+00
guest_booking_minute:122.168.80.77|01f6d066e955ec7733b26c56bd00fbc30284ea4340b5d393081aa987e6d14e8e	1	2026-06-25 15:45:28.381658+00
guest_booking_hour:122.168.80.77|01f6d066e955ec7733b26c56bd00fbc30284ea4340b5d393081aa987e6d14e8e	1	2026-06-25 15:45:28.666156+00
guest_booking_minute:::1|d258c9c053af8617d048b50b664ee81b59b3c690dfb56fceada2cb9a96794374	1	2026-06-26 05:08:57.924802+00
guest_booking_hour:::1|d258c9c053af8617d048b50b664ee81b59b3c690dfb56fceada2cb9a96794374	1	2026-06-26 05:08:58.272285+00
login_minute:122.168.85.160|4b064da56d595cbeabcaa80fdbf349375a08c256237a165b2c119261bac6977a	1	2026-07-01 06:29:50.679892+00
login_minute:::1|e04991207777b5f0235851d0f2ac3ea868fd2ecfcb53eac0c142427ac5bcbfda	1	2026-06-24 11:45:08.336288+00
login_hour:::1|e04991207777b5f0235851d0f2ac3ea868fd2ecfcb53eac0c142427ac5bcbfda	1	2026-06-24 11:45:08.80307+00
guest_booking_minute:::1|e04991207777b5f0235851d0f2ac3ea868fd2ecfcb53eac0c142427ac5bcbfda	1	2026-06-24 11:45:41.329276+00
guest_booking_hour:::1|e04991207777b5f0235851d0f2ac3ea868fd2ecfcb53eac0c142427ac5bcbfda	1	2026-06-24 11:45:41.514225+00
login_minute:125.20.69.26|52a30ca2e0f4fd70724d1d90fbbfd0be49eeec09e617a54508a453845e7bf039	1	2026-06-24 13:01:54.915665+00
login_hour:125.20.69.26|52a30ca2e0f4fd70724d1d90fbbfd0be49eeec09e617a54508a453845e7bf039	1	2026-06-24 13:01:55.25377+00
guest_booking_minute:125.20.69.26|52a30ca2e0f4fd70724d1d90fbbfd0be49eeec09e617a54508a453845e7bf039	1	2026-06-24 13:02:12.815496+00
guest_booking_hour:125.20.69.26|52a30ca2e0f4fd70724d1d90fbbfd0be49eeec09e617a54508a453845e7bf039	1	2026-06-24 13:02:13.014221+00
guest_booking_minute:49.43.7.20|6f248d1e6b72893dddf9b0c2b2be1477f2f8c5d08a2ebf6cec57d475a5fe4ae6	1	2026-06-24 17:18:11.137914+00
guest_booking_hour:49.43.7.20|6f248d1e6b72893dddf9b0c2b2be1477f2f8c5d08a2ebf6cec57d475a5fe4ae6	1	2026-06-24 17:18:11.388726+00
guest_booking_email_hour:vishalcric.dav@gmail.com	1	2026-06-24 17:18:11.62241+00
login_minute:49.43.7.20|6f248d1e6b72893dddf9b0c2b2be1477f2f8c5d08a2ebf6cec57d475a5fe4ae6	1	2026-06-24 17:48:37.384059+00
login_hour:49.43.7.20|6f248d1e6b72893dddf9b0c2b2be1477f2f8c5d08a2ebf6cec57d475a5fe4ae6	2	2026-06-24 17:16:40.589021+00
login_email_hour:vishalcric.dav@gmail.com	2	2026-06-24 17:16:41.35931+00
login_minute:::1|57a3e9cb7be4a4b9fbfed180769bed0c5909fd4d5d112f1298192363e8ea44a1	1	2026-06-25 14:30:53.09805+00
login_hour:::1|57a3e9cb7be4a4b9fbfed180769bed0c5909fd4d5d112f1298192363e8ea44a1	1	2026-06-25 14:30:53.668884+00
login_hour:122.168.85.160|4b064da56d595cbeabcaa80fdbf349375a08c256237a165b2c119261bac6977a	1	2026-07-01 06:29:51.378234+00
login_minute:122.168.87.10|4b064da56d595cbeabcaa80fdbf349375a08c256237a165b2c119261bac6977a	1	2026-07-01 15:57:51.28573+00
login_hour:122.168.87.10|4b064da56d595cbeabcaa80fdbf349375a08c256237a165b2c119261bac6977a	1	2026-07-01 15:57:52.094424+00
guest_booking_minute:::1|57a3e9cb7be4a4b9fbfed180769bed0c5909fd4d5d112f1298192363e8ea44a1	1	2026-06-25 15:10:48.945902+00
guest_booking_minute:125.20.69.26|0ac75d0766b59acffdc729a155508f38283f50dd25f3ce27703cd2bf7d8a2c3e	1	2026-07-02 09:13:35.79749+00
guest_booking_hour:125.20.69.26|0ac75d0766b59acffdc729a155508f38283f50dd25f3ce27703cd2bf7d8a2c3e	1	2026-07-02 09:13:36.032753+00
login_minute:125.20.69.26|0ac75d0766b59acffdc729a155508f38283f50dd25f3ce27703cd2bf7d8a2c3e	1	2026-07-02 09:15:07.77181+00
login_hour:125.20.69.26|0ac75d0766b59acffdc729a155508f38283f50dd25f3ce27703cd2bf7d8a2c3e	2	2026-07-02 09:12:35.754054+00
newsletter_minute:49.43.1.97|2730e81b6022c16ea5526af84ab33bd9c35fd49eecc85cad4ecc9c18ab8ad4c3	1	2026-07-03 02:44:53.238151+00
newsletter_hour:49.43.1.97|2730e81b6022c16ea5526af84ab33bd9c35fd49eecc85cad4ecc9c18ab8ad4c3	1	2026-07-03 02:44:54.156467+00
newsletter_email_hour:secondronak@gmail.com	1	2026-07-03 02:44:54.830158+00
register_minute:49.43.1.97|2730e81b6022c16ea5526af84ab33bd9c35fd49eecc85cad4ecc9c18ab8ad4c3	1	2026-07-03 02:46:17.723762+00
register_hour:49.43.1.97|2730e81b6022c16ea5526af84ab33bd9c35fd49eecc85cad4ecc9c18ab8ad4c3	1	2026-07-03 02:46:18.418922+00
register_email_day:secondronak@gmail.com	1	2026-07-03 02:46:18.676548+00
guest_booking_minute:49.43.1.97|2730e81b6022c16ea5526af84ab33bd9c35fd49eecc85cad4ecc9c18ab8ad4c3	1	2026-07-03 02:56:19.098563+00
guest_booking_hour:49.43.1.97|2730e81b6022c16ea5526af84ab33bd9c35fd49eecc85cad4ecc9c18ab8ad4c3	1	2026-07-03 02:56:19.350616+00
guest_booking_email_hour:secondronak@gmail.com	1	2026-07-03 02:56:19.623386+00
login_minute:27.54.185.34|dd05f722ad28226ff3a2cd1b1c380a01d7e375c0e5e703df8f7cf68f35ad0d97	1	2026-07-17 06:01:34.66607+00
login_hour:27.54.185.34|dd05f722ad28226ff3a2cd1b1c380a01d7e375c0e5e703df8f7cf68f35ad0d97	1	2026-07-17 06:01:35.331112+00
login_minute:122.168.85.27|dd05f722ad28226ff3a2cd1b1c380a01d7e375c0e5e703df8f7cf68f35ad0d97	1	2026-07-18 04:52:44.57162+00
login_hour:122.168.85.27|dd05f722ad28226ff3a2cd1b1c380a01d7e375c0e5e703df8f7cf68f35ad0d97	1	2026-07-18 04:52:45.290073+00
register_minute:49.43.1.229|693682961662642fa789093e79c67016526b9d518cdff992f04213daed64f586	1	2026-08-30 12:57:04.51803+00
register_hour:49.43.1.229|693682961662642fa789093e79c67016526b9d518cdff992f04213daed64f586	1	2026-08-30 12:57:05.252493+00
register_email_day:harsh@yopmail.com	1	2026-08-30 12:57:05.899068+00
login_email_hour:harsh@yopmail.com	1	2026-08-30 12:57:18.305196+00
login_minute:49.43.1.229|693682961662642fa789093e79c67016526b9d518cdff992f04213daed64f586	1	2026-08-30 13:05:40.850499+00
login_hour:49.43.1.229|693682961662642fa789093e79c67016526b9d518cdff992f04213daed64f586	2	2026-08-30 12:57:18.039036+00
register_otp_minute:45.248.156.210|501b8f0484096fa0f3fdd1852c3f143127b852066209f5aad256e235c025328e	1	2026-08-31 07:52:22.561116+00
register_otp_hour:45.248.156.210|501b8f0484096fa0f3fdd1852c3f143127b852066209f5aad256e235c025328e	1	2026-08-31 07:52:23.266777+00
register_otp_email_hour:dakshita.aiesec@gmail.com	1	2026-08-31 07:52:23.957946+00
register_minute:45.248.156.210|501b8f0484096fa0f3fdd1852c3f143127b852066209f5aad256e235c025328e	1	2026-08-31 07:52:58.272429+00
register_hour:45.248.156.210|501b8f0484096fa0f3fdd1852c3f143127b852066209f5aad256e235c025328e	1	2026-08-31 07:52:58.965741+00
register_email_day:dakshita.aiesec@gmail.com	1	2026-08-31 07:52:59.666197+00
register_otp_minute:106.219.87.150|6924dc1aacc841327d33211d9db5c4ff4508bb72da65c2871bbd8b17dfcd6d54	1	2026-08-31 15:52:10.823325+00
register_otp_hour:106.219.87.150|6924dc1aacc841327d33211d9db5c4ff4508bb72da65c2871bbd8b17dfcd6d54	1	2026-08-31 15:52:13.309833+00
register_otp_email_hour:ameyerog@gmail.com	1	2026-08-31 15:52:14.244677+00
login_minute:117.99.103.7|18af8af18946159cea363489b061c3aa8b1ccde24e6dfb00c1110a880072674a	1	2026-08-31 15:59:05.207555+00
login_hour:117.99.103.7|18af8af18946159cea363489b061c3aa8b1ccde24e6dfb00c1110a880072674a	1	2026-08-31 15:59:05.959098+00
login_minute:49.43.1.14|887a717c381f4dfd9b07f4cb1d5d4ef9e28e82715d79f6688c8fa8bc824c9fa9	1	2026-08-31 15:59:07.905105+00
login_hour:49.43.1.14|887a717c381f4dfd9b07f4cb1d5d4ef9e28e82715d79f6688c8fa8bc824c9fa9	1	2026-08-31 15:59:08.579632+00
login_minute:117.99.103.7|746daaf60c6208c772782405606fc19cf10f1b57ab010e5c89d7aae85f95f846	1	2026-08-31 16:00:48.815977+00
login_hour:117.99.103.7|746daaf60c6208c772782405606fc19cf10f1b57ab010e5c89d7aae85f95f846	1	2026-08-31 16:00:49.137382+00
login_email_hour:dakshita.bhardwaj@chitkaraschool.in	1	2026-09-01 04:33:45.630254+00
login_minute:45.248.156.210|011a0b8af9b1ff3b2e80a3da8a8eda45d035ed0c19d5657c7bb6033ba3e459ac	2	2026-09-01 04:33:44.119067+00
login_hour:45.248.156.210|011a0b8af9b1ff3b2e80a3da8a8eda45d035ed0c19d5657c7bb6033ba3e459ac	2	2026-09-01 04:33:44.963264+00
login_email_hour:dakshita.aiesec@gmail.com	1	2026-09-01 04:34:00.973319+00
login_minute:::1|d73ea35fdbd48753ddddfea1a8c8e16b689519991d9f55c720cd8dd1c3cf32fb	1	2026-09-01 09:54:22.431122+00
login_hour:::1|d73ea35fdbd48753ddddfea1a8c8e16b689519991d9f55c720cd8dd1c3cf32fb	1	2026-09-01 09:54:23.359584+00
login_minute:223.184.253.45|746daaf60c6208c772782405606fc19cf10f1b57ab010e5c89d7aae85f95f846	1	2026-09-01 17:48:53.212845+00
login_hour:223.184.253.45|746daaf60c6208c772782405606fc19cf10f1b57ab010e5c89d7aae85f95f846	1	2026-09-01 17:48:53.949032+00
login_minute:49.43.1.14|c7fc13d5b033dc900711df91a5d629b5db7a41f4cb6bb0fc014bdc91f94b04bd	1	2026-09-02 14:11:45.533433+00
login_hour:49.43.1.14|c7fc13d5b033dc900711df91a5d629b5db7a41f4cb6bb0fc014bdc91f94b04bd	1	2026-09-02 14:11:46.404183+00
login_minute:106.219.206.16|3ba8e11c7d7d7b3694064cad9ddbb689dfbdd4ede05395376e196f8a1b970cf0	1	2026-09-13 05:05:15.323287+00
login_hour:106.219.206.16|3ba8e11c7d7d7b3694064cad9ddbb689dfbdd4ede05395376e196f8a1b970cf0	1	2026-09-13 05:05:16.9629+00
login_minute:::1|1c82b75a66e3fbb16874888d82d38e174a448dd996fc6e53acb0e12521166553	2	2026-09-15 15:23:14.938776+00
login_hour:::1|1c82b75a66e3fbb16874888d82d38e174a448dd996fc6e53acb0e12521166553	2	2026-09-15 15:23:15.414439+00
login_email_hour:harsh.gupta@kadellabs.coma	1	2026-09-15 15:49:07.683102+00
login_minute:::1|31a7a40cf100fc19a61a100a0b35a2b684f3df95936a2f9c57970b74206294b3	1	2026-09-15 16:39:21.771166+00
login_hour:::1|31a7a40cf100fc19a61a100a0b35a2b684f3df95936a2f9c57970b74206294b3	3	2026-09-15 15:44:53.738646+00
login_email_hour:harsh.gupta@kadellabs.com	2	2026-09-15 15:44:54.035901+00
login_minute:223.188.68.107|f3ab4510c3755a35e37a3647883f0455c0dcd7db9ecb81fea9bce28343470ced	1	2026-09-15 16:58:52.71996+00
login_hour:223.188.68.107|f3ab4510c3755a35e37a3647883f0455c0dcd7db9ecb81fea9bce28343470ced	1	2026-09-15 16:58:53.493757+00
\.


--
-- Data for Name: newsletter_subscribers; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.newsletter_subscribers (id, email, subscribed_at, status) FROM stdin;
4	harsh1248gupta@gmail.com	2026-05-10 06:31:14.477+00	active
5	vishalcric.dav@gmail.com	2026-05-10 06:33:21.614+00	active
8	harsh2902@gmail.com	2026-05-10 08:55:09.721251+00	unsubscribed
7	harsh.wooden@mail.com	2026-05-10 08:54:52.268771+00	unsubscribed
3	harsh.ixora@gmail.com	2026-05-11 05:43:20.788652+00	resubscribed
11	harsh.wooden@gmail.com	2026-05-11 05:45:00.588557+00	active
12	mansimeena2326@gmail.com	2026-05-15 14:56:40.594928+00	active
17	secondronak@gmail.com	2026-07-03 02:44:55.086575+00	active
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.payments (id, booking_order_id, guest_appointment_id, client_id, professional_id, amount, status, payment_method, transaction_id, created_at) FROM stdin;
8b963fb2-613e-413c-9ddb-951955e4c1fb	057b0817-e864-4adb-a580-4e57befa107e	bc46bbb0-929b-4f16-b07a-4aab889d22a6	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	completed	mock	mock_057b0817e864_1781613553883	2026-06-16 12:39:28.396553+00
f86111ef-4a1c-4064-a059-fd8f9de1e4e2	d9629ca1-d58a-4566-956c-a5694b180592	6841214b-366d-4c05-b320-ea5a23af706c	3bd77851-510e-469a-ab79-87d591d90cad	06db9b38-80e1-4933-b020-17d9c9dff899	150000	completed	razorpay	pay_T5QaY1xo4ELlu2	2026-06-24 10:01:30.343456+00
25dd07c2-5c5c-4705-9a88-39d8494c9f12	b28cf4da-368f-43a3-ab05-2a40fc56d59a	1dec4f1a-1269-4f0f-a3f3-a7a8b94d738e	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	completed	razorpay	pay_T5RDL6bt8g9vhM	2026-06-24 10:38:04.160228+00
fbbfab30-16eb-4770-921c-80674ca535a7	e8132c34-2159-4515-9cd4-3438e931ec14	d7d2dd84-c97c-47a3-a648-21daa9eaff75	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	completed	razorpay	pay_T5SNWvHhKPXUGU	2026-06-24 11:46:24.788775+00
49729a25-301b-4ec0-8e32-edfb25bca0bf	5d375d57-4592-4d06-9579-68ff5871ab85	369fdc87-35d5-4753-9cc4-7745ba148b3c	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	completed	razorpay	pay_T5TgM2qpggzvfs	2026-06-24 13:02:53.191802+00
38716861-dba0-4a7a-9fae-6151c0ac8edb	3eaf87b5-7875-443b-86eb-7e1251366666	deefd759-2348-4736-8c63-fa64762e5c37	b9d2077d-69b6-44ba-8c5b-34f960c795e3	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	completed	razorpay	pay_T5Y31FM3N7kXRP	2026-06-24 17:19:15.456994+00
93c331dd-6866-43ed-9a4f-258721de3b67	f06df669-b813-4dae-a766-9a95671c5b1d	e1b6ccf7-3412-4427-a94d-58250aee8b22	3bd77851-510e-469a-ab79-87d591d90cad	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	completed	razorpay	pay_T5u18tawsOJxP3	2026-06-25 14:49:29.672934+00
324df590-60a8-4b2e-af4e-770c5511c082	d41edd92-4ac8-4f89-92b4-c3a881e2da09	a6b6905b-d8c7-46d9-96bf-07ee63d30b8f	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	50000	completed	razorpay	pay_T5uPOim3ZnNT7P	2026-06-25 15:12:40.544291+00
d51ef795-9ac8-4ac7-be28-bb73220b7420	cc5d68a9-33a6-4a84-b285-d59fb9570309	d273e8ef-4b56-404c-82b5-be26d7341117	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	50000	completed	razorpay	pay_T68giio1QXZSHX	2026-06-26 05:09:55.395975+00
ec0e0f77-838c-41cb-8b07-3217ef1a7c7a	0968b18a-ab83-4078-9d0c-bc69a9e9ac13	9e1bdfdc-3c65-4273-a3d1-098c8dfde917	3bd77851-510e-469a-ab79-87d591d90cad	9510a2a3-8186-46b0-ac25-d3760612aabc	50000	completed	razorpay	pay_T8a3r3HC8JLV5o	2026-07-02 09:14:20.32204+00
8ee418aa-24fd-4f87-a17d-70f263cb2bf0	829a71ea-ca8f-46ab-9066-363680f822b6	73b32cf7-cc93-49fc-a9e4-dcdc4f8e80d4	180a8a45-6ab0-4caf-b724-7e5e85056ec4	b9d2077d-69b6-44ba-8c5b-34f960c795e3	200000	completed	razorpay	pay_T8sAXA2iADNgsX	2026-07-03 02:57:09.287696+00
\.


--
-- Data for Name: professional_availability; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.professional_availability (id, professional_id, day_of_week, start_time, end_time, is_available, created_at, updated_at) FROM stdin;
1699b0d0-3219-450e-8f28-5f25bb72404f	b9d2077d-69b6-44ba-8c5b-34f960c795e3	1	11:00	16:00	t	2026-05-01 10:23:34.547513+00	2026-05-01 10:23:33.942+00
2a904b95-cd90-4546-a3c4-c649f6bd2100	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2	11:00	16:00	t	2026-05-01 10:23:41.025282+00	2026-05-01 10:23:40.41+00
d77558d7-b4f5-4dcc-a8a9-5e2bfd920e90	b9d2077d-69b6-44ba-8c5b-34f960c795e3	3	11:00	16:00	t	2026-05-01 10:23:45.30315+00	2026-05-01 10:23:45.207+00
fec337c0-1563-4103-94e0-66ace81bfe3d	b9d2077d-69b6-44ba-8c5b-34f960c795e3	4	11:00	16:00	t	2026-05-01 10:23:49.246006+00	2026-05-01 10:23:49.14+00
50330f8c-bf43-413c-8de6-0390365edbd2	b9d2077d-69b6-44ba-8c5b-34f960c795e3	5	11:00	16:00	t	2026-05-01 10:23:53.630324+00	2026-05-01 10:23:53.525+00
79794b35-3dec-419e-a081-398214781124	b9d2077d-69b6-44ba-8c5b-34f960c795e3	6	11:00	16:00	t	2026-05-01 10:23:58.042223+00	2026-05-01 10:23:57.937+00
7ace5481-0c20-42b3-9738-e63cc05dda15	21ffa85f-d84e-49b0-be7f-062710fedf4f	1	11:00	17:00	t	2026-05-01 11:13:27.628494+00	2026-05-01 11:13:27.543+00
dbf1a7ff-ce69-49fc-a47d-72646d7440c8	21ffa85f-d84e-49b0-be7f-062710fedf4f	2	11:00	20:00	t	2026-05-01 11:13:47.656346+00	2026-05-01 11:13:47.322+00
3b54676a-6c0a-4bac-8380-17125e2555a9	21ffa85f-d84e-49b0-be7f-062710fedf4f	3	11:00	20:00	t	2026-05-01 11:14:00.769065+00	2026-05-01 11:14:00.6+00
f13d692f-464e-407b-9ddd-da58e6b4c6df	21ffa85f-d84e-49b0-be7f-062710fedf4f	4	11:00	20:00	t	2026-05-01 11:14:05.686995+00	2026-05-01 11:14:05.557+00
e332d964-a1c2-422f-95e4-1b034fd63ac3	21ffa85f-d84e-49b0-be7f-062710fedf4f	5	11:00	20:00	t	2026-05-01 11:14:12.75102+00	2026-05-01 11:14:12.178+00
d6e31205-597e-480b-bd61-7a636b43f224	21ffa85f-d84e-49b0-be7f-062710fedf4f	6	11:00	20:00	t	2026-05-01 11:14:18.363299+00	2026-05-01 11:14:18.254+00
888c331b-3106-4efc-8b5d-5cfb0e059e29	21ffa85f-d84e-49b0-be7f-062710fedf4f	0	11:00	20:00	t	2026-05-01 11:14:26.616242+00	2026-05-01 11:14:26.502+00
21d8771d-fd15-4e8e-b1a3-173e44104929	06db9b38-80e1-4933-b020-17d9c9dff899	4	12:00	19:00	t	2026-04-19 08:53:05.483802+00	2026-04-19 08:53:05.357+00
2e81f396-a483-4a29-a0da-541ebaf07ecb	06db9b38-80e1-4933-b020-17d9c9dff899	1	12:00	19:00	t	2026-04-19 08:52:47.608556+00	2026-04-19 08:52:47.496+00
48d9bbf3-9b44-40fa-8acd-265e243b3473	06db9b38-80e1-4933-b020-17d9c9dff899	3	12:00	19:00	t	2026-04-19 08:53:00.009239+00	2026-04-19 08:52:59.705+00
a95009e9-e66e-4fef-8e96-63afaf9ee5ff	06db9b38-80e1-4933-b020-17d9c9dff899	6	12:00	19:00	t	2026-04-19 08:53:18.565807+00	2026-04-19 08:53:17.986+00
d8c2fe11-4f74-4142-a24a-bff3b1659a67	06db9b38-80e1-4933-b020-17d9c9dff899	5	12:00	19:00	t	2026-04-19 08:53:12.282519+00	2026-04-19 08:53:11.711+00
e79904a9-1348-4828-8ae7-bc3c701888b1	06db9b38-80e1-4933-b020-17d9c9dff899	2	12:00	19:00	t	2026-04-19 08:52:54.698666+00	2026-04-19 08:52:54.59+00
6faa964d-c29b-4532-8ad4-0b586ec9a893	9510a2a3-8186-46b0-ac25-d3760612aabc	5	11:00	19:00	t	2026-06-25 11:39:30.653299+00	2026-06-25 11:39:30.653299+00
12d0ab12-640b-4ff1-8c2f-209ad2bef050	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	1	18:00	20:00	t	2026-09-01 04:35:45.960159+00	2026-09-01 04:35:45.960159+00
7f56d603-f733-4ec5-8ec4-180ea9391166	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	2	18:00	20:00	t	2026-09-01 04:56:29.153392+00	2026-09-01 04:57:24.361+00
985e6fac-a118-49e0-9d07-beade71777dd	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	3	18:00	20:00	t	2026-09-01 04:56:45.619211+00	2026-09-01 04:57:33.469+00
43b22dc0-4d28-4a4b-a85d-cbd717847298	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	4	18:00	20:00	t	2026-09-01 04:56:59.306794+00	2026-09-01 04:57:41.122+00
017ac768-0158-4c47-90a4-17c51b357f25	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	5	18:00	20:00	t	2026-09-01 04:57:10.527013+00	2026-09-01 04:57:49.84+00
\.


--
-- Data for Name: professional_profiles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.professional_profiles (id, user_id, specialization, license_number, bio, years_of_experience, consultation_fee, is_verified, created_at, updated_at, city, name_title) FROM stdin;
32d1a2f4-4b30-4b87-bd12-ab2c33295866	06db9b38-80e1-4933-b020-17d9c9dff899	Rehabilitation counsellor	A118723	Counseling Psychologist and RCI-registered Rehabilitation Professional offering evidence-based therapy for individuals and couples. Practice integrates multiple approaches including CBT, Psychodynamic Therapy, ACT, EFT, SFT, Behavior Therapy, and Gottman-based Relationship Counseling. Also trained in Art Therapy for emotional expression and regulation. Focus areas include anxiety, stress, relationship concerns, emotional regulation, and personal growth. Sessions are structured, goal-oriented, and tailored to individual needs, with an emphasis on creating a safe, non-judgmental space. Known for a balanced approach combining clinical depth with practical, actionable strategies.	2	150000	t	2026-04-07 11:04:06.083073+00	2026-05-01 10:30:51.263+00	Delhi	Ms.
7e274d92-e69d-4c24-88e2-71d6f33426b5	b9d2077d-69b6-44ba-8c5b-34f960c795e3	Rehabilitation counsellor	A120938	Psychologist	5	200000	t	2026-04-04 11:00:09.971262+00	2026-05-01 10:31:00.045+00	Ujjain	Mr.
78aa8be1-8d3e-44a5-838e-be207620d032	21ffa85f-d84e-49b0-be7f-062710fedf4f	General Physician	122132024	Dr. ADITYA JAIN is a compassionate and experienced General Physician dedicated to providing comprehensive primary healthcare for patients of all ages. With a strong focus on preventive medicine, early diagnosis, and holistic treatment\n Dr. JAIN is committed to improving overall health and well-being through personalized care.\nAfter earning a medical degree from RDGMC , Their approach emphasizes accurate diagnosis, evidence-based treatment, and patient education to promote long-term health.\nDr. JAIN is known for attentive listening, clear communication, and a patient-first philosophy. They believe in building lasting relationships with patients, ensuring comfort, trust, and continuity of care.\nCommitted to staying updated with the latest medical advancements, Dr. JAIN regularly participates in medical education programs and professional development activities.\nSpecialties: General Medicine, Preventive Care, Chronic Disease Management\nQualifications: MBBS\nExperience: 2 years in clinical practice\n	2	50000	t	2026-05-01 11:13:05.205333+00	2026-05-01 11:45:40.985+00	Ujjain	Dr.
8f4940cd-acee-4035-9ac7-31a758efd9f0	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	Psychologist	.	I am a psychologist, counsellor, and psychology educator with experience supporting children, adolescents, young adults, parents, and educators. My expertise includes emotional and behavioural concerns, stress and anxiety, self-esteem, relationships, academic challenges, coping skills, and personal growth. I follow a warm, empathetic, non-judgmental, and client-centred approach, creating a safe space for individuals to feel heard, develop self-awareness, strengthen coping strategies, and work towards meaningful change.	3	100000	t	2026-08-31 09:16:24.988441+00	2026-08-31 16:00:40.59+00	Chandigarh	\N
3bc21116-ed9b-46f9-96e4-aaa49af90162	c38b686a-a6f1-41ee-b7e2-5b7abb650fc5	General Physician	sdsdasiudni	uiudic ishe fisifh weuif huiwehf uiwe hfuiwe hfuiweifweiufwieof iwuefyiwef yiw	78	7800	f	2026-09-01 09:56:28.271146+00	2026-09-01 09:56:28.271146+00	sudfkfsh,dkjjf	\N
a89e0647-ab6f-4aef-ab17-1ad32a6e0171	9510a2a3-8186-46b0-ac25-d3760612aabc	General practice	A120938	Psychologist	5	50000	f	2026-06-14 07:18:29.440946+00	2026-09-01 17:49:34.94+00		\N
\.


--
-- Data for Name: professional_qualifications; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.professional_qualifications (id, professional_id, degree, institution, year, document_url, created_at, updated_at, document_approved) FROM stdin;
ae87cd11-81e7-4fbf-b831-b9f5ba87c6a4	9510a2a3-8186-46b0-ac25-d3760612aabc	zhjdvf sf	df df	2023	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/9510a2a3-8186-46b0-ac25-d3760612aabc/1a66ddda9f45360cf2b85619b50a5246.cursorrules	2026-04-13 06:45:59.073089+00	2026-04-13 06:45:59.073089+00	\N
437f5ea2-d84a-4925-81ba-deb3c267c8fd	9510a2a3-8186-46b0-ac25-d3760612aabc	jafh	sdf sfiu	2008	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/9510a2a3-8186-46b0-ac25-d3760612aabc/8386d9ac65f09fe9571652b5b8957a94.webp	2026-04-13 06:52:04.424269+00	2026-04-13 06:52:04.424269+00	\N
0024283b-d852-40e6-a96f-75a29fff6e84	9510a2a3-8186-46b0-ac25-d3760612aabc	fwe wt wt wt	d ty rty rt r 	2026	/uploads/qualifications/42d3b1546fdb8011480b521664f46822.png	2026-03-04 09:58:26.646862+00	2026-04-13 10:03:17.612+00	t
1864648a-c802-42ef-b485-983938c94973	06db9b38-80e1-4933-b020-17d9c9dff899	BA in Applied Psychology	Delhi university	2022	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/06db9b38-80e1-4933-b020-17d9c9dff899/939b8720b752121486bd47845e56522c.webp	2026-04-13 06:56:25.169106+00	2026-04-13 11:43:06.193+00	t
7506c3d8-c01d-46ee-92aa-40f9ecdb2235	06db9b38-80e1-4933-b020-17d9c9dff899	MA in Counseling Psychology	Amity University Noida	2024	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/06db9b38-80e1-4933-b020-17d9c9dff899/40812a039859c65786e50704068992cb.pdf	2026-04-13 06:57:08.979888+00	2026-04-13 11:43:18.207+00	t
112712df-5240-4830-9977-e5a779bb0115	06db9b38-80e1-4933-b020-17d9c9dff899	Post Graduation Diploma in Rehabiliation Psychology	RCI	2025	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/06db9b38-80e1-4933-b020-17d9c9dff899/eabe1383b31677298b6e1e282b6f193d.webp	2026-04-13 06:57:57.922326+00	2026-04-13 11:43:32.528+00	t
7dc417af-9b69-4576-92f6-f2aaaa395c59	06db9b38-80e1-4933-b020-17d9c9dff899	CBT Practitioner certificate	Skill india course	2026	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/06db9b38-80e1-4933-b020-17d9c9dff899/023b4d61041dfbcaaf9b57fef0133343.pdf	2026-04-13 07:02:48.974405+00	2026-04-13 11:43:55.813+00	t
efdee66e-cacb-4f1d-b2e9-f08117662bea	06db9b38-80e1-4933-b020-17d9c9dff899	Relationship Counseling	Skill India Course	2026	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/06db9b38-80e1-4933-b020-17d9c9dff899/d6d83890f3a8817fd39b66964d72bb8d.pdf	2026-04-13 07:03:44.092428+00	2026-04-13 11:44:07.008+00	t
ecf9cd67-73ae-4af2-9e8b-532294fd032d	9510a2a3-8186-46b0-ac25-d3760612aabc	uyserg ufsf segf	ha uyew wyr	2026	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/9510a2a3-8186-46b0-ac25-d3760612aabc/bdcd6e0d2137574786aaa73f84d6eb19.webp	2026-04-13 06:53:16.930454+00	2026-05-01 10:33:15.689+00	f
d2f58ee3-b952-4892-a81d-3d3514c8c1eb	06db9b38-80e1-4933-b020-17d9c9dff899	Art therapy Practioner	Skill India Course	2024	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/06db9b38-80e1-4933-b020-17d9c9dff899/bd1487be7646256f9e2096a345624255.pdf	2026-04-19 08:52:00.004788+00	2026-05-01 10:33:29.35+00	t
1afd9cc6-4ec1-4b2a-95be-7f835443f44c	b9d2077d-69b6-44ba-8c5b-34f960c795e3	RCI License	Rehabilitation Council of India	2026	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/b9d2077d-69b6-44ba-8c5b-34f960c795e3/ccec89c02d31c656b6c6bbaac41e61b3.pdf	2026-05-01 10:21:39.824897+00	2026-05-01 10:33:56.934+00	t
7acaf050-d246-4722-abf5-ae0f1e9aae3e	b9d2077d-69b6-44ba-8c5b-34f960c795e3	Masters in Psychology	Panjab University Chandigarh	2023	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/b9d2077d-69b6-44ba-8c5b-34f960c795e3/592d5ef7b0f5dc495e0e65cb700c76af.webp	2026-05-01 10:22:41.351707+00	2026-05-01 10:34:00.655+00	t
c044294e-2c36-4de4-9ddf-85d6a54ff872	b9d2077d-69b6-44ba-8c5b-34f960c795e3	Bachelors in Psychology Hons.	Graphic Era Deemed To Be University	2021	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/b9d2077d-69b6-44ba-8c5b-34f960c795e3/06f6304ccfbbf5bf0394471bb949bc38.webp	2026-05-01 10:23:16.479406+00	2026-05-01 10:34:04.414+00	t
68bef063-00cc-4acd-a65b-cf030a791498	21ffa85f-d84e-49b0-be7f-062710fedf4f	Mbbs	Rdgmc	2024	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/21ffa85f-d84e-49b0-be7f-062710fedf4f/6ea9e7d24d59f549ea6786e733b2de44.webp	2026-05-01 11:18:06.898279+00	2026-08-31 16:02:49.544+00	t
74c86a18-dcb6-4b71-bc79-4e9af9743071	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	B.A honours Applied Psychology	Amity University	2021	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/aa63a21c-bb5a-482a-9cc6-fbb4965c6da1/d29d6520e9dfe45d9d41b7830b9eebcb.webp	2026-09-01 05:16:14.560436+00	2026-09-01 05:16:14.560436+00	\N
59c60258-7a4e-489a-9fd0-5f7d3e8d9d0d	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	M.A Psychology	Panjab University	2023	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/aa63a21c-bb5a-482a-9cc6-fbb4965c6da1/459fcf04099181b04c172ca6acd65c1a.webp	2026-09-01 05:17:43.038941+00	2026-09-01 05:17:43.038941+00	\N
ad505944-6e81-4cd4-b256-650eca5518fe	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	PG Diploma in Guidance and Counselling	Jamia Milia Islamia	2024	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/qualifications/aa63a21c-bb5a-482a-9cc6-fbb4965c6da1/cceba5a63bbc1fe205327ff92c82000e.webp	2026-09-01 05:56:53.932783+00	2026-09-01 05:56:53.932783+00	\N
\.


--
-- Data for Name: professional_slot_reservations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.professional_slot_reservations (id, professional_id, slot_start_at, slot_end_at, meeting_duration_minutes, meeting_end_at, status, held_by_user_id, booking_order_id, guest_appointment_id, expires_at, created_at, updated_at) FROM stdin;
877721a6-f522-4df4-87b7-8d091588eb6a	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 06:30:00+00	2026-06-24 07:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:22:51.58063+00	2026-06-21 14:12:51.58063+00	2026-06-21 14:12:53.142229+00
d1eb591a-4268-4444-a5b6-c12f4be0508c	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 06:30:00+00	2026-06-24 07:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:22:53.142229+00	2026-06-21 14:12:53.142229+00	2026-06-21 14:12:54.36671+00
0bac18ab-8530-4688-a200-ad619c319bac	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 06:30:00+00	2026-06-24 07:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:22:54.36671+00	2026-06-21 14:12:54.36671+00	2026-06-21 14:12:56.864605+00
0c235481-47e5-4bca-bfe5-6df6466a3a34	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 06:30:00+00	2026-06-24 07:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:22:56.864605+00	2026-06-21 14:12:56.864605+00	2026-06-21 14:12:59.981795+00
95e34bb3-8035-436e-8c65-7b80696ce51e	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 06:30:00+00	2026-06-24 07:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:22:59.981795+00	2026-06-21 14:12:59.981795+00	2026-06-21 14:13:01.762306+00
632bc96e-d925-4290-9727-47f708d14902	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 06:30:00+00	2026-06-24 07:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:01.762306+00	2026-06-21 14:13:01.762306+00	2026-06-21 14:13:28.241404+00
1652bdbd-7a37-467d-87c3-57e79912b014	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 05:30:00+00	2026-06-24 06:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:28.241404+00	2026-06-21 14:13:28.241404+00	2026-06-21 14:13:29.825668+00
1c166d5c-b97f-4047-a1e4-863c475b7fff	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 08:30:00+00	2026-06-24 09:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:29.825668+00	2026-06-21 14:13:29.825668+00	2026-06-21 14:13:31.393358+00
4c91c9a1-daa5-4908-8f35-88a302fef806	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 09:30:00+00	2026-06-24 10:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:31.393358+00	2026-06-21 14:13:31.393358+00	2026-06-21 14:13:32.690761+00
4b0b2e29-ce47-45b9-9477-16d83ffc4431	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 06:30:00+00	2026-06-24 07:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:32.690761+00	2026-06-21 14:13:32.690761+00	2026-06-21 14:13:34.037933+00
281dc33d-5584-4615-b7d2-85831640f2af	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 07:30:00+00	2026-06-24 08:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:34.037933+00	2026-06-21 14:13:34.037933+00	2026-06-21 14:13:35.366341+00
497e9746-b28f-433b-b207-c736399398ee	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 06:30:00+00	2026-06-24 07:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:35.366341+00	2026-06-21 14:13:35.366341+00	2026-06-21 14:13:37.056223+00
c89b6300-5ddf-4a25-9ac4-ec8af55ccb94	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 05:30:00+00	2026-06-24 06:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:37.056223+00	2026-06-21 14:13:37.056223+00	2026-06-21 14:13:38.610867+00
9374950d-c35a-4e8c-a406-79076ca7a04b	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 08:30:00+00	2026-06-24 09:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:38.610867+00	2026-06-21 14:13:38.610867+00	2026-06-21 14:13:40.109331+00
a85c943f-8df0-4942-8f98-cbcd726e5a26	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 09:30:00+00	2026-06-24 10:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:40.109331+00	2026-06-21 14:13:40.109331+00	2026-06-21 14:13:41.493825+00
73ffcda8-d6ad-46ea-924b-0e2c1da46482	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 06:30:00+00	2026-06-24 07:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:41.493825+00	2026-06-21 14:13:41.493825+00	2026-06-21 14:13:43.106676+00
0750cc88-1d08-415e-a92b-f1c417965753	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 07:30:00+00	2026-06-24 08:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:43.106676+00	2026-06-21 14:13:43.106676+00	2026-06-21 14:13:44.480874+00
d195a148-2c23-4156-8fe8-27c2d37cc0ed	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 05:30:00+00	2026-06-24 06:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:44.480874+00	2026-06-21 14:13:44.480874+00	2026-06-21 14:13:45.878838+00
f2ac0137-213e-455c-b973-0b11b8957e23	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 08:30:00+00	2026-06-24 09:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:45.878838+00	2026-06-21 14:13:45.878838+00	2026-06-21 14:13:47.338436+00
4de9cc16-2895-4b6d-9a3f-c02c37f3ebb7	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-24 09:30:00+00	2026-06-24 10:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:23:47.338436+00	2026-06-21 14:13:47.338436+00	2026-06-21 14:14:14.623287+00
7327f75c-bab9-45ec-90b4-e40a2c3d07c2	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-23 05:30:00+00	2026-06-23 06:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:24:14.623287+00	2026-06-21 14:14:14.623287+00	2026-06-21 14:14:34.521266+00
9bf1065f-e7fe-48bf-900c-cd9aa3bf3fb0	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-23 09:30:00+00	2026-06-23 10:30:00+00	\N	\N	expired	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-21 14:24:37.538813+00	2026-06-21 14:14:37.538813+00	2026-06-22 13:13:16.306011+00
40e51003-502b-4580-a982-0f56c0aa5e56	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-25 05:30:00+00	2026-06-25 06:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-23 05:42:37.262785+00	2026-06-23 05:32:37.262785+00	2026-06-23 05:35:13.3615+00
b47b1202-c6de-4c43-924f-7f9a03cd9c42	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-23 06:30:00+00	2026-06-23 07:30:00+00	\N	\N	expired	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-23 05:45:19.488231+00	2026-06-23 05:35:19.488231+00	2026-06-23 05:48:16.743206+00
b248f8f3-961f-4492-8fa3-14f42f5c6de6	06db9b38-80e1-4933-b020-17d9c9dff899	2026-06-25 07:30:00+00	2026-06-25 08:30:00+00	\N	\N	expired	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-24 09:50:39.220038+00	2026-06-24 09:40:39.220038+00	2026-06-24 09:52:40.430863+00
4a741a11-96e6-4686-ab7d-fffba6fb0461	06db9b38-80e1-4933-b020-17d9c9dff899	2026-06-25 08:30:00+00	2026-06-25 09:30:00+00	60	2026-06-25 09:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	6841214b-366d-4c05-b320-ea5a23af706c	2026-06-25 09:30:00+00	2026-06-24 09:58:18.876976+00	2026-06-24 10:01:12.337156+00
916cfed6-fa50-46b1-bc52-0004a698d919	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-26 06:30:00+00	2026-06-26 07:30:00+00	\N	\N	expired	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-24 10:36:22.132543+00	2026-06-24 10:26:22.132543+00	2026-06-24 10:37:11.95335+00
e02205f8-5483-4df3-b04f-dcb25cef3ccb	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-27 07:30:00+00	2026-06-27 08:30:00+00	60	2026-06-27 08:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	1dec4f1a-1269-4f0f-a3f3-a7a8b94d738e	2026-06-27 08:30:00+00	2026-06-24 10:37:17.920354+00	2026-06-24 10:37:48.913366+00
6f1eca20-9485-4337-8361-43b434155e2f	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-25 05:30:00+00	2026-06-25 06:30:00+00	\N	\N	expired	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-24 11:23:08.250664+00	2026-06-24 11:13:08.250664+00	2026-06-24 11:29:21.299974+00
a308522d-b084-46e3-8bfa-58de28e8c5b7	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-26 06:30:00+00	2026-06-26 07:30:00+00	\N	\N	expired	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-24 11:39:36.134582+00	2026-06-24 11:29:36.134582+00	2026-06-24 11:45:33.290812+00
d63fec37-77a3-43eb-b0b9-e6217bc0b5d2	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-25 05:30:00+00	2026-06-25 06:30:00+00	60	2026-06-25 06:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	d7d2dd84-c97c-47a3-a648-21daa9eaff75	2026-06-25 06:30:00+00	2026-06-24 11:45:38.53408+00	2026-06-24 11:46:12.126363+00
3f2ab259-79d5-446b-bd18-ffde787dd5da	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-26 07:30:00+00	2026-06-26 08:30:00+00	60	2026-06-26 08:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	369fdc87-35d5-4753-9cc4-7745ba148b3c	2026-06-26 08:30:00+00	2026-06-24 13:02:09.515403+00	2026-06-24 13:02:40.648978+00
b67f3f8c-b262-49a5-8a3f-f25579f969bc	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-26 06:30:00+00	2026-06-26 07:30:00+00	\N	\N	expired	cf2e5e84-fcde-4e13-936b-6ab146b8c638	\N	\N	2026-06-24 13:11:23.202827+00	2026-06-24 13:01:23.202827+00	2026-06-24 17:17:46.196269+00
55f324d5-e5fa-492c-af4b-e85d25827a3f	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-25 06:30:00+00	2026-06-25 07:30:00+00	60	2026-06-25 07:30:00+00	confirmed	b9d2077d-69b6-44ba-8c5b-34f960c795e3	\N	deefd759-2348-4736-8c63-fa64762e5c37	2026-06-25 07:30:00+00	2026-06-24 17:18:06.628989+00	2026-06-24 17:18:59.208128+00
8e89aa8d-7843-4cb1-b7c0-850663edcb22	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-27 05:30:00+00	2026-06-27 06:30:00+00	60	2026-06-27 06:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	43e38d9c-0dea-4c8b-93e5-8b5090cc1a3e	2026-06-27 06:30:00+00	2026-06-25 14:40:10.221931+00	2026-06-25 14:40:51.720105+00
89107982-be7c-4388-8f2c-154b04758119	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-27 06:30:00+00	2026-06-27 07:30:00+00	\N	\N	released	3bd77851-510e-469a-ab79-87d591d90cad	\N	\N	2026-06-25 14:51:40.795086+00	2026-06-25 14:41:40.795086+00	2026-06-25 14:42:08.890844+00
6e7a30a1-e789-4cfd-8a2e-377ac27afa0a	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-26 09:30:00+00	2026-06-26 10:30:00+00	60	2026-06-26 10:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	ebc782c6-cef4-4975-b9cd-c63337fba70a	2026-06-26 10:30:00+00	2026-06-25 14:42:13.220975+00	2026-06-25 14:42:48.191902+00
831a9447-bacf-4e83-be37-20dd5ac871fd	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-06-26 05:30:00+00	2026-06-26 06:30:00+00	60	2026-06-26 06:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	e1b6ccf7-3412-4427-a94d-58250aee8b22	2026-06-26 06:30:00+00	2026-06-25 14:47:47.663718+00	2026-06-25 14:48:22.480901+00
44d18145-c849-4cdc-ae30-e5f3cb09fec5	9510a2a3-8186-46b0-ac25-d3760612aabc	2026-06-26 09:30:00+00	2026-06-26 10:30:00+00	60	2026-06-26 10:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	a6b6905b-d8c7-46d9-96bf-07ee63d30b8f	2026-06-26 10:30:00+00	2026-06-25 15:10:45.873197+00	2026-06-25 15:11:27.724988+00
342e1b8e-82b1-45f2-b4e3-bdbd087f0bae	9510a2a3-8186-46b0-ac25-d3760612aabc	2026-06-26 06:30:00+00	2026-06-26 07:30:00+00	60	2026-06-26 07:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	be8b6cf6-0a23-43fe-a67c-cc52167d9c7f	2026-06-26 07:30:00+00	2026-06-25 15:45:21.730101+00	2026-06-25 15:45:56.343159+00
896b6098-bf02-462e-93f8-01d42151c1a1	9510a2a3-8186-46b0-ac25-d3760612aabc	2026-07-03 06:30:00+00	2026-07-03 07:30:00+00	60	2026-07-03 07:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	d273e8ef-4b56-404c-82b5-be26d7341117	2026-07-03 07:30:00+00	2026-06-26 05:08:52.41276+00	2026-06-26 05:09:31.516819+00
75aa0a26-3d04-469f-a473-3bf0465e3522	9510a2a3-8186-46b0-ac25-d3760612aabc	2026-07-03 05:30:00+00	2026-07-03 06:30:00+00	60	2026-07-03 06:30:00+00	confirmed	3bd77851-510e-469a-ab79-87d591d90cad	\N	9e1bdfdc-3c65-4273-a3d1-098c8dfde917	2026-07-03 06:30:00+00	2026-07-02 09:13:31.293376+00	2026-07-02 09:14:06.659614+00
13090a3c-bccc-4e38-84dc-779b9716f1ff	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-07-03 05:30:00+00	2026-07-03 06:30:00+00	60	2026-07-03 06:30:00+00	confirmed	180a8a45-6ab0-4caf-b724-7e5e85056ec4	\N	73b32cf7-cc93-49fc-a9e4-dcdc4f8e80d4	2026-07-03 06:30:00+00	2026-07-03 02:56:03.664138+00	2026-07-03 02:56:57.472939+00
\.


--
-- Data for Name: registration_email_otps; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.registration_email_otps (id, email, otp_hash, payload, expires_at, attempts, max_attempts, verified_at, consumed_at, created_at) FROM stdin;
f590ffd7-3c4b-4bdb-b236-390e4ebd8130	fsfdfsdfsf@dsfd.sdf	5554784db1160da2203d939b60d276cb28dc9f067386b009967c0933cff79d61	{"name": "sdfsdfsdf sdf sdfsdf", "role": "client"}	2026-06-16 10:49:49.222+00	0	5	2026-06-16 10:40:22.691197+00	2026-06-16 10:40:25.338006+00	2026-06-16 10:39:49.337061+00
8b1c2638-0b05-464d-bd2a-6ed91df452ee	asafasd@fdsfs.sdfdff	80d3bb57d3743009dfd6e44a8c14dce891c504ec60f29ee1a2765a997891f8e8	{"name": "Harsh Gupta", "role": "client"}	2026-06-16 10:54:45.889+00	0	5	\N	\N	2026-06-16 10:44:46.129146+00
f19d9117-113a-4f5a-af80-8aad7b1e48e6	harsh.ixora@gmail.comdsrwwer	b9aea1e63abe0ba9d922e3c208ca10019f4632b346a82d1092b0080e2bc77701	{"name": "Harsh Gupta", "role": "client"}	2026-06-16 11:02:56.021+00	0	5	\N	\N	2026-06-16 10:52:56.144026+00
ef2bb623-8879-4a64-a43f-779eb2d5a748	asdadasd@sdffg.sfgdfg	2e35f04d27eae5793e4a2b5d1ed3b09d392fc1f3424bdede9a84623e4e2abe96	{"name": "sadasda asdasdadasd", "role": "client"}	2026-06-16 12:04:57.435+00	0	5	2026-06-16 11:55:28.573688+00	2026-06-16 11:55:31.299906+00	2026-06-16 11:54:57.631333+00
1d12c99d-17e3-40e8-9417-d12c419ca706	dakshita.aiesec@gmail.com	5ebbbded0450174a3457d29c904488426bbe8fa3d83a14de15ebc16964d0ddcb	{"name": "Dakshita Bhardwaj", "role": "professional"}	2026-08-31 08:02:24.122+00	0	5	2026-08-31 07:52:57.984265+00	2026-08-31 07:53:01.884634+00	2026-08-31 07:52:24.708243+00
cfe60d9c-30b0-4123-828f-9491cf87f886	ameyerog@gmail.com	6a80f2fb38028cc9040f8b5a2a32d5bd034bb61e85ac88b124146bc9e3a5339d	{"name": "Dr Amey  Gore", "role": "professional"}	2026-08-31 16:02:14.456+00	0	5	\N	\N	2026-08-31 15:52:14.634028+00
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, name, email, image, role, phone, created_at, updated_at, phone_country_code) FROM stdin;
3bd77851-510e-469a-ab79-87d591d90cad	sgsgdsvybr	harsh.ixora@gmail.com	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/profiles/3bd77851-510e-469a-ab79-87d591d90cad/1776086543948.webp	client	7673648736	2026-04-13 13:14:14.652237+00	2026-09-01 16:30:12.263+00	+91
9510a2a3-8186-46b0-ac25-d3760612aabc	Harsh	harsh1248gupta@gmail.com	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/profiles/9510a2a3-8186-46b0-ac25-d3760612aabc/1776084934982.webp	professional	434343434	2026-03-02 07:41:00.351869+00	2026-07-02 09:15:10.411+00	+244
cef0b74f-ea58-429f-b67a-7e3758d333e9	sdsdsdsdsddsd sdsddsd	xagela3703@gixpos.com	\N	professional	\N	2026-05-16 11:00:23.553147+00	2026-05-18 08:00:06.079+00	\N
180a8a45-6ab0-4caf-b724-7e5e85056ec4	Ronak  Gupta	secondronak@gmail.com	\N	client	\N	2026-07-03 02:46:19.516452+00	2026-07-03 03:29:47.266+00	\N
21ffa85f-d84e-49b0-be7f-062710fedf4f	Aditya Jain	aditya.jain00712@gmail.com	\N	professional	6265888313	2026-05-01 10:28:13.253649+00	2026-05-20 07:14:54.137+00	\N
6ee89e3c-d5cd-4788-a281-9459b6d4502d	Rishabh  Jain	ujjaineye@gmail.com	\N	professional	\N	2026-05-20 07:18:11.991717+00	2026-05-20 07:18:13.275+00	\N
05cbe7bb-2908-4619-8fc8-0e2c82c8d792	Testing  news 	harsh2901.websenor@gmail.com	\N	client	\N	2026-04-04 13:52:20.485269+00	2026-04-04 13:53:41.101+00	\N
c38b686a-a6f1-41ee-b7e2-5b7abb650fc5	Harsh  Testtttt	harsh@yopmail.com	\N	professional	\N	2026-08-30 12:57:06.305493+00	2026-08-30 12:57:19.832+00	\N
cf2e5e84-fcde-4e13-936b-6ab146b8c638	admin@healthcare.com	admin@healthcare.com	\N	admin	\N	2026-03-09 06:32:15.995802+00	2026-09-15 16:58:56.417+00	\N
278dd7ce-5591-458b-bde4-396e619ecc9f	Siddhant Mukherjee	siddhant.sid1005@gmail.com	\N	professional	\N	2026-05-21 17:36:56.186569+00	2026-05-21 17:36:58.504+00	\N
06db9b38-80e1-4933-b020-17d9c9dff899	Lisha Khatri	mindfulhealiing@gmail.com	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/profiles/06db9b38-80e1-4933-b020-17d9c9dff899/1775652368109.webp	professional	9625804552	2026-04-07 10:55:23.315805+00	2026-04-19 08:54:31.076+00	\N
b9d2077d-69b6-44ba-8c5b-34f960c795e3	Vishal Gupta	vishalcric.dav@gmail.com	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/profiles/b9d2077d-69b6-44ba-8c5b-34f960c795e3/1777630856177.webp	professional	09981322736	2026-04-04 10:53:15.029296+00	2026-06-24 17:48:41.203+00	\N
aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	Dakshita Bhardwaj	dakshita.aiesec@gmail.com	https://ywgclhmgavvipuupziwe.supabase.co/storage/v1/object/public/profiles/aa63a21c-bb5a-482a-9cc6-fbb4965c6da1/1788167178858.webp	professional	9289730605	2026-08-31 07:53:00.18416+00	2026-09-01 04:34:02.206+00	+91
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: realtime; Owner: -
--

COPY realtime.schema_migrations (version, inserted_at) FROM stdin;
20211116024918	2026-03-01 15:31:28
20211116045059	2026-03-01 15:31:28
20211116050929	2026-03-01 15:31:29
20211116051442	2026-03-01 15:31:30
20211116212300	2026-03-01 15:31:31
20211116213355	2026-03-01 15:31:31
20211116213934	2026-03-01 15:31:32
20211116214523	2026-03-01 15:31:33
20211122062447	2026-03-01 15:31:34
20211124070109	2026-03-01 15:31:34
20211202204204	2026-03-01 15:31:35
20211202204605	2026-03-01 15:31:36
20211210212804	2026-03-01 15:31:38
20211228014915	2026-03-01 15:31:39
20220107221237	2026-03-01 15:31:39
20220228202821	2026-03-01 15:31:40
20220312004840	2026-03-01 15:31:41
20220603231003	2026-03-01 15:31:42
20220603232444	2026-03-01 15:31:43
20220615214548	2026-03-01 15:31:43
20220712093339	2026-03-01 15:31:44
20220908172859	2026-03-01 15:31:45
20220916233421	2026-03-01 15:31:45
20230119133233	2026-03-01 15:31:46
20230128025114	2026-03-01 15:31:47
20230128025212	2026-03-01 15:31:48
20230227211149	2026-03-01 15:31:48
20230228184745	2026-03-01 15:31:49
20230308225145	2026-03-01 15:31:50
20230328144023	2026-03-01 15:31:51
20231018144023	2026-03-01 15:31:51
20231204144023	2026-03-01 15:31:52
20231204144024	2026-03-01 15:31:53
20231204144025	2026-03-01 15:31:54
20240108234812	2026-03-01 15:31:54
20240109165339	2026-03-01 15:31:55
20240227174441	2026-03-01 15:31:56
20240311171622	2026-03-01 15:31:57
20240321100241	2026-03-01 15:31:59
20240401105812	2026-03-01 15:32:01
20240418121054	2026-03-01 15:32:02
20240523004032	2026-03-01 15:32:04
20240618124746	2026-03-01 15:32:05
20240801235015	2026-03-01 15:32:06
20240805133720	2026-03-01 15:32:06
20240827160934	2026-03-01 15:32:07
20240919163303	2026-03-01 15:32:08
20240919163305	2026-03-01 15:32:09
20241019105805	2026-03-01 15:32:09
20241030150047	2026-03-01 15:32:12
20241108114728	2026-03-01 15:32:13
20241121104152	2026-03-01 15:32:14
20241130184212	2026-03-01 15:32:14
20241220035512	2026-03-01 15:32:15
20241220123912	2026-03-01 15:32:16
20241224161212	2026-03-01 15:32:16
20250107150512	2026-03-01 15:32:17
20250110162412	2026-03-01 15:32:18
20250123174212	2026-03-01 15:32:18
20250128220012	2026-03-01 15:32:19
20250506224012	2026-03-01 15:32:20
20250523164012	2026-03-01 15:32:20
20250714121412	2026-03-01 15:32:21
20250905041441	2026-03-01 15:32:22
20251103001201	2026-03-01 15:32:22
20251120212548	2026-03-01 15:32:23
20251120215549	2026-03-01 15:32:24
20260218120000	2026-03-01 15:32:25
20260326120000	2026-04-30 09:41:32
20260514120000	2026-06-04 10:32:39
20260527120000	2026-06-04 10:32:41
20260528120000	2026-06-04 10:32:42
20260603120000	2026-06-04 10:32:43
20260605120000	2026-07-17 06:01:20
20260606110000	2026-07-17 06:01:21
20260616120000	2026-07-17 06:01:25
20260624120000	2026-07-17 06:01:27
20260626120000	2026-07-17 06:01:30
20260706120000	2026-07-17 06:01:31
20260707120000	2026-07-17 06:01:35
20260709120000	2026-07-17 06:01:36
20260714120000	2026-09-09 12:36:01
20260827120000	2026-09-17 05:18:06
\.


--
-- Data for Name: subscription; Type: TABLE DATA; Schema: realtime; Owner: -
--

COPY realtime.subscription (id, subscription_id, entity, filters, claims, created_at, action_filter, selected_columns) FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type, versioning_status) FROM stdin;
profiles	profiles	\N	2026-03-13 16:56:03.062848+00	2026-03-13 16:56:03.062848+00	t	f	\N	\N	\N	STANDARD	DISABLED
medical-documents	medical-documents	\N	2026-03-13 16:56:03.062848+00	2026-03-13 16:56:03.062848+00	t	f	\N	\N	\N	STANDARD	DISABLED
qualifications	qualifications	\N	2026-04-13 06:12:08.091458+00	2026-04-13 06:12:08.091458+00	t	f	\N	\N	\N	STANDARD	DISABLED
blog-covers	blog-covers	\N	2026-06-10 16:11:13.089124+00	2026-06-10 16:11:13.089124+00	t	f	\N	\N	\N	STANDARD	DISABLED
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.buckets_analytics (name, type, format, created_at, updated_at, id, deleted_at) FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.buckets_vectors (id, type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.migrations (id, name, hash, executed_at) FROM stdin;
0	create-migrations-table	e18db593bcde2aca2a408c4d1100f6abba2195df	2026-03-01 15:31:31.312356
1	initialmigration	6ab16121fbaa08bbd11b712d05f358f9b555d777	2026-03-01 15:31:31.319887
2	storage-schema	f6a1fa2c93cbcd16d4e487b362e45fca157a8dbd	2026-03-01 15:31:31.326593
3	pathtoken-column	2cb1b0004b817b29d5b0a971af16bafeede4b70d	2026-03-01 15:31:31.350504
4	add-migrations-rls	427c5b63fe1c5937495d9c635c263ee7a5905058	2026-03-01 15:31:31.416276
5	add-size-functions	79e081a1455b63666c1294a440f8ad4b1e6a7f84	2026-03-01 15:31:31.419012
6	change-column-name-in-get-size	ded78e2f1b5d7e616117897e6443a925965b30d2	2026-03-01 15:31:31.423031
7	add-rls-to-buckets	e7e7f86adbc51049f341dfe8d30256c1abca17aa	2026-03-01 15:31:31.426902
8	add-public-to-buckets	fd670db39ed65f9d08b01db09d6202503ca2bab3	2026-03-01 15:31:31.430325
9	fix-search-function	af597a1b590c70519b464a4ab3be54490712796b	2026-03-01 15:31:31.433789
10	search-files-search-function	b595f05e92f7e91211af1bbfe9c6a13bb3391e16	2026-03-01 15:31:31.436595
11	add-trigger-to-auto-update-updated_at-column	7425bdb14366d1739fa8a18c83100636d74dcaa2	2026-03-01 15:31:31.43975
12	add-automatic-avif-detection-flag	8e92e1266eb29518b6a4c5313ab8f29dd0d08df9	2026-03-01 15:31:31.443155
13	add-bucket-custom-limits	cce962054138135cd9a8c4bcd531598684b25e7d	2026-03-01 15:31:31.446093
14	use-bytes-for-max-size	941c41b346f9802b411f06f30e972ad4744dad27	2026-03-01 15:31:31.44914
15	add-can-insert-object-function	934146bc38ead475f4ef4b555c524ee5d66799e5	2026-03-01 15:31:31.471886
16	add-version	76debf38d3fd07dcfc747ca49096457d95b1221b	2026-03-01 15:31:31.475176
17	drop-owner-foreign-key	f1cbb288f1b7a4c1eb8c38504b80ae2a0153d101	2026-03-01 15:31:31.477984
18	add_owner_id_column_deprecate_owner	e7a511b379110b08e2f214be852c35414749fe66	2026-03-01 15:31:31.481036
19	alter-default-value-objects-id	02e5e22a78626187e00d173dc45f58fa66a4f043	2026-03-01 15:31:31.485854
20	list-objects-with-delimiter	cd694ae708e51ba82bf012bba00caf4f3b6393b7	2026-03-01 15:31:31.488685
21	s3-multipart-uploads	8c804d4a566c40cd1e4cc5b3725a664a9303657f	2026-03-01 15:31:31.492709
22	s3-multipart-uploads-big-ints	9737dc258d2397953c9953d9b86920b8be0cdb73	2026-03-01 15:31:31.504451
23	optimize-search-function	9d7e604cddc4b56a5422dc68c9313f4a1b6f132c	2026-03-01 15:31:31.516394
24	operation-function	8312e37c2bf9e76bbe841aa5fda889206d2bf8aa	2026-03-01 15:31:31.519902
25	custom-metadata	d974c6057c3db1c1f847afa0e291e6165693b990	2026-03-01 15:31:31.523371
26	objects-prefixes	215cabcb7f78121892a5a2037a09fedf9a1ae322	2026-03-01 15:31:31.526474
27	search-v2	859ba38092ac96eb3964d83bf53ccc0b141663a6	2026-03-01 15:31:31.52874
28	object-bucket-name-sorting	c73a2b5b5d4041e39705814fd3a1b95502d38ce4	2026-03-01 15:31:31.530997
29	create-prefixes	ad2c1207f76703d11a9f9007f821620017a66c21	2026-03-01 15:31:31.533555
30	update-object-levels	2be814ff05c8252fdfdc7cfb4b7f5c7e17f0bed6	2026-03-01 15:31:31.535868
31	objects-level-index	b40367c14c3440ec75f19bbce2d71e914ddd3da0	2026-03-01 15:31:31.538039
32	backward-compatible-index-on-objects	e0c37182b0f7aee3efd823298fb3c76f1042c0f7	2026-03-01 15:31:31.540098
33	backward-compatible-index-on-prefixes	b480e99ed951e0900f033ec4eb34b5bdcb4e3d49	2026-03-01 15:31:31.542163
34	optimize-search-function-v1	ca80a3dc7bfef894df17108785ce29a7fc8ee456	2026-03-01 15:31:31.544356
35	add-insert-trigger-prefixes	458fe0ffd07ec53f5e3ce9df51bfdf4861929ccc	2026-03-01 15:31:31.546968
36	optimise-existing-functions	6ae5fca6af5c55abe95369cd4f93985d1814ca8f	2026-03-01 15:31:31.549173
37	add-bucket-name-length-trigger	3944135b4e3e8b22d6d4cbb568fe3b0b51df15c1	2026-03-01 15:31:31.551571
38	iceberg-catalog-flag-on-buckets	02716b81ceec9705aed84aa1501657095b32e5c5	2026-03-01 15:31:31.555999
39	add-search-v2-sort-support	6706c5f2928846abee18461279799ad12b279b78	2026-03-01 15:31:31.566498
40	fix-prefix-race-conditions-optimized	7ad69982ae2d372b21f48fc4829ae9752c518f6b	2026-03-01 15:31:31.568781
41	add-object-level-update-trigger	07fcf1a22165849b7a029deed059ffcde08d1ae0	2026-03-01 15:31:31.571204
42	rollback-prefix-triggers	771479077764adc09e2ea2043eb627503c034cd4	2026-03-01 15:31:31.573863
43	fix-object-level	84b35d6caca9d937478ad8a797491f38b8c2979f	2026-03-01 15:31:31.578559
44	vector-bucket-type	99c20c0ffd52bb1ff1f32fb992f3b351e3ef8fb3	2026-03-01 15:31:31.581429
45	vector-buckets	049e27196d77a7cb76497a85afae669d8b230953	2026-03-01 15:31:31.586051
46	buckets-objects-grants	fedeb96d60fefd8e02ab3ded9fbde05632f84aed	2026-03-01 15:31:31.604476
47	iceberg-table-metadata	649df56855c24d8b36dd4cc1aeb8251aa9ad42c2	2026-03-01 15:31:31.607627
48	iceberg-catalog-ids	e0e8b460c609b9999ccd0df9ad14294613eed939	2026-03-01 15:31:31.609904
49	buckets-objects-grants-postgres	072b1195d0d5a2f888af6b2302a1938dd94b8b3d	2026-03-01 15:31:31.632617
50	search-v2-optimised	6323ac4f850aa14e7387eb32102869578b5bd478	2026-03-01 15:31:31.639297
51	index-backward-compatible-search	2ee395d433f76e38bcd3856debaf6e0e5b674011	2026-03-01 15:31:31.733858
52	drop-not-used-indexes-and-functions	5cc44c8696749ac11dd0dc37f2a3802075f3a171	2026-03-01 15:31:31.735034
53	drop-index-lower-name	d0cb18777d9e2a98ebe0bc5cc7a42e57ebe41854	2026-03-01 15:31:31.745979
54	drop-index-object-level	6289e048b1472da17c31a7eba1ded625a6457e67	2026-03-01 15:31:31.747612
55	prevent-direct-deletes	262a4798d5e0f2e7c8970232e03ce8be695d5819	2026-03-01 15:31:31.74864
57	s3-multipart-uploads-metadata	f127886e00d1b374fadbc7c6b31e09336aad5287	2026-04-08 12:46:11.367456
58	operation-ergonomics	00ca5d483b3fe0d522133d9002ccc5df98365120	2026-04-08 12:46:11.393744
56	fix-optimized-search-function	b823ed1e418101032fa01374edc9a436e54e3ed4	2026-03-01 15:31:31.752534
59	drop-unused-functions	38456f13e39691c2bbb4b5151d0d1cdbabd4a8c4	2026-05-06 05:38:29.724151
60	optimize-existing-functions-again	db35e1c91a9201e59f4fef8d972c2f277d68b157	2026-05-06 05:38:29.749333
61	mark-filename-immutable	fe0096517ae9d60aaec1d110172ba9036dc66bb7	2026-08-16 10:22:00.441965
62	object-versioning-core	0b855f00ff3be0bfca91efee02a9858912491a9a	2026-08-29 12:02:09.112918
63	fix-search-name-relative-to-prefix	c7485e417624f795ce8bb2da21927f48e088904d	2026-08-29 12:02:09.285139
64	fix-search-by-timestamp-sqli	0af424ecd388a39bb1645184b222185a12149675	2026-08-29 12:02:09.314583
65	objects-key-version-index	603c1c55658e982d35839001e2c2b59a50703904	2026-09-09 09:24:11.895921
66	objects-current-version-index	191466c93aa2c46a00e36505577c5fcab8d7cb4b	2026-09-09 09:24:11.910419
67	objects-null-version-index	15bfe8c35b66642b6c78ba60060fa8793bd2207a	2026-09-09 09:24:11.923054
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.objects (id, bucket_id, name, owner, created_at, updated_at, last_accessed_at, metadata, version, owner_id, user_metadata, archived_at, is_delete_marker, is_versioned) FROM stdin;
43a320da-b9b8-438f-9c30-68780ef4c4ac	medical-documents	3bd77851-510e-469a-ab79-87d591d90cad/d844915cab4a7cfda13b7bc5aec19b2f.webp	3bd77851-510e-469a-ab79-87d591d90cad	2026-03-13 17:27:01.05352+00	2026-03-13 17:27:01.05352+00	2026-03-13 17:27:01.05352+00	{"eTag": "\\"f0d42e843133a21605b61dc8d21fee4f\\"", "size": 32492, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-03-13T17:27:02.000Z", "contentLength": 32492, "httpStatusCode": 200}	de1d3cd1-2aae-4612-b9ee-a367d8ba580d	3bd77851-510e-469a-ab79-87d591d90cad	{}	\N	f	f
6c6d063b-9b7e-4255-b8da-13a8233b19e0	profiles	06db9b38-80e1-4933-b020-17d9c9dff899/1775652368109.webp	06db9b38-80e1-4933-b020-17d9c9dff899	2026-04-08 12:46:08.755192+00	2026-04-08 12:46:08.755192+00	2026-04-08 12:46:08.755192+00	{"eTag": "\\"cabad4bef891b09ca21f5e1491ee2f5b\\"", "size": 70116, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-04-08T12:46:09.000Z", "contentLength": 70116, "httpStatusCode": 200}	e41d8113-4940-4865-a420-021d0b99677e	06db9b38-80e1-4933-b020-17d9c9dff899	{}	\N	f	f
d27d0107-ac0d-4749-895c-f0bdb0bb0566	medical-documents	3bd77851-510e-469a-ab79-87d591d90cad/16f0da8f3a7ba7975c08b8c720670863.cursorrules	3bd77851-510e-469a-ab79-87d591d90cad	2026-04-13 06:38:33.538897+00	2026-04-13 06:38:33.538897+00	2026-04-13 06:38:33.538897+00	{"eTag": "\\"40b2ccfe7a380d8d7c3c94a35da2fb2d\\"", "size": 1614, "mimetype": "application/octet-stream", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T06:38:34.000Z", "contentLength": 1614, "httpStatusCode": 200}	cfd7292a-712c-4c9d-90ed-ada714f7ba71	3bd77851-510e-469a-ab79-87d591d90cad	{}	\N	f	f
d4fc5b84-3233-4c66-bac5-bc20331f9454	qualifications	9510a2a3-8186-46b0-ac25-d3760612aabc/1a66ddda9f45360cf2b85619b50a5246.cursorrules	9510a2a3-8186-46b0-ac25-d3760612aabc	2026-04-13 06:45:58.167441+00	2026-04-13 06:45:58.167441+00	2026-04-13 06:45:58.167441+00	{"eTag": "\\"40b2ccfe7a380d8d7c3c94a35da2fb2d\\"", "size": 1614, "mimetype": "application/octet-stream", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T06:45:59.000Z", "contentLength": 1614, "httpStatusCode": 200}	8e83cb72-5207-42b7-91b8-2a9e9d26af65	9510a2a3-8186-46b0-ac25-d3760612aabc	{}	\N	f	f
d6fae7a0-4ae3-4bb3-8196-595d058e20a5	qualifications	9510a2a3-8186-46b0-ac25-d3760612aabc/8386d9ac65f09fe9571652b5b8957a94.webp	9510a2a3-8186-46b0-ac25-d3760612aabc	2026-04-13 06:52:03.682775+00	2026-04-13 06:52:03.682775+00	2026-04-13 06:52:03.682775+00	{"eTag": "\\"20f027133869531e1da722c7ccfc38cc\\"", "size": 6680, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T06:52:04.000Z", "contentLength": 6680, "httpStatusCode": 200}	f4487136-4ff6-4f86-87c9-06ee251e15d0	9510a2a3-8186-46b0-ac25-d3760612aabc	{}	\N	f	f
ee181d16-b7c1-4dd7-bbe4-fb28693d83c5	qualifications	9510a2a3-8186-46b0-ac25-d3760612aabc/bdcd6e0d2137574786aaa73f84d6eb19.webp	9510a2a3-8186-46b0-ac25-d3760612aabc	2026-04-13 06:53:16.603043+00	2026-04-13 06:53:16.603043+00	2026-04-13 06:53:16.603043+00	{"eTag": "\\"28dcfe35d49e2165431ee685e9775a69\\"", "size": 66520, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T06:53:17.000Z", "contentLength": 66520, "httpStatusCode": 200}	87ce2e51-840f-481c-b4ea-e165919da5b4	9510a2a3-8186-46b0-ac25-d3760612aabc	{}	\N	f	f
217c3628-ddaf-4d45-8391-89f9bd4a7808	qualifications	06db9b38-80e1-4933-b020-17d9c9dff899/939b8720b752121486bd47845e56522c.webp	06db9b38-80e1-4933-b020-17d9c9dff899	2026-04-13 06:56:24.451238+00	2026-04-13 06:56:24.451238+00	2026-04-13 06:56:24.451238+00	{"eTag": "\\"a8f0f078e9cc03749005c068057dbce3\\"", "size": 170008, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T06:56:25.000Z", "contentLength": 170008, "httpStatusCode": 200}	46b5fa00-6471-4147-9617-1e37a9db7480	06db9b38-80e1-4933-b020-17d9c9dff899	{}	\N	f	f
d8f0bb8c-0937-4b4e-bfeb-65586c94c74d	qualifications	06db9b38-80e1-4933-b020-17d9c9dff899/40812a039859c65786e50704068992cb.pdf	06db9b38-80e1-4933-b020-17d9c9dff899	2026-04-13 06:57:08.581646+00	2026-04-13 06:57:08.581646+00	2026-04-13 06:57:08.581646+00	{"eTag": "\\"fcbb452c7dd31677d953bf126f53f57c\\"", "size": 302671, "mimetype": "application/pdf", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T06:57:09.000Z", "contentLength": 302671, "httpStatusCode": 200}	1235c7ff-4fac-4b97-9b1c-e8633dc5fc57	06db9b38-80e1-4933-b020-17d9c9dff899	{}	\N	f	f
286a8fa0-dd24-4e70-958e-567534943400	qualifications	06db9b38-80e1-4933-b020-17d9c9dff899/eabe1383b31677298b6e1e282b6f193d.webp	06db9b38-80e1-4933-b020-17d9c9dff899	2026-04-13 06:57:57.477246+00	2026-04-13 06:57:57.477246+00	2026-04-13 06:57:57.477246+00	{"eTag": "\\"4b37872571e7f3577290bdca75ac640f\\"", "size": 150538, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T06:57:58.000Z", "contentLength": 150538, "httpStatusCode": 200}	69d3e366-fc69-4bf2-8f5d-6944fa6e1548	06db9b38-80e1-4933-b020-17d9c9dff899	{}	\N	f	f
2af7eb9b-f0d0-4422-a350-7b189e00a55f	qualifications	06db9b38-80e1-4933-b020-17d9c9dff899/023b4d61041dfbcaaf9b57fef0133343.pdf	06db9b38-80e1-4933-b020-17d9c9dff899	2026-04-13 07:02:47.938178+00	2026-04-13 07:02:47.938178+00	2026-04-13 07:02:47.938178+00	{"eTag": "\\"cb875ecbeb4e582dfcc9b03bcf89f981\\"", "size": 2601652, "mimetype": "application/pdf", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T07:02:48.000Z", "contentLength": 2601652, "httpStatusCode": 200}	db638b6a-66c2-4f57-be1e-4fabd9f842b8	06db9b38-80e1-4933-b020-17d9c9dff899	{}	\N	f	f
e483b3dd-811f-409a-86e7-de3df523a7fa	qualifications	06db9b38-80e1-4933-b020-17d9c9dff899/d6d83890f3a8817fd39b66964d72bb8d.pdf	06db9b38-80e1-4933-b020-17d9c9dff899	2026-04-13 07:03:43.107477+00	2026-04-13 07:03:43.107477+00	2026-04-13 07:03:43.107477+00	{"eTag": "\\"e94766e168b8486afce9a5aba9549561\\"", "size": 2609862, "mimetype": "application/pdf", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T07:03:44.000Z", "contentLength": 2609862, "httpStatusCode": 200}	93e9292c-707a-4bef-939d-ae092c62505f	06db9b38-80e1-4933-b020-17d9c9dff899	{}	\N	f	f
ec8a4c7b-aa1f-45c9-8673-fd7cb87361a1	profiles	9510a2a3-8186-46b0-ac25-d3760612aabc/1776084934982.webp	9510a2a3-8186-46b0-ac25-d3760612aabc	2026-04-13 12:55:35.360095+00	2026-04-13 12:55:35.360095+00	2026-04-13 12:55:35.360095+00	{"eTag": "\\"0a5ad057f5c7e0368478bd50f8775ca8\\"", "size": 6066, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T12:55:36.000Z", "contentLength": 6066, "httpStatusCode": 200}	e9af8968-6447-4810-bd36-02f2eb432873	9510a2a3-8186-46b0-ac25-d3760612aabc	{}	\N	f	f
63169976-e4e5-45ff-9bfd-b52d7ad2cad0	profiles	3bd77851-510e-469a-ab79-87d591d90cad/1776086543948.webp	3bd77851-510e-469a-ab79-87d591d90cad	2026-04-13 13:22:25.508514+00	2026-04-13 13:22:25.508514+00	2026-04-13 13:22:25.508514+00	{"eTag": "\\"5f7609b122ea8e5337c551bb8f6fe5be\\"", "size": 8380, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-04-13T13:22:26.000Z", "contentLength": 8380, "httpStatusCode": 200}	887bfff0-72bf-44f4-b38f-ea199d63a798	3bd77851-510e-469a-ab79-87d591d90cad	{}	\N	f	f
4e7c32a1-7e69-40f4-b7c1-49cfd1ffee29	qualifications	06db9b38-80e1-4933-b020-17d9c9dff899/bd1487be7646256f9e2096a345624255.pdf	06db9b38-80e1-4933-b020-17d9c9dff899	2026-04-19 08:51:58.861779+00	2026-04-19 08:51:58.861779+00	2026-04-19 08:51:58.861779+00	{"eTag": "\\"004ba0e08869bcb3670eef79e7986344\\"", "size": 291385, "mimetype": "application/pdf", "cacheControl": "max-age=3600", "lastModified": "2026-04-19T08:51:59.000Z", "contentLength": 291385, "httpStatusCode": 200}	3f6e8955-53cb-492d-bfd1-5c1391b124e6	06db9b38-80e1-4933-b020-17d9c9dff899	{}	\N	f	f
1b4164cb-6398-4674-80cb-dc2a4435d401	profiles	b9d2077d-69b6-44ba-8c5b-34f960c795e3/1777630856177.webp	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-05-01 10:20:56.764875+00	2026-05-01 10:20:56.764875+00	2026-05-01 10:20:56.764875+00	{"eTag": "\\"6c7b4db1a5e5e4bc1ae9485b55b43ae3\\"", "size": 66266, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-05-01T10:20:57.000Z", "contentLength": 66266, "httpStatusCode": 200}	f6972976-77f6-4dee-8631-3812495d464d	b9d2077d-69b6-44ba-8c5b-34f960c795e3	{}	\N	f	f
0d981862-911f-4207-9d21-5b5d0b2195c8	qualifications	b9d2077d-69b6-44ba-8c5b-34f960c795e3/ccec89c02d31c656b6c6bbaac41e61b3.pdf	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-05-01 10:21:39.236395+00	2026-05-01 10:21:39.236395+00	2026-05-01 10:21:39.236395+00	{"eTag": "\\"6498952e17a2afa73fc147f61f35651e\\"", "size": 1805223, "mimetype": "application/pdf", "cacheControl": "max-age=3600", "lastModified": "2026-05-01T10:21:40.000Z", "contentLength": 1805223, "httpStatusCode": 200}	f6c6c230-9eff-49ee-a070-83ec1c8521aa	b9d2077d-69b6-44ba-8c5b-34f960c795e3	{}	\N	f	f
67b88ce8-afb5-40d0-a3c3-f9391c786158	qualifications	b9d2077d-69b6-44ba-8c5b-34f960c795e3/592d5ef7b0f5dc495e0e65cb700c76af.webp	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-05-01 10:22:40.177236+00	2026-05-01 10:22:40.177236+00	2026-05-01 10:22:40.177236+00	{"eTag": "\\"df6d6a4f4f3c62e0aba00c6dc70f8edf\\"", "size": 155312, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-05-01T10:22:41.000Z", "contentLength": 155312, "httpStatusCode": 200}	5c07d1c5-4bfd-468a-9af2-5865c343338b	b9d2077d-69b6-44ba-8c5b-34f960c795e3	{}	\N	f	f
71636aad-2132-405d-afff-0b13704b9c0f	qualifications	b9d2077d-69b6-44ba-8c5b-34f960c795e3/06f6304ccfbbf5bf0394471bb949bc38.webp	b9d2077d-69b6-44ba-8c5b-34f960c795e3	2026-05-01 10:23:15.989488+00	2026-05-01 10:23:15.989488+00	2026-05-01 10:23:15.989488+00	{"eTag": "\\"17abd739e2f9787de966beded7baeba5\\"", "size": 77916, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-05-01T10:23:16.000Z", "contentLength": 77916, "httpStatusCode": 200}	26e94dfd-fbcf-4a93-a257-1f524fbd3f5d	b9d2077d-69b6-44ba-8c5b-34f960c795e3	{}	\N	f	f
c931fda5-98f5-4622-8504-6ca576ffb12c	qualifications	21ffa85f-d84e-49b0-be7f-062710fedf4f/6ea9e7d24d59f549ea6786e733b2de44.webp	21ffa85f-d84e-49b0-be7f-062710fedf4f	2026-05-01 11:18:06.631117+00	2026-05-01 11:18:06.631117+00	2026-05-01 11:18:06.631117+00	{"eTag": "\\"5636b70b49a7ab30c202ca918d3cfd2a\\"", "size": 73874, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-05-01T11:18:07.000Z", "contentLength": 73874, "httpStatusCode": 200}	bbb5c847-fb7b-4e06-99e3-9387a8a1b0b0	21ffa85f-d84e-49b0-be7f-062710fedf4f	{}	\N	f	f
6234b9ef-3ad1-40be-8f00-055e63167f67	profiles	8a5ec858-3b61-453a-aa19-008680673ebc/1778439297725.webp	8a5ec858-3b61-453a-aa19-008680673ebc	2026-05-10 18:54:58.348849+00	2026-05-10 18:54:58.348849+00	2026-05-10 18:54:58.348849+00	{"eTag": "\\"7a1700616f2f382d42495f239aed3a35\\"", "size": 24408, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-05-10T18:54:59.000Z", "contentLength": 24408, "httpStatusCode": 200}	2d20aed6-9862-481a-aa9f-75ed6900e4f5	8a5ec858-3b61-453a-aa19-008680673ebc	{}	\N	f	f
e87dc39b-6123-4455-bee9-7ef9af002148	medical-documents	3bd77851-510e-469a-ab79-87d591d90cad/4c8bd52799facc0de694824471d01eab.webp	3bd77851-510e-469a-ab79-87d591d90cad	2026-05-18 08:13:24.34983+00	2026-05-18 08:13:24.34983+00	2026-05-18 08:13:24.34983+00	{"eTag": "\\"3ed83d0086ce513850f757a5fe9708b2\\"", "size": 181342, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-05-18T08:13:25.000Z", "contentLength": 181342, "httpStatusCode": 200}	b4fce05b-445a-48ac-8ab3-a3c3e6218cdb	3bd77851-510e-469a-ab79-87d591d90cad	{}	\N	f	f
bfdca095-9406-4bff-9a23-7b55ac25e0f8	profiles	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1/1788167178858.webp	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	2026-08-31 09:06:19.509323+00	2026-08-31 09:06:19.509323+00	2026-08-31 09:06:19.509323+00	{"eTag": "\\"8914822773169cbb2f7d39e8cfa4a796\\"", "size": 89990, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-08-31T09:06:20.000Z", "contentLength": 89990, "httpStatusCode": 200}	13cb65b9-56a9-4a37-9a15-1d87cd22145a	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{}	\N	f	f
f825b6a9-c8c0-4b70-9c2e-f7d7411dd588	qualifications	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1/d29d6520e9dfe45d9d41b7830b9eebcb.webp	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	2026-09-01 05:16:13.584978+00	2026-09-01 05:16:13.584978+00	2026-09-01 05:16:13.584978+00	{"eTag": "\\"49e738649df8b626415b9335f942731b\\"", "size": 48744, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-09-01T05:16:14.000Z", "contentLength": 48744, "httpStatusCode": 200}	4d885961-842c-458f-a199-a139c3785537	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{}	\N	f	f
d822c920-bc91-4257-8027-451e3632fb90	qualifications	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1/459fcf04099181b04c172ca6acd65c1a.webp	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	2026-09-01 05:17:42.245871+00	2026-09-01 05:17:42.245871+00	2026-09-01 05:17:42.245871+00	{"eTag": "\\"4ee98b8d13726191b8b7a44a33168aa6\\"", "size": 80006, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-09-01T05:17:43.000Z", "contentLength": 80006, "httpStatusCode": 200}	0be34178-d201-4f00-aeb0-9674035cd02f	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{}	\N	f	f
3ab21692-908e-439c-8729-9d3120f478d5	qualifications	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1/cceba5a63bbc1fe205327ff92c82000e.webp	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	2026-09-01 05:56:53.018095+00	2026-09-01 05:56:53.018095+00	2026-09-01 05:56:53.018095+00	{"eTag": "\\"34b9193e8f843bb0bdc063ec1138383f\\"", "size": 59984, "mimetype": "image/webp", "cacheControl": "max-age=3600", "lastModified": "2026-09-01T05:56:53.000Z", "contentLength": 59984, "httpStatusCode": 200}	c947296a-09e8-4ea2-a693-1f7927799b3a	aa63a21c-bb5a-482a-9cc6-fbb4965c6da1	{}	\N	f	f
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.s3_multipart_uploads (id, in_progress_size, upload_signature, bucket_id, key, version, owner_id, created_at, user_metadata, metadata) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.s3_multipart_uploads_parts (id, upload_id, size, part_number, bucket_id, key, etag, owner_id, version, created_at) FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.vector_indexes (id, name, bucket_id, data_type, dimension, distance_metric, metadata_configuration, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: secrets; Type: TABLE DATA; Schema: vault; Owner: -
--

COPY vault.secrets (id, name, description, secret, key_id, nonce, created_at, updated_at) FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: -
--

SELECT pg_catalog.setval('auth.refresh_tokens_id_seq', 328, true);


--
-- Name: blog_post_views_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.blog_post_views_id_seq', 23, true);


--
-- Name: newsletter_subscribers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.newsletter_subscribers_id_seq', 17, true);


--
-- Name: subscription_id_seq; Type: SEQUENCE SET; Schema: realtime; Owner: -
--

SELECT pg_catalog.setval('realtime.subscription_id_seq', 1, false);


--
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- Name: custom_oauth_providers custom_oauth_providers_identifier_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_identifier_key UNIQUE (identifier);


--
-- Name: custom_oauth_providers custom_oauth_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_pkey PRIMARY KEY (id);


--
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_mfa_factor_id_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_mfa_factor_id_key UNIQUE (mfa_factor_id);


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_pkey PRIMARY KEY (id);


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_user_id_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_user_id_key UNIQUE (user_id);


--
-- Name: mfa_recovery_codes mfa_recovery_codes_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_codes
    ADD CONSTRAINT mfa_recovery_codes_pkey PRIMARY KEY (id);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_code_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_code_key UNIQUE (authorization_code);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_id_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_id_key UNIQUE (authorization_id);


--
-- Name: oauth_authorizations oauth_authorizations_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_pkey PRIMARY KEY (id);


--
-- Name: oauth_client_states oauth_client_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_client_states
    ADD CONSTRAINT oauth_client_states_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_user_client_unique; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_client_unique UNIQUE (user_id, client_id);


--
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: scim_tokens scim_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.scim_tokens
    ADD CONSTRAINT scim_tokens_pkey PRIMARY KEY (id);


--
-- Name: scim_users scim_users_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: webauthn_challenges webauthn_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_pkey PRIMARY KEY (id);


--
-- Name: webauthn_credentials webauthn_credentials_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_pkey PRIMARY KEY (id);


--
-- Name: admin_notifications admin_notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.admin_notifications
    ADD CONSTRAINT admin_notifications_pkey PRIMARY KEY (id);


--
-- Name: app_settings app_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_settings
    ADD CONSTRAINT app_settings_pkey PRIMARY KEY (key);


--
-- Name: appointments appointments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT appointments_pkey PRIMARY KEY (id);


--
-- Name: blog_categories blog_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_categories
    ADD CONSTRAINT blog_categories_pkey PRIMARY KEY (id);


--
-- Name: blog_categories blog_categories_slug_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_categories
    ADD CONSTRAINT blog_categories_slug_key UNIQUE (slug);


--
-- Name: blog_comments blog_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_comments
    ADD CONSTRAINT blog_comments_pkey PRIMARY KEY (id);


--
-- Name: blog_post_likes blog_post_likes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_post_likes
    ADD CONSTRAINT blog_post_likes_pkey PRIMARY KEY (post_id, user_id);


--
-- Name: blog_post_views blog_post_views_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_post_views
    ADD CONSTRAINT blog_post_views_pkey PRIMARY KEY (id);


--
-- Name: blog_post_views blog_post_views_post_id_viewer_key_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_post_views
    ADD CONSTRAINT blog_post_views_post_id_viewer_key_key UNIQUE (post_id, viewer_key);


--
-- Name: blog_posts blog_posts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_posts
    ADD CONSTRAINT blog_posts_pkey PRIMARY KEY (id);


--
-- Name: blog_posts blog_posts_slug_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_posts
    ADD CONSTRAINT blog_posts_slug_key UNIQUE (slug);


--
-- Name: booking_orders booking_orders_order_number_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_orders
    ADD CONSTRAINT booking_orders_order_number_key UNIQUE (order_number);


--
-- Name: booking_orders booking_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_orders
    ADD CONSTRAINT booking_orders_pkey PRIMARY KEY (id);


--
-- Name: client_medical_profiles client_medical_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.client_medical_profiles
    ADD CONSTRAINT client_medical_profiles_pkey PRIMARY KEY (id);


--
-- Name: client_medical_profiles client_medical_profiles_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.client_medical_profiles
    ADD CONSTRAINT client_medical_profiles_user_id_key UNIQUE (user_id);


--
-- Name: contact_messages contact_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contact_messages
    ADD CONSTRAINT contact_messages_pkey PRIMARY KEY (id);


--
-- Name: google_calendar_connections google_calendar_connections_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.google_calendar_connections
    ADD CONSTRAINT google_calendar_connections_pkey PRIMARY KEY (user_id);


--
-- Name: google_meet_events google_meet_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.google_meet_events
    ADD CONSTRAINT google_meet_events_pkey PRIMARY KEY (id);


--
-- Name: guest_appointment_prescription_shares guest_appointment_prescription_shares_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_appointment_prescription_shares
    ADD CONSTRAINT guest_appointment_prescription_shares_pkey PRIMARY KEY (id);


--
-- Name: guest_appointment_prescription_shares guest_appointment_prescription_shares_unique_pair; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_appointment_prescription_shares
    ADD CONSTRAINT guest_appointment_prescription_shares_unique_pair UNIQUE (guest_appointment_id, source_guest_appointment_id);


--
-- Name: guest_appointments guest_appointments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_appointments
    ADD CONSTRAINT guest_appointments_pkey PRIMARY KEY (id);


--
-- Name: insurance insurance_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insurance
    ADD CONSTRAINT insurance_pkey PRIMARY KEY (id);


--
-- Name: medical_documents medical_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.medical_documents
    ADD CONSTRAINT medical_documents_pkey PRIMARY KEY (id);


--
-- Name: medical_history medical_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.medical_history
    ADD CONSTRAINT medical_history_pkey PRIMARY KEY (id);


--
-- Name: medications medications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.medications
    ADD CONSTRAINT medications_pkey PRIMARY KEY (id);


--
-- Name: newsletter_campaigns newsletter_campaigns_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.newsletter_campaigns
    ADD CONSTRAINT newsletter_campaigns_pkey PRIMARY KEY (id);


--
-- Name: newsletter_rate_limits newsletter_rate_limits_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.newsletter_rate_limits
    ADD CONSTRAINT newsletter_rate_limits_pkey PRIMARY KEY (bucket_key);


--
-- Name: newsletter_subscribers newsletter_subscribers_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.newsletter_subscribers
    ADD CONSTRAINT newsletter_subscribers_email_key UNIQUE (email);


--
-- Name: newsletter_subscribers newsletter_subscribers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.newsletter_subscribers
    ADD CONSTRAINT newsletter_subscribers_pkey PRIMARY KEY (id);


--
-- Name: payments payments_booking_order_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_booking_order_id_key UNIQUE (booking_order_id);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: professional_availability professional_availability_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_availability
    ADD CONSTRAINT professional_availability_pkey PRIMARY KEY (id);


--
-- Name: professional_profiles professional_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_profiles
    ADD CONSTRAINT professional_profiles_pkey PRIMARY KEY (id);


--
-- Name: professional_profiles professional_profiles_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_profiles
    ADD CONSTRAINT professional_profiles_user_id_key UNIQUE (user_id);


--
-- Name: professional_qualifications professional_qualifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_qualifications
    ADD CONSTRAINT professional_qualifications_pkey PRIMARY KEY (id);


--
-- Name: professional_slot_reservations professional_slot_reservations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_slot_reservations
    ADD CONSTRAINT professional_slot_reservations_pkey PRIMARY KEY (id);


--
-- Name: registration_email_otps registration_email_otps_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.registration_email_otps
    ADD CONSTRAINT registration_email_otps_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: messages messages_payload_exclusive; Type: CHECK CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE realtime.messages
    ADD CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL))) NOT VALID;


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- Name: buckets_vectors buckets_vectors_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.buckets_vectors
    ADD CONSTRAINT buckets_vectors_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- Name: vector_indexes vector_indexes_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_pkey PRIMARY KEY (id);


--
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: custom_oauth_providers_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX custom_oauth_providers_created_at_idx ON auth.custom_oauth_providers USING btree (created_at);


--
-- Name: custom_oauth_providers_enabled_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX custom_oauth_providers_enabled_idx ON auth.custom_oauth_providers USING btree (enabled);


--
-- Name: custom_oauth_providers_identifier_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX custom_oauth_providers_identifier_idx ON auth.custom_oauth_providers USING btree (identifier);


--
-- Name: custom_oauth_providers_provider_type_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX custom_oauth_providers_provider_type_idx ON auth.custom_oauth_providers USING btree (provider_type);


--
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- Name: idx_oauth_client_states_created_at; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_oauth_client_states_created_at ON auth.oauth_client_states USING btree (created_at);


--
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- Name: mfa_recovery_codes_set_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX mfa_recovery_codes_set_id_idx ON auth.mfa_recovery_codes USING btree (mfa_recovery_code_set_id);


--
-- Name: oauth_auth_pending_exp_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_auth_pending_exp_idx ON auth.oauth_authorizations USING btree (expires_at) WHERE (status = 'pending'::auth.oauth_authorization_status);


--
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- Name: oauth_consents_active_client_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_consents_active_client_idx ON auth.oauth_consents USING btree (client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_active_user_client_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_consents_active_user_client_idx ON auth.oauth_consents USING btree (user_id, client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_user_order_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_consents_user_order_idx ON auth.oauth_consents USING btree (user_id, granted_at DESC);


--
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- Name: scim_tokens_expires_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_tokens_expires_at_idx ON auth.scim_tokens USING btree (expires_at);


--
-- Name: scim_tokens_revoked_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_tokens_revoked_at_idx ON auth.scim_tokens USING btree (revoked_at);


--
-- Name: scim_tokens_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_tokens_sso_provider_id_idx ON auth.scim_tokens USING btree (sso_provider_id);


--
-- Name: scim_tokens_token_hash_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX scim_tokens_token_hash_key ON auth.scim_tokens USING btree (token_hash);


--
-- Name: scim_users_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_created_at_idx ON auth.scim_users USING btree (sso_provider_id, created_at, id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_deleted_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_deleted_at_idx ON auth.scim_users USING btree (deleted_at);


--
-- Name: scim_users_external_id_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX scim_users_external_id_key ON auth.scim_users USING btree (sso_provider_id, external_id) WHERE ((external_id IS NOT NULL) AND (deleted_at IS NULL));


--
-- Name: scim_users_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_id_idx ON auth.scim_users USING btree (sso_provider_id, id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_sso_provider_id_idx ON auth.scim_users USING btree (sso_provider_id);


--
-- Name: scim_users_updated_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_updated_at_idx ON auth.scim_users USING btree (sso_provider_id, updated_at, id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_user_id_idx ON auth.scim_users USING btree (user_id);


--
-- Name: scim_users_user_name_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_user_name_idx ON auth.scim_users USING btree (sso_provider_id, user_name COLLATE "C", id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_user_name_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX scim_users_user_name_key ON auth.scim_users USING btree (sso_provider_id, user_name) WHERE (deleted_at IS NULL);


--
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- Name: sessions_oauth_client_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sessions_oauth_client_id_idx ON auth.sessions USING btree (oauth_client_id);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- Name: webauthn_challenges_expires_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX webauthn_challenges_expires_at_idx ON auth.webauthn_challenges USING btree (expires_at);


--
-- Name: webauthn_challenges_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX webauthn_challenges_user_id_idx ON auth.webauthn_challenges USING btree (user_id);


--
-- Name: webauthn_credentials_credential_id_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX webauthn_credentials_credential_id_key ON auth.webauthn_credentials USING btree (credential_id);


--
-- Name: webauthn_credentials_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX webauthn_credentials_user_id_idx ON auth.webauthn_credentials USING btree (user_id);


--
-- Name: blog_comments_parent_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX blog_comments_parent_id_idx ON public.blog_comments USING btree (parent_id) WHERE ((parent_id IS NOT NULL) AND (deleted_at IS NULL));


--
-- Name: blog_comments_post_created_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX blog_comments_post_created_idx ON public.blog_comments USING btree (post_id, created_at DESC) WHERE (deleted_at IS NULL);


--
-- Name: blog_posts_category_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX blog_posts_category_id_idx ON public.blog_posts USING btree (category_id);


--
-- Name: blog_posts_status_published_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX blog_posts_status_published_at_idx ON public.blog_posts USING btree (status, published_at DESC NULLS LAST);


--
-- Name: guest_appointment_prescription_shares_guest_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX guest_appointment_prescription_shares_guest_idx ON public.guest_appointment_prescription_shares USING btree (guest_appointment_id);


--
-- Name: guest_appointment_prescription_shares_source_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX guest_appointment_prescription_shares_source_idx ON public.guest_appointment_prescription_shares USING btree (source_guest_appointment_id);


--
-- Name: idx_admin_notifications_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_admin_notifications_created_at ON public.admin_notifications USING btree (created_at DESC);


--
-- Name: idx_admin_notifications_unread; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_admin_notifications_unread ON public.admin_notifications USING btree (created_at DESC) WHERE (read_at IS NULL);


--
-- Name: idx_booking_orders_professional_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_booking_orders_professional_id ON public.booking_orders USING btree (professional_id);


--
-- Name: idx_booking_orders_status_expires; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_booking_orders_status_expires ON public.booking_orders USING btree (status, expires_at);


--
-- Name: idx_booking_orders_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_booking_orders_user_id ON public.booking_orders USING btree (user_id);


--
-- Name: idx_newsletter_campaigns_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_newsletter_campaigns_created_at ON public.newsletter_campaigns USING btree (created_at DESC);


--
-- Name: idx_payments_client_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payments_client_id ON public.payments USING btree (client_id);


--
-- Name: idx_payments_professional_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payments_professional_id ON public.payments USING btree (professional_id);


--
-- Name: idx_slot_reservations_held_expires; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_slot_reservations_held_expires ON public.professional_slot_reservations USING btree (status, expires_at) WHERE (status = 'held'::text);


--
-- Name: idx_slot_reservations_professional_start; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_slot_reservations_professional_start ON public.professional_slot_reservations USING btree (professional_id, slot_start_at);


--
-- Name: newsletter_subscribers_email_lower_uidx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX newsletter_subscribers_email_lower_uidx ON public.newsletter_subscribers USING btree (lower(email));


--
-- Name: professional_availability_professional_day_unique; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX professional_availability_professional_day_unique ON public.professional_availability USING btree (professional_id, day_of_week);


--
-- Name: professional_slot_active_unique; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX professional_slot_active_unique ON public.professional_slot_reservations USING btree (professional_id, slot_start_at) WHERE (status = ANY (ARRAY['held'::text, 'confirmed'::text]));


--
-- Name: registration_email_otps_email_created_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX registration_email_otps_email_created_idx ON public.registration_email_otps USING btree (lower(TRIM(BOTH FROM email)), created_at DESC);


--
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: -
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- Name: messages_inserted_at_topic_index; Type: INDEX; Schema: realtime; Owner: -
--

CREATE INDEX messages_inserted_at_topic_index ON ONLY realtime.messages USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: subscription_subscription_id_entity_filters_action_filter_selec; Type: INDEX; Schema: realtime; Owner: -
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_action_filter_selec ON realtime.subscription USING btree (subscription_id, entity, filters, action_filter, COALESCE(selected_columns, '{}'::text[]));


--
-- Name: bname; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- Name: bucketid_objname; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX bucketid_objname ON storage.objects USING btree (bucket_id, name);


--
-- Name: buckets_analytics_unique_name_idx; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX buckets_analytics_unique_name_idx ON storage.buckets_analytics USING btree (name) WHERE (deleted_at IS NULL);


--
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- Name: idx_objects_bucket_id_name_lower; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_objects_bucket_id_name_lower ON storage.objects USING btree (bucket_id, lower(name) COLLATE "C");


--
-- Name: idx_objects_current_version; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX idx_objects_current_version ON storage.objects USING btree (bucket_id, name COLLATE "C") WHERE (archived_at IS NULL);


--
-- Name: idx_objects_null_version; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX idx_objects_null_version ON storage.objects USING btree (bucket_id, name COLLATE "C") WHERE (NOT is_versioned);


--
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- Name: objects_bucket_id_name_version_key; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX objects_bucket_id_name_version_key ON storage.objects USING btree (bucket_id, name COLLATE "C", version) NULLS NOT DISTINCT;


--
-- Name: vector_indexes_name_bucket_id_idx; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX vector_indexes_name_bucket_id_idx ON storage.vector_indexes USING btree (name, bucket_id);


--
-- Name: users on_auth_user_created; Type: TRIGGER; Schema: auth; Owner: -
--

CREATE TRIGGER on_auth_user_created AFTER INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();


--
-- Name: guest_appointments trg_admin_notify_guest_appointment; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_admin_notify_guest_appointment AFTER INSERT ON public.guest_appointments FOR EACH ROW EXECUTE FUNCTION public.admin_notify_on_guest_appointment_insert();


--
-- Name: users trg_admin_notify_new_user; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_admin_notify_new_user AFTER INSERT ON public.users FOR EACH ROW EXECUTE FUNCTION public.admin_notify_on_user_insert();


--
-- Name: newsletter_subscribers trg_admin_notify_newsletter_change; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_admin_notify_newsletter_change AFTER INSERT OR UPDATE OF status ON public.newsletter_subscribers FOR EACH ROW EXECUTE FUNCTION public.admin_notify_on_newsletter_change();


--
-- Name: blog_comments trg_blog_comments_enforce_status_rules; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_blog_comments_enforce_status_rules BEFORE INSERT OR UPDATE ON public.blog_comments FOR EACH ROW EXECUTE FUNCTION public.blog_comments_enforce_status_rules();


--
-- Name: blog_posts trg_blog_posts_enforce_publish_rules; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_blog_posts_enforce_publish_rules BEFORE INSERT OR UPDATE ON public.blog_posts FOR EACH ROW EXECUTE FUNCTION public.blog_posts_enforce_publish_rules();


--
-- Name: guest_appointment_prescription_shares trg_enforce_prescription_share_limit; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_enforce_prescription_share_limit BEFORE INSERT ON public.guest_appointment_prescription_shares FOR EACH ROW EXECUTE FUNCTION public.enforce_prescription_share_limit();


--
-- Name: blog_comments trg_refresh_blog_comment_count; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_refresh_blog_comment_count AFTER INSERT OR DELETE OR UPDATE ON public.blog_comments FOR EACH ROW EXECUTE FUNCTION public.refresh_blog_comment_count();


--
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: -
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- Name: buckets protect_buckets_delete; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER protect_buckets_delete BEFORE DELETE ON storage.buckets FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects protect_objects_delete; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER protect_objects_delete BEFORE DELETE ON storage.objects FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_mfa_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_mfa_factor_id_fkey FOREIGN KEY (mfa_factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_recovery_codes mfa_recovery_codes_mfa_recovery_code_set_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_codes
    ADD CONSTRAINT mfa_recovery_codes_mfa_recovery_code_set_id_fkey FOREIGN KEY (mfa_recovery_code_set_id) REFERENCES auth.mfa_recovery_code_sets(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: scim_tokens scim_tokens_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.scim_tokens
    ADD CONSTRAINT scim_tokens_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: scim_users scim_users_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: scim_users scim_users_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: sessions sessions_oauth_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_oauth_client_id_fkey FOREIGN KEY (oauth_client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: webauthn_challenges webauthn_challenges_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: webauthn_credentials webauthn_credentials_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: admin_notifications admin_notifications_actor_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.admin_notifications
    ADD CONSTRAINT admin_notifications_actor_user_id_fkey FOREIGN KEY (actor_user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: app_settings app_settings_updated_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_settings
    ADD CONSTRAINT app_settings_updated_by_fkey FOREIGN KEY (updated_by) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: appointments appointments_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT appointments_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: appointments appointments_professional_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT appointments_professional_id_fkey FOREIGN KEY (professional_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: blog_comments blog_comments_parent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_comments
    ADD CONSTRAINT blog_comments_parent_id_fkey FOREIGN KEY (parent_id) REFERENCES public.blog_comments(id) ON DELETE CASCADE;


--
-- Name: blog_comments blog_comments_post_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_comments
    ADD CONSTRAINT blog_comments_post_id_fkey FOREIGN KEY (post_id) REFERENCES public.blog_posts(id) ON DELETE CASCADE;


--
-- Name: blog_comments blog_comments_reviewed_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_comments
    ADD CONSTRAINT blog_comments_reviewed_by_fkey FOREIGN KEY (reviewed_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: blog_comments blog_comments_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_comments
    ADD CONSTRAINT blog_comments_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: blog_post_likes blog_post_likes_post_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_post_likes
    ADD CONSTRAINT blog_post_likes_post_id_fkey FOREIGN KEY (post_id) REFERENCES public.blog_posts(id) ON DELETE CASCADE;


--
-- Name: blog_post_likes blog_post_likes_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_post_likes
    ADD CONSTRAINT blog_post_likes_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: blog_post_views blog_post_views_post_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_post_views
    ADD CONSTRAINT blog_post_views_post_id_fkey FOREIGN KEY (post_id) REFERENCES public.blog_posts(id) ON DELETE CASCADE;


--
-- Name: blog_posts blog_posts_author_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_posts
    ADD CONSTRAINT blog_posts_author_id_fkey FOREIGN KEY (author_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: blog_posts blog_posts_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_posts
    ADD CONSTRAINT blog_posts_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.blog_categories(id) ON DELETE SET NULL;


--
-- Name: blog_posts blog_posts_reviewed_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blog_posts
    ADD CONSTRAINT blog_posts_reviewed_by_fkey FOREIGN KEY (reviewed_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: booking_orders booking_orders_guest_appointment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_orders
    ADD CONSTRAINT booking_orders_guest_appointment_id_fkey FOREIGN KEY (guest_appointment_id) REFERENCES public.guest_appointments(id) ON DELETE SET NULL;


--
-- Name: booking_orders booking_orders_professional_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_orders
    ADD CONSTRAINT booking_orders_professional_id_fkey FOREIGN KEY (professional_id) REFERENCES public.users(id) ON DELETE RESTRICT;


--
-- Name: booking_orders booking_orders_slot_reservation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_orders
    ADD CONSTRAINT booking_orders_slot_reservation_id_fkey FOREIGN KEY (slot_reservation_id) REFERENCES public.professional_slot_reservations(id) ON DELETE SET NULL;


--
-- Name: booking_orders booking_orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_orders
    ADD CONSTRAINT booking_orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: client_medical_profiles client_medical_profiles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.client_medical_profiles
    ADD CONSTRAINT client_medical_profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: google_calendar_connections google_calendar_connections_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.google_calendar_connections
    ADD CONSTRAINT google_calendar_connections_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: google_meet_events google_meet_events_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.google_meet_events
    ADD CONSTRAINT google_meet_events_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: guest_appointment_prescription_shares guest_appointment_prescription_shares_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_appointment_prescription_shares
    ADD CONSTRAINT guest_appointment_prescription_shares_created_by_fkey FOREIGN KEY (created_by) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: guest_appointment_prescription_shares guest_appointment_prescription_shares_guest_appointment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_appointment_prescription_shares
    ADD CONSTRAINT guest_appointment_prescription_shares_guest_appointment_id_fkey FOREIGN KEY (guest_appointment_id) REFERENCES public.guest_appointments(id) ON DELETE CASCADE;


--
-- Name: guest_appointment_prescription_shares guest_appointment_prescription_source_guest_appointment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_appointment_prescription_shares
    ADD CONSTRAINT guest_appointment_prescription_source_guest_appointment_id_fkey FOREIGN KEY (source_guest_appointment_id) REFERENCES public.guest_appointments(id) ON DELETE CASCADE;


--
-- Name: guest_appointments guest_appointments_professional_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_appointments
    ADD CONSTRAINT guest_appointments_professional_id_fkey FOREIGN KEY (professional_id) REFERENCES public.users(id);


--
-- Name: guest_appointments guest_appointments_slot_reservation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.guest_appointments
    ADD CONSTRAINT guest_appointments_slot_reservation_id_fkey FOREIGN KEY (slot_reservation_id) REFERENCES public.professional_slot_reservations(id) ON DELETE SET NULL;


--
-- Name: insurance insurance_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insurance
    ADD CONSTRAINT insurance_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: medical_documents medical_documents_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.medical_documents
    ADD CONSTRAINT medical_documents_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: medical_history medical_history_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.medical_history
    ADD CONSTRAINT medical_history_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: medications medications_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.medications
    ADD CONSTRAINT medications_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: newsletter_campaigns newsletter_campaigns_sent_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.newsletter_campaigns
    ADD CONSTRAINT newsletter_campaigns_sent_by_fkey FOREIGN KEY (sent_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: payments payments_booking_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_booking_order_id_fkey FOREIGN KEY (booking_order_id) REFERENCES public.booking_orders(id) ON DELETE CASCADE;


--
-- Name: payments payments_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: payments payments_guest_appointment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_guest_appointment_id_fkey FOREIGN KEY (guest_appointment_id) REFERENCES public.guest_appointments(id) ON DELETE SET NULL;


--
-- Name: payments payments_professional_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_professional_id_fkey FOREIGN KEY (professional_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: professional_availability professional_availability_professional_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_availability
    ADD CONSTRAINT professional_availability_professional_id_fkey FOREIGN KEY (professional_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: professional_profiles professional_profiles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_profiles
    ADD CONSTRAINT professional_profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: professional_qualifications professional_qualifications_professional_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_qualifications
    ADD CONSTRAINT professional_qualifications_professional_id_fkey FOREIGN KEY (professional_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: professional_slot_reservations professional_slot_reservations_booking_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_slot_reservations
    ADD CONSTRAINT professional_slot_reservations_booking_order_id_fkey FOREIGN KEY (booking_order_id) REFERENCES public.booking_orders(id) ON DELETE SET NULL;


--
-- Name: professional_slot_reservations professional_slot_reservations_guest_appointment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_slot_reservations
    ADD CONSTRAINT professional_slot_reservations_guest_appointment_id_fkey FOREIGN KEY (guest_appointment_id) REFERENCES public.guest_appointments(id) ON DELETE SET NULL;


--
-- Name: professional_slot_reservations professional_slot_reservations_held_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_slot_reservations
    ADD CONSTRAINT professional_slot_reservations_held_by_user_id_fkey FOREIGN KEY (held_by_user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: professional_slot_reservations professional_slot_reservations_professional_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.professional_slot_reservations
    ADD CONSTRAINT professional_slot_reservations_professional_id_fkey FOREIGN KEY (professional_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: users users_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- Name: vector_indexes vector_indexes_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets_vectors(id);


--
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- Name: appointments Admins can manage all appointments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all appointments" ON public.appointments USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: professional_availability Admins can manage all availability; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all availability" ON public.professional_availability USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: contact_messages Admins can manage all contact messages; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all contact messages" ON public.contact_messages USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: medical_documents Admins can manage all documents; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all documents" ON public.medical_documents USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: google_meet_events Admins can manage all google meet events; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all google meet events" ON public.google_meet_events TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)) WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: guest_appointments Admins can manage all guest appointments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all guest appointments" ON public.guest_appointments USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: insurance Admins can manage all insurance; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all insurance" ON public.insurance USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: medical_history Admins can manage all medical history; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all medical history" ON public.medical_history USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: client_medical_profiles Admins can manage all medical profiles; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all medical profiles" ON public.client_medical_profiles USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: medications Admins can manage all medications; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all medications" ON public.medications USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: professional_profiles Admins can manage all professional profiles; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all professional profiles" ON public.professional_profiles USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: professional_qualifications Admins can manage all qualifications; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all qualifications" ON public.professional_qualifications USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: newsletter_subscribers Admins can manage all subscribers; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all subscribers" ON public.newsletter_subscribers USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: users Admins can manage all users; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all users" ON public.users USING ((EXISTS ( SELECT 1
   FROM auth.users users_1
  WHERE ((users_1.id = auth.uid()) AND ((users_1.raw_user_meta_data ->> 'role'::text) = 'admin'::text)))));


--
-- Name: admin_notifications Admins can read notifications; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can read notifications" ON public.admin_notifications FOR SELECT TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: admin_notifications Admins can update notifications; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can update notifications" ON public.admin_notifications FOR UPDATE TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)) WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: app_settings Admins insert app settings; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins insert app settings" ON public.app_settings FOR INSERT TO authenticated WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: blog_comments Admins manage all blog comments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins manage all blog comments" ON public.blog_comments TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)) WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: booking_orders Admins manage all booking orders; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins manage all booking orders" ON public.booking_orders TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)) WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: newsletter_campaigns Admins manage all newsletter campaigns; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins manage all newsletter campaigns" ON public.newsletter_campaigns TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)) WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: payments Admins manage all payments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins manage all payments" ON public.payments TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)) WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: professional_slot_reservations Admins manage all slot reservations; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins manage all slot reservations" ON public.professional_slot_reservations TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)) WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: blog_categories Admins manage blog categories; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins manage blog categories" ON public.blog_categories TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)) WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: blog_posts Admins manage blog posts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins manage blog posts" ON public.blog_posts TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)) WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: app_settings Admins read app settings; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins read app settings" ON public.app_settings FOR SELECT TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: google_calendar_connections Admins store own Google calendar tokens; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins store own Google calendar tokens" ON public.google_calendar_connections TO authenticated USING (((auth.uid() = user_id) AND (( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text))) WITH CHECK (((auth.uid() = user_id) AND (( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)));


--
-- Name: app_settings Admins update app settings; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins update app settings" ON public.app_settings FOR UPDATE TO authenticated USING ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)) WITH CHECK ((( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text));


--
-- Name: users Allow auth trigger insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Allow auth trigger insert" ON public.users FOR INSERT WITH CHECK (true);


--
-- Name: contact_messages Allow public contact message insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Allow public contact message insert" ON public.contact_messages FOR INSERT TO authenticated, anon WITH CHECK (((email IS NOT NULL) AND ((char_length(TRIM(BOTH FROM email)) >= 3) AND (char_length(TRIM(BOTH FROM email)) <= 320)) AND (subject IS NOT NULL) AND ((char_length(TRIM(BOTH FROM subject)) >= 3) AND (char_length(TRIM(BOTH FROM subject)) <= 500)) AND (message IS NOT NULL) AND ((char_length(TRIM(BOTH FROM message)) >= 10) AND (char_length(TRIM(BOTH FROM message)) <= 20000))));


--
-- Name: guest_appointments Allow public insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Allow public insert" ON public.guest_appointments FOR INSERT TO authenticated, anon WITH CHECK (true);


--
-- Name: newsletter_subscribers Allow public newsletter signup; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Allow public newsletter signup" ON public.newsletter_subscribers FOR INSERT TO authenticated, anon WITH CHECK (((email IS NOT NULL) AND (char_length(email) <= 320) AND (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'::text) AND (COALESCE(status, 'active'::text) = 'active'::text)));


--
-- Name: newsletter_subscribers Allow public newsletter status update; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Allow public newsletter status update" ON public.newsletter_subscribers FOR UPDATE TO authenticated, anon USING (true) WITH CHECK ((status = ANY (ARRAY['active'::text, 'unsubscribed'::text, 'resubscribed'::text])));


--
-- Name: guest_appointments Allow select for authenticated; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Allow select for authenticated" ON public.guest_appointments FOR SELECT TO authenticated USING (true);


--
-- Name: users Allow signup insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Allow signup insert" ON public.users FOR INSERT WITH CHECK (true);


--
-- Name: users Allow trigger insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Allow trigger insert" ON public.users FOR INSERT WITH CHECK (true);


--
-- Name: contact_messages Anyone can insert contact messages; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Anyone can insert contact messages" ON public.contact_messages FOR INSERT WITH CHECK (true);


--
-- Name: blog_posts Authors insert own blog posts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Authors insert own blog posts" ON public.blog_posts FOR INSERT TO authenticated WITH CHECK (((author_id = auth.uid()) AND (( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = ANY (ARRAY['client'::text, 'professional'::text])) AND (status = ANY (ARRAY['draft'::text, 'pending_review'::text])) AND (published_at IS NULL)));


--
-- Name: blog_posts Authors read own blog posts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Authors read own blog posts" ON public.blog_posts FOR SELECT TO authenticated USING (((author_id = auth.uid()) AND (( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = ANY (ARRAY['client'::text, 'professional'::text]))));


--
-- Name: blog_posts Authors update own blog posts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Authors update own blog posts" ON public.blog_posts FOR UPDATE TO authenticated USING (((author_id = auth.uid()) AND (( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = ANY (ARRAY['client'::text, 'professional'::text])) AND (status = ANY (ARRAY['draft'::text, 'pending_review'::text])))) WITH CHECK (((author_id = auth.uid()) AND (( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = ANY (ARRAY['client'::text, 'professional'::text])) AND (status = ANY (ARRAY['draft'::text, 'pending_review'::text])) AND (published_at IS NULL)));


--
-- Name: blog_comments Engagement users insert comments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Engagement users insert comments" ON public.blog_comments FOR INSERT TO authenticated WITH CHECK (((user_id = auth.uid()) AND (status = 'pending'::text) AND (EXISTS ( SELECT 1
   FROM public.users u
  WHERE ((u.id = auth.uid()) AND (u.role = ANY (ARRAY['client'::text, 'professional'::text]))))) AND (EXISTS ( SELECT 1
   FROM public.blog_posts p
  WHERE ((p.id = blog_comments.post_id) AND (p.status = 'published'::text))))));


--
-- Name: blog_post_likes Engagement users manage own likes; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Engagement users manage own likes" ON public.blog_post_likes TO authenticated USING (((user_id = auth.uid()) AND (EXISTS ( SELECT 1
   FROM public.users u
  WHERE ((u.id = auth.uid()) AND (u.role = ANY (ARRAY['client'::text, 'professional'::text]))))))) WITH CHECK (((user_id = auth.uid()) AND (EXISTS ( SELECT 1
   FROM public.users u
  WHERE ((u.id = auth.uid()) AND (u.role = ANY (ARRAY['client'::text, 'professional'::text]))))) AND (EXISTS ( SELECT 1
   FROM public.blog_posts p
  WHERE ((p.id = blog_post_likes.post_id) AND (p.status = 'published'::text))))));


--
-- Name: booking_orders Patients insert own booking orders; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Patients insert own booking orders" ON public.booking_orders FOR INSERT TO authenticated WITH CHECK ((user_id = auth.uid()));


--
-- Name: booking_orders Patients read own booking orders; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Patients read own booking orders" ON public.booking_orders FOR SELECT TO authenticated USING ((user_id = auth.uid()));


--
-- Name: payments Patients read own payments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Patients read own payments" ON public.payments FOR SELECT TO authenticated USING ((client_id = auth.uid()));


--
-- Name: professional_availability Professionals can manage own availability; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Professionals can manage own availability" ON public.professional_availability USING ((auth.uid() = professional_id));


--
-- Name: professional_profiles Professionals can manage own profile; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Professionals can manage own profile" ON public.professional_profiles USING ((auth.uid() = user_id));


--
-- Name: professional_qualifications Professionals can manage own qualifications; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Professionals can manage own qualifications" ON public.professional_qualifications USING ((auth.uid() = professional_id));


--
-- Name: booking_orders Professionals read confirmed booking orders; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Professionals read confirmed booking orders" ON public.booking_orders FOR SELECT TO authenticated USING (((professional_id = auth.uid()) AND (status = 'confirmed'::text)));


--
-- Name: guest_appointments Professionals read guest bookings assigned to them; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Professionals read guest bookings assigned to them" ON public.guest_appointments FOR SELECT TO authenticated USING (((professional_id IS NOT NULL) AND (professional_id = auth.uid())));


--
-- Name: professional_slot_reservations Professionals read own calendar reservations; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Professionals read own calendar reservations" ON public.professional_slot_reservations FOR SELECT TO authenticated USING ((professional_id = auth.uid()));


--
-- Name: payments Professionals read own payments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Professionals read own payments" ON public.payments FOR SELECT TO authenticated USING ((professional_id = auth.uid()));


--
-- Name: guest_appointments Professionals update own guest bookings; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Professionals update own guest bookings" ON public.guest_appointments FOR UPDATE TO authenticated USING (((professional_id IS NOT NULL) AND (professional_id = auth.uid()))) WITH CHECK (((professional_id IS NOT NULL) AND (professional_id = auth.uid())));


--
-- Name: professional_availability Public availability is viewable by everyone; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Public availability is viewable by everyone" ON public.professional_availability FOR SELECT USING (true);


--
-- Name: professional_profiles Public profiles are viewable by everyone; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Public profiles are viewable by everyone" ON public.professional_profiles FOR SELECT USING (true);


--
-- Name: professional_qualifications Public qualifications are viewable by everyone; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Public qualifications are viewable by everyone" ON public.professional_qualifications FOR SELECT USING (true);


--
-- Name: blog_categories Public read active blog categories; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Public read active blog categories" ON public.blog_categories FOR SELECT TO authenticated, anon USING ((is_active = true));


--
-- Name: professional_slot_reservations Public read active slot reservations; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Public read active slot reservations" ON public.professional_slot_reservations FOR SELECT TO authenticated, anon USING ((status = ANY (ARRAY['held'::text, 'confirmed'::text])));


--
-- Name: blog_posts Public read published blog posts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Public read published blog posts" ON public.blog_posts FOR SELECT TO authenticated, anon USING ((status = 'published'::text));


--
-- Name: users Public users are viewable by everyone; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Public users are viewable by everyone" ON public.users FOR SELECT USING (true);


--
-- Name: blog_comments Read approved comments on published posts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Read approved comments on published posts" ON public.blog_comments FOR SELECT TO authenticated, anon USING (((deleted_at IS NULL) AND (status = 'approved'::text) AND (EXISTS ( SELECT 1
   FROM public.blog_posts p
  WHERE ((p.id = blog_comments.post_id) AND (p.status = 'published'::text))))));


--
-- Name: blog_post_likes Read likes on published posts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Read likes on published posts" ON public.blog_post_likes FOR SELECT TO authenticated, anon USING ((EXISTS ( SELECT 1
   FROM public.blog_posts p
  WHERE ((p.id = blog_post_likes.post_id) AND (p.status = 'published'::text)))));


--
-- Name: guest_appointments Select guest bookings matching patient email; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Select guest bookings matching patient email" ON public.guest_appointments FOR SELECT TO authenticated USING (((email IS NOT NULL) AND (( SELECT u.email
   FROM public.users u
  WHERE (u.id = auth.uid())) IS NOT NULL) AND (lower(btrim(email)) = lower(btrim(( SELECT u.email
   FROM public.users u
  WHERE (u.id = auth.uid())))))));


--
-- Name: guest_appointments Select own; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Select own" ON public.guest_appointments FOR SELECT TO authenticated USING ((created_by = auth.uid()));


--
-- Name: insurance Users can manage own insurance; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can manage own insurance" ON public.insurance USING ((auth.uid() = user_id));


--
-- Name: users Users can update own record; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own record" ON public.users FOR UPDATE USING ((auth.uid() = id)) WITH CHECK ((auth.uid() = id));


--
-- Name: appointments Users can view own appointments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own appointments" ON public.appointments USING (((auth.uid() = client_id) OR (auth.uid() = professional_id)));


--
-- Name: medical_documents Users can view own documents; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own documents" ON public.medical_documents USING ((auth.uid() = user_id));


--
-- Name: medical_history Users can view own history; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own history" ON public.medical_history USING ((auth.uid() = user_id));


--
-- Name: client_medical_profiles Users can view own medical info; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own medical info" ON public.client_medical_profiles USING ((auth.uid() = user_id));


--
-- Name: medications Users can view own medications; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own medications" ON public.medications USING ((auth.uid() = user_id));


--
-- Name: admin_notifications Users insert own admin notification rows; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users insert own admin notification rows" ON public.admin_notifications FOR INSERT TO authenticated WITH CHECK (((actor_user_id IS NOT NULL) AND (actor_user_id = auth.uid())));


--
-- Name: blog_comments Users read own pending comments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users read own pending comments" ON public.blog_comments FOR SELECT TO authenticated USING (((user_id = auth.uid()) AND (status = 'pending'::text) AND (deleted_at IS NULL) AND (EXISTS ( SELECT 1
   FROM public.blog_posts p
  WHERE ((p.id = blog_comments.post_id) AND (p.status = 'published'::text))))));


--
-- Name: professional_slot_reservations Users read own slot reservations; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users read own slot reservations" ON public.professional_slot_reservations FOR SELECT TO authenticated USING ((held_by_user_id = auth.uid()));


--
-- Name: blog_comments Users update own comments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users update own comments" ON public.blog_comments FOR UPDATE TO authenticated USING (((user_id = auth.uid()) AND (deleted_at IS NULL))) WITH CHECK ((user_id = auth.uid()));


--
-- Name: admin_notifications; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.admin_notifications ENABLE ROW LEVEL SECURITY;

--
-- Name: app_settings; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.app_settings ENABLE ROW LEVEL SECURITY;

--
-- Name: appointments; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.appointments ENABLE ROW LEVEL SECURITY;

--
-- Name: blog_categories; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.blog_categories ENABLE ROW LEVEL SECURITY;

--
-- Name: blog_comments; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.blog_comments ENABLE ROW LEVEL SECURITY;

--
-- Name: blog_post_likes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.blog_post_likes ENABLE ROW LEVEL SECURITY;

--
-- Name: blog_post_views; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.blog_post_views ENABLE ROW LEVEL SECURITY;

--
-- Name: blog_posts; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.blog_posts ENABLE ROW LEVEL SECURITY;

--
-- Name: booking_orders; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.booking_orders ENABLE ROW LEVEL SECURITY;

--
-- Name: client_medical_profiles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.client_medical_profiles ENABLE ROW LEVEL SECURITY;

--
-- Name: contact_messages; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.contact_messages ENABLE ROW LEVEL SECURITY;

--
-- Name: google_calendar_connections; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.google_calendar_connections ENABLE ROW LEVEL SECURITY;

--
-- Name: google_meet_events; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.google_meet_events ENABLE ROW LEVEL SECURITY;

--
-- Name: guest_appointment_prescription_shares; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.guest_appointment_prescription_shares ENABLE ROW LEVEL SECURITY;

--
-- Name: guest_appointments guest_appointments_insert_all; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY guest_appointments_insert_all ON public.guest_appointments FOR INSERT TO authenticated, anon WITH CHECK (true);


--
-- Name: insurance; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.insurance ENABLE ROW LEVEL SECURITY;

--
-- Name: medical_documents; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.medical_documents ENABLE ROW LEVEL SECURITY;

--
-- Name: medical_history; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.medical_history ENABLE ROW LEVEL SECURITY;

--
-- Name: medications; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.medications ENABLE ROW LEVEL SECURITY;

--
-- Name: newsletter_campaigns; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.newsletter_campaigns ENABLE ROW LEVEL SECURITY;

--
-- Name: newsletter_rate_limits; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.newsletter_rate_limits ENABLE ROW LEVEL SECURITY;

--
-- Name: newsletter_subscribers; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.newsletter_subscribers ENABLE ROW LEVEL SECURITY;

--
-- Name: payments; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.payments ENABLE ROW LEVEL SECURITY;

--
-- Name: professional_availability; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.professional_availability ENABLE ROW LEVEL SECURITY;

--
-- Name: professional_profiles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.professional_profiles ENABLE ROW LEVEL SECURITY;

--
-- Name: professional_qualifications; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.professional_qualifications ENABLE ROW LEVEL SECURITY;

--
-- Name: professional_slot_reservations; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.professional_slot_reservations ENABLE ROW LEVEL SECURITY;

--
-- Name: registration_email_otps; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.registration_email_otps ENABLE ROW LEVEL SECURITY;

--
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: -
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: objects Admins manage all blog cover images; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Admins manage all blog cover images" ON storage.objects TO authenticated USING (((bucket_id = 'blog-covers'::text) AND (( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text))) WITH CHECK (((bucket_id = 'blog-covers'::text) AND (( SELECT users.role
   FROM public.users
  WHERE (users.id = auth.uid())) = 'admin'::text)));


--
-- Name: objects Blog authors delete own blog cover images; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Blog authors delete own blog cover images" ON storage.objects FOR DELETE USING (((bucket_id = 'blog-covers'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: objects Blog authors update own blog cover images; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Blog authors update own blog cover images" ON storage.objects FOR UPDATE USING (((bucket_id = 'blog-covers'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: objects Blog authors upload own blog cover images; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Blog authors upload own blog cover images" ON storage.objects FOR INSERT WITH CHECK (((bucket_id = 'blog-covers'::text) AND ((auth.uid())::text = (storage.foldername(name))[1]) AND (EXISTS ( SELECT 1
   FROM public.users u
  WHERE ((u.id = auth.uid()) AND (u.role = ANY (ARRAY['admin'::text, 'client'::text, 'professional'::text])))))));


--
-- Name: objects Professionals can delete own qualification documents; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Professionals can delete own qualification documents" ON storage.objects FOR DELETE USING (((bucket_id = 'qualifications'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: objects Professionals can update own qualification documents; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Professionals can update own qualification documents" ON storage.objects FOR UPDATE USING (((bucket_id = 'qualifications'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: objects Professionals can upload own qualification documents; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Professionals can upload own qualification documents" ON storage.objects FOR INSERT WITH CHECK (((bucket_id = 'qualifications'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: objects Public Profiles are viewable by everyone; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Public Profiles are viewable by everyone" ON storage.objects FOR SELECT USING ((bucket_id = 'profiles'::text));


--
-- Name: objects Public blog cover images are viewable by everyone; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Public blog cover images are viewable by everyone" ON storage.objects FOR SELECT USING ((bucket_id = 'blog-covers'::text));


--
-- Name: objects Public qualification files are viewable by everyone; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Public qualification files are viewable by everyone" ON storage.objects FOR SELECT USING ((bucket_id = 'qualifications'::text));


--
-- Name: objects Users can delete own medical documents; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Users can delete own medical documents" ON storage.objects FOR DELETE USING (((bucket_id = 'medical-documents'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: objects Users can delete their own profile image; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Users can delete their own profile image" ON storage.objects FOR DELETE USING (((bucket_id = 'profiles'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: objects Users can update their own profile image; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Users can update their own profile image" ON storage.objects FOR UPDATE USING (((bucket_id = 'profiles'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: objects Users can upload own medical documents; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Users can upload own medical documents" ON storage.objects FOR INSERT WITH CHECK (((bucket_id = 'medical-documents'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: objects Users can upload their own profile image; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Users can upload their own profile image" ON storage.objects FOR INSERT WITH CHECK (((bucket_id = 'profiles'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: objects Users can view own medical documents; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY "Users can view own medical documents" ON storage.objects FOR SELECT USING (((bucket_id = 'medical-documents'::text) AND ((auth.uid())::text = (storage.foldername(name))[1])));


--
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_vectors; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.buckets_vectors ENABLE ROW LEVEL SECURITY;

--
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- Name: vector_indexes; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.vector_indexes ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: -
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


--
-- Name: ensure_rls; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER ensure_rls ON ddl_command_end
         WHEN TAG IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
   EXECUTE FUNCTION public.rls_auto_enable();


--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE FUNCTION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


--
-- PostgreSQL database dump complete
--

\unrestrict w6zYmcIUmMmKhJgzpDiptslCLUGP3o5cYSFIKH3mMH00caSidjYayX2iUMbZ3CX

