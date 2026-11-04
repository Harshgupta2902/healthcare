import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { getAllDocMetas, DOCS_METADATA } from "@/lib/docs/docs-data";
import { getDocContent } from "@/lib/docs/get-doc-content";
import { DocsLayoutClient } from "./_components/DocsLayoutClient";

export const metadata: Metadata = {
  title: "Startup Validation & Technical Documentation | Protealth",
  description:
    "Evidence-based startup validation reports, technical product audit, Indian telemedicine market research, competitor comparison, unit economics modeling, risk register, and 30-day validation plan for Protealth.",
};

export default async function DocsIndexPage() {
  const allDocs = getAllDocMetas();
  const defaultDoc = DOCS_METADATA[0]; // executive-summary
  const docPayload = await getDocContent(defaultDoc.slug);

  if (!docPayload) {
    notFound();
  }

  return (
    <DocsLayoutClient
      allDocs={allDocs}
      activeDoc={docPayload.meta}
      rawContent={docPayload.content}
    />
  );
}
