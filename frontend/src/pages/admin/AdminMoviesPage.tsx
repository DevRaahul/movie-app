import { useState } from 'react'
import { Link } from 'react-router-dom'
import { useMutation, useQueryClient } from '@tanstack/react-query'
import { Pencil, Plus, Search, Trash2 } from 'lucide-react'
import { toast } from 'sonner'
import { deleteMovie } from '@/api/admin'
import {
  AlertDialog,
  AlertDialogAction,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
  AlertDialogTrigger,
} from '@/components/ui/alert-dialog'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Skeleton } from '@/components/ui/skeleton'
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table'
import { useDebounce } from '@/hooks/useDebounce'
import { useDocumentTitle } from '@/hooks/useDocumentTitle'
import { movieKeys, usePopularMovies, useSearchMovies } from '@/hooks/useMovies'
import type { Movie } from '@/types/movie'

export default function AdminMoviesPage() {
  useDocumentTitle('Manage movies')
  const [page, setPage] = useState(1)
  const [search, setSearch] = useState('')
  const query = useDebounce(search.trim(), 400)
  const queryClient = useQueryClient()

  // With a search term, list search results; otherwise all movies by popularity
  const all = usePopularMovies(page)
  const found = useSearchMovies(query, page)
  const list = query ? found : all

  const remove = useMutation({
    mutationFn: (movie: Movie) => deleteMovie(movie.id),
    onSuccess: (_, movie) => {
      queryClient.invalidateQueries({ queryKey: movieKeys.all })
      toast(`Deleted "${movie.title}"`)
    },
    onError: (e) => toast.error(e.message),
  })

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center gap-4">
        <h1 className="text-3xl font-bold">Manage movies</h1>
        {list.data && <span className="text-muted-foreground">{list.data.total_results} movies</span>}
        <Button asChild className="ml-auto">
          <Link to="/admin/movies/new">
            <Plus /> Add movie
          </Link>
        </Button>
      </div>

      <div className="relative max-w-sm">
        <Search className="pointer-events-none absolute left-2.5 top-1/2 size-4 -translate-y-1/2 text-muted-foreground" />
        <Input className="pl-8" placeholder="Search by title…" aria-label="Filter movies by title" value={search}
          onChange={(e) => {
            setSearch(e.target.value)
            setPage(1)
          }} />
      </div>

      {list.isError && <p className="text-destructive">{list.error.message}</p>}

      <div className="rounded-xl border">
        <Table>
          <TableHeader>
            <TableRow>
              <TableHead className="w-16">Poster</TableHead>
              <TableHead>Title</TableHead>
              <TableHead className="hidden sm:table-cell">Year</TableHead>
              <TableHead className="hidden sm:table-cell">Rating</TableHead>
              <TableHead className="text-right">Actions</TableHead>
            </TableRow>
          </TableHeader>
          <TableBody>
            {list.isPending && list.fetchStatus !== 'idle'
              ? Array.from({ length: 6 }).map((_, i) => (
                  <TableRow key={i}>
                    <TableCell colSpan={5}>
                      <Skeleton className="h-12 w-full" />
                    </TableCell>
                  </TableRow>
                ))
              : list.data?.results.map((movie) => (
                  <TableRow key={movie.id}>
                    <TableCell>
                      {movie.poster_url ? (
                        <img src={movie.poster_url} alt="" className="h-14 w-10 rounded object-cover" />
                      ) : (
                        <div className="h-14 w-10 rounded bg-muted" />
                      )}
                    </TableCell>
                    <TableCell className="font-medium">
                      <Link to={`/movie/${movie.id}`} className="hover:underline">
                        {movie.title}
                      </Link>
                    </TableCell>
                    <TableCell className="hidden sm:table-cell">{movie.release_date?.slice(0, 4) ?? '—'}</TableCell>
                    <TableCell className="hidden sm:table-cell">{movie.vote_average.toFixed(1)}</TableCell>
                    <TableCell className="text-right">
                      <Button asChild size="sm" variant="ghost">
                        <Link to={`/admin/movies/${movie.id}/edit`}>
                          <Pencil /> Edit
                        </Link>
                      </Button>
                      <AlertDialog>
                        <AlertDialogTrigger asChild>
                          <Button size="sm" variant="ghost" className="text-destructive">
                            <Trash2 /> Delete
                          </Button>
                        </AlertDialogTrigger>
                        <AlertDialogContent>
                          <AlertDialogHeader>
                            <AlertDialogTitle>Delete “{movie.title}”?</AlertDialogTitle>
                            <AlertDialogDescription>
                              This also removes it from every watchlist and deletes its reviews. This can't be undone.
                            </AlertDialogDescription>
                          </AlertDialogHeader>
                          <AlertDialogFooter>
                            <AlertDialogCancel>Cancel</AlertDialogCancel>
                            <AlertDialogAction onClick={() => remove.mutate(movie)}>Delete</AlertDialogAction>
                          </AlertDialogFooter>
                        </AlertDialogContent>
                      </AlertDialog>
                    </TableCell>
                  </TableRow>
                ))}
            {list.data?.results.length === 0 && (
              <TableRow>
                <TableCell colSpan={5} className="py-8 text-center text-muted-foreground">
                  No movies found.
                </TableCell>
              </TableRow>
            )}
          </TableBody>
        </Table>
      </div>

      {list.data && list.data.total_pages > 1 && (
        <div className="flex items-center justify-center gap-4">
          <Button variant="outline" disabled={page === 1} onClick={() => setPage((p) => p - 1)}>
            Previous
          </Button>
          <span className="text-sm text-muted-foreground">
            Page {page} of {list.data.total_pages}
          </span>
          <Button variant="outline" disabled={page >= list.data.total_pages} onClick={() => setPage((p) => p + 1)}>
            Next
          </Button>
        </div>
      )}
    </div>
  )
}
