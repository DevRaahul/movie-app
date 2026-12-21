import { useNavigate, useParams } from 'react-router-dom'
import { useMutation, useQueryClient } from '@tanstack/react-query'
import { toast } from 'sonner'
import { createMovie, updateMovie, type MovieInput } from '@/api/admin'
import { MovieForm } from '@/components/admin/MovieForm'
import { Skeleton } from '@/components/ui/skeleton'
import { movieKeys, useMovieDetails } from '@/hooks/useMovies'
import { useDocumentTitle } from '@/hooks/useDocumentTitle'

/** /admin/movies/new  and  /admin/movies/:id/edit */
export default function MovieFormPage() {
  const { id } = useParams()
  const movieId = Number(id) || 0
  const isEdit = movieId > 0
  const navigate = useNavigate()
  const queryClient = useQueryClient()
  const existing = useMovieDetails(movieId)

  useDocumentTitle(isEdit ? `Edit ${existing.data?.title ?? 'movie'}` : 'Add movie')

  const mutation = useMutation({
    mutationFn: (input: MovieInput) => (isEdit ? updateMovie(movieId, input) : createMovie(input)),
    onSuccess: (movie) => {
      queryClient.invalidateQueries({ queryKey: movieKeys.all })
      toast.success(isEdit ? 'Movie updated' : 'Movie added')
      navigate(`/movie/${movie.id}`)
    },
  })

  return (
    <div className="mx-auto max-w-3xl space-y-6">
      <h1 className="text-3xl font-bold">{isEdit ? 'Edit movie' : 'Add a movie'}</h1>
      {isEdit && existing.isPending ? (
        <Skeleton className="h-96 w-full" />
      ) : isEdit && existing.isError ? (
        <p className="text-destructive">{existing.error.message}</p>
      ) : (
        <MovieForm
          key={movieId}
          movie={existing.data}
          submitLabel={isEdit ? 'Save changes' : 'Add movie'}
          pending={mutation.isPending}
          error={mutation.isError ? mutation.error.message : undefined}
          onSubmit={(input) => mutation.mutate(input)}
          onCancel={() => navigate(-1)}
        />
      )}
    </div>
  )
}
