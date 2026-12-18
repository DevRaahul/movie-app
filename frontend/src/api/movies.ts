import { api } from './client'
import type { Movie, MovieDetails, PagedResponse } from '@/types/movie'

export const getPopularMovies = async (page = 1) => {
  const { data } = await api.get<PagedResponse<Movie>>('/movie/popular', { params: { page } })
  return data
}

export const getTrendingMovies = async () => {
  const { data } = await api.get<PagedResponse<Movie>>('/trending/movie/week')
  return data
}

export const searchMovies = async (query: string, page = 1) => {
  const { data } = await api.get<PagedResponse<Movie>>('/search/movie', {
    params: { query, page },
  })
  return data
}

export const getMovieDetails = async (id: number) => {
  const { data } = await api.get<MovieDetails>(`/movie/${id}`, {
    params: { append_to_response: 'credits,videos' },
  })
  return data
}
