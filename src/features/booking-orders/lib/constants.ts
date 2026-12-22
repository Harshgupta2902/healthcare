export const BOOKING_ORDER_EXPIRY_MINUTES = Number(
  process.env.BOOKING_ORDER_EXPIRY_MINUTES ?? "10",
);

export type PaymentProviderName = "mock" | "razorpay";

const configuredProvider = process.env.PAYMENT_PROVIDER?.trim().toLowerCase();

function resolvePaymentProvider(): PaymentProviderName {
  if (configuredProvider === "razorpay") return "razorpay";
  if (configuredProvider === "mock") return "mock";
  // Unset: mock in development, razorpay in production
  return process.env.NODE_ENV === "production" ? "razorpay" : "mock";
}

export const PAYMENT_PROVIDER: PaymentProviderName = resolvePaymentProvider();

/** True when mock checkout must be rejected (production or non-mock provider). */
export function isMockPaymentAllowed(): boolean {
  return PAYMENT_PROVIDER === "mock" && process.env.NODE_ENV !== "production";
}

export function getPublicRazorpayKeyId(): string | null {
  return process.env.NEXT_PUBLIC_RAZORPAY_KEY_ID ?? process.env.RAZORPAY_KEY_ID ?? null;
}
