export type DocCategory =
  | "Executive & Strategy"
  | "Technical & Product"
  | "Market & Competition"
  | "Risk & Compliance"
  | "Simulation & Research";

export type DocMeta = {
  slug: string;
  filename: string;
  title: string;
  shortTitle: string;
  category: DocCategory;
  description: string;
  order: number;
  readTime: string;
  badge?: string;
  icon: string;
};

export const DOCS_METADATA: DocMeta[] = [
  {
    slug: "executive-summary",
    filename: "executive-summary.md",
    title: "Executive Summary: Startup Validation Brief",
    shortTitle: "Executive Summary",
    category: "Executive & Strategy",
    description:
      "Concise founder decision brief: core finding, strongest opportunity, critical risks, evidence-confidence rating, and provisional recommendation.",
    order: 1,
    readTime: "7 min read",
    badge: "Core Brief",
    icon: "ShieldAlert",
  },
  {
    slug: "product-audit",
    filename: "product-audit.md",
    title: "Product Audit: Technical & Operational Architecture",
    shortTitle: "Product Audit",
    category: "Technical & Product",
    description:
      "Evidence-based audit of actual codebase vs deployed site capabilities, fulfillment bottlenecks, payment mechanisms, and launch blockers.",
    order: 2,
    readTime: "9 min read",
    badge: "Technical Audit",
    icon: "Cpu",
  },
  {
    slug: "market-research",
    filename: "market-research.md",
    title: "Indian Telemedicine & Digital Healthcare Market Research",
    shortTitle: "Market Research",
    category: "Market & Competition",
    description:
      "Comprehensive investigation of India's telehealth sector, ABDM/eSanjeevani macro drivers, TAM/SAM/SOM calculations, and customer segment rankings.",
    order: 3,
    readTime: "8 min read",
    badge: "Market Intel",
    icon: "TrendingUp",
  },
  {
    slug: "competitor-analysis",
    filename: "competitor-analysis.md",
    title: "Competitor Analysis & Market Differentiation Strategy",
    shortTitle: "Competitor Analysis",
    category: "Market & Competition",
    description:
      "Verified comparison of Practo, Apollo 24/7, Tata 1mg, MediBuddy, Amaha, and WhatsApp Business with positioning wedges for Protealth.",
    order: 4,
    readTime: "7 min read",
    badge: "Competitive Intel",
    icon: "Users",
  },
  {
    slug: "business-model-and-unit-economics",
    filename: "business-model-and-unit-economics.md",
    title: "Business Model Alternatives, Unit Economics & Break-Even Modeling",
    shortTitle: "Unit Economics",
    category: "Executive & Strategy",
    description:
      "Evaluation of 4 monetization models, unit economics formulas (CAC, CM1, CM2, LTV), 3 financial scenarios (Low/Base/High), and break-even math.",
    order: 5,
    readTime: "8 min read",
    badge: "Financial Model",
    icon: "Calculator",
  },
  {
    slug: "risk-register",
    filename: "risk-register.md",
    title: "Startup, Technical, Operational & Regulatory Risk Register",
    shortTitle: "Risk Register",
    category: "Risk & Compliance",
    description:
      "Ranked matrix of 10 startup, product, operational, compliance (TPG 2020, DPDPA 2023, CCPA), and security risks with warning signs and mitigations.",
    order: 6,
    readTime: "8 min read",
    badge: "Risk Matrix",
    icon: "AlertTriangle",
  },
  {
    slug: "30-day-validation-plan",
    filename: "30-day-validation-plan.md",
    title: "30-Day Lean Validation Plan & Go-To-Market Strategy",
    shortTitle: "30-Day Plan",
    category: "Executive & Strategy",
    description:
      "Week-by-week operational experiments, role assignments, capped budget (₹25K–₹45K), and quantitative Go / Pivot / No-Go decision gates.",
    order: 7,
    readTime: "9 min read",
    badge: "Action Plan",
    icon: "CalendarCheck",
  },
  {
    slug: "mirofish-seed-report",
    filename: "mirofish-seed-report.md",
    title: "MiroFish Simulation Seed Report: Strategic Evaluation",
    shortTitle: "MiroFish Seed",
    category: "Simulation & Research",
    description:
      "Self-contained empirical context vector for multi-agent simulation workflows, stakeholder personas, and open behavioral inquiries.",
    order: 8,
    readTime: "6 min read",
    badge: "Simulation Seed",
    icon: "Layers",
  },
  {
    slug: "mirofish-simulation-prompt",
    filename: "mirofish-simulation-prompt.md",
    title: "MiroFish Master Simulation Prompt: Behavioral Stress-Test",
    shortTitle: "MiroFish Prompt",
    category: "Simulation & Research",
    description:
      "Copy-paste ready prompt directive with 5 detailed Indian healthcare personas and 3 sequential market stress-test scenarios.",
    order: 9,
    readTime: "6 min read",
    badge: "Prompt Directive",
    icon: "Terminal",
  },
  {
    slug: "sources-and-assumptions",
    filename: "sources-and-assumptions.md",
    title: "Sources, Assumption Register & Verification Methodology",
    shortTitle: "Sources & Assumptions",
    category: "Simulation & Research",
    description:
      "Complete numbered source register (MOHFW, DPDPA, IBEF, ICMR, CBDT), master assumption register, unknowns inventory, and 12-point checklist.",
    order: 10,
    readTime: "6 min read",
    badge: "Source Register",
    icon: "FileCheck",
  },
];

export function getAllDocMetas(): DocMeta[] {
  return DOCS_METADATA.sort((a, b) => a.order - b.order);
}

export function getDocMetaBySlug(slug: string): DocMeta | undefined {
  return DOCS_METADATA.find(
    (doc) => doc.slug === slug || doc.slug === slug.replace(/\.md$/, "")
  );
}

export const DOC_CATEGORIES: DocCategory[] = [
  "Executive & Strategy",
  "Technical & Product",
  "Market & Competition",
  "Risk & Compliance",
  "Simulation & Research",
];
