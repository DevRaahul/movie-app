import { useLocation, useNavigate } from 'react-router-dom'
import { BookmarkCheck, BookmarkPlus } from 'lucide-react'
import { toast } from 'sonner'
import { Button } from '@/components/ui/button'
import { useAuth } from '@/hooks/useAuth'
import { useAddToWatchlist, useRemoveFromWatchlist, useWatchlist } from '@/hooks/useWatchlist'
import type { Movie } from '@/types/movie'

export function WatchlistButton({ movie }: { movie: Movie }) {
  const { isLoggedIn } = useAuth()
  const navigate = useNavigate()
  const location = useLocation()
  const { isInWatchlist } = useWatchlist()
  const add = useAddToWatchlist()
  const remove = useRemoveFromWatchlist()
  const saved = isInWatchlist(movie.id)
  const busy = add.isPending || remove.isPending

  if (!isLoggedIn) {
    return (
      <Button
        onClick={() => {
          toast('Log in to save movies to your watchlist')
          navigate(`/login?redirect=${encodeURIComponent(location.pathname)}`)
        }}
      >
        <BookmarkPlus /> Add to Watchlist
      </Button>
    )
  }

  return saved ? (
    <Button variant="secondary" disabled={busy} onClick={() => remove.mutate({ id: movie.id, title: movie.title })}>
      <BookmarkCheck /> In Watchlist
    </Button>
  ) : (
    <Button disabled={busy} onClick={() => add.mutate(movie)}>
      <BookmarkPlus /> Add to Watchlist
    </Button>
  )
}
