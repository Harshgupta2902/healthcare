# Comprehensive Product Audit: Technical & Operational Architecture

**Product:** Protealth  
**Audited Repository:** `c:\Codebase\healthcare`  
**Deployed Production Target:** [https://healthcare-mu-one.vercel.app/](https://healthcare-mu-one.vercel.app/)  
**Audit Date:** November 4, 2026  
**Auditor:** Product Systems & Healthcare Software Infrastructure Specialist  

---

## 1. Executive Summary of Product State

Protealth is built on a modern full-stack web architecture utilizing **Next.js 15 (App Router)**, **React 19**, **Tailwind CSS 4**, and **Supabase (PostgreSQL + Auth + Storage + RLS)**. The application demonstrates solid software craftsmanship in terms of frontend UI composition, typed Server Actions, Zod schema validation, and database security design.

However, from an operational and commercial standpoint, **the platform is currently incomplete for live commercial launch**. While user account management, document storage, and blog publishing are fully implemented, the core healthcare value delivery engine—specifically automated video consultation dispatch, doctor supply discovery, and doctor payment settlements—relies heavily on manual admin intervention or remains entirely unbuilt.

```mermaid
flowchart TD
    subgraph Fully Implemented [Production Ready]
        F1[Supabase Auth & Session Management]
        F2[Patient Medical Profile & Document Uploads]
        F3[Blog Authoring, Lexical Editor & Review Workflow]
        F4[Admin Operations Panel: Users, Approvals, Campaigns]
        F5[Slot Reservation & Database Concurrency Locking]
    end

    subgraph Partially Implemented [Requires Automated Hardening]
        P1[Razorpay Payment Collection: Single Merchant only]
        P2[Meeting Creation Pipeline: Requires Manual Admin Click]
        P3[Consultant Directory: Live DB contains 0 Doctors]
        P4[Digital Prescriptions: Missing NMC Statutory Fields]
    end

    subgraph Advertised Only / Mock [Fictitious or Unimplemented]
        A1[Instant Video Teleconsultations: No native WebRTC]
        A2[AI Medical Assistant: Rule-based Appointment Query]
        A3[Compliance Badges: HIPAA Certified, SOC 2 Compliant]
        A4[Social Proof: 10K+ Patients, Fake Testimonials]
        A5[Doctor Split Payouts / Payout Ledger]
    end

    Fully Implemented --> READY[Stable Foundation]
    Partially Implemented --> FIX[Immediate Fixes Needed]
    Advertised Only / Mock --> BLOCK[Launch Blockers & Liability]
```

---

## 2. Capability Inventory: Implemented vs. Advertised

Each capability is labeled based on direct source-code inspection and production verification:
- `VERIFIED IMPLEMENTED`: Code is complete, tested in repository, and functional.
- `PARTIALLY IMPLEMENTED`: Code exists but has missing dependencies, manual bottlenecks, or operational gaps.
- `ADVERTISED ONLY`: Claimed in documentation, marketing copy, or UI but non-existent in backend code.
- `UNKNOWN / UNVERIFIED`: Cannot be verified without live third-party service credentials or production database logs.

| Module / Feature | Codebase Location | Status | Technical Reality & Verification Notes |
| :--- | :--- | :--- | :--- |
| **Authentication (Client & Pro)** | `src/features/auth/*`, `src/features/profile/*` | `VERIFIED IMPLEMENTED` | Implements Supabase SSR Auth with session refresh in `middleware.ts`. Includes email OTP registration flow with rate-limiting buckets. |
| **Mobile SMS / WhatsApp OTP** | N/A | `ADVERTISED ONLY` | No SMS provider (Twilio, MSG91, Gupshup) integrated. Only email OTP is implemented, creating friction for Indian mobile users. |
| **Public Marketing & SEO** | `src/app/*`, `src/lib/seo/*` | `PARTIALLY IMPLEMENTED` | Pages render smoothly with metadata. **Major Defect:** Canonical and OG URL configured to dead domain `https://healthcare-uasf.vercel.app` (404). |
| **Consultant Directory** | `src/app/consultants/*`, `src/app/specialists/*` | `PARTIALLY IMPLEMENTED` | Directory UI and filtering logic work, but deployed production site renders `initialProfessionals: []`. Platform has 0 active clinicians. |
| **Consultation Slot Booking** | `src/app/book-consultation/*`, `src/features/booking-slots/*` | `VERIFIED IMPLEMENTED` | Implements pessimistic slot reservation locking in `professional_slot_reservations` to prevent double-booking. |
| **Guest Consultation Booking** | `src/app/book-consultation/BookConsultationPageClient.tsx` | `ADVERTISED ONLY` | README and UI advertise guest booking without an account. Code explicitly gates booking behind `requireClientForBooking()`; guests are forced to sign up. |
| **Payment Collection (Razorpay)** | `src/features/booking-orders/*` | `VERIFIED IMPLEMENTED` | Integrates official Razorpay SDK (`razorpay: ^2.9.6`), signature verification (`crypto.createHmac`), and mock fallback mode. |
| **Doctor Commission & Payouts** | N/A | `ADVERTISED ONLY` | 100% of payment goes to Protealth merchant account. No automated split (Razorpay Route), no doctor ledger, no TDS deduction. |
| **Teleconsultation Video Engine** | `src/lib/calendar/guestMeetingPipeline.ts` | `PARTIALLY IMPLEMENTED` | No proprietary in-app WebRTC video. Generates external Google Meet link (if OAuth set) or public Jitsi URL (`meet.jit.si/Protealth-...`). |
| **Video Meeting Automation** | `src/features/admin/actions.ts` | `PARTIALLY IMPLEMENTED` | **Critical Bottleneck:** Meeting link is NOT generated automatically upon payment. An admin must manually trigger meeting generation in the admin panel. |
| **Patient EMR / Health Records** | `src/app/dashboard/_components/ClientDashboard.tsx` | `VERIFIED IMPLEMENTED` | Patients can store conditions, past medications, lab documents, and insurance cards in Supabase Storage with RLS policies. |
| **Digital Prescribing** | `src/features/professional/actions.ts` | `PARTIALLY IMPLEMENTED` | Doctors can type rich HTML prescriptions. **Compliance Gap:** Lacks mandatory NMC statutory fields (registration council, clinic address, digital signature). |
| **Blog & Editorial CMS** | `src/app/blog/*`, `src/app/dashboard/blog/*` | `VERIFIED IMPLEMENTED` | Rich Lexical markdown editor, draft-submission-review-publish workflow, category tagging, comments, likes, and view counter. |
| **"Protealth Assistant"** | `src/features/assistant/actions.ts` | `ADVERTISED ONLY` | Marketed as an "AI Assistant". Code is a simple deterministic SQL helper querying upcoming appointments and prescription highlights. No LLM integration. |
| **Compliance Badges (HIPAA/SOC2)** | `src/components/TrustAndTestimonials.tsx` | `ADVERTISED ONLY` | Hardcoded static images for "HIPAA Certified", "SOC 2 Compliant", "ISO 27001". No third-party audit reports or certifications exist. |
| **Testimonials & Metrics** | `src/app/home/cta-section.tsx` | `ADVERTISED ONLY` | Hardcoded metrics ("10K+ Happy Patients, 150+ Doctors") and fake physician profiles ("Dr. Sarah Chen, Metro Health"). Inadvertently brands as "MediCare+". |

---

## 3. Discrepancy Analysis: Production Website vs. Local Repository

A live HTTP inspection of `https://healthcare-mu-one.vercel.app/` was performed and cross-referenced with the local repository:

```
[Production Web Inspection: https://healthcare-mu-one.vercel.app/]
Status: 200 OK (Vercel Edge Network, Region: BOM1 - Mumbai)
Date of Request: November 4, 2026
```

### 1. Zero Live Doctor Supply (`VERIFIED FACT`)
- In `src/app/consultants/page.tsx`, the server component fetches verified professionals from Supabase:
  ```typescript
  const initialProfessionals = await fetchPublicProfessionals();
  ```
- Inspecting the raw HTML/JSON payload sent over the wire on production reveals:
  ```json
  "initialProfessionals": []
  ```
- **Finding:** The live platform has zero active, verified doctors. If a patient visits the site today, they see an empty directory with no doctors to book.

### 2. Broken Canonical URLs & Broken Email Return Links (`VERIFIED DEFICIT`)
- The production site HTML head contains:
  ```html
  <link rel="canonical" href="https://healthcare-uasf.vercel.app" />
  <meta property="og:url" content="https://healthcare-uasf.vercel.app" />
  ```
- Directly curling `https://healthcare-uasf.vercel.app` returns:
  ```
  HTTP/1.1 404 Not Found
  X-Vercel-Error: DEPLOYMENT_NOT_FOUND
  ```
- **Finding:** The production build was compiled with an outdated environment variable (`APP_URL=https://healthcare-uasf.vercel.app`). Consequently, all transactional email links (password resets, appointment confirmations, calendar invites) point to a 404 dead page unless `APP_URL` is updated in Vercel.

### 3. Ghost Brand Residue: "MediCare+" in Production CTA (`VERIFIED FACT`)
- In `src/app/home/cta-section.tsx` (lines 37–38), the live website displays:
  > *"Join thousands of patients who trust MediCare+ for reliable, accessible and compassionate healthcare."*
- **Finding:** A copy-paste artifact from an earlier project template ("MediCare+") appears directly on the homepage of "Protealth", eroding consumer trust.

---

## 4. Deep-Dive Subsystem Audits

### 4.1 Authentication & User Session Architecture
- **Implementation:** Authentication is handled by `@supabase/ssr` (v0.8.0) and `@supabase/supabase-js` (v2.98.0).
- **Session Refresh:** Handled cleanly in `src/lib/supabase/middleware.ts` by validating cookie tokens on each request.
- **Role Enforcement:** Users are partitioned into three roles: `client`, `professional`, and `admin` on `public.users`. Protected routes in `/dashboard` switch layouts dynamically, while `/application/enter/*` requires `requireAdmin()`.
- **Gaps & Friction:**
  1. Indian healthcare consumers expect mobile number login via SMS OTP. Protealth requires an email address and email OTP.
  2. No social sign-in (Google OAuth / Apple ID) is wired up in the UI, increasing sign-up drop-off.

### 4.2 Booking Flow & Concurrency Controls
The booking pipeline in `src/features/booking-orders` and `src/features/booking-slots` is one of the strongest engineering modules in the codebase:
1. **Slot Hold Mechanism:** When a patient selects an appointment slot, `createSlotReservation` reserves the time window for 10 minutes in `public.professional_slot_reservations`.
2. **Double-Booking Prevention:** A database check ensures another user cannot reserve the same doctor slot concurrently.
3. **Order Lifecycle:** The order proceeds through `pending` -> `processing` -> `confirmed` (or `failed`).
- **Gaps & Defects:**
  1. **Guest Booking Contradiction:** Marketed as "book without an account", but `BookConsultationPageClient.tsx` blocks unauthenticated users and displays the login modal.
  2. **Role Collision:** If a doctor or admin attempts to book an appointment (e.g., for testing), `assertClientCanBook` explicitly blocks them with an error: *"Consultations can only be booked with a patient account"*.

### 4.3 Payment Architecture & Revenue Mechanics
- **Payment Processing:** Integrated with Razorpay via `src/features/booking-orders/lib/payment-providers/razorpay-server.ts`.
- **Currency Handling:** Correctly enforces amounts in **paise** (`amount_paise`), and requires a minimum amount of 100 paise (₹1.00).
- **Critical Flaws & Missing Systems:**
  1. **Zero Split / Payout Logic:** The platform acts as a standard single merchant. When a patient pays ₹500, Razorpay deposits ₹500 (minus gateway fees) into Protealth’s bank account.
  2. **No Doctor Ledger:** There is no database table or code tracking what is owed to Doctor A vs Doctor B.
  3. **No Automated Settlement:** The platform lacks integration with **Razorpay Route** (marketplace split payments) or **Cashfree Payouts**.
  4. **Tax Compliance Risk:** Under Section 194-O of the Indian Income Tax Act, e-commerce operators must deduct 1% TDS on gross consultation sales credited to doctors. No TDS withholding logic exists.

### 4.4 Consultation Fulfillment & Video Pipeline
- **Video Architecture:** Protealth does **not** host video infrastructure. It creates either:
  1. A Google Meet event via Google Calendar API (requiring OAuth tokens).
  2. A fallback public Jitsi Meet URL: `https://meet.jit.si/Protealth-${slug}`.
- **The Operational Bottleneck (Code Proof):**
  In `src/features/admin/actions.ts`:
  ```typescript
  export async function createAndSendGuestAppointmentMeeting(input: unknown) {
    // Requires an administrator with role='admin' to manually trigger this Server Action
    const pipeline = await import('@/lib/calendar/guestMeetingPipeline');
    const ctx = await pipeline.loadGuestMeetingContext(supabase, parsed.data.guestAppointmentId);
    const result = await createConsultationMeeting(ctx);
    await pipeline.saveGuestMeetingUrl(supabase, ...);
  }
  ```
- **Finding:** **There is no automated worker, cron job, or database trigger creating the meeting link upon successful payment.** If a patient books an appointment for 2:00 PM and pays at 1:45 PM, but the platform admin is away from their keyboard, **no video link is ever generated**, no email is sent, and the consultation fails completely.

### 4.5 Digital Prescribing & Medical Records
- **Implementation:** Doctors can input prescription details using rich HTML in the Pro Dashboard, which updates `guest_appointments.prescription_html`.
- **Prescription Sharing:** Clients can select past prescriptions to share during booking via `guest_appointment_prescription_shares`.
- **Regulatory Deficiencies (NMC TPG 2020):**
  1. Does not enforce mandatory doctor registration number (State Medical Council / NMC).
  2. Does not enforce drug categorization rules (e.g., barring Schedule X / psychotropic substances).
  3. Prescriptions are rendered as raw unformatted HTML rather than a tamper-evident, digitally signed PDF document with doctor credentials and clinic letterhead.

---

## 5. Usability, Trust, and Privacy Analysis

### Usability Friction Points
1. **Unfulfilled Video Links on Client Dashboard:** If the admin hasn't generated the link, the patient sees an appointment card with no actionable join button and no explanation of when the link will arrive.
2. **No In-App Consultation Chat:** If a video connection drops or audio fails, there is no real-time text chat fallback inside the application.
3. **No Rescheduling or Cancellation Workflow:** Patients cannot reschedule or cancel an appointment from their dashboard. They must contact support via the contact form.

### Trust & Legal Liabilities
1. **Fabricated Physician Credentials:** Fictitious physician profiles and testimonials on the homepage violate the Indian **Consumer Protection Act, 2019** (Misleading Advertisements guidelines issued by CCPA) and the **National Medical Commission Registered Medical Practitioner (Professional Conduct) Regulations**.
2. **False US Regulatory Claims:** Claiming "HIPAA Certified" on an Indian consumer product without US covered-entity status or third-party audit reports is legally indefensible and damages credibility with medical professionals.

### Privacy & Data Protection (DPDPA 2023)
1. **Unbundled Consent:** Under Section 6 of India’s **Digital Personal Data Protection Act, 2023**, consent for processing medical data must be specific, informed, and unbundled. Protealth currently combines terms of service, marketing communications, and medical record processing into a single checkbox.
2. **Data Retention & Deletion:** The platform lacks a user-facing "Delete My Medical Account / Data" action to comply with the Right to Erasure under DPDPA.

---

## 6. Technical Launch Blockers Summary

The following table itemizes the **critical engineering blockers** that must be resolved prior to commercial launch:

| Issue ID | Severity | Module | Description | Remediation Required |
| :--- | :--- | :--- | :--- | :--- |
| **BLK-01** | `BLOCKER` | Meeting Pipeline | Meeting creation requires manual admin button click | Implement automated trigger in `finalizeBookingOrder` or Supabase webhook to generate meeting link immediately upon payment |
| **BLK-02** | `BLOCKER` | Website / SEO | Production canonical URL points to 404 dead domain | Update `APP_URL` in Vercel environment variables to `https://healthcare-mu-one.vercel.app` and redeploy |
| **BLK-03** | `BLOCKER` | Trust / Legal | Fake stats, fake doctor profiles, and unverified HIPAA badges | Strip all mock testimonials, fake numbers, and false compliance badges from marketing pages |
| **BLK-04** | `HIGH` | Payments | No automated doctor payout split or commission ledger | Integrate Razorpay Route or build a payout reconciliation ledger with 1% Section 194-O TDS withholding |
| **BLK-05** | `HIGH` | Clinical Compliance | Prescriptions lack statutory NMC fields and PDF signing | Reformat prescription engine to require NMC reg number, drug dosage/duration, and generate signed PDF |
| **BLK-06** | `MEDIUM` | Auth / UX | Email OTP only; no Indian mobile SMS OTP | Add SMS/WhatsApp OTP integration (e.g., MSG91/Twilio) for frictionless Indian user onboarding |
| **BLK-07** | `MEDIUM` | Supply | Zero verified doctors in live database | Onboard minimum pilot cohort of verified clinicians before opening public booking |
