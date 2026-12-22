export default function AdminLoading() {
  return (
    <div className="flex min-h-[40vh] items-center justify-center px-4">
      <div className="flex flex-col items-center gap-3">
        <div
          className="h-9 w-9 animate-spin rounded-full border-2 border-lp-brand/30 border-t-lp-brand"
          aria-hidden
        />
        <p className="text-sm font-medium text-lp-on-surface-variant">Loading…</p>
      </div>
    </div>
  )
}
