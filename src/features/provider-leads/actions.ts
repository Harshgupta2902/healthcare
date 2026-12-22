"use server";

import { headers } from "next/headers";
import { z } from "zod";
import { createClient } from "@/lib/supabase/server";
import {
  assertContactRateLimits,
  deviceHashZodField,
  getClientIpFromHeaders,
} from "@/lib/device-rate-limit";
import { providerLeadSchema } from "./schema";

const submitSchema = providerLeadSchema.and(
  z.object({
    deviceHash: deviceHashZodField,
  }),
);

export async function submitProviderLead(input: unknown) {
  const parsed = submitSchema.safeParse(input);
  if (!parsed.success) {
    return { error: parsed.error.flatten().fieldErrors };
  }

  const headerStore = await headers();
  const clientIp = getClientIpFromHeaders(headerStore);
  const rateLimit = await assertContactRateLimits({
    ip: clientIp,
    deviceHash: parsed.data.deviceHash,
    email: parsed.data.email,
  });
  if (!rateLimit.ok) {
    return { error: rateLimit.error, code: rateLimit.reason };
  }

  const supabase = await createClient();
  const base = {
    lead_type: parsed.data.leadType,
    full_name: parsed.data.fullName,
    email: parsed.data.email.trim().toLowerCase(),
    phone: parsed.data.phone,
    city: parsed.data.city,
    message: parsed.data.message,
  };

  const row =
    parsed.data.leadType === "doctor"
      ? {
          ...base,
          specialization: parsed.data.specialization,
          years_of_experience: parsed.data.yearsOfExperience,
          organization_name: null,
          doctor_count: null,
        }
      : {
          ...base,
          specialization: null,
          years_of_experience: null,
          organization_name: parsed.data.organizationName,
          doctor_count: parsed.data.doctorCount,
        };

  const { error } = await supabase.from("provider_leads").insert(row);
  if (error) {
    console.error("[submitProviderLead]", error.message);
    return { error: "Could not submit your request. Please try again later." };
  }

  return { success: true as const };
}
