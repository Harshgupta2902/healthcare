"use client";

import { useMemo, useState } from "react";
import {
  Search,
  MapPin,
  LayoutGrid,
  List,
  SlidersHorizontal,
  ShieldCheck,
  IndianRupee,
} from "lucide-react";
import { AnimatePresence, motion } from "framer-motion";
import Link from "next/link";
import Image from "next/image";
import { useRouter, useSearchParams } from "next/navigation";
import { cn } from "@/lib/utils";
import { LpButton } from "@/components/ui/lp-button";
import { SPECIALTIES, specialtyLabel } from "@/lib/specialties";

interface ConsultantsContentProps {
  initialProfessionals: any[];
}

type ViewMode = "grid" | "list";

const FEE_BUCKETS = [
  { id: "0-499", label: "₹0 — ₹499", min: 0, max: 499 },
  { id: "500-999", label: "₹500 — ₹999", min: 500, max: 999 },
  { id: "1000-1499", label: "₹1000 — ₹1499", min: 1000, max: 1499 },
  { id: "1500+", label: "₹1500+", min: 1500, max: Infinity },
] as const;

const EXP_BUCKETS = [
  { id: "0-5", label: "0 – 5 years", min: 0, max: 5 },
  { id: "5-10", label: "5 – 10 years", min: 5, max: 10 },
  { id: "10-15", label: "10 – 15 years", min: 10, max: 15 },
  { id: "15+", label: "15+ years", min: 15, max: Infinity },
] as const;

type FeeBucketId = (typeof FEE_BUCKETS)[number]["id"];
type ExpBucketId = (typeof EXP_BUCKETS)[number]["id"];

function parseSpecialtyParam(raw: string | null): string[] {
  if (!raw || raw === "all") return [];
  return raw
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean);
}

function toggleInList<T extends string>(list: T[], value: T): T[] {
  return list.includes(value) ? list.filter((v) => v !== value) : [...list, value];
}

export default function ConsultantsContent({ initialProfessionals }: ConsultantsContentProps) {
  const router = useRouter();
  const searchParams = useSearchParams();

  const [viewMode, setViewMode] = useState<ViewMode>("grid");
  const [filtersOpen, setFiltersOpen] = useState(false);
  const [selectedFees, setSelectedFees] = useState<FeeBucketId[]>([]);
  const [selectedExps, setSelectedExps] = useState<ExpBucketId[]>([]);
  const [selectedSpecialties, setSelectedSpecialties] = useState<string[]>(() =>
    parseSpecialtyParam(searchParams.get("specialty")),
  );
  const [localQuery, setLocalQuery] = useState(searchParams.get("q") || "");

  const currentCity = searchParams.get("city") || "all";

  const updateQuery = (updates: Record<string, string | null>) => {
    const params = new URLSearchParams(searchParams.toString());
    Object.entries(updates).forEach(([key, val]) => {
      if (val === null || val === "all" || val === "") params.delete(key);
      else params.set(key, val);
    });
    const qs = params.toString();
    router.push(qs ? `?${qs}` : "/consultants", { scroll: false });
  };

  const toggleSpecialty = (name: string) => {
    const next = toggleInList(selectedSpecialties, name);
    setSelectedSpecialties(next);
    updateQuery({ specialty: next.length ? next.join(",") : null });
  };

  const cities = useMemo(() => {
    const set = new Set(initialProfessionals.map((p) => p.city).filter(Boolean) as string[]);
    return Array.from(set).sort((a, b) => a.localeCompare(b));
  }, [initialProfessionals]);

  const specialtyCounts = useMemo(() => {
    const map = new Map<string, number>();
    for (const p of initialProfessionals) {
      const key = (p.specialization || "").trim();
      if (!key) continue;
      map.set(key, (map.get(key) || 0) + 1);
    }
    return Array.from(map.entries()).sort((a, b) => b[1] - a[1]);
  }, [initialProfessionals]);

  const filteredProfessionals = useMemo(() => {
    const q = localQuery.trim().toLowerCase();
    const specialtySet = new Set(selectedSpecialties.map((s) => s.toLowerCase()));
    const feeBuckets = FEE_BUCKETS.filter((b) => selectedFees.includes(b.id));
    const expBuckets = EXP_BUCKETS.filter((b) => selectedExps.includes(b.id));

    return initialProfessionals.filter((p) => {
      const matchesCity = currentCity === "all" || p.city === currentCity;
      const spec = (p.specialization || "").toLowerCase();
      const matchesSpecialty =
        specialtySet.size === 0 ||
        [...specialtySet].some((s) => spec === s || spec.includes(s));
      const feeRupee = (p.consultationFee || 0) / 100;
      const years = p.yearsOfExperience ?? 0;
      const matchesFee =
        feeBuckets.length === 0 || feeBuckets.some((b) => feeRupee >= b.min && feeRupee <= b.max);
      const matchesExp =
        expBuckets.length === 0 || expBuckets.some((b) => years >= b.min && years <= b.max);
      const hay = `${p.displayName ?? ""} ${p.name ?? ""} ${p.specialization ?? ""} ${p.qualificationSummary ?? ""}`.toLowerCase();
      const matchesQ = !q || hay.includes(q);
      return matchesCity && matchesSpecialty && matchesFee && matchesExp && matchesQ;
    });
  }, [initialProfessionals, currentCity, selectedSpecialties, selectedFees, selectedExps, localQuery]);

  const locationLabel =
    currentCity === "all" ? "your area" : currentCity;

  const submitSearch = (e: React.FormEvent) => {
    e.preventDefault();
    updateQuery({ q: localQuery.trim() || null });
  };

  return (
    <div className="min-h-0 bg-[#f4f7fb] pb-16 font-sans text-lp-on-surface">
      <div className="mx-auto max-w-7xl px-4 pt-6 md:px-8">
        <nav aria-label="Breadcrumb" className="mb-5 text-sm text-lp-on-surface-variant">
          <ol className="flex flex-wrap items-center gap-1.5">
            <li>
              <Link href="/" className="hover:text-lp-brand">
                Home
              </Link>
            </li>
            <li aria-hidden className="text-lp-outline-variant">
              /
            </li>
            <li className="font-semibold text-lp-on-surface">Doctors</li>
          </ol>
        </nav>

        <form
          onSubmit={submitSearch}
          className="mb-8 flex flex-col gap-3 rounded-full border border-lp-outline-variant/40 bg-white p-1.5 shadow-sm sm:flex-row sm:items-center"
        >
          <div className="flex min-w-0 flex-1 items-center gap-2 px-3">
            <Search className="size-4 shrink-0 text-lp-on-surface-variant" aria-hidden />
            <input
              type="search"
              value={localQuery}
              onChange={(e) => setLocalQuery(e.target.value)}
              placeholder="Search by name or specialty"
              className="min-w-0 flex-1 border-0 bg-transparent py-2.5 text-sm outline-none placeholder:text-lp-on-surface-variant"
              aria-label="Search doctors"
            />
          </div>
          <div className="hidden h-8 w-px bg-lp-outline-variant/40 sm:block" aria-hidden />
          <div className="flex items-center gap-2 px-3 sm:min-w-[180px]">
            <MapPin className="size-4 shrink-0 text-lp-brand" aria-hidden />
            <select
              value={currentCity}
              onChange={(e) => updateQuery({ city: e.target.value })}
              className="w-full border-0 bg-transparent py-2.5 text-sm font-medium outline-none"
              aria-label="City"
            >
              <option value="all">All cities</option>
              {cities.map((c) => (
                <option key={c} value={c}>
                  {c}
                </option>
              ))}
            </select>
          </div>
          <button
            type="submit"
            className="flex size-11 shrink-0 items-center justify-center rounded-full bg-lp-brand text-white transition hover:bg-lp-brand/90 sm:ml-1"
            aria-label="Search"
          >
            <Search className="size-4" />
          </button>
        </form>

        <div className="mb-5 flex flex-wrap items-center justify-between gap-3">
          <h1 className="font-heading text-2xl font-bold tracking-tight text-lp-cta-bg md:text-3xl">
            <span className="tabular-nums">{filteredProfessionals.length}</span>{" "}
            {filteredProfessionals.length === 1 ? "doctor" : "doctors"} available
            {currentCity !== "all" ? ` in ${locationLabel}` : ""}
          </h1>
          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setFiltersOpen((v) => !v)}
              className={cn(
                "inline-flex items-center gap-2 rounded-full border px-3 py-2 text-sm font-semibold transition lg:hidden",
                filtersOpen
                  ? "border-lp-brand bg-lp-brand/10 text-lp-brand"
                  : "border-lp-outline-variant/50 bg-white text-lp-on-surface",
              )}
            >
              <SlidersHorizontal className="size-4" />
              Filters
            </button>
            <div className="inline-flex rounded-full border border-lp-outline-variant/40 bg-white p-1">
              <button
                type="button"
                aria-label="Card view"
                onClick={() => setViewMode("grid")}
                className={cn(
                  "rounded-full p-2 transition",
                  viewMode === "grid" ? "bg-lp-brand text-white" : "text-lp-on-surface-variant",
                )}
              >
                <LayoutGrid className="size-4" />
              </button>
              <button
                type="button"
                aria-label="List view"
                onClick={() => setViewMode("list")}
                className={cn(
                  "rounded-full p-2 transition",
                  viewMode === "list" ? "bg-lp-brand text-white" : "text-lp-on-surface-variant",
                )}
              >
                <List className="size-4" />
              </button>
            </div>
          </div>
        </div>

        <div className="grid grid-cols-1 gap-6 lg:grid-cols-[220px_minmax(0,1fr)]">
          <aside
            className={cn(
              "space-y-4 rounded-2xl border border-lp-outline-variant/30 bg-white p-4 shadow-sm lg:sticky lg:top-24 lg:max-h-[calc(100dvh-6.5rem)] lg:self-start lg:overflow-y-auto",
              filtersOpen ? "block" : "hidden lg:block",
            )}
          >
            <FilterGroup title="Specialization">
              {specialtyCounts.map(([name, count]) => (
                <FilterCheckbox
                  key={name}
                  checked={selectedSpecialties.some((s) => s.toLowerCase() === name.toLowerCase())}
                  onChange={() => toggleSpecialty(name)}
                  label={name}
                  count={count}
                />
              ))}
              {specialtyCounts.length === 0 &&
                SPECIALTIES.slice(0, 8).map((s) => (
                  <FilterCheckbox
                    key={s}
                    checked={selectedSpecialties.includes(s)}
                    onChange={() => toggleSpecialty(s)}
                    label={specialtyLabel(s)}
                  />
                ))}
            </FilterGroup>

            <FilterGroup title="Experience">
              {EXP_BUCKETS.map((b) => (
                <FilterCheckbox
                  key={b.id}
                  checked={selectedExps.includes(b.id)}
                  onChange={() => setSelectedExps((prev) => toggleInList(prev, b.id))}
                  label={b.label}
                />
              ))}
            </FilterGroup>

            <FilterGroup title="Fee Range">
              {FEE_BUCKETS.map((b) => (
                <FilterCheckbox
                  key={b.id}
                  checked={selectedFees.includes(b.id)}
                  onChange={() => setSelectedFees((prev) => toggleInList(prev, b.id))}
                  label={b.label}
                />
              ))}
            </FilterGroup>
          </aside>

          <div>
            <AnimatePresence mode="popLayout">
              {filteredProfessionals.length > 0 ? (
                <div
                  className={cn(
                    "grid gap-5",
                    viewMode === "grid" ? "grid-cols-1 sm:grid-cols-2 xl:grid-cols-3" : "grid-cols-1",
                  )}
                >
                  {filteredProfessionals.map((prof, idx) => (
                    <DoctorCard key={prof.id} prof={prof} index={idx} viewMode={viewMode} />
                  ))}
                </div>
              ) : (
                <motion.div
                  initial={{ opacity: 0, y: 12 }}
                  animate={{ opacity: 1, y: 0 }}
                  className="rounded-2xl border border-dashed border-lp-outline-variant/50 bg-white py-20 text-center"
                >
                  <Search className="mx-auto mb-4 size-10 text-lp-outline-variant" aria-hidden />
                  <h2 className="mb-2 font-heading text-xl font-bold text-lp-cta-bg">No doctors found</h2>
                  <p className="mb-6 text-sm text-lp-on-surface-variant">
                    Try another search, city, or filter.
                  </p>
                  <LpButton
                    type="button"
                    variant="ghost"
                    onClick={() => {
                      setLocalQuery("");
                      setSelectedFees([]);
                      setSelectedExps([]);
                      setSelectedSpecialties([]);
                      updateQuery({ q: null, specialty: null, city: "all" });
                    }}
                  >
                    Reset filters
                  </LpButton>
                </motion.div>
              )}
            </AnimatePresence>
          </div>
        </div>
      </div>
    </div>
  );
}

function FilterGroup({ title, children }: { title: string; children: React.ReactNode }) {
  return (
    <div>
      <h3 className="mb-1.5 font-heading text-[13px] font-bold text-lp-on-surface">{title}</h3>
      <div className="flex flex-col">{children}</div>
    </div>
  );
}

function FilterCheckbox({
  checked,
  onChange,
  label,
  count,
}: {
  checked: boolean;
  onChange: () => void;
  label: string;
  count?: number;
}) {
  return (
    <label className="flex cursor-pointer items-center gap-2 py-1 text-[13px] leading-tight text-lp-on-surface transition hover:text-lp-brand">
      <input
        type="checkbox"
        checked={checked}
        onChange={onChange}
        className="size-3.5 shrink-0 rounded-[3px] border border-lp-outline-variant/70 text-lp-brand accent-lp-brand focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-1 focus-visible:outline-lp-brand"
      />
      <span className="min-w-0 flex-1 truncate">{label}</span>
      {typeof count === "number" ? (
        <span className="shrink-0 tabular-nums text-lp-on-surface-variant">({count})</span>
      ) : null}
    </label>
  );
}

function DoctorCard({
  prof,
  index,
  viewMode,
}: {
  prof: any;
  index: number;
  viewMode: ViewMode;
}) {
  const fee = ((prof.consultationFee || 0) / 100).toLocaleString();
  const isList = viewMode === "list";

  return (
    <motion.article
      layout
      initial={{ opacity: 0, y: 10 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: 10 }}
      transition={{ duration: 0.3, delay: index * 0.03 }}
    >
      <Link
        href={`/consultants/${prof.id}`}
        className={cn(
          "group block overflow-hidden rounded-2xl border border-lp-outline-variant/30 bg-white shadow-sm transition hover:-translate-y-0.5 hover:shadow-md",
          isList && "sm:flex",
        )}
      >
        <div
          className={cn(
            "relative bg-lp-surface-container",
            isList ? "aspect-[4/3] w-full sm:aspect-auto sm:h-auto sm:w-44 sm:shrink-0" : "aspect-[4/3] w-full",
          )}
        >
          {prof.profilePhotoUrl ? (
            <Image
              src={prof.profilePhotoUrl}
              alt={prof.displayName ?? prof.name}
              fill
              sizes={isList ? "176px" : "(max-width:768px) 100vw, 33vw"}
              className="object-cover transition duration-500 group-hover:scale-[1.03]"
            />
          ) : (
            <div className="flex h-full min-h-[140px] w-full items-center justify-center bg-gradient-to-br from-lp-surface-container-high to-lp-surface-container">
              <span className="font-heading text-2xl font-bold text-lp-brand/40">
                {(prof.name || "DR").slice(0, 2).toUpperCase()}
              </span>
            </div>
          )}
        </div>

        <div className={cn("flex flex-1 flex-col p-4", isList && "sm:justify-center")}>
          <h3 className="flex items-center gap-1.5 font-heading text-lg font-bold text-lp-on-surface">
            <span className="truncate">{prof.displayName ?? prof.name}</span>
            {prof.isVerified ? (
              <ShieldCheck className="size-4 shrink-0 text-lp-brand" aria-label="Verified" />
            ) : null}
          </h3>
          <p className="mt-0.5 text-sm text-lp-on-surface-variant">{prof.specialization}</p>
          {prof.qualificationSummary ? (
            <p className="mt-1 line-clamp-1 text-xs text-lp-on-surface-variant/80">
              {prof.qualificationSummary}
            </p>
          ) : null}
          <div className="mt-3 flex flex-wrap items-center gap-x-3 gap-y-1 text-xs text-lp-on-surface-variant">
            <span>{prof.yearsOfExperience ?? 0}+ years</span>
            {prof.city ? (
              <span className="inline-flex items-center gap-1">
                <MapPin className="size-3" aria-hidden />
                {prof.city}
              </span>
            ) : null}
          </div>
          <div className="mt-4 flex items-center justify-between border-t border-lp-outline-variant/25 pt-3">
            <p className="text-sm text-lp-on-surface-variant">
              Consultation fee{" "}
              <span className="inline-flex items-center font-heading font-bold text-lp-on-surface">
                <IndianRupee className="size-3.5" aria-hidden />
                {fee}
              </span>
            </p>
            <span className="text-sm font-semibold text-lp-brand group-hover:underline">View</span>
          </div>
        </div>
      </Link>
    </motion.article>
  );
}
