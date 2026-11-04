"use client";

import { useState } from "react";
import ReactMarkdown from "react-markdown";
import type { Components } from "react-markdown";
import remarkGfm from "remark-gfm";
import { Check, Copy, Info, AlertCircle, AlertTriangle, Lightbulb } from "lucide-react";
import { cn } from "@/lib/utils";

function CodeBlock({ children, className }: { children: React.ReactNode; className?: string }) {
  const [copied, setCopied] = useState(false);
  const text = String(children).replace(/\n$/, "");
  const match = /language-(\w+)/.exec(className || "");
  const language = match ? match[1] : "";

  const handleCopy = () => {
    navigator.clipboard.writeText(text);
    setCopied(true);
    setTimeout(() => setCopied(false), 2000);
  };

  return (
    <div className="relative my-6 overflow-hidden rounded-xl border border-slate-200 bg-slate-900 text-slate-100 shadow-sm">
      <div className="flex items-center justify-between border-b border-slate-800 bg-slate-950/80 px-4 py-2 text-xs font-mono text-slate-400">
        <span className="uppercase tracking-wider">{language || "text"}</span>
        <button
          onClick={handleCopy}
          type="button"
          className="flex items-center gap-1.5 rounded px-2 py-1 transition-colors hover:bg-slate-800 hover:text-white"
          title="Copy code"
        >
          {copied ? (
            <>
              <Check className="size-3.5 text-emerald-400" />
              <span className="text-emerald-400 font-medium">Copied</span>
            </>
          ) : (
            <>
              <Copy className="size-3.5" />
              <span>Copy</span>
            </>
          )}
        </button>
      </div>
      <div className="overflow-x-auto p-4 text-xs font-mono leading-relaxed">
        <code>{children}</code>
      </div>
    </div>
  );
}

const customMarkdownComponents: Components = {
  h1: ({ children }) => (
    <h1 className="mb-6 mt-10 font-heading text-3xl font-extrabold tracking-tight text-[#102b51] first:mt-0 md:text-4xl">
      {children}
    </h1>
  ),
  h2: ({ children }) => (
    <h2 className="mb-4 mt-10 border-b border-slate-200 pb-2.5 font-heading text-2xl font-bold tracking-tight text-[#102b51] first:mt-0">
      {children}
    </h2>
  ),
  h3: ({ children }) => (
    <h3 className="mb-3 mt-8 font-heading text-xl font-bold text-[#1a3860]">
      {children}
    </h3>
  ),
  h4: ({ children }) => (
    <h4 className="mb-2 mt-6 font-heading text-lg font-semibold text-[#1a3860]">
      {children}
    </h4>
  ),
  p: ({ children }) => (
    <p className="mb-5 text-[15px] leading-relaxed text-slate-700 last:mb-0">
      {children}
    </p>
  ),
  ul: ({ children }) => (
    <ul className="mb-6 list-disc space-y-2 pl-6 text-[15px] text-slate-700">
      {children}
    </ul>
  ),
  ol: ({ children }) => (
    <ol className="mb-6 list-decimal space-y-2 pl-6 text-[15px] text-slate-700">
      {children}
    </ol>
  ),
  li: ({ children }) => <li className="leading-relaxed">{children}</li>,
  hr: () => <hr className="my-10 border-slate-200" />,
  blockquote: ({ children }) => {
    // Inspect text to detect GitHub-style callouts
    const textContent = String(children);
    const isNote = textContent.includes("[!NOTE]");
    const isTip = textContent.includes("[!TIP]");
    const isImportant = textContent.includes("[!IMPORTANT]");
    const isWarning = textContent.includes("[!WARNING]");
    const isCaution = textContent.includes("[!CAUTION]");

    if (isImportant || isWarning || isCaution) {
      return (
        <div className="my-6 rounded-xl border border-amber-200 bg-amber-50/70 p-4 text-[15px] text-amber-900 shadow-sm">
          <div className="flex items-center gap-2 font-semibold text-amber-800 mb-1.5">
            <AlertTriangle className="size-4.5 text-amber-600 shrink-0" />
            <span>Important Notice</span>
          </div>
          <div className="leading-relaxed pl-6.5">{children}</div>
        </div>
      );
    }

    if (isTip) {
      return (
        <div className="my-6 rounded-xl border border-emerald-200 bg-emerald-50/70 p-4 text-[15px] text-emerald-900 shadow-sm">
          <div className="flex items-center gap-2 font-semibold text-emerald-800 mb-1.5">
            <Lightbulb className="size-4.5 text-emerald-600 shrink-0" />
            <span>Optimization Tip</span>
          </div>
          <div className="leading-relaxed pl-6.5">{children}</div>
        </div>
      );
    }

    if (isNote) {
      return (
        <div className="my-6 rounded-xl border border-blue-200 bg-blue-50/70 p-4 text-[15px] text-blue-900 shadow-sm">
          <div className="flex items-center gap-2 font-semibold text-blue-800 mb-1.5">
            <Info className="size-4.5 text-blue-600 shrink-0" />
            <span>Contextual Note</span>
          </div>
          <div className="leading-relaxed pl-6.5">{children}</div>
        </div>
      );
    }

    return (
      <blockquote className="my-6 border-l-4 border-[#2871d4] bg-slate-50/80 py-2.5 pl-4 pr-3 italic text-slate-700 rounded-r-lg">
        {children}
      </blockquote>
    );
  },
  table: ({ children }) => (
    <div className="my-6 w-full overflow-x-auto rounded-xl border border-slate-200 bg-white shadow-xs">
      <table className="w-full text-left text-sm text-slate-700 border-collapse">
        {children}
      </table>
    </div>
  ),
  thead: ({ children }) => (
    <thead className="border-b border-slate-200 bg-slate-50/90 text-xs font-bold uppercase tracking-wider text-slate-800">
      {children}
    </thead>
  ),
  tbody: ({ children }) => (
    <tbody className="divide-y divide-slate-100">{children}</tbody>
  ),
  tr: ({ children }) => (
    <tr className="transition-colors hover:bg-slate-50/60">{children}</tr>
  ),
  th: ({ children }) => (
    <th className="px-4 py-3.5 font-bold">{children}</th>
  ),
  td: ({ children }) => (
    <td className="px-4 py-3 align-top leading-relaxed">{children}</td>
  ),
  a: ({ href, children }) => (
    <a
      href={href}
      className="font-medium text-[#2871d4] underline underline-offset-4 transition-colors hover:text-[#1852a4]"
      target={href?.startsWith("http") ? "_blank" : undefined}
      rel={href?.startsWith("http") ? "noopener noreferrer" : undefined}
    >
      {children}
    </a>
  ),
  strong: ({ children }) => (
    <strong className="font-semibold text-slate-900">{children}</strong>
  ),
  em: ({ children }) => <em className="italic text-slate-800">{children}</em>,
  code: ({ className, children }) => {
    const isInline = !className;
    if (isInline) {
      return (
        <code className="rounded-md bg-slate-100 px-1.5 py-0.5 font-mono text-[13px] font-medium text-[#1e5eb3] border border-slate-200/80">
          {children}
        </code>
      );
    }
    return <CodeBlock className={className}>{children}</CodeBlock>;
  },
};

export function DocMarkdownRenderer({
  content,
  className,
}: {
  content: string;
  className?: string;
}) {
  if (!content) return null;

  return (
    <div className={cn("doc-markdown-content max-w-none", className)}>
      <ReactMarkdown
        remarkPlugins={[remarkGfm]}
        components={customMarkdownComponents}
      >
        {content}
      </ReactMarkdown>
    </div>
  );
}
