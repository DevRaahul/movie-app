import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { toast } from 'sonner'
import { addToWatchlist, getWatchlist, removeFromWatchlist } from '@/api/watchlist'
import { useAuth } from '@/hooks/useAuth'
import type { Movie } from '@/types/movie'

// Each user has their own cached list: ['watchlist', userId]
export const watchlistKey = ['watchlist'] as const

export const useWatchlist = () => {
  const { user } = useAuth()
  const query = useQuery({
    queryKey: [...watchlistKey, user?.id],
    queryFn: getWatchlist,
    enabled: !!user, // only when logged in
  })
  const ids = new Set(query.data?.map((m) => m.id))
  return { ...query, isInWatchlist: (id: number) => ids.has(id) }
}

export const useAddToWatchlist = () => {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (movie: Movie) => addToWatchlist(movie.id),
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
