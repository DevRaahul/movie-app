import { api } from './client'
import type { Movie } from '@/types/movie'

// The logged-in user's watchlist, stored in MySQL (see backend WatchlistController.java)

export const getWatchlist = async () => {
  const { data } = await api.get<Movie[]>('/watchlist')
  return data
}

export const addToWatchlist = async (movieId: number) => {
  await api.post(`/watchlist/${movieId}`)
}

export const removeFromWatchlist = async (movieId: number) => {
  await api.delete(`/watchlist/${movieId}`)
}
