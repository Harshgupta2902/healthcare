# Business Model Alternatives, Unit Economics & Break-Even Modeling

**Product:** Protealth  
**Geography:** India (Domestic INR Transactions)  
**Date of Modeling:** November 4, 2026  
**Disclaimer:** *The financial scenarios and unit economics presented in this report are analytical hypotheses and planning models based on explicit assumptions. They are not historical facts, guaranteed forecasts, or audited financial statements.*

---

## 1. Evaluation of Four Monetization Alternatives

```mermaid
flowchart TD
    subgraph Option A: Marketplace Take-Rate
        OA1[Patient pays ₹600] --> OA2[Platform retains 20% = ₹120]
        OA2 --> OA3[Minus CAC ₹500 = Net Loss -₹380 on 1st order]
    end

    subgraph Option B: Doctor SaaS Subscription
        OB1[Doctor pays ₹1,499/mo flat] --> OB2[Zero commission on patient consult]
        OB2 --> OB3[Doctor markets ?cref= link; Platform CAC near zero]
    end

    subgraph Option C: Patient Convenience Fee
        OC1[Patient pays Fee + ₹49 Platform Fee] --> OC2[Doctor gets 100% of Fee]
        OC2 --> OC3[Low doctor resistance; modest margin per booking]
    end

    subgraph Option D: Full Clinic Practice Management
        OD1[Clinic pays ₹4,999/mo for multi-doctor OS] --> OD2[Includes EMR, Reception Queue, Analytics]
        OD2 --> OD3[High LTV; Very long sales cycle & on-site support]
    end
```

### Detailed Evaluation Table

| Dimension | Model 1: Marketplace Commission (Take-Rate) | Model 2: Doctor / Clinic SaaS Subscription | Model 3: Patient Booking Convenience Fee | Model 4: B2B Polyclinic Practice Management |
| :--- | :--- | :--- | :--- | :--- |
| **Primary Payer** | Doctor (deducted from gross consultation payout) | Healthcare Professional (Doctor / Therapist) | Patient (added on top of consultation fee) | Clinic Owner / Medical Director |
| **Pricing / Rate** | **15% to 25%** of consultation fee (e.g., ₹120 on ₹600) | **₹999 to ₹2,499 / month** flat fee for unlimited bookings | **₹29 to ₹59 flat fee** per confirmed booking | **₹3,500 to ₹8,000 / month** per clinic (up to 5 doctors) |
| **Value Proposition** | *"We send you new, paying patients without fixed costs."* | *"Your branded virtual clinic; keep 100% of fees; zero WhatsApp chaos."* | *"Secure booking guarantee, calendar sync, and digital record vault."* | *"Complete digital workflow: front-desk, billing, EMR, and video follow-ups."* |
| **Operational Needs** | High: Aggressive consumer ad spend; automated split payouts; payment dispute management. | Low: Self-serve doctor onboarding, Stripe/Razorpay recurring billing, customer success. | Medium: Transparent checkout UI; payment gateway fee absorption; refund handling. | High: On-site staff training; local sales agents; legacy hardware integrations. |
| **Gross Margin** | **65% – 75%** (after Razorpay 2.36%, SMS/email, and server costs) | **90% – 95%** (pure software subscription margin) | **60% – 70%** (small absolute rupee amounts sensitive to PG fixed fees) | **85% – 90%** (software margin reduced by onboarding/support overhead) |
| **Key Failure Risks** | Disintermediation: Doctor and patient exchange numbers on call 1 and move to WhatsApp/UPI. | High Churn: If doctor fails to get patient bookings, they cancel SaaS in month 2. | Conversion Drop-off: Patients in India hate paying visible platform fees at checkout. | Long sales cycles (60–90 days); incumbent competition (Practo Ray, HealthPlix). |
| **Regulatory & Tax Exposure** | **Section 194-O TDS (1%)** + **18% GST** on commission; full marketplace liability. | **18% GST** on SaaS invoice; doctor handles own direct patient tax. | **18% GST** on convenience fee; lower marketplace liability. | **18% GST** on B2B SaaS software licensing. |

---

## 2. Unit Economics Formulas & Operational Mechanics

To evaluate the mathematical viability of Protealth, the following unit economics framework must be enforced:

### A. Average Order Value (AOV) & Gross Platform Revenue
$$\text{AOV} = \text{Average Patient Consultation Fee (e.g., ₹600)}$$
$$\text{Take Rate } (TR) = 20\% \implies \text{Gross Platform Commission} = ₹600 \times 0.20 = ₹120$$

### B. Direct Variable Fulfillment Costs per Consultation
1. **Payment Gateway Processing Fee (Razorpay):**
   $$\text{PG Fee} = 2.0\% \times \text{AOV} + 18\% \text{ GST on PG fee} = 2.36\% \times ₹600 = ₹14.16$$
2. **Transactional Communications (SMTP + SMS/WhatsApp OTP):**
   $$\text{Comms Cost} = ₹1.50 \text{ (1 booking email + 2 SMS/WhatsApp reminders)}$$
3. **Infrastructure & Storage (Supabase + Video routing):**
   $$\text{Infra Cost} = ₹3.50 \text{ per consultation}$$
$$\text{Total Cost of Goods Sold (COGS)} = ₹14.16 + ₹1.50 + ₹3.50 = ₹19.16$$

### C. Contribution Margin 1 (CM1 - Unit Level)
$$\text{CM1} = \text{Gross Platform Commission} - \text{COGS} = ₹120.00 - ₹19.16 = ₹100.84 \quad (\approx 84\% \text{ of Gross Margin})$$

### D. Blended Customer Acquisition Cost (CAC)
$$\text{CAC} = \frac{\text{Total Paid Ad Spend} + \text{Marketing Agency / Content Overhead}}{\text{Number of First-Time Paying Patients}}$$
- *Market Benchmark for Telemedicine Search/Social Ads in India:* **₹450 to ₹900** per converted consultation `[ESTIMATE]`.

### E. Contribution Margin 2 (CM2 - Post-Acquisition First Order)
$$\text{CM2}_{\text{Order 1}} = \text{CM1} - \text{CAC} = ₹100.84 - ₹500.00 = -₹399.16$$
> [!IMPORTANT]
> Under a standard marketplace model, Protealth **loses ~₹400 on the first consultation** of every acquired user.

### F. Lifetime Value (LTV) & Repeat Break-Even Formula
To recover the initial ₹399.16 loss, the patient must book repeat consultations where CAC = 0:
$$\text{Number of Repeat Orders to Break Even} = \frac{\text{Initial Loss}}{\text{CM1 of Repeat Order}} = \frac{₹399.16}{₹100.84} \approx 3.96 \text{ consultations}$$
- **The Telemedicine Repeat Problem:** In general practice (GP), the average Indian patient only consults an online doctor **1.2 to 1.6 times per year**. Therefore, an acute GP marketplace model will **never achieve payback** within a 24-month customer lifetime.
- **The Chronic / Therapy Exception:** In psychiatric therapy or dermatology treatment cycles, patients consult **4 to 8 times over 6 months**, yielding a highly profitable LTV/CAC ratio of **2.5x to 4.0x**.

---

## 3. Financial Scenarios: Low, Base, and High (12-Month Horizon)

Below are three modeled 12-month operating scenarios for Protealth.

### Explicit Model Assumptions
- **Target Specialty:** High-retention care (Dermatology, Mental Health, Specialist Consults).
- **Consultation Fee (AOV):** ₹750 average across all scenarios.
- **Platform Monetization:** Hybrid model (15% commission on marketplace bookings + ₹1,200/mo doctor SaaS option).
- **Blended CAC:** Decreases from Low to High scenario due to organic SEO blog traffic and doctor-led deep links (`?cref=`).

```mermaid
xychart-beta
    title "12-Month Net Contribution Margin by Scenario (₹ Lakhs)"
    x-axis ["Low Scenario", "Base Scenario", "High Scenario"]
    y-axis "Net Contribution Margin (₹ Lakhs)" -5 --> 35
    bar [-3.8, 6.4, 31.2]
```

### Detailed Scenario Matrix

| Metric / Line Item | Low Scenario (Pessimistic) | Base Scenario (Realistic) | High Scenario (Optimistic) |
| :--- | :---: | :---: | :---: |
| **Active Onboarded Doctors** | 15 doctors | 45 doctors | 120 doctors |
| **Monthly Consultations / Doctor** | 10 consults/mo | 25 consults/mo | 45 consults/mo |
| **Total Annual Consultations** | 1,800 consults | 13,500 consults | 64,800 consults |
| **Gross Merchandise Value (GMV)** | ₹13,50,000 | ₹1,01,25,000 | ₹4,86,00,000 |
| **Gross Platform Revenue (15% Take Rate)** | ₹2,02,500 | ₹15,18,750 | ₹72,90,000 |
| **Doctor SaaS Revenue (₹1,200/mo/doc)** | ₹1,08,000 *(50% adoption)* | ₹3,24,000 *(50% adoption)* | ₹8,64,000 *(50% adoption)* |
| **Total Platform Gross Revenue** | **₹3,10,500** | **₹18,42,750** | **₹81,54,000** |
| Direct COGS (PG fees @ 2.36%, SMS, Hosting) | (₹65,000) | (₹4,20,000) | (₹19,80,000) |
| **Gross Margin (₹)** | **₹2,45,500** (79%) | **₹14,22,750** (77%) | **₹61,74,000** (76%) |
| Blended Patient CAC | ₹650 | ₹450 | ₹280 *(Organic SEO + Doctor links)* |
| First-Time Acquired Patients | 1,200 patients | 6,500 patients | 22,000 patients |
| Total Patient Acquisition Spend | (₹7,80,000) | (₹29,25,000) | (₹61,60,000) |
| Repeat Consultation Revenue Contribution | ₹1,54,500 | ₹21,42,000 | ₹31,06,000 |
| **Net Contribution Margin (CM2)** | **(₹3,80,000) [NET LOSS]** | **+₹6,39,750 [PROFIT]** | **+₹31,20,000 [PROFIT]** |
| Fixed Overhead (Servers, Domain, Legal, Admin) | (₹2,40,000) | (₹4,80,000) | (₹9,60,000) |
| **Operating EBITDA (Before Founder Salary)** | **(₹6,20,000) [BURN]** | **+₹1,59,750 [BREAK-EVEN]** | **+₹21,60,000 [HEALTHY]** |

---

## 4. Break-Even Analysis Methodology

To achieve operating break-even covering fixed startup overheads (estimated at **₹40,000 / month** or ₹4.8 Lakhs/year for baseline cloud infrastructure, tools, customer support software, and accounting):

### Scenario 1: Pure Marketplace Commission Model (No Doctor Subscriptions)
- Net CM1 per consultation = **₹100.84** (on ₹750 consult).
- Required monthly completed consultations to cover ₹40,000 fixed overhead:
  $$\text{Break-Even Consultations} = \frac{₹40,000}{₹100.84} \approx 397 \text{ completed consultations / month}$$
- Assuming 25 consultations per doctor per month:
  $$\text{Required Active Doctors} = \frac{397}{25} \approx 16 \text{ fully utilized doctors}$$
- *Crucial Caveat:* This assumes all 397 consultations come through **zero-CAC organic channels** (doctor deep-links or organic SEO). If acquired through ₹500 paid ads, the platform burns money on every unit.

### Scenario 2: Pure Doctor SaaS Subscription Model (Zero Patient Commission)
- Subscription price: **₹1,499 / month** per clinician.
- Platform net software margin after billing gateway = **₹1,425 / month**.
- Required paying doctor subscribers to cover ₹40,000 fixed overhead:
  $$\text{Break-Even Doctor Subscriptions} = \frac{₹40,000}{₹1,425} \approx 29 \text{ active paying doctors}$$
- *Strategic Takeaway:* Acquiring **29 doctors** who pay ₹1,499/month is vastly easier and cheaper than acquiring **400 patients every month** through digital advertising.

---

## 5. Indian Statutory Tax & Financial Compliance Implications

1. **Section 194-O of the Income Tax Act (E-Commerce Operator TDS):**
   - Under Section 194-O, any e-commerce entity facilitating the sale of services (including telemedicine consultations) **must deduct 1% TDS** on the gross amount of sales at the time of credit to the participant doctor `[VERIFIED]`.
   - *Example:* On a ₹1,000 consultation, Protealth must withhold ₹10 as TDS and remit it to the Government of India under the doctor's PAN, remitting the remaining net payout to the clinician.
   - *Current Code Gap:* The Protealth codebase currently has zero TDS withholding or PAN collection infrastructure.

2. **Goods and Services Tax (GST) Liability (18%):**
   - Healthcare services provided by clinical establishments or authorized medical practitioners are generally exempt from GST under Notification No. 12/2017-Central Tax (Rate) `[VERIFIED]`.
   - **However, marketplace platform facilitation fees, doctor SaaS subscriptions, and convenience fees charged by Protealth are classified as digital platform services (SAC 998315) and are subject to mandatory 18% GST** `[VERIFIED]`.
   - Protealth must register for GST once turnover exceeds ₹20 Lakhs (or immediately if operating inter-state e-commerce under Section 24 of the CGST Act).
