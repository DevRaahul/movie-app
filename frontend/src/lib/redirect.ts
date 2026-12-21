/** Only allow redirects to pages inside this app (never to another website). */
export function safeRedirect(value: string | null, fallback = '/') {
  return value && value.startsWith('/') && !value.startsWith('//') ? value : fallback
}
