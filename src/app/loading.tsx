export default function RootLoading() {
  return (
    <div className="flex min-h-[40vh] items-center justify-center bg-lp-surface px-4">
      <div
        className="h-8 w-8 animate-spin rounded-full border-2 border-lp-brand/30 border-t-lp-brand"
        aria-hidden
      />
      <span className="sr-only">Loading</span>
    </div>
  )
}
