# Sources, Assumption Register & Verification Methodology

**Product:** Protealth  
**Geography:** India  
**Date of Audit & Compilation:** November 4, 2026  
**Auditor:** Research & Information Architecture Specialist  

---

## 1. Numbered Source Register

All statutory, market, competitor, and industry data used across the validation reports are cataloged below with direct references, publishers, publication dates, and supported claims:

| Ref # | Document / Publication Title | Author / Publisher | Official URL / Source | Publication Date | Key Claims & Factual Findings Supported |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **[SRC-01]** | **Telemedicine Practice Guidelines (TPG 2020)** | Ministry of Health and Family Welfare (MoHFW), NITI Aayog, Board of Governors of MCI | [mohfw.gov.in (Gazette Notification)](https://www.mohfw.gov.in/pdf/Telemedicine.pdf) | March 25, 2020 | Formal legalization of telemedicine in India; RMP accountability; Drug Lists (List O, List A, List B); absolute prohibition on Schedule X and psychotropic drugs; explicit prohibition on AI/ML prescribing; mandatory prescription format and 3-year record retention. |
| **[SRC-02]** | **Digital Personal Data Protection Act, 2023 (Act No. 22 of 2023)** | Ministry of Law and Justice, Government of India | [egazette.gov.in](https://www.meity.gov.in/content/digital-personal-data-protection-act-2023) | August 11, 2023 | Statutory requirements for processing digital personal data in India; unbundled, specific, informed consent; Data Fiduciary duties; potential classification of healthcare platforms as Significant Data Fiduciaries (SDFs); penalties up to ₹250 Crore for security safeguards failure. |
| **[SRC-03]** | **National Health Accounts (NHA) Estimates for India (2019–20 & 2020–21)** | National Health Systems Resource Centre (NHSRC), MoHFW | [nhsrcindia.org](https://nhsrcindia.org/national-health-accounts-records) | 2023 / 2024 | Out-of-pocket expenditure (OOPE) accounts for 47.1% to 48.2% of total health expenditure in India; outpatient and pharmacy expenses comprise over 65% of household out-of-pocket spend. |
| **[SRC-04]** | **Indian Telemedicine Market Sizing & Forecast (2024–2030)** | India Brand Equity Foundation (IBEF) / Grand View Research | [ibef.org](https://www.ibef.org/industry/healthcare-india) / [grandviewresearch.com](https://www.grandviewresearch.com/industry-analysis/india-telehealth-market-report) | 2024 | Indian telehealth/telemedicine market valued at US$ 1.54 Billion in 2024; projected to reach US$ 15.11 Billion by 2030 at a CAGR of 20.7%. |
| **[SRC-05]** | **National Medical Commission Registered Medical Practitioner (Professional Conduct) Regulations** | National Medical Commission (NMC) | [nmc.org.in](https://www.nmc.org.in/) | 2023 | RMP code of conduct; prohibition on self-promotion, commercial advertising, fee kickbacks, and patient solicitation; mandatory prescription formatting. |
| **[SRC-06]** | **Consumer Protection Act, 2019 & CCPA Guidelines for Prevention of Misleading Advertisements** | Central Consumer Protection Authority (CCPA), Dept. of Consumer Affairs | [consumeraffairs.nic.in](https://consumeraffairs.nic.in/) | June 9, 2022 | Legal definitions of misleading commercial advertisements; prohibition of fabricated testimonials, unsubstantiated quantitative claims ("10K+ patients"), and false third-party certifications; penalties up to ₹50 Lakhs. |
| **[SRC-07]** | **Section 194-O, Indian Income Tax Act, 1961 (E-Commerce TDS)** | Central Board of Direct Taxes (CBDT), Dept. of Revenue | [incometaxindia.gov.in](https://www.incometaxindia.gov.in/) | Finance Act, 2020 | Mandatory requirement for e-commerce operators facilitating sales or services to deduct 1% TDS on gross transaction value credited to participants. |
| **[SRC-08]** | **National Diabetes and Hypertension Burden in India (ICMR-INDIAB Study)** | Indian Council of Medical Research (ICMR) / The Lancet Diabetes & Endocrinology | [thelancet.com](https://www.thelancet.com/journals/landia/article/PIIS2213-8587(23)00119-5/fulltext) | July 2023 | 101.3 million individuals with diabetes and 315 million individuals with hypertension in India; establishes basis for recurring chronic care teleconsultation demand. |
| **[SRC-09]** | **Ayushman Bharat Digital Mission (ABDM) Technical Guidelines** | National Health Authority (NHA), Government of India | [abdm.gov.in](https://abdm.gov.in/) | 2023 / 2024 | Interoperable health ID architecture (ABHA), Unified Health Interface (UHI), Healthcare Professionals Registry (HPR), and electronic consent manager standards. |
| **[SRC-10]** | **Verified Competitor Filings & Public Disclosures (Practo, MediBuddy, Apollo HealthCo, Tata 1mg)** | Entrackr, Inc42, MCA Filings, Official Company Portals | [entrackr.com](https://entrackr.com/) / [mca.gov.in](https://www.mca.gov.in/) | 2023–2025 | Competitor take-rates (15–25%), B2B SaaS pricing (Practo Ray ₹1,500–₹5,000/mo), corporate health benefit business models (MediBuddy), and pharmacy-led consultation funnels (Tata 1mg, Apollo 24/7). |

---

## 2. Master Assumption Register

All analytical claims and business hypotheses are tracked below with their status, source, and verification priority:

| Assumption ID | Claim / Hypothesis | Category | Status | Baseline Value / Input | Sensitivity & Impact on Model |
| :---: | :--- | :--- | :---: | :--- | :--- |
| **ASM-01** | Specialist Consultation Fee in Urban Metros | Financial Input | `THIRD-PARTY ESTIMATE` | ₹600 to ₹1,000 (Median: ₹750) | High: Lower fee reduces platform gross take-rate in rupees. |
| **ASM-02** | Teleconsultation Marketplace Platform Take-Rate | Business Model | `FOUNDER ASSUMPTION` | 15% to 20% on gross bookings | Moderate: Doctors resist cuts higher than 15% unless high volume is guaranteed. |
| **ASM-03** | Retail Telemedicine Customer Acquisition Cost (CAC) | Marketing Economics | `THIRD-PARTY ESTIMATE` | ₹450 to ₹900 per converted patient | **Extreme**: If CAC exceeds ₹500, general practice marketplace model suffers fatal unit losses. |
| **ASM-04** | Annual Consultation Frequency per Patient (General Practice) | Consumer Behavior | `THIRD-PARTY ESTIMATE` | 1.2 to 1.6 consults / year | **Extreme**: Low frequency prevents payback of initial ad acquisition cost. |
| **ASM-05** | Annual Consultation Frequency (Dermatology / Mental Health) | Consumer Behavior | `ANALYTICAL HYPOTHESIS` | 4.0 to 7.0 consults / year | High: Validates specialty pivot; creates profitable LTV/CAC ratio (>2.5x). |
| **ASM-06** | Independent Doctor Willingness to Pay Monthly SaaS Fee | Commercial Adoption | `FOUNDER ASSUMPTION` | ₹999 to ₹1,999 / month | **Extreme**: Determines feasibility of pivot to "Shopify for Doctors" (Micro-Practice OS). |
| **ASM-07** | Patient Acceptance of External Video (Google Meet / Jitsi) | Product & UX | `FOUNDER ASSUMPTION` | 85%+ attendance without in-app WebRTC | High: If external links cause >15% drop-off, native video development is required. |
| **ASM-08** | Conversion Drop-off from Email OTP vs Mobile SMS OTP | Product & UX | `ANALYTICAL HYPOTHESIS` | 40% to 60% higher drop-off for Email OTP | Moderate: Affects user onboarding friction in Indian mobile context. |

---

## 3. Unknowns Inventory & Missing Information

The following data points could not be determined from the repository or public web research and require direct empirical founder investigation:

| Unknown ID | Data Point / Question | Why It Is Unknown | What Evidence Is Required to Verify |
| :---: | :--- | :--- | :--- |
| **UNK-01** | **Founder Available Runway & Capital Reserves** | No financial or fundraising records exist in the repository. | Founder disclosure of available capital, monthly burn budget, and runway duration. |
| **UNK-02** | **Existing Doctor Network & Signed LOIs** | The live production database contains 0 verified doctors (`initialProfessionals: []`). | List of doctors with personal relationships to the founder willing to participate in a pilot. |
| **UNK-03** | **Actual Conversion Rate on `/book-consultation`** | No analytics tracking or traffic logs are present in the repository. | Vercel Analytics / Google Analytics funnel conversion data over a 14-day live testing window. |
| **UNK-04** | **Google Calendar API OAuth Approval Status** | Environment files show placeholder Google client IDs; cannot verify if Google Cloud app is verified. | Verification in Google Cloud Console showing Calendar API quota and OAuth verification status. |
| **UNK-05** | **Merchant Category Code (MCC) on Live Razorpay Account** | Razorpay merchant dashboard is not publicly accessible. | Razorpay dashboard confirmation of active KYC, registered GSTIN, and approved healthcare MCC. |

---

## 4. Founder Pre-Deployment Verification Checklist

Before deploying capital, launching paid advertisements, or onboarding patients, the founder must systematically check off each of the following 12 items:

```
[ ] 1. LEGAL HYGIENE: Remove all unverified stats ("10K+ patients"), fake doctor profiles, and false HIPAA badges from the homepage.
[ ] 2. BRAND CONSISTENCY: Search and replace all instances of "MediCare+" with "Protealth" across the codebase.
[ ] 3. PRODUCTION DOMAIN: Update APP_URL in Vercel environment variables to https://healthcare-mu-one.vercel.app and redeploy.
[ ] 4. AUTOMATED FULFILLMENT: Connect payment confirmation directly to createConsultationMeeting so video links generate automatically.
[ ] 5. NMC PRESCRIPTION COMPLIANCE: Add doctor NMC Registration Number, clinic address, and date to the digital prescription view.
[ ] 6. DOCTOR PILOT COHORT: Secure signed written commitments from at least 5 certified Indian doctors in a single specialty.
[ ] 7. SPECIALTY FOCUS: Narrow the marketing messaging and directory to 1 or 2 high-intent verticals (e.g., Dermatology / Mental Health).
[ ] 8. DPDPA CONSENT AUDIT: Add an explicit, unbundled medical data processing consent notice to the patient registration form.
[ ] 9. RAZORPAY COMPLIANCE: Verify Razorpay merchant account KYC is activated for healthcare services in live mode.
[ ] 10. SECTION 194-O TDS & GST: Consult a practicing Indian Chartered Accountant (CA) to setup TDS withholding and GST invoicing.
[ ] 11. SMS OTP ROADMAP: Evaluate integrating MSG91 or Twilio SMS for mobile phone OTP onboarding to reduce registration bounce.
[ ] 12. RUN 30-DAY PILOT: Execute the 30-day lean validation plan with a capped budget of ₹25,000 before raising outside capital.
```
