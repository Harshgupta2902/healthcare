"use client";

import { useMemo, useState } from "react";
import Image from "next/image";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  ArrowRight,
  GraduationCap,
  IndianRupee,
  MapPin,
  ShieldCheck,
  Video,
} from "lucide-react";
import { cn } from "@/lib/utils";
import { LpButton } from "@/components/ui/lp-button";
import { buildBookConsultationHref } from "@/lib/consultant-booking-ref";
import { ensureAuthenticated } from "@/features/auth/open-auth-modal";

const TABS = [
  { id: "about", label: "About" },
  { id: "services", label: "Procedures & Services" },
  { id: "experience", label: "Experience" },
  { id: "achievements", label: "Achievements" },
] as const;

type TabId = (typeof TABS)[number]["id"];

const DAY_LABELS = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"] as const;

function formatFee(fee?: number | null) {
  return `₹${((fee || 0) / 100).toLocaleString()}`;
}

export default function ConsultantDetailClient({ prof }: { prof: any }) {
  const router = useRouter();
  const [tab, setTab] = useState<TabId>("about");
  const bookConsultationPath = buildBookConsultationHref(prof.id);
  const displayName = prof.displayName ?? prof.name ?? "Consultant";
  const location = prof.city?.trim() || "Online consultation";
  const qualifications = Array.isArray(prof.qualifications) ? prof.qualifications : [];
  const availability = Array.isArray(prof.availability) ? prof.availability : [];

  const aboutText =
    prof.bio?.trim() ||
    `${displayName} is a trusted ${prof.specialization || "healthcare professional"} available through Protealth for secure, patient-focused consultation support.`;

  const services = useMemo(() => {
    const base = [prof.specialization, "Video consultation", "Follow-up care"].filter(Boolean) as string[];
    return Array.from(new Set(base));
  }, [prof.specialization]);

  const handleBookAppointment = () => {
    void (async () => {
      const isAuthenticated = await ensureAuthenticated({
        view: "login",
        redirect: bookConsultationPath,
      });
      if (!isAuthenticated) return;
      router.push(bookConsultationPath);
    })();
  };

  return (
    <div className="min-h-0 bg-[#f4f7fb] pb-28 font-sans text-lp-on-surface lg:pb-16">
      <div className="border-b border-lp-outline-variant/30 bg-white">
        <div className="mx-auto max-w-7xl px-4 py-4 md:px-8">
          <nav aria-label="Breadcrumb" className="mb-5 text-sm text-lp-on-surface-variant">
            <ol className="flex flex-wrap items-center gap-1.5">
              <li>
                <Link href="/" className="hover:text-lp-brand">
                  Home
                </Link>
              </li>
              <li aria-hidden>/</li>
              <li>
                <Link href="/consultants" className="hover:text-lp-brand">
                  Doctors
                </Link>
              </li>
              <li aria-hidden>/</li>
              <li className="font-semibold text-lp-on-surface">{displayName}</li>
            </ol>
          </nav>

          <div className="flex flex-col gap-5 sm:flex-row sm:items-start">
            <div className="relative size-28 shrink-0 overflow-hidden rounded-2xl bg-lp-surface-container sm:size-32">
              {prof.profilePhotoUrl ? (
                <Image
                  src={prof.profilePhotoUrl}
                  alt={displayName}
                  fill
                  priority
                  sizes="128px"
                  className="object-cover"
                />
              ) : (
                <div className="flex h-full w-full items-center justify-center bg-gradient-to-br from-lp-surface-container-high to-lp-surface-container">
                  <span className="font-heading text-3xl font-bold text-lp-brand/40">
                    {displayName.slice(0, 2).toUpperCase()}
                  </span>
                </div>
              )}
            </div>

            <div className="min-w-0 flex-1">
              <div className="mb-1 flex flex-wrap items-center gap-2">
                <h1 className="font-heading text-2xl font-bold tracking-tight text-lp-cta-bg sm:text-3xl">
                  {displayName}
                </h1>
                {prof.isVerified ? (
                  <ShieldCheck className="size-5 text-lp-brand" aria-label="Verified" />
                ) : null}
              </div>
              <p className="text-sm font-medium text-lp-on-surface-variant">
                <Link
                  href={`/consultants?specialty=${encodeURIComponent(prof.specialization || "")}`}
                  className="text-lp-brand hover:underline"
                >
                  {prof.specialization || "Healthcare professional"}
                </Link>
              </p>
              <div className="mt-3 flex flex-wrap gap-x-4 gap-y-1 text-sm text-lp-on-surface-variant">
                <span>{prof.yearsOfExperience ?? 0}+ years experience</span>
                <span className="inline-flex items-center gap-1">
                  <MapPin className="size-3.5" aria-hidden />
                  {location}
                </span>
                {qualifications[0]?.degree ? <span>{qualifications[0].degree}</span> : null}
              </div>
            </div>
          </div>

          <div className="mt-6 flex gap-1 overflow-x-auto border-b border-lp-outline-variant/30">
            {TABS.map((t) => (
              <button
                key={t.id}
                type="button"
                onClick={() => setTab(t.id)}
                className={cn(
                  "shrink-0 border-b-2 px-4 py-3 text-sm font-semibold transition",
                  tab === t.id
                    ? "border-lp-brand text-lp-brand"
                    : "border-transparent text-lp-on-surface-variant hover:text-lp-on-surface",
                )}
              >
                {t.label}
              </button>
            ))}
          </div>
        </div>
      </div>

      <main className="mx-auto grid max-w-7xl grid-cols-1 gap-6 px-4 py-6 md:px-8 lg:grid-cols-[minmax(0,1fr)_340px]">
        <section className="space-y-6">
          {tab === "about" && (
            <>
              <div className="rounded-2xl border border-lp-outline-variant/30 bg-white p-6 shadow-sm">
                <p className="leading-relaxed text-lp-on-surface-variant">{aboutText}</p>
              </div>

              <div className="rounded-2xl border border-lp-outline-variant/30 bg-white p-6 shadow-sm">
                <h2 className="mb-4 font-heading text-lg font-bold text-lp-on-surface">Clinic locations</h2>
                <div className="rounded-xl border border-lp-brand/30 bg-lp-brand/5 p-4">
                  <p className="font-heading font-bold text-lp-on-surface">Protealth video care</p>
                  <p className="mt-1 text-sm text-lp-on-surface-variant">{location}</p>
                  <p className="mt-3 text-sm font-semibold text-lp-on-surface">
                    Online consult: {formatFee(prof.consultationFee)}
                  </p>
                </div>
              </div>

              <div className="rounded-2xl border border-lp-outline-variant/30 bg-white p-6 shadow-sm">
                <h2 className="mb-4 font-heading text-lg font-bold text-lp-on-surface">Education</h2>
                {qualifications.length > 0 ? (
                  <ul className="space-y-3">
                    {qualifications.map((q: any, idx: number) => (
                      <li
                        key={`${q.degree}-${idx}`}
                        className="flex gap-3 rounded-xl border border-lp-outline-variant/25 p-3"
                      >
                        <div className="flex size-10 shrink-0 items-center justify-center rounded-lg bg-lp-surface-container text-lp-brand">
                          <GraduationCap className="size-5" aria-hidden />
                        </div>
                        <div>
                          <p className="font-heading font-semibold text-lp-on-surface">
                            {q.degree || "Qualification"}
                          </p>
                          <p className="text-sm text-lp-on-surface-variant">
                            {q.institution || "—"}
                            {q.year != null ? ` · ${q.year}` : ""}
                          </p>
                        </div>
                      </li>
                    ))}
                  </ul>
                ) : (
                  <p className="text-sm text-lp-on-surface-variant">No education details listed yet.</p>
                )}
              </div>
            </>
          )}

          {tab === "services" && (
            <div className="rounded-2xl border border-lp-outline-variant/30 bg-white p-6 shadow-sm">
              <h2 className="mb-4 font-heading text-lg font-bold text-lp-on-surface">Services</h2>
              <div className="flex flex-wrap gap-2">
                {services.map((s) => (
                  <span
                    key={s}
                    className="rounded-full border border-lp-outline-variant/40 bg-lp-surface-container-low px-3 py-1.5 text-sm font-medium text-lp-on-surface"
                  >
                    {s}
                  </span>
                ))}
              </div>
            </div>
          )}

          {tab === "experience" && (
            <div className="rounded-2xl border border-lp-outline-variant/30 bg-white p-6 shadow-sm">
              <h2 className="mb-4 font-heading text-lg font-bold text-lp-on-surface">Experience</h2>
              <p className="text-sm text-lp-on-surface-variant">
                {prof.yearsOfExperience ?? 0}+ years of clinical practice
                {prof.specialization ? ` in ${prof.specialization}` : ""}.
              </p>
              {availability.length > 0 ? (
                <div className="mt-5 grid grid-cols-2 gap-3 sm:grid-cols-3">
                  {availability.map((slot: any, idx: number) => (
                    <div
                      key={`${slot.day_of_week}-${idx}`}
                      className="rounded-xl border border-lp-outline-variant/30 bg-lp-surface-container-low/60 p-3 text-center"
                    >
                      <p className="text-xs font-bold text-lp-brand">
                        {DAY_LABELS[slot.day_of_week] ?? "—"}
                      </p>
                      <p className="mt-1 text-sm font-semibold text-lp-on-surface">
                        {slot.start_time} – {slot.end_time}
                      </p>
                    </div>
                  ))}
                </div>
              ) : (
                <p className="mt-4 text-sm text-lp-on-surface-variant">
                  Weekly hours are published when you start booking.
                </p>
              )}
            </div>
          )}

          {tab === "achievements" && (
            <div className="rounded-2xl border border-lp-outline-variant/30 bg-white p-6 shadow-sm">
              <h2 className="mb-2 font-heading text-lg font-bold text-lp-on-surface">Awards</h2>
              <p className="mb-6 text-sm text-lp-on-surface-variant">No awards listed.</p>
              <h2 className="mb-2 font-heading text-lg font-bold text-lp-on-surface">Memberships</h2>
              <p className="text-sm text-lp-on-surface-variant">No memberships listed.</p>
            </div>
          )}
        </section>

        <aside className="lg:sticky lg:top-24 lg:self-start">
          <div className="rounded-2xl border border-lp-outline-variant/30 bg-white p-5 shadow-sm">
            <p className="mb-1 text-xs font-semibold uppercase tracking-wide text-lp-on-surface-variant">
              Appointment
            </p>
            <div className="mb-4 flex items-start gap-3 rounded-xl border border-lp-outline-variant/30 bg-lp-surface-container-low/50 p-3">
              <div className="flex size-10 shrink-0 items-center justify-center rounded-lg bg-lp-brand/10 text-lp-brand">
                <Video className="size-5" aria-hidden />
              </div>
              <div className="min-w-0 flex-1">
                <p className="font-heading text-sm font-bold text-lp-on-surface">Video consultation</p>
                <p className="text-xs text-lp-on-surface-variant">Secure online visit</p>
              </div>
              <p className="shrink-0 font-heading text-sm font-bold text-lp-on-surface">
                {formatFee(prof.consultationFee)}
              </p>
            </div>

            {availability.length > 0 ? (
              <div className="mb-4">
                <p className="mb-2 text-xs font-semibold text-lp-on-surface-variant">Typical weekly hours</p>
                <ul className="space-y-1.5 text-sm text-lp-on-surface">
                  {availability.slice(0, 4).map((slot: any, idx: number) => (
                    <li key={`aside-${slot.day_of_week}-${idx}`} className="flex justify-between gap-2">
                      <span>{DAY_LABELS[slot.day_of_week] ?? "—"}</span>
                      <span className="tabular-nums text-lp-on-surface-variant">
                        {slot.start_time}–{slot.end_time}
                      </span>
                    </li>
                  ))}
                </ul>
              </div>
            ) : null}

            <LpButton
              type="button"
              variant="primary"
              fullWidth
              className="justify-center rounded-xl py-3.5 font-heading text-base font-bold normal-case tracking-normal"
              onClick={handleBookAppointment}
            >
              Book appointment
              <ArrowRight className="size-5 shrink-0" aria-hidden />
            </LpButton>
            <p className="mt-3 text-center text-xs text-lp-on-surface-variant">
              You’ll pick a date and time on the next step.
            </p>
          </div>
        </aside>
      </main>

      <div className="fixed inset-x-0 bottom-0 z-50 border-t border-lp-outline-variant/40 bg-white/95 px-4 py-3 shadow-[0_-8px_24px_rgba(11,28,48,0.08)] backdrop-blur-md lg:hidden">
        <div className="mx-auto flex max-w-lg items-center gap-3">
          <div className="min-w-0 flex-1">
            <p className="text-[10px] font-semibold uppercase tracking-wider text-lp-on-surface-variant">
              Consultation fee
            </p>
            <p className="flex items-center gap-0.5 font-heading text-lg font-bold text-lp-on-surface">
              <IndianRupee className="size-4 shrink-0" aria-hidden />
              {((prof.consultationFee || 0) / 100).toLocaleString()}
            </p>
          </div>
          <LpButton
            type="button"
            variant="primary"
            className="shrink-0 rounded-xl px-5 py-3 font-heading text-sm font-bold normal-case tracking-normal"
            onClick={handleBookAppointment}
          >
            Book
            <ArrowRight className="size-4 shrink-0" aria-hidden />
          </LpButton>
        </div>
      </div>
    </div>
  );
}
