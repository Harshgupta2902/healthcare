import { z } from "zod";

export const providerLeadTypeSchema = z.enum(["doctor", "clinic"]);

export const doctorLeadSchema = z.object({
  leadType: z.literal("doctor"),
  fullName: z.string().trim().min(2, "Please enter your full name").max(120),
  specialization: z.string().trim().min(2, "Please enter your specialization").max(120),
  email: z.string().trim().email("Please enter a valid work email"),
  phone: z.string().trim().min(8, "Please enter a valid phone number").max(20),
  yearsOfExperience: z.string().trim().min(1, "Please select experience"),
  city: z.string().trim().min(2, "Please enter your city").max(80),
  message: z
    .string()
    .trim()
    .min(10, "Please tell us a bit about your practice")
    .max(2000),
});

export const clinicLeadSchema = z.object({
  leadType: z.literal("clinic"),
  fullName: z.string().trim().min(2, "Please enter your name").max(120),
  organizationName: z.string().trim().min(2, "Please enter clinic or hospital name").max(160),
  email: z.string().trim().email("Please enter a valid work email"),
  phone: z.string().trim().min(8, "Please enter a valid phone number").max(20),
  doctorCount: z.string().trim().min(1, "Please select doctor count"),
  city: z.string().trim().min(2, "Please enter your city").max(80),
  message: z
    .string()
    .trim()
    .min(10, "Please tell us about your clinic needs")
    .max(2000),
});

export const providerLeadSchema = z.discriminatedUnion("leadType", [
  doctorLeadSchema,
  clinicLeadSchema,
]);

export type DoctorLeadValues = z.infer<typeof doctorLeadSchema>;
export type ClinicLeadValues = z.infer<typeof clinicLeadSchema>;
export type ProviderLeadValues = z.infer<typeof providerLeadSchema>;
