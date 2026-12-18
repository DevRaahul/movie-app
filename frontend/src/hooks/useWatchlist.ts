import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { toast } from 'sonner'
import { addToWatchlist, getWatchlist, removeFromWatchlist } from '@/api/watchlist'
import type { Movie } from '@/types/movie'

export const watchlistKey = ['watchlist'] as const

export const useWatchlist = () => {
  const query = useQuery({ queryKey: watchlistKey, queryFn: getWatchlist })
  const ids = new Set(query.data?.map((m) => m.id))
  return { ...query, isInWatchlist: (id: number) => ids.has(id) }
}

export const useAddToWatchlist = () => {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (movie: Movie) => addToWatchlist(movie),
    onSuccess: (_, movie) => {
      queryClient.invalidateQueries({ queryKey: watchlistKey })
      toast.success(`Added "${movie.title}" to your watchlist`)
    },
    onError: (error) => toast.error(error.message),
  })
}

export const useRemoveFromWatchlist = () => {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: ({ id }: { id: number; title: string }) => removeFromWatchlist(id),
    onSuccess: (_, { title }) => {
      queryClient.invalidateQueries({ queryKey: watchlistKey })
      toast(`Removed "${title}" from your watchlist`)
    },
    onError: (error) => toast.error(error.message),
  })
}
