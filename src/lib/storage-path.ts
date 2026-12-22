/**
 * Helpers for private Supabase Storage buckets (medical-documents, qualifications).
 * DB may store either a legacy public URL or a bare object path `{userId}/{file}`.
 */

export function extractStorageObjectPath(
  stored: string | null | undefined,
  bucket: 'medical-documents' | 'qualifications',
): string | null {
  if (!stored?.trim()) return null
  const value = stored.trim()

  const marker = `/${bucket}/`
  const idx = value.indexOf(marker)
  if (idx >= 0) {
    const rest = value.slice(idx + marker.length).split('?')[0]
    return rest || null
  }

  // Bare path: userId/filename
  if (!value.includes('://') && value.includes('/')) {
    return value.replace(/^\//, '')
  }

  return null
}
