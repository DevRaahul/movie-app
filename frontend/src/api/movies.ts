import { api } from './client'
import type { Movie, MovieDetails, PagedResponse } from '@/types/movie'

// These call our Java backend (see backend MovieController.java)

export const getPopularMovies = async (page = 1) => {
  const { data } = await api.get<PagedResponse<Movie>>('/movies/popular', { params: { page } })
  return data
}

export const getTrendingMovies = async () => {
  const { data } = await api.get<PagedResponse<Movie>>('/movies/trending')
  return data
}

export const searchMovies = async (query: string, page = 1) => {
  const { data } = await api.get<PagedResponse<Movie>>('/movies/search', {
    params: { query, page },
  })
  return data
}

export const getMovieDetails = async (id: number) => {
  const { data } = await api.get<MovieDetails>(`/movies/${id}`)
  return data
}
