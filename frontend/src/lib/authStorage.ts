import type { AuthResponse } from '@/types/auth'

// Keeps the login token + user in localStorage so a page refresh keeps you logged in.
// Components read it through the useAuth() hook, which re-renders them on every change.

const KEY = 'movie-app:auth'
const listeners = new Set<() => void>()

let cachedRaw: string | null | undefined
let cachedSession: AuthResponse | null = null

export function getSession(): AuthResponse | null {
  const raw = localStorage.getItem(KEY)
  if (raw !== cachedRaw) {
    cachedRaw = raw
    try {
      cachedSession = raw ? (JSON.parse(raw) as AuthResponse) : null
    } catch {
      cachedSession = null
    }
  }
  return cachedSession
}

export const getToken = () => getSession()?.token ?? null

export function saveSession(session: AuthResponse) {
  localStorage.setItem(KEY, JSON.stringify(session))
  listeners.forEach((l) => l())
}

export function clearSession() {
  localStorage.removeItem(KEY)
  listeners.forEach((l) => l())
}

export function subscribe(listener: () => void) {
  listeners.add(listener)
  // Also react to login/logout in another browser tab
  const onStorage = (e: StorageEvent) => e.key === KEY && listener()
  window.addEventListener('storage', onStorage)
  return () => {
    listeners.delete(listener)
    window.removeEventListener('storage', onStorage)
  }
}
