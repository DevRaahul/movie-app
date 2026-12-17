export interface Movie {
  id: number
  title: string
  overview: string
  poster_path: string | null
  backdrop_path: string | null
  release_date: string
  vote_average: number
  genre_ids: number[]
}

export interface MovieDetails extends Omit<Movie, 'genre_ids'> {
  runtime: number | null
  tagline: string
  genres: { id: number; name: string }[]
}

export interface PagedResponse<T> {
  page: number
  results: T[]
  total_pages: number
  total_results: number
}

export const IMAGE_BASE = 'https://image.tmdb.org/t/p/w500'
