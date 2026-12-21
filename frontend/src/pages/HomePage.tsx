import { Link, useSearchParams } from 'react-router-dom'
import { Button } from '@/components/ui/button'
import { Skeleton } from '@/components/ui/skeleton'
import { MovieCard, MovieCardSkeleton } from '@/components/movies/MovieCard'
import { MovieGrid } from '@/components/movies/MovieGrid'
import { WatchlistButton } from '@/components/movies/WatchlistButton'
import { GenreFilter } from '@/components/movies/GenreFilter'
import { useGenres, useNewReleases, usePopularMovies } from '@/hooks/useMovies'
import { useDocumentTitle } from '@/hooks/useDocumentTitle'

export default function HomePage() {
  useDocumentTitle()
  const [params, setParams] = useSearchParams()
  const page = Math.max(1, Number(params.get('page')) || 1)
  const genreId = Number(params.get('genre')) || undefined

  const newReleases = useNewReleases()
  const popular = usePopularMovies(page, genreId)
  const genreName = useGenres().data?.find((g) => g.id === genreId)?.name
  const hero = newReleases.data?.[0]

  // Page and genre live in the URL (?page=2&genre=3), so Back and refresh keep them
  const updateUrl = (p: number, g?: number) => {
    const next: Record<string, string> = {}
    if (p > 1) next.page = String(p)
    if (g) next.genre = String(g)
    setParams(next)
    document.getElementById('popular')?.scrollIntoView({ behavior: 'smooth' })
  }
  const goToPage = (p: number) => updateUrl(p, genreId)

  return (
    <div className="space-y-12">
      {/* Hero */}
      {newReleases.isPending ? (
        <Skeleton className="h-[420px] w-full rounded-2xl" />
      ) : hero ? (
        <section className="relative h-[420px] overflow-hidden rounded-2xl">
          {hero.backdrop_url && (
            <img
              src={hero.backdrop_url}
              alt=""
              className="absolute inset-0 size-full object-cover"
            />
          )}
          <div className="absolute inset-0 bg-gradient-to-t from-background via-background/60 to-transparent" />
          <div className="absolute bottom-0 max-w-2xl space-y-4 p-8">
            <p className="text-sm font-medium uppercase tracking-wider text-primary">
              Newest release
            </p>
            <h1 className="text-4xl font-bold md:text-5xl">{hero.title}</h1>
            <p className="line-clamp-3 text-muted-foreground">{hero.overview}</p>
            <div className="flex gap-3">
              <Button asChild>
                <Link to={`/movie/${hero.id}`}>View details</Link>
              </Button>
              <WatchlistButton movie={hero} />
            </div>
          </div>
        </section>
      ) : null}

      {newReleases.isError && (
        <p className="text-destructive">Could not load movies: {newReleases.error.message}</p>
      )}

      {/* New releases row */}
      <section className="space-y-4">
        <h2 className="text-2xl font-semibold">New releases</h2>
        <div className="flex snap-x gap-4 overflow-x-auto pb-4">
          {newReleases.isPending
            ? Array.from({ length: 8 }).map((_, i) => (
                <div key={i} className="w-40 shrink-0">
                  <MovieCardSkeleton />
                </div>
              ))
            : newReleases.data?.slice(1).map((movie) => (
                <div key={movie.id} className="w-40 shrink-0 snap-start">
                  <MovieCard movie={movie} />
                </div>
              ))}
        </div>
      </section>

      {/* Popular grid */}
      <section id="popular" className="scroll-mt-24 space-y-4">
        <h2 className="text-2xl font-semibold">{genreName ? `Popular ${genreName} movies` : 'Popular movies'}</h2>
        <GenreFilter selected={genreId} onChange={(g) => updateUrl(1, g)} />
        {popular.isError && <p className="text-destructive">{popular.error.message}</p>}
        {popular.data?.results.length === 0 ? (
          <p className="py-12 text-center text-muted-foreground">No movies in this genre yet.</p>
        ) : (
          <MovieGrid movies={popular.data?.results} isLoading={popular.isPending} />
        )}

        <div className="flex items-center justify-center gap-4 pt-4">
          <Button variant="outline" disabled={page === 1} onClick={() => goToPage(page - 1)}>
            Previous
          </Button>
          <span className="text-sm text-muted-foreground">
            Page {page}
            {popular.isFetching && !popular.isPending && ' · loading…'}
          </span>
          <Button
            variant="outline"
            disabled={!popular.data || page >= Math.min(popular.data.total_pages, 500)}
            onClick={() => goToPage(page + 1)}
          >
            Next
          </Button>
        </div>
      </section>
    </div>
  )
}
