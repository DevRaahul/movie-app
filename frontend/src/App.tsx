import { useState } from 'react'
import { Button } from '@/components/ui/button'
import { MovieCard, MovieCardSkeleton } from '@/components/movies/MovieCard'
import { usePopularMovies } from '@/hooks/useMovies'

export default function App() {
  const [page, setPage] = useState(1)
  const { data, isPending, isError, error, isFetching } = usePopularMovies(page)

  return (
    <main className="mx-auto max-w-7xl p-6">
      <h1 className="mb-6 text-3xl font-bold">Popular Movies</h1>

      {isError && <p className="text-destructive">Error: {error.message}</p>}

      <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5">
        {isPending
          ? Array.from({ length: 10 }).map((_, i) => <MovieCardSkeleton key={i} />)
          : data?.results.map((movie) => <MovieCard key={movie.id} movie={movie} />)}
      </div>

      <div className="mt-8 flex items-center justify-center gap-4">
        <Button variant="outline" disabled={page === 1} onClick={() => setPage((p) => p - 1)}>
          Previous
        </Button>
        <span className="text-sm text-muted-foreground">
          Page {page} {isFetching && '· loading…'}
        </span>
        <Button
          variant="outline"
          disabled={!data || page >= data.total_pages}
          onClick={() => setPage((p) => p + 1)}
        >
          Next
        </Button>
      </div>
    </main>
  )
}
