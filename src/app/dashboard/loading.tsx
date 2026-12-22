export default function DashboardLoading() {
  return (
    <div className="flex min-h-[50vh] items-center justify-center bg-lp-surface px-4">
      <div className="flex flex-col items-center gap-3">
        <div
          className="h-9 w-9 animate-spin rounded-full border-2 border-lp-brand/30 border-t-lp-brand"
          aria-hidden
        />
        <p className="text-sm font-medium text-lp-on-surface-variant">Loading dashboard…</p>
      </div>
    </div>
  )
}
