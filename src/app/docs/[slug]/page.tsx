import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { getAllDocMetas, getDocMetaBySlug } from "@/lib/docs/docs-data";
import { getDocContent } from "@/lib/docs/get-doc-content";
import { DocsLayoutClient } from "../_components/DocsLayoutClient";

type Props = {
  params: Promise<{ slug: string }>;
};

export async function generateStaticParams() {
  const allDocs = getAllDocMetas();
  return allDocs.map((doc) => ({
    slug: doc.slug,
  }));
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { slug } = await params;
  const meta = getDocMetaBySlug(slug);

  if (!meta) {
    return {
      title: "Document Not Found | Protealth Docs",
    };
  }

  return {
    title: `${meta.shortTitle} — Startup Validation & Docs | Protealth`,
    description: meta.description,
    openGraph: {
      title: `${meta.title} | Protealth`,
      description: meta.description,
      type: "article",
    },
  };
}

export default async function DocSlugPage({ params }: Props) {
  const { slug } = await params;
  const allDocs = getAllDocMetas();
  const docPayload = await getDocContent(slug);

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
