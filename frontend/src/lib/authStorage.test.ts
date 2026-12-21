import { describe, expect, it, vi } from 'vitest'
import { clearSession, getSession, getToken, saveSession, subscribe } from './authStorage'

const session = { token: 'abc', user: { id: 1, name: 'Ann', email: 'ann@example.com', role: 'USER' as const } }

describe('authStorage', () => {
  it('saves, reads and clears the session', () => {
    expect(getSession()).toBeNull()
    saveSession(session)
    expect(getSession()).toEqual(session)
    expect(getToken()).toBe('abc')
    clearSession()
    expect(getToken()).toBeNull()
  })

  it('returns the same object while nothing changes (needed by useSyncExternalStore)', () => {
    saveSession(session)
    expect(getSession()).toBe(getSession())
  })

  it('notifies listeners on login and logout', () => {
    const listener = vi.fn()
    const unsubscribe = subscribe(listener)
    saveSession(session)
    clearSession()
    expect(listener).toHaveBeenCalledTimes(2)
    unsubscribe()
    saveSession(session)
    expect(listener).toHaveBeenCalledTimes(2)
  })
})
