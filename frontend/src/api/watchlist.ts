import type { Movie } from '@/types/movie'

// Temporary storage in the browser (localStorage).
// When the Java backend is ready, replace these bodies with axios calls, e.g.
//   getWatchlist      -> api.get('/watchlist')
//   addToWatchlist    -> api.post('/watchlist', { movieId })
//   removeFromWatchlist -> api.delete(`/watchlist/${id}`)
// The hooks in useWatchlist.ts will not need to change.

const STORAGE_KEY = 'movie-app:watchlist'

export type WatchlistItem = Pick<
  Movie,
  'id' | 'title' | 'poster_path' | 'backdrop_path' | 'release_date' | 'vote_average' | 'overview'
>

const read = (): WatchlistItem[] => {
  try {
    return JSON.parse(localStorage.getItem(STORAGE_KEY) ?? '[]')
  } catch {
    return []
  }
}

const write = (items: WatchlistItem[]) =>
  localStorage.setItem(STORAGE_KEY, JSON.stringify(items))

export const getWatchlist = async (): Promise<WatchlistItem[]> => read()

export const addToWatchlist = async (movie: Movie): Promise<void> => {
  const items = read()
  if (items.some((m) => m.id === movie.id)) return
  const { id, title, poster_path, backdrop_path, release_date, vote_average, overview } = movie
  write([{ id, title, poster_path, backdrop_path, release_date, vote_average, overview }, ...items])
}

export const removeFromWatchlist = async (id: number): Promise<void> => {
  write(read().filter((m) => m.id !== id))
}
