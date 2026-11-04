# 30-Day Lean Validation Plan & Go-To-Market Strategy

**Product:** Protealth  
**Target Market:** India (Initial Focus: Bengaluru or Delhi NCR)  
**Execution Window:** Days 1 to 30  
**Estimated Total Budget:** ₹25,000 to ₹45,000 ($300 to $540 USD)  
**Core Objective:** De-risk doctor supply, validate patient willingness-to-pay, automate fulfillment, and achieve go/no-go clarity before investing major capital.

---

## 1. Evaluation of Go-To-Market Strategic Alternatives

To establish the optimal launch path, four strategic vectors were evaluated against capital efficiency, competitive exposure, and operational feasibility:

```mermaid
flowchart TD
    subgraph Strategy A: General Marketplace
        SA[Horizontal All-Specialties National Marketplace]
        SA -->|Result| EA[High CAC >₹1,000; Crushed by Tata 1mg, Apollo & Practo; FATAL]
    end

    subgraph Strategy B: Single-Specialty Launch
        SB[Vertical Launch: Dermatology or Mental Health]
        SB -->|Result| EB[High privacy need, high recurrence, defensible SEO content; VIABLE]
    end

    subgraph Strategy C: Independent Doctor Partnerships
        SC[B2B2C Micro-Practice OS for Independent Clinicians]
        SC -->|Result| EC[Clinician brings own patients via ?cref=; Near-zero CAC; HIGHEST ROI]
    end

    subgraph Strategy D: Hyper-Local Metro Launch
        SD[City-Restricted Launch: Bengaluru or Delhi NCR]
        SD -->|Result| ED[Controllable doctor supply, concentrated local network effects; VIABLE]
    end
```

### Strategic Evaluation Matrix

| Strategy Option | Capital Intensity | Incumbent Risk | Liquidity Difficulty | Founder Control | Strategic Recommendation |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **A. General Telemedicine Marketplace** | `EXTREME` (₹50L+) | High (Practo, Apollo, 1mg) | Impossible without 100+ doctors | Very Low | **REJECT:** Commercial failure for an uncapitalized startup. |
| **B. Single-Specialty Focus** | `LOW` (₹25K–₹50K) | Moderate (Amaha, Man Matters) | Manageable (5–10 doctors) | High | **ACCEPT:** High basket size and repeat consultation frequency. |
| **C. Doctor Partnerships (B2B2C / SaaS)** | `VERY LOW` (<₹20K) | Low (Replaces WhatsApp/GPay) | Near-zero (Doctor brings patients) | High | **STRONGEST WEDGE:** Doctors share `?cref=` links with their existing base. |
| **D. Single Metropolitan Geography** | `LOW` (<₹30K) | Moderate | High density in 1–2 hubs | High | **ACCEPT:** Restrict to Bengaluru or Delhi NCR for initial cohort. |

### Definitive Strategic Recommendation: The "Hybrid B+C+D" Wedge
**"Launch as a Micro-Practice Scheduling & Consultation Platform for Independent Specialists (Dermatology / Mental Health) in One Metro (Bengaluru or Delhi NCR)."**
- Target 10 to 15 mid-career clinicians with active offline or social media followings.
- Provide them with a branded, automated scheduling and consultation portal that replaces messy WhatsApp chats and manual UPI transfers.
- Doctors market their own Protealth deep links (`?cref=`), acquiring patients for Protealth with zero paid advertising spend.

---

## 2. Week-by-Week 30-Day Operational Execution Plan

```mermaid
gantt
    title Protealth 30-Day Lean Validation Timeline
    dateFormat  YYYY-MM-DD
    section Week 1: Hygiene & Automation
    Legal Clean-up & Copy Remediation        :w1_1, 2026-11-05, 3d
    Fulfillment Automation (Auto-Meet)       :w1_2, 2026-11-07, 3d
    Fix Production Canonical URL & Email     :w1_3, 2026-11-08, 2d
    section Week 2: Doctor Discovery
    Target 30 Clinicians (LinkedIn/In-Person):w2_1, 2026-11-12, 4d
    Conduct 15 Doctor Discovery Interviews   :w2_2, 2026-11-15, 4d
    Secure 5 Signed Doctor Pilot LOIs        :w2_3, 2026-11-18, 3d
    section Week 3: Smoke Test & Demand
    Publish 5 High-Intent Blog Insights      :w3_1, 2026-11-19, 3d
    Targeted Meta/Search Ad Pilot (₹15,000)  :w3_2, 2026-11-21, 5d
    Measure CAC & Conversion Drop-off        :w3_3, 2026-11-24, 3d
    section Week 4: Concierge Pilot & Decision
    Execute 25 Real Paid Consultations       :w4_1, 2026-11-26, 5d
    Measure NPS, Attendance & Repeat Rate    :w4_2, 2026-11-29, 3d
    Final Go / Pivot / No-Go Decision Gate   :w4_3, 2026-12-02, 2d
```

---

### Week 1 (Days 1–7): Product Remediation, Legal Hygiene & Fulfillment Automation
**Primary Focus:** Eliminate existential legal liabilities and remove manual human bottlenecks from the software pipeline.

| Day | Task Description | Lead Role | Output / Deliverable |
| :---: | :--- | :--- | :--- |
| **Day 1** | **Website Legal Clean-up:** Strip out fake numbers ("10K+ patients"), fake doctor testimonials, and unverified US "HIPAA/SOC 2" badges from `src/components/TrustAndTestimonials.tsx` and `src/app/home/cta-section.tsx`. Correct brand reference from "MediCare+" to "Protealth". | Founder / Frontend Lead | Clean production homepage with zero fabricated claims. |
| **Day 2** | **Fix Canonical Domain & Transactional Emails:** Update `APP_URL=https://healthcare-mu-one.vercel.app` in Vercel environment variables. Verify password resets, booking receipts, and calendar invite emails link correctly. | DevOps / Full-Stack Lead | Redeployed live build; HTTP 200 on all canonical links. |
| **Day 3–4** | **Automate Consultation Meeting Dispatch:** Modify `src/features/booking-orders/actions.ts` (`finalizeBookingOrder`). When Razorpay payment is confirmed, automatically call `createConsultationMeeting` to generate Google Meet / Jitsi URL and send emails to patient and doctor without requiring admin intervention. | Full-Stack Lead | Verified end-to-end booking where meeting URL arrives in email within 10 seconds of payment. |
| **Day 5** | **Statutory Prescription Upgrades:** Update `src/features/professional/actions.ts` prescription form to mandate doctor’s State Medical Council Registration Number, clinic address, and standard dosage format in accordance with NMC TPG 2020. | Full-Stack Lead | Prescription view compliant with statutory Indian guidelines. |
| **Day 6–7** | **End-to-End Sandbox Testing:** Perform 5 complete test bookings using Razorpay test mode across desktop and mobile browsers. Test slot reservation expiry, payment verification, and video link launch. | QA / Product Lead | 100% pass rate on sandbox booking-to-video workflow. |

**Decision Gate 1 (End of Week 1):**
- *Criteria:* Is the product legally truthful, automated in meeting dispatch, and free of 404 dead links?
- *Pass Condition:* Zero mock claims, automated video generation tested successfully. If failed, **do not proceed to Week 2**.

---

### Week 2 (Days 8–14): Doctor Supply Discovery & Onboarding Commitment
**Primary Focus:** Validate clinician pain points and onboard a pilot cohort of real, certified specialists in a single clinical domain.

| Day | Task Description | Lead Role | Output / Deliverable |
| :---: | :--- | :--- | :--- |
| **Day 8–9** | **Specialty Selection & Clinician Outreach List:** Select 1 focused vertical (Recommended: **Dermatology & Trichology** or **Psychotherapy** in Bengaluru). Compile a list of 40 independent practitioners with 3–12 years experience via LinkedIn, local clinic directories, and medical networks. | Clinical Operations Lead | Structured outreach database with verified contact details. |
| **Day 10–12** | **Conduct 15 In-Depth Doctor Interviews (Zoom / In-Person):** Interview 15 clinicians. Script: How do you currently handle remote patient follow-ups? What annoys you about WhatsApp? How do you collect fees? Would you use a private branded scheduling link for your patients? | Founder | Detailed interview transcripts and pain-point scoring. |
| **Day 13–14** | **Pilot Cohort Onboarding:** Pitch the top 8 receptive doctors to join a closed 30-day pilot. Setup their real profiles, upload verified NMC degrees, set weekly availability, and generate their unique `?cref=` links. | Clinical Operations Lead | **Minimum 5 verified doctors** active on the platform. |

**Decision Gate 2 (End of Week 2):**
- *Criteria:* Do at least 5 certified doctors commit to using Protealth for their digital appointments and agree to provide at least 4 available hours/week?
- *Pass Condition:* 5 signed pilot agreements or written commitments. If fewer than 3 doctors agree, **the doctor value proposition has failed; pivot to clinician workflow tool before spending money on consumer ads**.

---

### Week 3 (Days 15–21): Patient Demand & Willingness-to-Pay Smoke Test
**Primary Focus:** Test whether real patients will book and pay for consultations through Protealth, measuring real customer acquisition costs.

| Day | Task Description | Lead Role | Budget | Output / Deliverable |
| :---: | :--- | :--- | :---: | :--- |
| **Day 15–16** | **Publish 5 Clinical Insight Articles:** Use Protealth’s built-in blog engine (`/dashboard/blog`) to publish 5 high-intent, medically verified guides authored by the pilot doctors (e.g., *"Adult Acne Treatment Protocol: Topical vs Oral Regimens"*, *"Managing Work Anxiety in Tech Startups"*). | Content / Medical Writer | ₹5,000 | 5 live SEO-optimized articles with author deep links into booking. |
| **Day 17–19** | **Execute Paid Demand Smoke Test (Meta / Google Search):** Run targeted ads in Bengaluru for specific medical symptoms linking to the pilot doctors' profiles and blog posts. Budget: ₹3,000/day for 5 days. | Growth Marketing Lead | ₹15,000 | Live ad campaigns targeting high-intent health searchers. |
| **Day 20–21** | **Funnel Analytics & Drop-off Audit:** Measure click-through rate (CTR), cost per click (CPC), landing page to slot selection rate, and checkout drop-off rate on the Razorpay screen. | Product Analyst | ₹0 | Funnel conversion report with exact measured CAC. |

**Decision Gate 3 (End of Week 3):**
- *Criteria:* Did the paid test generate paying bookings, and is the CAC within an acceptable threshold?
- *Pass Condition:* At least 10 paying patient bookings generated; measured CAC for specialist consult < ₹600. If CAC > ₹1,200 with zero bookings, **halt consumer ad spending immediately**.

---

### Week 4 (Days 22–30): Live Concierge Pilot, Unit Economics & Founder Decision
**Primary Focus:** Supervise live consultations, evaluate clinical delivery, measure customer satisfaction, and make the definitive commercial launch decision.

| Day | Task Description | Lead Role | Output / Deliverable |
| :---: | :--- | :--- | :--- |
| **Day 22–26** | **Live Pilot Consultation Fulfillment:** Facilitate 25 real patient consultations across the pilot doctors. The Clinical Ops Lead acts as a concierge, monitoring video link delivery, checking audio/video connectivity, and ensuring prescriptions are issued promptly. | Clinical Ops Lead | 25 completed virtual consultations logged in Supabase. |
| **Day 27–28** | **Post-Consultation Survey & NPS:** Conduct 5-minute phone interviews with all 25 patients and all 5 doctors. Measure: Video quality, booking ease, willingness to reuse, and Net Promoter Score (NPS). | Founder | Comprehensive stakeholder satisfaction and friction audit. |
| **Day 29** | **Unit Economics & Financial Reconciliation:** Reconcile gross collections, payment gateway fees, doctor payouts, and customer acquisition costs. Calculate realized contribution margin (CM1 & CM2). | Founder / Finance Lead | Empirical unit economics model comparing reality vs projections. |
| **Day 30** | **The Final Decision Gate (Go / Pivot / No-Go):** Convene core team and review objective metrics against the predefined criteria below. | Founder / Stakeholders | **Definitive Go / Pivot / No-Go Executive Resolution.** |

---

## 3. Objective Decision Gates & Clear Go / No-Go Metrics

At the end of Day 30, the founder must execute one of three explicit paths based strictly on empirical evidence:

```mermaid
flowchart TD
    G30{Day 30 Final Evaluation}
    G30 -->|Passes All Metrics| GO[PATH 1: GREEN LIGHT - EXPAND PILOT]
    G30 -->|Doctor Supply Strong, Patient CAC High| PIVOT[PATH 2: PIVOT TO B2B DOCTOR SAAS]
    G30 -->|Doctor Rejection & Tech Friction| NOGO[PATH 3: RED LIGHT - SHUT DOWN / SUNSET]
```

### Decision Threshold Table

| Outcome Path | Required Empirical Metrics | Founder Action & Resource Allocation |
| :--- | :--- | :--- |
| **Path 1: GREEN LIGHT (Scale Vertical Pilot)** | • 5+ doctors actively consulting weekly.<br>• $\ge 20$ completed paid consultations.<br>• Patient Net Promoter Score (NPS) $\ge 50$.<br>• Measured specialist CAC $\le ₹500$.<br>• Zero technical fulfillment failures. | Invest in full Razorpay Route automated split payouts, integrate SMS OTP, hire 1 full-time doctor onboarding manager, and expand to 50 clinicians in Bengaluru. |
| **Path 2: PIVOT (Private Practice B2B SaaS)** | • Doctors love the scheduling & records UI but marketplace patient CAC is too high (>₹800).<br>• Doctors express willingness to pay ₹1,000–₹1,500/mo flat fee to use Protealth for their existing private patients. | Sunset the public consumer marketplace. Reposition Protealth as *"The Digital Operating System for Independent Clinicians"* (Doctor SaaS). Eliminate consumer ad spend. |
| **Path 3: RED LIGHT (Orderly Sunset)** | • Clinicians refuse to use the platform or churn after 2 weeks.<br>• High technical video failure rate (>15%).<br>• Patients refuse to pay upfront or demand refunds.<br>• Negative contribution margin with no path to repeat usage. | Stop spending money immediately. Do not raise outside capital. Archive codebase, return remaining cash, and avoid burning years of opportunity cost. |
