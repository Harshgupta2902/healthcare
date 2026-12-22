/** Escape user input for safe use inside PostgREST `.or()` / `ilike` filters. */
export function escapePostgrestSearch(raw: string | null | undefined): string {
  const trimmed = raw?.trim() ?? ''
  if (!trimmed) return ''
  return trimmed
    .replace(/[%_]/g, '')
    .replace(/[,.()]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim()
}

/** Build a `%term%` pattern, or empty string if nothing usable remains. */
export function ilikeContainsPattern(raw: string | null | undefined): string {
  const escaped = escapePostgrestSearch(raw)
  return escaped ? `%${escaped}%` : ''
}
