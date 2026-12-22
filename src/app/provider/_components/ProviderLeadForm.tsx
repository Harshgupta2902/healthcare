"use client";

import { useState, useTransition } from "react";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { toast } from "sonner";
import { Loader2 } from "lucide-react";
import { LpButton } from "@/components/ui/lp-button";
import { LpTextField } from "@/components/ui/lp-text-field";
import { getDeviceFingerprintHash } from "@/lib/device-fingerprint";
import { submitProviderLead } from "@/features/provider-leads/actions";
import {
  clinicLeadSchema,
  doctorLeadSchema,
  type ClinicLeadValues,
  type DoctorLeadValues,
} from "@/features/provider-leads/schema";

const EXPERIENCE_OPTIONS = ["0-2", "3-5", "6-10", "11-15", "15+"] as const;
const DOCTOR_COUNT_OPTIONS = ["1-2", "3-5", "6-10", "11-20", "20+"] as const;

type Props =
  | { variant: "doctor" }
  | { variant: "clinic" };

export function ProviderLeadForm({ variant }: Props) {
  const [pending, startTransition] = useTransition();
  const [done, setDone] = useState(false);

  if (variant === "doctor") {
    return (
      <DoctorForm
        pending={pending}
        done={done}
        onPending={startTransition}
        onDone={() => setDone(true)}
      />
    );
  }

  return (
    <ClinicForm
      pending={pending}
      done={done}
      onPending={startTransition}
      onDone={() => setDone(true)}
    />
  );
}

function DoctorForm({
  pending,
  done,
  onPending,
  onDone,
}: {
  pending: boolean;
  done: boolean;
  onPending: (cb: () => void) => void;
  onDone: () => void;
}) {
  const form = useForm<DoctorLeadValues>({
    resolver: zodResolver(doctorLeadSchema),
    defaultValues: {
      leadType: "doctor",
      fullName: "",
      specialization: "",
      email: "",
      phone: "",
      yearsOfExperience: "",
      city: "",
      message: "",
    },
  });

  const onSubmit = form.handleSubmit((values) => {
    onPending(async () => {
      const deviceHash = await getDeviceFingerprintHash();
      const result = await submitProviderLead({ ...values, deviceHash });
      if ("success" in result && result.success) {
        toast.success("Request submitted. Our team will reach out soon.");
        form.reset({
          leadType: "doctor",
          fullName: "",
          specialization: "",
          email: "",
          phone: "",
          yearsOfExperience: "",
          city: "",
          message: "",
        });
        onDone();
        return;
      }
      if (typeof result.error === "string") toast.error(result.error);
      else toast.error("Please check the form and try again.");
    });
  });

  if (done) {
    return <SuccessCard />;
  }

  return (
    <form onSubmit={onSubmit} className="space-y-4">
      <FieldLabel>Full name *</FieldLabel>
      <LpTextField {...form.register("fullName")} placeholder="e.g. Dr. Anita Sharma" surface="white" rounding="xl" />
      <FieldError message={form.formState.errors.fullName?.message} />

      <FieldLabel>Specialization *</FieldLabel>
      <LpTextField
        {...form.register("specialization")}
        placeholder="e.g. General Medicine, Cardiology"
        surface="white"
        rounding="xl"
      />
      <FieldError message={form.formState.errors.specialization?.message} />

      <FieldLabel>Work email *</FieldLabel>
      <LpTextField {...form.register("email")} type="email" placeholder="doctor@email.com" surface="white" rounding="xl" />
      <FieldError message={form.formState.errors.email?.message} />

      <FieldLabel>Phone number *</FieldLabel>
      <LpTextField {...form.register("phone")} placeholder="+91 …" surface="white" rounding="xl" />
      <FieldError message={form.formState.errors.phone?.message} />

      <FieldLabel>Years of experience *</FieldLabel>
      <select
        {...form.register("yearsOfExperience")}
        className="w-full rounded-xl border border-lp-outline-variant/40 bg-white px-3 py-3 text-sm outline-none focus:border-lp-brand"
      >
        <option value="">Select experience</option>
        {EXPERIENCE_OPTIONS.map((o) => (
          <option key={o} value={o}>
            {o} years
          </option>
        ))}
      </select>
      <FieldError message={form.formState.errors.yearsOfExperience?.message} />

      <FieldLabel>City *</FieldLabel>
      <LpTextField {...form.register("city")} placeholder="e.g. Bengaluru" surface="white" rounding="xl" />
      <FieldError message={form.formState.errors.city?.message} />

      <FieldLabel>About your practice *</FieldLabel>
      <textarea
        {...form.register("message")}
        rows={4}
        placeholder="Tell us about your practice, consultation modes, or any questions…"
        className="w-full rounded-xl border border-lp-outline-variant/40 bg-white px-3 py-3 text-sm outline-none focus:border-lp-brand"
      />
      <FieldError message={form.formState.errors.message?.message} />

      <LpButton
        type="submit"
        variant="primary"
        fullWidth
        disabled={pending}
        className="justify-center rounded-xl py-3.5 font-heading font-bold normal-case tracking-normal"
      >
        {pending ? <Loader2 className="size-4 animate-spin" /> : null}
        Submit request
      </LpButton>
    </form>
  );
}

function ClinicForm({
  pending,
  done,
  onPending,
  onDone,
}: {
  pending: boolean;
  done: boolean;
  onPending: (cb: () => void) => void;
  onDone: () => void;
}) {
  const form = useForm<ClinicLeadValues>({
    resolver: zodResolver(clinicLeadSchema),
    defaultValues: {
      leadType: "clinic",
      fullName: "",
      organizationName: "",
      email: "",
      phone: "",
      doctorCount: "",
      city: "",
      message: "",
    },
  });

  const onSubmit = form.handleSubmit((values) => {
    onPending(async () => {
      const deviceHash = await getDeviceFingerprintHash();
      const result = await submitProviderLead({ ...values, deviceHash });
      if ("success" in result && result.success) {
        toast.success("Request submitted. Our team will reach out soon.");
        form.reset({
          leadType: "clinic",
          fullName: "",
          organizationName: "",
          email: "",
          phone: "",
          doctorCount: "",
          city: "",
          message: "",
        });
        onDone();
        return;
      }
      if (typeof result.error === "string") toast.error(result.error);
      else toast.error("Please check the form and try again.");
    });
  });

  if (done) {
    return <SuccessCard />;
  }

  return (
    <form onSubmit={onSubmit} className="space-y-4">
      <FieldLabel>Your name *</FieldLabel>
      <LpTextField {...form.register("fullName")} placeholder="e.g. Priya Nair" surface="white" rounding="xl" />
      <FieldError message={form.formState.errors.fullName?.message} />

      <FieldLabel>Clinic / hospital name *</FieldLabel>
      <LpTextField
        {...form.register("organizationName")}
        placeholder="e.g. City Care Clinic"
        surface="white"
        rounding="xl"
      />
      <FieldError message={form.formState.errors.organizationName?.message} />

      <FieldLabel>Work email *</FieldLabel>
      <LpTextField {...form.register("email")} type="email" placeholder="admin@clinic.com" surface="white" rounding="xl" />
      <FieldError message={form.formState.errors.email?.message} />

      <FieldLabel>Phone number *</FieldLabel>
      <LpTextField {...form.register("phone")} placeholder="+91 …" surface="white" rounding="xl" />
      <FieldError message={form.formState.errors.phone?.message} />

      <FieldLabel>Number of doctors *</FieldLabel>
      <select
        {...form.register("doctorCount")}
        className="w-full rounded-xl border border-lp-outline-variant/40 bg-white px-3 py-3 text-sm outline-none focus:border-lp-brand"
      >
        <option value="">Select range</option>
        {DOCTOR_COUNT_OPTIONS.map((o) => (
          <option key={o} value={o}>
            {o} doctors
          </option>
        ))}
      </select>
      <FieldError message={form.formState.errors.doctorCount?.message} />

      <FieldLabel>City *</FieldLabel>
      <LpTextField {...form.register("city")} placeholder="e.g. Bengaluru" surface="white" rounding="xl" />
      <FieldError message={form.formState.errors.city?.message} />

      <FieldLabel>Tell us your needs *</FieldLabel>
      <textarea
        {...form.register("message")}
        rows={4}
        placeholder="Appointments, multi-doctor scheduling, teleconsult, billing…"
        className="w-full rounded-xl border border-lp-outline-variant/40 bg-white px-3 py-3 text-sm outline-none focus:border-lp-brand"
      />
      <FieldError message={form.formState.errors.message?.message} />

      <LpButton
        type="submit"
        variant="primary"
        fullWidth
        disabled={pending}
        className="justify-center rounded-xl py-3.5 font-heading font-bold normal-case tracking-normal"
      >
        {pending ? <Loader2 className="size-4 animate-spin" /> : null}
        Submit request
      </LpButton>
    </form>
  );
}

function SuccessCard() {
  return (
    <div className="rounded-xl border border-emerald-200 bg-emerald-50 px-4 py-6 text-center">
      <p className="font-heading text-lg font-bold text-emerald-900">Thanks — we received your request</p>
      <p className="mt-2 text-sm text-emerald-800/80">
        Our partnerships team will contact you shortly.
      </p>
    </div>
  );
}

function FieldLabel({ children }: { children: React.ReactNode }) {
  return <label className="block text-sm font-semibold text-lp-on-surface">{children}</label>;
}

function FieldError({ message }: { message?: string }) {
  if (!message) return null;
  return <p className="-mt-2 text-xs font-medium text-red-600">{message}</p>;
}
