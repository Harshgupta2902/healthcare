# Startup, Technical, Operational & Regulatory Risk Register

**Product:** Protealth  
**Target Market:** India  
**Date of Assessment:** November 4, 2026  
**Auditor:** Healthcare Risk, Compliance & Enterprise Systems Auditor  

---

## 1. Risk Scoring Methodology

Risks are quantified using an enterprise standard $5 \times 5$ matrix:
- **Likelihood (L):** 1 (Rare) to 5 (Almost Certain)
- **Impact (I):** 1 (Negligible) to 5 (Catastrophic / Startup Failure)
- **Risk Score:** $\text{Severity} = L \times I$ (Range: 1 to 25)
  - `CRITICAL` (16–25): Immediate launch blocker; existential threat.
  - `HIGH` (10–15): Severe operational impediment; requires direct remediation.
  - `MEDIUM` (5–9): Monitor closely; resolve prior to scaling.
  - `LOW` (1–4): Manageable operational overhead.

```mermaid
quadrantChart
    title Healthcare Startup Risk Matrix
    x-axis Low Impact --> High Impact
    y-axis Low Likelihood --> High Likelihood
    quadrant-1 Severe Existential Risks
    quadrant-2 Operational Pain Points
    quadrant-3 Minor Operational Nuisances
    quadrant-4 Low Probability Catastrophes
    "RSK-01: False Advertising / CCPA": [0.85, 0.90]
    "RSK-02: Manual Admin Fulfillment Bottleneck": [0.80, 0.95]
    "RSK-03: Doctor Liquidity / Chicken-and-Egg": [0.75, 0.85]
    "RSK-04: Negative Unit Economics / High CAC": [0.70, 0.80]
    "RSK-05: Missing Doctor Payout Ledger / TDS": [0.65, 0.75]
    "RSK-06: DPDPA Health Data Breach Liability": [0.95, 0.30]
    "RSK-07: NMC TPG 2020 Prescription Violation": [0.70, 0.60]
    "RSK-08: Doctor Impersonation / Fake Credentials": [0.85, 0.35]
```

---

## 2. Comprehensive Master Risk Register

| Risk ID | Risk Title & Category | L (1–5) | I (1–5) | Score / 25 | Level | Key Warning Signs | Root Cause & Code Evidence | Mitigation Strategy | Required Validation Evidence |
| :---: | :--- | :---: | :---: | :---: | :---: | :--- | :--- | :--- | :--- |
| **RSK-01** | **False Advertising & Misleading Claims Liability** *(Legal & Compliance)* | **5** | **4** | **20** | `CRITICAL` | User complaints, legal notice from CCPA, doctor backlash on LinkedIn. | Homepage claims "10K+ Patients, 150+ Doctors", fake quotes from "Dr. Sarah Chen", unverified "HIPAA/SOC 2" badges. | **Immediate Remediation:** Remove all fabricated stats, fake doctor personas, and US HIPAA badges before marketing. | Git diff showing 100% removal of mock claims; updated clean homepage copy. |
| **RSK-02** | **Manual Admin Consultation Fulfillment Bottleneck** *(Technical & Operational)* | **5** | **4** | **20** | `CRITICAL` | Patients waiting in empty video rooms; missed consultation complaints; refund chargebacks. | In `src/features/admin/actions.ts`, video meeting link generation requires manual admin button click. | **Immediate Automation:** Trigger `createConsultationMeeting` automatically upon Razorpay payment confirmation. | Automated end-to-end integration test demonstrating meeting URL generated < 5 sec after payment. |
| **RSK-03** | **Marketplace Chicken-and-Egg Liquidity Failure** *(Startup & Market)* | **4** | **5** | **20** | `CRITICAL` | High bounce rate on `/consultants`; patients booking but finding zero availability; doctor drop-off. | Production database currently contains 0 verified doctors (`initialProfessionals: []`). | Pivot from open consumer marketplace to **Doctor-Led Private Practice OS (`?cref=`)**; onboard 10 committed specialists. | 10 signed doctor LOIs with guaranteed 4 weekly consultation hours each. |
| **RSK-04** | **Negative Unit Economics (High CAC vs Low Take-Rate)** *(Financial & Business Model)* | **4** | **4** | **16** | `CRITICAL` | Rapid burn of founder capital; CAC > ₹600 while net commission is only ₹90–₹120. | Attempting broad Google/Meta ad acquisition for generic GP terms without high-margin diagnostics or pharmacy. | Specialize in high-basket private specialties (Mental Health, Dermatology) or adopt Doctor SaaS subscription (₹1,499/mo). | Unit economics spreadsheet showing LTV/CAC > 2.5x based on real pilot ad spend. |
| **RSK-05** | **Missing Doctor Payout Settlement & Tax Non-Compliance** *(Financial & Tax)* | **4** | **4** | **16** | `CRITICAL` | Delayed doctor payments; audit scrutiny from Indian Income Tax dept under Section 194-O. | Protealth collects 100% funds into single Razorpay account; zero automated split payout or 1% TDS deduction code. | Integrate **Razorpay Route** for automated marketplace split transfers; collect doctor PAN and withhold 1% TDS. | Production Razorpay Route webhook test verifying automated split and TDS ledger. |
| **RSK-06** | **NMC Telemedicine Practice Guidelines Non-Compliance** *(Clinical & Legal)* | **3** | **4** | **12** | `HIGH` | Disciplinary action against onboarded RMPs by State Medical Councils; prescription invalidation by chemists. | `src/features/professional/actions.ts` saves raw HTML; lacks mandatory doctor registration number, clinic address, and digital signature. | Enforce structured prescription generator requiring NMC Reg Number, dosage format, and tamper-evident PDF output. | Sample PDF prescription audited by an Indian medico-legal advocate. |
| **RSK-07** | **Digital Personal Data Protection Act (DPDPA 2023) Liability** *(Privacy & Legal)* | **2** | **5** | **10** | `HIGH` | Data Protection Board of India (DPBI) breach inquiry; statutory financial penalty up to ₹250 Crore. | Medical records, scans, and prescriptions stored without separate unbundled consent notice or clear deletion flow. | Implement explicit unbundled medical consent; establish access logs; publish DPO contact; implement account/data deletion. | Privacy policy audited against Section 6 & 8 of DPDPA 2023; data deletion action verified. |
| **RSK-08** | **Doctor Credential Forgery & Quackery Exposure** *(Trust & Safety)* | **2** | **5** | **10** | `HIGH` | Patient misdiagnosis; criminal FIR filed against platform under Indian Penal Code / NMC Act 2019. | Doctors can upload unverified degrees in `/dashboard`; admin approval is currently informal without API registry check. | Mandate verification of RMP registration against the **National Medical Commission (NMC) Indian Medical Register (IMR)** before profile goes live. | Verified doctor registry check workflow documented in admin standard operating procedures (SOP). |
| **RSK-09** | **Broken Production Canonical URL & Email Link Failures** *(Technical & UX)* | **4** | **2** | **8** | `MEDIUM` | Transactional emails linking to 404 pages; Google Search indexing wrong domain; failed user return visits. | `APP_URL` in production Vercel build points to non-existent `https://healthcare-uasf.vercel.app` (404). | Update `APP_URL=https://healthcare-mu-one.vercel.app` in Vercel project environment variables and redeploy. | Live HTTP curl verifying canonical tag and test email with working domain links. |
| **RSK-10** | **Mobile Auth Drop-Off (Email OTP Friction)** *(Product & Conversion)* | **4** | **2** | **8** | `MEDIUM` | 60%+ drop-off on `/register`; users abandoning booking modal. | Codebase uses email OTP only; Indian consumers expect frictionless mobile number + SMS/WhatsApp OTP. | Add mobile number authentication via Indian SMS gateway (e.g., MSG91, Gupshup, or Twilio SMS). | Registration funnel analytics showing conversion improvement from email OTP to SMS OTP. |

---

## 3. Deep-Dive on Top Three Existential Risks

### 1. Risk RSK-01: False Advertising Under Consumer Protection Act, 2019
- **Statutory Context:** The **Central Consumer Protection Authority (CCPA)** issued the *Guidelines for Prevention and Regulation of Misleading Advertisements and Endorsements for Misleading Advertisements, 2022*. Section 4 strictly prohibits advertisements containing false claims regarding the performance, quality, or user base of a service.
- **The Threat:** Displaying "10K+ Happy Patients" and "150+ Expert Doctors" when the live database contains zero active doctors is an open-and-shut violation. If reported by a competitor or disgruntled patient, the CCPA has the statutory power to impose penalties up to **₹10 Lakhs** for first violations and **₹50 Lakhs** for subsequent violations, alongside public cessation notices.
- **Immediate Action Required:** Strip every unverified claim and replace with authentic value proposition copy: *"A modern, calm scheduling and consultation platform for verified independent specialists."*

### 2. Risk RSK-02: Manual Admin Fulfillment Bottleneck
- **Operational Reality:** Telemedicine is an on-demand, time-sensitive service. If a patient books an appointment for 4:00 PM, they expect to join at 4:00 PM.
- **The Failure Mode:** Under the current code in `src/features/admin/actions.ts`, if the admin is eating lunch, driving, or asleep, no meeting link is generated. The patient logs in at 4:00 PM, finds an empty screen, feels cheated, and immediately demands a refund via Razorpay or files a consumer dispute.
- **Remediation Code Architecture:**
  ```mermaid
  sequenceDiagram
    participant Patient
    participant Razorpay
    participant Protealth_Server as Server Action
    participant Google_Jitsi as Video API
    participant DB as Supabase DB

    Patient->>Razorpay: Pay consultation fee
    Razorpay-->>Protealth_Server: Payment Verified (Signature Valid)
    Protealth_Server->>Google_Jitsi: Automatically Generate Video Link
    Google_Jitsi-->>Protealth_Server: Return meet.google.com / Jitsi URL
    Protealth_Server->>DB: Save calendar_invite_url & set status='confirmed'
    Protealth_Server->>Patient: Dispatch instant email/SMS with join link
  ```

### 3. Risk RSK-05: Section 194-O TDS & E-Commerce Compliance
- **Tax Law Requirement:** The Central Board of Direct Taxes (CBDT) requires every e-commerce operator facilitating services in India to withhold **1% TDS** on the gross transaction value.
- **The Risk:** If Protealth processes ₹20 Lakhs of consultations over a year and pays doctors their full fees without deducting and depositing TDS under the doctor's PAN, the tax authorities will treat Protealth as an **"assessee in default"** under Section 201 of the Income Tax Act, levying interest penalties of 1.5% per month, disallowing platform expenses, and initiating recovery proceedings against the founder.
- **Mitigation:** Implement mandatory PAN collection during doctor onboarding and integrate an automated settlement engine (e.g., Razorpay Route) that automatically retains the platform fee and TDS before dispersing net funds.
