import type { Metadata } from "next";
import Link from "next/link";
import { Building2, HeartPulse, Sparkles } from "lucide-react";
import { buildPageMetadata } from "@/lib/seo/page-metadata";
import { ProviderLeadForm } from "../_components/ProviderLeadForm";

export const metadata: Metadata = buildPageMetadata({
  title: "For clinics & hospitals",
  description:
    "Bring your clinic to Protealth: reach more patients, simplify operations, and offer teleconsultation with transparent onboarding.",
  pathname: "/provider/clinics",
  keywords: ["clinic management", "hospital partnerships", "teleconsultation", "Protealth for clinics"],
});

const pillars = [
  { icon: HeartPulse, title: "High reach", desc: "Reach more patients searching for care" },
  { icon: Sparkles, title: "Simplify", desc: "Streamline booking and day-to-day ops" },
  { icon: Building2, title: "Focus", desc: "Spend time on care, not coordination" },
];

const plans = [
  {
    name: "Starter",
    price: "Talk to us",
    points: ["Up to 3 doctors", "Online appointment booking", "Teleconsultation", "Shared clinic profile"],
  },
  {
    name: "Growth",
    price: "Custom",
    points: [
      "Multi-doctor scheduling",
      "Staff access roles",
      "Patient history workflow",
      "Priority onboarding support",
    ],
    highlight: true,
  },
  {
    name: "Enterprise",
    price: "Custom",
    points: ["Multi-location clinics", "Advanced reporting", "Dedicated partner success", "SLA & security review"],
  },
];

export default function ProviderClinicsPage() {
  return (
    <div className="min-h-0 bg-[#f4f7fb] font-sans text-lp-on-surface">
      <section className="relative overflow-hidden bg-[#0b1c30]">
        <div
          className="absolute inset-0 bg-cover bg-center opacity-35"
          style={{
            backgroundImage:
              "url(https://images.unsplash.com/photo-1516549655169-df83a0774514?w=1600&q=80)",
          }}
          aria-hidden
        />
        <div className="absolute inset-0 bg-gradient-to-r from-[#0b1c30] via-[#0b1c30]/92 to-[#0b1c30]/60" aria-hidden />

        <div className="relative mx-auto grid max-w-7xl gap-8 px-4 py-14 md:grid-cols-2 md:px-8 md:py-20">
          <div className="text-white">
            <p className="mb-3 text-sm font-semibold uppercase tracking-wider text-white/70">
              Protealth for clinics
            </p>
            <h1 className="font-heading text-3xl font-bold leading-tight tracking-tight md:text-5xl">
              More patients. A healthier tomorrow.
            </h1>
            <p className="mt-4 max-w-xl text-base text-white/85 md:text-lg">
              Connect patients searching for doctors and specialists with your clinic — online and in person —
              while simplifying operations for your team.
            </p>
            <div className="mt-6 flex flex-wrap gap-3">
              <a
                href="#clinic-form"
                className="rounded-xl bg-white px-5 py-3 text-sm font-bold text-lp-brand transition hover:bg-white/95"
              >
                Request a demo
              </a>
              <Link
                href="/provider"
                className="rounded-xl border border-white/40 bg-white/10 px-5 py-3 text-sm font-bold text-white backdrop-blur transition hover:bg-white/15"
              >
                For individual doctors
              </Link>
            </div>
            <div className="mt-8 grid gap-3 sm:grid-cols-3">
              {pillars.map((p) => (
                <div
                  key={p.title}
                  className="rounded-2xl border border-white/15 bg-white/10 p-4 backdrop-blur"
                >
                  <p.icon className="mb-2 size-5 text-white" aria-hidden />
                  <p className="font-heading font-bold">{p.title}</p>
                  <p className="mt-1 text-sm text-white/75">{p.desc}</p>
                </div>
              ))}
            </div>
          </div>

          <div id="clinic-form" className="rounded-2xl border border-white/20 bg-white p-6 shadow-xl md:p-8">
            <p className="mb-1 inline-flex rounded-full bg-lp-brand/10 px-2.5 py-1 text-xs font-bold uppercase tracking-wide text-lp-brand">
              Clinic partnership
            </p>
            <h2 className="font-heading text-2xl font-bold text-lp-cta-bg">Talk to our team</h2>
            <p className="mb-5 mt-1 text-sm text-lp-on-surface-variant">
              Tell us about your clinic and we’ll recommend the right setup.
            </p>
            <ProviderLeadForm variant="clinic" />
          </div>
        </div>
      </section>

      <section className="mx-auto max-w-7xl px-4 py-14 md:px-8">
        <h2 className="font-heading text-3xl font-bold tracking-tight text-lp-cta-bg md:text-4xl">
          Flexible plans for every clinic
        </h2>
        <p className="mt-3 max-w-2xl text-lp-on-surface-variant">
          Manage doctors, patients, and everyday operations with Protealth. Pricing is tailored after a short discovery call.
        </p>
        <div className="mt-8 grid gap-5 md:grid-cols-3">
          {plans.map((plan) => (
            <article
              key={plan.name}
              className={`rounded-2xl border bg-white p-6 shadow-sm ${
                plan.highlight ? "border-lp-brand ring-1 ring-lp-brand/30" : "border-lp-outline-variant/30"
              }`}
            >
              {plan.highlight ? (
                <p className="mb-2 text-xs font-bold uppercase tracking-wide text-lp-brand">Popular</p>
              ) : null}
              <h3 className="font-heading text-xl font-bold text-lp-on-surface">{plan.name}</h3>
              <p className="mt-1 text-sm font-semibold text-lp-on-surface-variant">{plan.price}</p>
              <ul className="mt-4 space-y-2 text-sm text-lp-on-surface-variant">
                {plan.points.map((point) => (
                  <li key={point} className="flex gap-2">
                    <span className="mt-1.5 size-1.5 shrink-0 rounded-full bg-lp-brand" aria-hidden />
                    {point}
                  </li>
                ))}
              </ul>
              <a
                href="#clinic-form"
                className="mt-6 inline-flex w-full items-center justify-center rounded-xl bg-lp-brand px-4 py-3 text-sm font-bold text-white transition hover:bg-lp-brand/90"
              >
                Get started
              </a>
            </article>
          ))}
        </div>
      </section>
    </div>
  );
}
