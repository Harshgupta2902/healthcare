"use client";

import { useState, useMemo } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  ShieldAlert,
  Cpu,
  TrendingUp,
  Users,
  Calculator,
  AlertTriangle,
  CalendarCheck,
  Layers,
  Terminal,
  FileCheck,
  Search,
  BookOpen,
  Share2,
  Copy,
  Check,
  Download,
  ChevronLeft,
  ChevronRight,
  Menu,
  X,
  Clock,
  Sparkles,
} from "lucide-react";
import type { DocMeta, DocCategory } from "@/lib/docs/docs-data";
import { DOC_CATEGORIES } from "@/lib/docs/docs-data";
import { DocMarkdownRenderer } from "./DocMarkdownRenderer";
import { cn } from "@/lib/utils";

const ICON_MAP: Record<string, React.ElementType> = {
  ShieldAlert,
  Cpu,
  TrendingUp,
  Users,
  Calculator,
  AlertTriangle,
  CalendarCheck,
  Layers,
  Terminal,
  FileCheck,
};

export function DocsLayoutClient({
  allDocs,
  activeDoc,
  rawContent,
}: {
  allDocs: DocMeta[];
  activeDoc: DocMeta;
  rawContent: string;
}) {
  const router = useRouter();
  const [searchQuery, setSearchQuery] = useState("");
  const [selectedCategory, setSelectedCategory] = useState<string>("All");
  const [copiedLink, setCopiedLink] = useState(false);
  const [copiedRaw, setCopiedRaw] = useState(false);
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);

  // Filter docs
  const filteredDocs = useMemo(() => {
    return allDocs.filter((doc) => {
      const matchesCategory =
        selectedCategory === "All" || doc.category === selectedCategory;
      const matchesSearch =
        doc.title.toLowerCase().includes(searchQuery.toLowerCase()) ||
        doc.description.toLowerCase().includes(searchQuery.toLowerCase()) ||
        doc.shortTitle.toLowerCase().includes(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    });
  }, [allDocs, searchQuery, selectedCategory]);

  // Previous and next docs
  const currentIndex = allDocs.findIndex((d) => d.slug === activeDoc.slug);
  const prevDoc = currentIndex > 0 ? allDocs[currentIndex - 1] : null;
  const nextDoc = currentIndex < allDocs.length - 1 ? allDocs[currentIndex + 1] : null;

  const handleCopyLink = () => {
    if (typeof window !== "undefined") {
      navigator.clipboard.writeText(window.location.href);
      setCopiedLink(true);
      setTimeout(() => setCopiedLink(false), 2000);
    }
  };

  const handleCopyRaw = () => {
    navigator.clipboard.writeText(rawContent);
    setCopiedRaw(true);
    setTimeout(() => setCopiedRaw(false), 2000);
  };

  const handleDownload = () => {
    const blob = new Blob([rawContent], { type: "text/markdown;charset=utf-8" });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = activeDoc.filename;
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    URL.revokeObjectURL(url);
  };

  const ActiveIcon = ICON_MAP[activeDoc.icon] || BookOpen;

  return (
    <div className="min-h-screen bg-[#f8fbff] text-slate-800">
      {/* Top Banner / Breadcrumb Bar */}
      <div className="border-b border-slate-200/80 bg-white shadow-2xs">
        <div className="mx-auto max-w-7xl px-4 py-4 sm:px-6 lg:px-8">
          <div className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
            <div className="flex items-center gap-3">
              <div className="flex size-10 items-center justify-center rounded-xl bg-blue-50 text-[#1f66be] ring-1 ring-blue-100">
                <BookOpen className="size-5" />
              </div>
              <div>
                <div className="flex items-center gap-2">
                  <span className="font-heading text-lg font-bold text-[#102b51]">
                    Protealth Startup Documentation
                  </span>
                  <span className="inline-flex items-center gap-1 rounded-full bg-emerald-50 px-2 py-0.5 text-[11px] font-semibold text-emerald-700 ring-1 ring-emerald-200/60">
                    <Sparkles className="size-3" /> Public Briefs
                  </span>
                </div>
                <p className="text-xs text-slate-500">
                  Comprehensive startup validation, architecture audit, market research & financial modeling
                </p>
              </div>
            </div>

            {/* Mobile Nav Toggle */}
            <div className="flex items-center gap-2 lg:hidden">
              <button
                type="button"
                onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
                className="flex items-center gap-2 rounded-lg border border-slate-200 bg-white px-3 py-1.5 text-xs font-semibold text-slate-700 shadow-2xs hover:bg-slate-50"
              >
                {mobileMenuOpen ? <X className="size-4" /> : <Menu className="size-4" />}
                <span>{mobileMenuOpen ? "Close Index" : "All Documents (10)"}</span>
              </button>
            </div>

            {/* Action Buttons */}
            <div className="hidden items-center gap-2 sm:flex">
              <button
                type="button"
                onClick={handleCopyLink}
                className="inline-flex items-center gap-1.5 rounded-lg border border-slate-200 bg-white px-3 py-1.5 text-xs font-medium text-slate-700 shadow-2xs transition-colors hover:bg-slate-50"
                title="Copy direct link"
              >
                {copiedLink ? (
                  <>
                    <Check className="size-3.5 text-emerald-600" />
                    <span className="text-emerald-700 font-semibold">Link Copied</span>
                  </>
                ) : (
                  <>
                    <Share2 className="size-3.5 text-slate-500" />
                    <span>Share</span>
                  </>
                )}
              </button>

              <button
                type="button"
                onClick={handleCopyRaw}
                className="inline-flex items-center gap-1.5 rounded-lg border border-slate-200 bg-white px-3 py-1.5 text-xs font-medium text-slate-700 shadow-2xs transition-colors hover:bg-slate-50"
                title="Copy Markdown Source"
              >
                {copiedRaw ? (
                  <>
                    <Check className="size-3.5 text-emerald-600" />
                    <span className="text-emerald-700 font-semibold">Markdown Copied</span>
                  </>
                ) : (
                  <>
                    <Copy className="size-3.5 text-slate-500" />
                    <span>Copy Raw</span>
                  </>
                )}
              </button>

              <button
                type="button"
                onClick={handleDownload}
                className="inline-flex items-center gap-1.5 rounded-lg bg-[#1a66cc] px-3 py-1.5 text-xs font-semibold text-white shadow-xs transition-colors hover:bg-[#1453a8]"
                title="Download .md file"
              >
                <Download className="size-3.5" />
                <span>Download .md</span>
              </button>
            </div>
          </div>
        </div>
      </div>

      {/* Main Container */}
      <div className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
        <div className="grid grid-cols-1 gap-8 lg:grid-cols-12">
          {/* LEFT SIDEBAR - Document Directory */}
          <aside
            className={cn(
              "lg:col-span-4 xl:col-span-3.5",
              mobileMenuOpen ? "block" : "hidden lg:block"
            )}
          >
            <div className="sticky top-24 space-y-4">
              {/* Search & Filter Card */}
              <div className="rounded-2xl border border-slate-200 bg-white p-4 shadow-xs">
                <div className="relative mb-3">
                  <Search className="pointer-events-none absolute left-3 top-2.5 size-4 text-slate-400" />
                  <input
                    type="text"
                    value={searchQuery}
                    onChange={(e) => setSearchQuery(e.target.value)}
                    placeholder="Search docs & topics..."
                    className="w-full rounded-xl border border-slate-200 bg-slate-50/50 py-2 pl-9 pr-3 text-xs text-slate-800 placeholder-slate-400 focus:border-[#1a66cc] focus:bg-white focus:outline-hidden"
                  />
                  {searchQuery && (
                    <button
                      onClick={() => setSearchQuery("")}
                      className="absolute right-2.5 top-2.5 text-xs text-slate-400 hover:text-slate-600"
                    >
                      Clear
                    </button>
                  )}
                </div>

                {/* Category Pills */}
                <div className="flex flex-wrap gap-1.5 pb-1">
                  <button
                    type="button"
                    onClick={() => setSelectedCategory("All")}
                    className={cn(
                      "rounded-lg px-2.5 py-1 text-[11px] font-semibold transition-colors",
                      selectedCategory === "All"
                        ? "bg-[#1a66cc] text-white"
                        : "bg-slate-100 text-slate-600 hover:bg-slate-200"
                    )}
                  >
                    All ({allDocs.length})
                  </button>
                  {DOC_CATEGORIES.map((cat) => (
                    <button
                      key={cat}
                      type="button"
                      onClick={() => setSelectedCategory(cat)}
                      className={cn(
                        "rounded-lg px-2 py-1 text-[11px] font-semibold transition-colors",
                        selectedCategory === cat
                          ? "bg-[#1a66cc] text-white"
                          : "bg-slate-100 text-slate-600 hover:bg-slate-200"
                      )}
                    >
                      {cat.split(" ")[0]}
                    </button>
                  ))}
                </div>
              </div>

              {/* Document List */}
              <div className="space-y-1.5 rounded-2xl border border-slate-200 bg-white p-3 shadow-xs">
                <div className="px-2 py-1 text-xs font-bold uppercase tracking-wider text-slate-400">
                  Documents Index ({filteredDocs.length})
                </div>

                {filteredDocs.length === 0 ? (
                  <div className="p-4 text-center text-xs text-slate-500">
                    No documents matched &ldquo;{searchQuery}&rdquo;.
                  </div>
                ) : (
                  filteredDocs.map((doc) => {
                    const Icon = ICON_MAP[doc.icon] || BookOpen;
                    const isActive = doc.slug === activeDoc.slug;

                    return (
                      <Link
                        key={doc.slug}
                        href={`/docs/${doc.slug}`}
                        onClick={() => setMobileMenuOpen(false)}
                        className={cn(
                          "group flex items-start gap-3 rounded-xl p-2.5 transition-all",
                          isActive
                            ? "bg-[#edf4ff] text-[#134fa3] shadow-xs ring-1 ring-blue-200/60"
                            : "text-slate-700 hover:bg-slate-50 hover:text-slate-900"
                        )}
                      >
                        <div
                          className={cn(
                            "mt-0.5 flex size-8 shrink-0 items-center justify-center rounded-lg transition-colors",
                            isActive
                              ? "bg-[#1a66cc] text-white"
                              : "bg-slate-100 text-slate-500 group-hover:bg-slate-200 group-hover:text-slate-800"
                          )}
                        >
                          <Icon className="size-4" />
                        </div>
                        <div className="min-w-0 flex-1">
                          <div className="flex items-center justify-between gap-1">
                            <span
                              className={cn(
                                "truncate text-xs font-bold leading-tight",
                                isActive ? "text-[#103b7b]" : "text-slate-800"
                              )}
                            >
                              {doc.shortTitle}
                            </span>
                            {doc.badge && (
                              <span
                                className={cn(
                                  "shrink-0 rounded px-1.5 py-0.2 text-[9px] font-bold uppercase tracking-wider",
                                  isActive
                                    ? "bg-blue-200/80 text-blue-900"
                                    : "bg-slate-100 text-slate-500"
                                )}
                              >
                                {doc.badge}
                              </span>
                            )}
                          </div>
                          <p className="mt-0.5 line-clamp-1 text-[11px] text-slate-500 leading-normal">
                            {doc.description}
                          </p>
                        </div>
                      </Link>
                    );
                  })
                )}
              </div>
            </div>
          </aside>

          {/* RIGHT MAIN VIEW - Document Reader */}
          <main className="lg:col-span-8 xl:col-span-8.5">
            <article className="rounded-3xl border border-slate-200/90 bg-white p-6 shadow-sm sm:p-10 lg:p-12">
              {/* Document Header */}
              <header className="mb-8 border-b border-slate-100 pb-8">
                <div className="flex flex-wrap items-center gap-2 text-xs font-semibold text-slate-500 mb-3">
                  <span className="rounded-md bg-blue-50 px-2.5 py-1 text-blue-700 ring-1 ring-blue-100">
                    {activeDoc.category}
                  </span>
                  <span>•</span>
                  <span className="flex items-center gap-1">
                    <Clock className="size-3.5" />
                    {activeDoc.readTime}
                  </span>
                  <span>•</span>
                  <span className="font-mono text-slate-400">
                    startup-validation/{activeDoc.filename}
                  </span>
                </div>

                <div className="flex items-start gap-4">
                  <div className="flex size-12 shrink-0 items-center justify-center rounded-2xl bg-gradient-to-br from-blue-50 to-indigo-100 text-[#1a66cc] ring-1 ring-blue-200/50">
                    <ActiveIcon className="size-6" />
                  </div>
                  <div>
                    <h1 className="font-heading text-2xl font-extrabold tracking-tight text-[#102b51] sm:text-3xl">
                      {activeDoc.title}
                    </h1>
                    <p className="mt-2 text-sm leading-relaxed text-slate-600">
                      {activeDoc.description}
                    </p>
                  </div>
                </div>

                {/* Mobile Action Bar */}
                <div className="mt-5 flex flex-wrap items-center gap-2 sm:hidden pt-4 border-t border-slate-100">
                  <button
                    type="button"
                    onClick={handleCopyLink}
                    className="flex-1 inline-flex items-center justify-center gap-1.5 rounded-lg border border-slate-200 bg-white py-1.5 text-xs font-medium text-slate-700"
                  >
                    <Share2 className="size-3.5" />
                    <span>{copiedLink ? "Copied" : "Share"}</span>
                  </button>
                  <button
                    type="button"
                    onClick={handleCopyRaw}
                    className="flex-1 inline-flex items-center justify-center gap-1.5 rounded-lg border border-slate-200 bg-white py-1.5 text-xs font-medium text-slate-700"
                  >
                    <Copy className="size-3.5" />
                    <span>{copiedRaw ? "Copied" : "Copy Raw"}</span>
                  </button>
                  <button
                    type="button"
                    onClick={handleDownload}
                    className="flex-1 inline-flex items-center justify-center gap-1.5 rounded-lg bg-[#1a66cc] py-1.5 text-xs font-semibold text-white"
                  >
                    <Download className="size-3.5" />
                    <span>Download</span>
                  </button>
                </div>
              </header>

              {/* Rendered Markdown Body */}
              <div className="prose-content min-w-0">
                <DocMarkdownRenderer content={rawContent} />
              </div>

              {/* Bottom Pagination / Next-Prev Document Buttons */}
              <nav className="mt-12 flex flex-col gap-4 border-t border-slate-100 pt-8 sm:flex-row sm:items-center sm:justify-between">
                {prevDoc ? (
                  <Link
                    href={`/docs/${prevDoc.slug}`}
                    className="group flex items-center gap-3 rounded-xl border border-slate-200 p-3.5 transition-all hover:border-blue-300 hover:bg-blue-50/40 sm:max-w-xs"
                  >
                    <ChevronLeft className="size-5 text-slate-400 group-hover:text-[#1a66cc]" />
                    <div className="min-w-0 text-left">
                      <div className="text-[10px] font-bold uppercase tracking-wider text-slate-400">
                        Previous Document
                      </div>
                      <div className="truncate text-xs font-bold text-slate-800 group-hover:text-[#134fa3]">
                        {prevDoc.shortTitle}
                      </div>
                    </div>
                  </Link>
                ) : (
                  <div />
                )}

                {nextDoc ? (
                  <Link
                    href={`/docs/${nextDoc.slug}`}
                    className="group flex items-center justify-end gap-3 rounded-xl border border-slate-200 p-3.5 transition-all hover:border-blue-300 hover:bg-blue-50/40 sm:max-w-xs ml-auto"
                  >
                    <div className="min-w-0 text-right">
                      <div className="text-[10px] font-bold uppercase tracking-wider text-slate-400">
                        Next Document
                      </div>
                      <div className="truncate text-xs font-bold text-slate-800 group-hover:text-[#134fa3]">
                        {nextDoc.shortTitle}
                      </div>
                    </div>
                    <ChevronRight className="size-5 text-slate-400 group-hover:text-[#1a66cc]" />
                  </Link>
                ) : (
                  <div />
                )}
              </nav>
            </article>
          </main>
        </div>
      </div>
    </div>
  );
}
