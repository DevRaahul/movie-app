import { Link, Navigate, Outlet, useLocation } from 'react-router-dom'
import { useAuth } from '@/hooks/useAuth'
import { Button } from '@/components/ui/button'

/** Pages inside this route need a logged-in user; otherwise go to /login and come back after. */
export function RequireAuth() {
  const { isLoggedIn } = useAuth()
  const location = useLocation()
  if (!isLoggedIn) {
    const redirect = encodeURIComponent(location.pathname + location.search)
    return <Navigate to={`/login?redirect=${redirect}`} replace />
  }
  return <Outlet />
}

/** Pages inside this route are for admins only. */
export function RequireAdmin() {
  const { isLoggedIn, isAdmin } = useAuth()
  const location = useLocation()
  if (!isLoggedIn) {
    const redirect = encodeURIComponent(location.pathname + location.search)
    return <Navigate to={`/login?redirect=${redirect}`} replace />
  }
  if (!isAdmin) {
    return (
      <div className="flex flex-col items-center gap-4 py-24 text-center">
        <h1 className="text-2xl font-semibold">Admins only</h1>
        <p className="text-muted-foreground">You don't have permission to view this page.</p>
        <Button asChild>
          <Link to="/">Go home</Link>
        </Button>
      </div>
    )
  }
  return <Outlet />
}
