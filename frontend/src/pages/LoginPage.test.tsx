import { screen } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { Route } from 'react-router-dom'
import { describe, expect, it, vi } from 'vitest'
import { getSession } from '@/lib/authStorage'
import { renderWithProviders } from '@/test/utils'
import LoginPage from './LoginPage'

const loginMock = vi.fn()
vi.mock('@/api/auth', () => ({ login: (body: unknown) => loginMock(body) }))

const fillAndSubmit = async (email: string, password: string) => {
  const user = userEvent.setup()
  await user.type(screen.getByLabelText('Email'), email)
  await user.type(screen.getByLabelText('Password'), password)
  await user.click(screen.getByRole('button', { name: 'Log in' }))
}

describe('LoginPage', () => {
  it('shows the error message from the server', async () => {
    loginMock.mockRejectedValueOnce(new Error('Invalid email or password'))
    renderWithProviders(<LoginPage />, { route: '/login', path: '/login' })
    await fillAndSubmit('ann@example.com', 'wrong')
    expect(await screen.findByText('Invalid email or password')).toBeInTheDocument()
    expect(getSession()).toBeNull()
  })

  it('logs in, saves the session and goes to the redirect page', async () => {
    loginMock.mockResolvedValueOnce({
      token: 'tok',
      user: { id: 1, name: 'Ann', email: 'ann@example.com', role: 'USER' },
    })
    renderWithProviders(<LoginPage />, {
      route: '/login?redirect=/watchlist',
      path: '/login',
      extraRoutes: <Route path="/watchlist" element={<p>Watchlist page</p>} />,
    })
    await fillAndSubmit(' ann@example.com ', 'password123')
    expect(await screen.findByText('Watchlist page')).toBeInTheDocument()
    expect(loginMock).toHaveBeenCalledWith({ email: 'ann@example.com', password: 'password123' })
    expect(getSession()?.token).toBe('tok')
  })
})
