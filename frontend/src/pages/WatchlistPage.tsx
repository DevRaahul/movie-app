import { Link } from 'react-router-dom'
import { Bookmark, Trash2 } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { MovieCard, MovieCardSkeleton } from '@/components/movies/MovieCard'
import { useRemoveFromWatchlist, useWatchlist } from '@/hooks/useWatchlist'
import { useDocumentTitle } from '@/hooks/useDocumentTitle'

export default function WatchlistPage() {
  useDocumentTitle('My Watchlist')
  const { data, isPending, isError, error } = useWatchlist()
  const remove = useRemoveFromWatchlist()

  return (
    <div className="space-y-6">
      <h1 className="text-3xl font-bold">My Watchlist</h1>

      {isError ? (
        <p className="text-destructive">{error.message}</p>
      ) : isPending ? (
        <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
          {Array.from({ length: 5 }).map((_, i) => (
            <MovieCardSkeleton key={i} />
          ))}
        </div>
      ) : !data.length ? (
        <div className="flex flex-col items-center gap-4 py-20 text-center">
          <Bookmark className="size-12 text-muted-foreground" />
          <p className="text-lg">Your watchlist is empty.</p>
          <p className="text-muted-foreground">Save movies you want to watch later.</p>
          <Button asChild>
            <Link to="/">Browse movies</Link>
          </Button>
        </div>
      ) : (
        <>
          <p className="text-muted-foreground">
            {data.length} movie{data.length > 1 && 's'} saved
          </p>
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
            {data.map((movie) => (
              <MovieCard
                key={movie.id}
                movie={movie}
                action={
                  <Button
                    variant="outline"
                    size="sm"
                    className="w-full"
                    disabled={remove.isPending}
                    onClick={() => remove.mutate({ id: movie.id, title: movie.title })}
                  >
                    <Trash2 /> Remove
                  </Button>
                }
              />
            ))}
          </div>
        </>
      )}
    </div>
  )
}
