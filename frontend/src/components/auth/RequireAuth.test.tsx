import { screen } from '@testing-library/react'
import { Route } from 'react-router-dom'
import { describe, expect, it } from 'vitest'
import { saveSession } from '@/lib/authStorage'
import { renderWithProviders } from '@/test/utils'
import { RequireAdmin, RequireAuth } from './RequireAuth'

const routes = (
  <>
    <Route path="/login" element={<p>Login page</p>} />
  </>
)
const loginAs = (role: 'USER' | 'ADMIN') =>
  saveSession({ token: 't', user: { id: 1, name: 'Ann', email: 'a@example.com', role } })

describe('route guards', () => {
  it('sends logged-out users to the login page', () => {
    renderWithProviders(<RequireAuth />, { route: '/watchlist', path: '/watchlist', extraRoutes: routes })
    expect(screen.getByText('Login page')).toBeInTheDocument()
  })

  it('lets logged-in users through', () => {
    loginAs('USER')
    renderWithProviders(<RequireAuth />, { route: '/watchlist', path: '/watchlist', extraRoutes: routes })
    expect(screen.queryByText('Login page')).not.toBeInTheDocument()
  })

  it('blocks normal users from admin pages', () => {
    loginAs('USER')
    renderWithProviders(<RequireAdmin />, { route: '/admin', path: '/admin', extraRoutes: routes })
    expect(screen.getByText('Admins only')).toBeInTheDocument()
  })

  it('lets admins into admin pages', () => {
    loginAs('ADMIN')
    renderWithProviders(<RequireAdmin />, { route: '/admin', path: '/admin', extraRoutes: routes })
    expect(screen.queryByText('Admins only')).not.toBeInTheDocument()
  })
})
