import type { Metadata } from "next";
import Link from "next/link";
import { CalendarDays, ShieldCheck, Users } from "lucide-react";
import { buildPageMetadata } from "@/lib/seo/page-metadata";
import { ProviderLeadForm } from "./_components/ProviderLeadForm";

export const metadata: Metadata = buildPageMetadata({
  title: "For doctors — grow your practice",
  description:
    "Join Protealth as a doctor: get discovered by patients, manage online appointments, and deliver trusted video care.",
  pathname: "/provider",
  keywords: ["join as doctor", "healthcare provider", "teleconsultation", "Protealth for doctors"],
});

const highlights = [
  { icon: Users, title: "Get discovered", desc: "Reach more patients" },
  { icon: CalendarDays, title: "Manage slots", desc: "Online booking" },
  { icon: ShieldCheck, title: "Build trust", desc: "Verified profile" },
];

const features = [
  {
    title: "Online appointment booking",
    desc: "Let patients discover you and book available slots with confirmations and reminders.",
  },
  {
    title: "Video consultations",
    desc: "Offer secure online visits from anywhere with scheduling that fits your practice.",
  },
  {
    title: "Digital patient records",
    desc: "Keep visit notes, prescriptions, and history organised in one place.",
  },
  {
    title: "Smart schedule management",
    desc: "Publish weekly availability and keep your consultation calendar under control.",
  },
];

const faqs = [
  {
    q: "Who can join Protealth as a doctor?",
    a: "Licensed physicians, specialists, and consultants who want online discovery and appointment booking.",
  },
  {
    q: "How do patients book with me?",
    a: "Patients find your profile in the consultants directory, pick a slot, and complete booking through Protealth.",
  },
  {
    q: "What support do you provide?",
    a: "Our partnerships team helps with onboarding, profile setup, and day-to-day platform questions.",
  },
];

export default function ProviderDoctorsPage() {
  return (
    <div className="min-h-0 bg-[#f4f7fb] font-sans text-lp-on-surface">
      <section className="relative overflow-hidden bg-[#0b1c30]">
        <div
          className="absolute inset-0 bg-cover bg-center opacity-40"
          style={{
            backgroundImage:
              "url(https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=1600&q=80)",
          }}
          aria-hidden
        />
        <div className="absolute inset-0 bg-gradient-to-r from-[#0b1c30] via-[#0b1c30]/90 to-[#0b1c30]/55" aria-hidden />

        <div className="relative mx-auto grid max-w-7xl gap-8 px-4 py-14 md:grid-cols-2 md:px-8 md:py-20">
          <div className="text-white">
            <h1 className="font-heading text-3xl font-bold leading-tight tracking-tight md:text-5xl">
              Grow your practice with Protealth
            </h1>
            <p className="mt-4 max-w-xl text-base text-white/85 md:text-lg">
              Join India’s healthcare platform. Get discovered by patients, manage online appointments, and deliver
              trusted care from your clinic or independent practice.
            </p>
            <div className="mt-6 flex flex-wrap gap-3">
              <a
                href="#join-form"
                className="rounded-xl bg-white px-5 py-3 text-sm font-bold text-lp-brand transition hover:bg-white/95"
              >
                Get started with Protealth
              </a>
              <Link
                href="/provider/clinics"
                className="rounded-xl border border-white/40 bg-white/10 px-5 py-3 text-sm font-bold text-white backdrop-blur transition hover:bg-white/15"
              >
                For clinics
              </Link>
            </div>
            <div className="mt-8 flex flex-wrap gap-2">
              {highlights.map((h) => (
                <div
                  key={h.title}
                  className="inline-flex items-center gap-2 rounded-full border border-white/20 bg-white/10 px-3 py-2 text-sm backdrop-blur"
                >
                  <h.icon className="size-4 text-white" aria-hidden />
                  <span className="font-semibold">{h.title}</span>
                  <span className="text-white/70">{h.desc}</span>
                </div>
              ))}
            </div>
          </div>

          <div id="join-form" className="rounded-2xl border border-white/20 bg-white p-6 shadow-xl md:p-8">
            <p className="mb-1 inline-flex rounded-full bg-lp-brand/10 px-2.5 py-1 text-xs font-bold uppercase tracking-wide text-lp-brand">
              Join Protealth
            </p>
            <h2 className="font-heading text-2xl font-bold text-lp-cta-bg">Grow your practice</h2>
            <p className="mb-5 mt-1 text-sm text-lp-on-surface-variant">
              Share your details and our team will help you get started.
            </p>
            <ProviderLeadForm variant="doctor" />
          </div>
        </div>
      </section>

      <section className="mx-auto max-w-7xl px-4 py-14 md:px-8">
        <h2 className="font-heading text-3xl font-bold tracking-tight text-lp-cta-bg md:text-4xl">
          Everything your practice needs
        </h2>
        <p className="mt-3 max-w-2xl text-lp-on-surface-variant">
          From patient discovery to scheduling and video care — tools to build a more connected practice.
        </p>
        <div className="mt-8 grid gap-4 sm:grid-cols-2">
          {features.map((f) => (
            <article
              key={f.title}
              className="rounded-2xl border border-lp-outline-variant/30 bg-white p-6 shadow-sm"
            >
              <h3 className="font-heading text-lg font-bold text-lp-on-surface">{f.title}</h3>
              <p className="mt-2 text-sm leading-relaxed text-lp-on-surface-variant">{f.desc}</p>
            </article>
          ))}
        </div>
      </section>

      <section className="border-t border-lp-outline-variant/30 bg-white">
        <div className="mx-auto max-w-7xl px-4 py-14 md:px-8">
          <h2 className="font-heading text-3xl font-bold text-lp-cta-bg">Got questions?</h2>
          <p className="mt-2 text-lp-on-surface-variant">
            Common questions from doctors joining the Protealth network.
          </p>
          <div className="mt-8 space-y-3">
            {faqs.map((item) => (
              <details
                key={item.q}
                className="group rounded-2xl border border-lp-outline-variant/30 bg-[#f4f7fb] p-5 open:bg-white open:shadow-sm"
              >
                <summary className="cursor-pointer list-none font-heading font-bold text-lp-on-surface marker:content-none">
                  {item.q}
                </summary>
                <p className="mt-3 text-sm leading-relaxed text-lp-on-surface-variant">{item.a}</p>
              </details>
            ))}
          </div>
        </div>
      </section>
    </div>
  );
}
