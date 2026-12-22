/**
 * Defense-in-depth HTML sanitizer for user-authored rich content
 * (prescriptions, legacy blog HTML, newsletter previews).
 * Prefer Markdown + rehype-sanitize for new blog content.
 */

const BLOCKED_TAGS =
  /<\/?(?:script|iframe|object|embed|form|input|button|textarea|select|option|meta|link|base|style|svg|math|foreignObject|frame|frameset|applet|audio|video|source|track|portal)\b[^>]*>/gi

const EVENT_HANDLERS = /\s+on[a-z]+\s*=\s*(?:"[^"]*"|'[^']*'|[^\s>]+)/gi

const DANGEROUS_URL_ATTRS =
  /(\s(?:href|src|xlink:href|action|formaction)\s*=\s*)(?:"\s*(?:javascript|vbscript|data)\s*:[^"]*"|'\s*(?:javascript|vbscript|data)\s*:[^']*'|(?:javascript|vbscript|data)\s*:[^\s>]*)/gi

const STYLE_ATTR = /\s+style\s*=\s*(?:"[^"]*"|'[^']*'|[^\s>]+)/gi

function stripOnce(html: string): string {
  return html
    .replace(/<!--[\s\S]*?-->/g, '')
    .replace(BLOCKED_TAGS, '')
    .replace(EVENT_HANDLERS, '')
    .replace(DANGEROUS_URL_ATTRS, '$1"#"')
    .replace(STYLE_ATTR, '')
    .replace(/<\/?\s*(?:script|iframe)\b[^>]*>/gi, '')
}

/** Sanitize HTML for safe use with dangerouslySetInnerHTML. */
export function sanitizeRichHtml(html: string): string {
  if (!html?.trim()) return ''
  let out = html
  // Multiple passes catch nested / partially-stripped payloads
  for (let i = 0; i < 3; i++) {
    const next = stripOnce(out)
    if (next === out) break
    out = next
  }
  return out
}
