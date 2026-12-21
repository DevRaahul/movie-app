import { useSyncExternalStore } from 'react'
import { getSession, subscribe } from '@/lib/authStorage'

/** The logged-in user (or null). Re-renders when the user logs in or out. */
export function useAuth() {
  const session = useSyncExternalStore(subscribe, getSession)
  const user = session?.user ?? null
  return { user, isLoggedIn: !!user, isAdmin: user?.role === 'ADMIN' }
}
