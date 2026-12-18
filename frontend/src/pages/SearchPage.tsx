import { useEffect, useState } from 'react'
import { useSearchParams } from 'react-router-dom'
import { Search } from 'lucide-react'
import { Input } from '@/components/ui/input'
import { MovieGrid } from '@/components/movies/MovieGrid'
import { useSearchMovies } from '@/hooks/useMovies'
import { useDebounce } from '@/hooks/useDebounce'
import { useDocumentTitle } from '@/hooks/useDocumentTitle'

export default function SearchPage() {
  const [params, setParams] = useSearchParams()
  const urlQuery = params.get('q') ?? ''
  const [input, setInput] = useState(urlQuery)
  const [lastUrlQuery, setLastUrlQuery] = useState(urlQuery)
  const debounced = useDebounce(input.trim(), 400)

  // If the URL changed from outside (navbar search, Back button), show that query in the box.
  // Adjusting state during render is React's recommended alternative to an effect here.
  if (urlQuery !== lastUrlQuery) {
    setLastUrlQuery(urlQuery)
    if (urlQuery !== input.trim()) setInput(urlQuery)
  }

  useDocumentTitle(debounced ? `Search: ${debounced}` : 'Search')

  // Write the debounced text into the URL (?q=...)
  useEffect(() => {
    if (debounced !== urlQuery) setParams(debounced ? { q: debounced } : {}, { replace: true })
  }, [debounced]) // eslint-disable-line react-hooks/exhaustive-deps

  const { data, isFetching, isError, error } = useSearchMovies(debounced)

  return (
    <div className="space-y-8">
      <div className="relative mx-auto max-w-2xl">
        <Search className="pointer-events-none absolute left-3 top-1/2 size-5 -translate-y-1/2 text-muted-foreground" />
        <Input
          autoFocus
          value={input}
          onChange={(e) => setInput(e.target.value)}
          placeholder="Search for a movie…"
          className="h-12 pl-10 text-base"
        />
      </div>

      {!debounced && (
        <p className="text-center text-muted-foreground">Start typing to search movies.</p>
      )}

      {isError && <p className="text-center text-destructive">{error.message}</p>}

      {debounced && (
        <>
          {data && !isFetching && (
            <p className="text-sm text-muted-foreground">
              {data.total_results.toLocaleString()} results for “{debounced}”
            </p>
          )}
          {data?.results.length === 0 && !isFetching ? (
            <p className="py-12 text-center text-muted-foreground">
              No movies found. Try a different title.
            </p>
          ) : (
            <MovieGrid movies={data?.results} isLoading={isFetching && !data} />
          )}
        </>
      )}
    </div>
  )
}
