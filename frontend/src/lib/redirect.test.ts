import { describe, expect, it } from 'vitest'
import { safeRedirect } from './redirect'

describe('safeRedirect', () => {
  it('allows paths inside the app', () => {
    expect(safeRedirect('/movie/5')).toBe('/movie/5')
  })

  it('blocks other websites', () => {
    expect(safeRedirect('https://evil.example')).toBe('/')
    expect(safeRedirect('//evil.example')).toBe('/')
  })

  it('uses the fallback when empty', () => {
    expect(safeRedirect(null, '/watchlist')).toBe('/watchlist')
  })
})
