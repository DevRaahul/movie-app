import { useState } from 'react'
import { Link, NavLink, useNavigate } from 'react-router-dom'
import { Clapperboard, Search } from 'lucide-react'
import { Input } from '@/components/ui/input'
import { Badge } from '@/components/ui/badge'
import { useWatchlist } from '@/hooks/useWatchlist'
import { cn } from '@/lib/utils'

const linkClass = ({ isActive }: { isActive: boolean }) =>
  cn(
    'text-sm font-medium transition-colors hover:text-foreground',
    isActive ? 'text-foreground' : 'text-muted-foreground',
  )

export function Navbar() {
  const [query, setQuery] = useState('')
  const navigate = useNavigate()
  const { data: watchlist } = useWatchlist()

  const onSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    const q = query.trim()
    if (q) navigate(`/search?q=${encodeURIComponent(q)}`)
    setQuery('')
  }

  return (
    <header className="sticky top-0 z-40 border-b bg-background/80 backdrop-blur">
      <div className="mx-auto flex h-16 max-w-7xl items-center gap-6 px-6">
        <Link to="/" className="flex items-center gap-2 text-lg font-bold">
          <Clapperboard className="size-6 text-primary" />
          <span className="hidden sm:inline">MovieApp</span>
        </Link>

        <nav className="flex items-center gap-5">
          <NavLink to="/" end className={linkClass}>
            Home
          </NavLink>
          <NavLink to="/search" className={linkClass}>
            Search
          </NavLink>
          <NavLink to="/watchlist" className={linkClass}>
            <span className="flex items-center gap-1.5">
              Watchlist
              {!!watchlist?.length && <Badge>{watchlist.length}</Badge>}
            </span>
          </NavLink>
        </nav>

        <form onSubmit={onSubmit} className="relative ml-auto hidden w-64 md:block">
          <Search className="pointer-events-none absolute left-2.5 top-1/2 size-4 -translate-y-1/2 text-muted-foreground" />
          <Input
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Search movies…"
            className="pl-8"
          />
        </form>
      </div>
    </header>
  )
}
