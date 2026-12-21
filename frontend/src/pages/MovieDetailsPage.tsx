import { Link, useParams } from 'react-router-dom'
import { ArrowLeft, Clock, Pencil, Play, Star } from 'lucide-react'
import { Badge } from '@/components/ui/badge'
import { Button } from '@/components/ui/button'
import { Skeleton } from '@/components/ui/skeleton'
import { Dialog, DialogContent, DialogTitle, DialogTrigger } from '@/components/ui/dialog'
import { WatchlistButton } from '@/components/movies/WatchlistButton'
import { ReviewsSection } from '@/components/reviews/ReviewsSection'
import { useAuth } from '@/hooks/useAuth'
import { useMovieDetails } from '@/hooks/useMovies'
import { useDocumentTitle } from '@/hooks/useDocumentTitle'

const formatRuntime = (min: number) => `${Math.floor(min / 60)}h ${min % 60}m`

export default function MovieDetailsPage() {
  const { id } = useParams()
  const movieId = Number(id)
  const { data: movie, isPending, isError, error } = useMovieDetails(movieId)
  const { isAdmin } = useAuth()

  useDocumentTitle(movie?.title)

  if (!movieId || isError) {
    return (
      <div className="space-y-4 py-20 text-center">
        <h1 className="text-2xl font-semibold">Movie not found</h1>
        {isError && <p className="text-muted-foreground">{error.message}</p>}
        <Button asChild variant="outline">
          <Link to="/">Back to home</Link>
        </Button>
      </div>
    )
  }

  if (isPending) {
    return (
      <div className="space-y-6">
        <Skeleton className="h-80 w-full rounded-2xl" />
        <Skeleton className="h-8 w-1/2" />
        <Skeleton className="h-24 w-full" />
      </div>
    )
  }

  const cast = movie.cast

  return (
    <div className="space-y-10">
      <Button variant="ghost" size="sm" onClick={() => history.back()}>
        <ArrowLeft /> Back
      </Button>

      {/* Header */}
      <section className="relative overflow-hidden rounded-2xl">
        {movie.backdrop_url && (
          <img
            src={movie.backdrop_url}
            alt=""
            className="absolute inset-0 size-full object-cover opacity-30"
          />
        )}
        <div className="absolute inset-0 bg-gradient-to-r from-background via-background/80 to-transparent" />

        <div className="relative flex flex-col gap-8 p-6 md:flex-row md:p-10">
          {movie.poster_url && (
            <img
              src={movie.poster_url}
              alt={movie.title}
              className="w-48 shrink-0 self-start rounded-xl shadow-2xl md:w-64"
            />
          )}

          <div className="space-y-4">
            <h1 className="text-3xl font-bold md:text-4xl">
              {movie.title}{' '}
              <span className="font-normal text-muted-foreground">
                {movie.release_date && `(${movie.release_date.slice(0, 4)})`}
              </span>
            </h1>
            {movie.tagline && <p className="italic text-muted-foreground">{movie.tagline}</p>}

            <div className="flex flex-wrap items-center gap-4 text-sm">
              <span className="flex items-center gap-1">
                <Star className="size-4 fill-yellow-400 text-yellow-400" />
                {movie.vote_average.toFixed(1)} / 10
              </span>
              {!!movie.runtime && (
                <span className="flex items-center gap-1 text-muted-foreground">
                  <Clock className="size-4" /> {formatRuntime(movie.runtime)}
                </span>
              )}
            </div>

            <div className="flex flex-wrap gap-2">
              {movie.genres.map((g) => (
                <Badge key={g.id} variant="outline">
                  {g.name}
                </Badge>
              ))}
            </div>

            <div>
              <h2 className="mb-1 font-semibold">Overview</h2>
              <p className="max-w-3xl text-muted-foreground">
                {movie.overview || 'No overview available.'}
              </p>
            </div>

            <div className="flex flex-wrap gap-3 pt-2">
              <WatchlistButton movie={movie} />
              {isAdmin && (
                <Button asChild variant="outline">
                  <Link to={`/admin/movies/${movie.id}/edit`}>
                    <Pencil /> Edit movie
                  </Link>
                </Button>
              )}
              {movie.trailer_key && (
                <Dialog>
                  <DialogTrigger asChild>
                    <Button variant="outline">
                      <Play /> Watch trailer
                    </Button>
                  </DialogTrigger>
                  <DialogContent className="max-w-4xl p-0 sm:max-w-4xl">
                    <DialogTitle className="sr-only">{movie.title} trailer</DialogTitle>
                    <div className="aspect-video">
                      <iframe
                        className="size-full rounded-lg"
                        src={`https://www.youtube-nocookie.com/embed/${movie.trailer_key}?autoplay=1`}
                        title={`${movie.title} trailer`}
                        allow="autoplay; encrypted-media; picture-in-picture"
                        allowFullScreen
                      />
                    </div>
                  </DialogContent>
                </Dialog>
              )}
            </div>
          </div>
        </div>
      </section>

      {/* Cast */}
      {cast.length > 0 && (
        <section className="space-y-4">
          <h2 className="text-2xl font-semibold">Top cast</h2>
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-5">
            {cast.map((person) => (
              <div key={person.id} className="overflow-hidden rounded-xl border bg-card">
                {person.profile_url ? (
                  <img
                    src={person.profile_url}
                    alt={person.name}
                    className="aspect-[2/3] w-full object-cover"
                    loading="lazy"
                  />
                ) : (
                  <div className="aspect-[2/3] w-full bg-muted" />
                )}
                <div className="p-3">
                  <p className="line-clamp-1 font-medium">{person.name}</p>
                  <p className="line-clamp-1 text-sm text-muted-foreground">{person.character}</p>
                </div>
              </div>
            ))}
          </div>
        </section>
      )}

      <ReviewsSection movieId={movie.id} />
    </div>
  )
}
