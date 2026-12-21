import { useState } from 'react'
import { Link, Navigate, useNavigate, useSearchParams } from 'react-router-dom'
import { useMutation, useQueryClient } from '@tanstack/react-query'
import { toast } from 'sonner'
import { login } from '@/api/auth'
import { AuthCard } from '@/components/auth/AuthCard'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { useAuth } from '@/hooks/useAuth'
import { useDocumentTitle } from '@/hooks/useDocumentTitle'
import { saveSession } from '@/lib/authStorage'
import { safeRedirect } from '@/lib/redirect'

export default function LoginPage() {
  useDocumentTitle('Log in')
  const [params] = useSearchParams()
  const redirect = safeRedirect(params.get('redirect'))
  const navigate = useNavigate()
  const queryClient = useQueryClient()
  const { isLoggedIn } = useAuth()
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')

  const mutation = useMutation({
    mutationFn: login,
    onSuccess: (session) => {
      saveSession(session)
      queryClient.invalidateQueries()
      toast.success(`Welcome back, ${session.user.name}!`)
      navigate(redirect, { replace: true })
    },
  })

  if (isLoggedIn && !mutation.isSuccess) return <Navigate to={redirect} replace />

  const onSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    mutation.mutate({ email: email.trim(), password })
  }

  return (
    <AuthCard title="Log in" description="Welcome back! Log in to see your watchlist and write reviews.">
      <form onSubmit={onSubmit} className="space-y-4">
        <div className="space-y-2">
          <Label htmlFor="email">Email</Label>
          <Input id="email" type="email" autoComplete="email" required value={email}
            onChange={(e) => setEmail(e.target.value)} />
        </div>
        <div className="space-y-2">
          <Label htmlFor="password">Password</Label>
          <Input id="password" type="password" autoComplete="current-password" required value={password}
            onChange={(e) => setPassword(e.target.value)} />
        </div>
        {mutation.isError && <p className="text-sm text-destructive">{mutation.error.message}</p>}
        <Button type="submit" className="w-full" disabled={mutation.isPending}>
          {mutation.isPending ? 'Logging in…' : 'Log in'}
        </Button>
        <p className="text-center text-sm text-muted-foreground">
          No account yet?{' '}
          <Link to={`/register?redirect=${encodeURIComponent(redirect)}`} className="text-foreground underline">
            Sign up
          </Link>
        </p>
      </form>
    </AuthCard>
  )
}
