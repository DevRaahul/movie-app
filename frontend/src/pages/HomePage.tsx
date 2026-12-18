import { Link, useSearchParams } from 'react-router-dom'
import { Button } from '@/components/ui/button'
import { Skeleton } from '@/components/ui/skeleton'
import { MovieCard, MovieCardSkeleton } from '@/components/movies/MovieCard'
import { MovieGrid } from '@/components/movies/MovieGrid'
import { WatchlistButton } from '@/components/movies/WatchlistButton'
import { usePopularMovies, useTrendingMovies } from '@/hooks/useMovies'
import { useDocumentTitle } from '@/hooks/useDocumentTitle'
import { BACKDROP_BASE } from '@/types/movie'

export default function HomePage() {
  useDocumentTitle()
  const [params, setParams] = useSearchParams()
  const page = Math.max(1, Number(params.get('page')) || 1)

  const trending = useTrendingMovies()
  const popular = usePopularMovies(page)
  const hero = trending.data?.results[0]

  const goToPage = (p: number) => {
    setParams(p === 1 ? {} : { page: String(p) })
    document.getElementById('popular')?.scrollIntoView({ behavior: 'smooth' })
  }

  return (
    <div className="space-y-12">
      {/* Hero */}
      {trending.isPending ? (
        <Skeleton className="h-[420px] w-full rounded-2xl" />
      ) : hero ? (
        <section className="relative h-[420px] overflow-hidden rounded-2xl">
          {hero.backdrop_path && (
            <img
              src={BACKDROP_BASE + hero.backdrop_path}
              alt=""
              className="absolute inset-0 size-full object-cover"
            />
          )}
          <div className="absolute inset-0 bg-gradient-to-t from-background via-background/60 to-transparent" />
          <div className="absolute bottom-0 max-w-2xl space-y-4 p-8">
            <p className="text-sm font-medium uppercase tracking-wider text-primary">
              #1 Trending this week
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

      {trending.isError && (
        <p className="text-destructive">Could not load movies: {trending.error.message}</p>
      )}

      {/* Trending row */}
      <section className="space-y-4">
        <h2 className="text-2xl font-semibold">Trending this week</h2>
        <div className="flex snap-x gap-4 overflow-x-auto pb-4">
          {trending.isPending
            ? Array.from({ length: 8 }).map((_, i) => (
                <div key={i} className="w-40 shrink-0">
                  <MovieCardSkeleton />
                </div>
              ))
            : trending.data?.results.slice(1).map((movie) => (
                <div key={movie.id} className="w-40 shrink-0 snap-start">
                  <MovieCard movie={movie} />
                </div>
              ))}
        </div>
      </section>

      {/* Popular grid */}
      <section id="popular" className="scroll-mt-24 space-y-4">
        <h2 className="text-2xl font-semibold">Popular movies</h2>
        {popular.isError && <p className="text-destructive">{popular.error.message}</p>}
        <MovieGrid movies={popular.data?.results} isLoading={popular.isPending} />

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
