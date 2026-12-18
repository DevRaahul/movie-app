import { BookmarkCheck, BookmarkPlus } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { useAddToWatchlist, useRemoveFromWatchlist, useWatchlist } from '@/hooks/useWatchlist'
import type { Movie } from '@/types/movie'

export function WatchlistButton({ movie }: { movie: Movie }) {
  const { isInWatchlist } = useWatchlist()
  const add = useAddToWatchlist()
  const remove = useRemoveFromWatchlist()
  const saved = isInWatchlist(movie.id)
  const busy = add.isPending || remove.isPending

  return saved ? (
    <Button
      variant="secondary"
      disabled={busy}
      onClick={() => remove.mutate({ id: movie.id, title: movie.title })}
    >
      <BookmarkCheck /> In Watchlist
    </Button>
  ) : (
    <Button disabled={busy} onClick={() => add.mutate(movie)}>
      <BookmarkPlus /> Add to Watchlist
    </Button>
  )
}
