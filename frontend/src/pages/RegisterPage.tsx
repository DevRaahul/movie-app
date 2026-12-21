import { useState } from 'react'
import { Link, Navigate, useNavigate, useSearchParams } from 'react-router-dom'
import { useMutation, useQueryClient } from '@tanstack/react-query'
import { toast } from 'sonner'
import { register } from '@/api/auth'
import { AuthCard } from '@/components/auth/AuthCard'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { useAuth } from '@/hooks/useAuth'
import { useDocumentTitle } from '@/hooks/useDocumentTitle'
import { saveSession } from '@/lib/authStorage'
import { safeRedirect } from '@/lib/redirect'

export default function RegisterPage() {
  useDocumentTitle('Sign up')
  const [params] = useSearchParams()
  const redirect = safeRedirect(params.get('redirect'))
  const navigate = useNavigate()
  const queryClient = useQueryClient()
  const { isLoggedIn } = useAuth()
  const [form, setForm] = useState({ name: '', email: '', password: '', confirm: '' })
  const [formError, setFormError] = useState<string | null>(null)

  const mutation = useMutation({
    mutationFn: register,
    onSuccess: (session) => {
      saveSession(session)
      queryClient.invalidateQueries()
      toast.success(`Welcome, ${session.user.name}! Your account is ready.`)
      navigate(redirect, { replace: true })
    },
  })

  if (isLoggedIn && !mutation.isSuccess) return <Navigate to={redirect} replace />

  const update = (field: keyof typeof form) => (e: React.ChangeEvent<HTMLInputElement>) =>
    setForm((f) => ({ ...f, [field]: e.target.value }))

  const onSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (form.password.length < 8) return setFormError('Password must be at least 8 characters')
    if (form.password !== form.confirm) return setFormError('Passwords do not match')
    setFormError(null)
    mutation.mutate({ name: form.name.trim(), email: form.email.trim(), password: form.password })
  }

  const error = formError ?? (mutation.isError ? mutation.error.message : null)

  return (
    <AuthCard title="Create an account" description="Save movies to your watchlist and share reviews.">
      <form onSubmit={onSubmit} className="space-y-4">
        <div className="space-y-2">
          <Label htmlFor="name">Name</Label>
          <Input id="name" autoComplete="name" required maxLength={100} value={form.name} onChange={update('name')} />
        </div>
        <div className="space-y-2">
          <Label htmlFor="email">Email</Label>
          <Input id="email" type="email" autoComplete="email" required value={form.email} onChange={update('email')} />
        </div>
        <div className="space-y-2">
          <Label htmlFor="password">Password</Label>
          <Input id="password" type="password" autoComplete="new-password" required minLength={8} maxLength={72}
            value={form.password} onChange={update('password')} />
          <p className="text-xs text-muted-foreground">At least 8 characters.</p>
        </div>
        <div className="space-y-2">
          <Label htmlFor="confirm">Confirm password</Label>
          <Input id="confirm" type="password" autoComplete="new-password" required value={form.confirm}
            onChange={update('confirm')} />
        </div>
        {error && <p className="text-sm text-destructive">{error}</p>}
        <Button type="submit" className="w-full" disabled={mutation.isPending}>
          {mutation.isPending ? 'Creating account…' : 'Sign up'}
        </Button>
        <p className="text-center text-sm text-muted-foreground">
          Already have an account?{' '}
          <Link to={`/login?redirect=${encodeURIComponent(redirect)}`} className="text-foreground underline">
            Log in
          </Link>
        </p>
      </form>
    </AuthCard>
  )
}
