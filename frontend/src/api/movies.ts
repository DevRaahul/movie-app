import { api } from './client'
import type { Genre, Movie, MovieDetails, PagedResponse } from '@/types/movie'

// These call our Java backend (see backend MovieController.java)

export const getPopularMovies = async (page = 1, genreId?: number) => {
  const { data } = await api.get<PagedResponse<Movie>>('/movies/popular', {
    params: { page, genre: genreId },
  })
  return data
}

export const getNewReleases = async () => {
  const { data } = await api.get<Movie[]>('/movies/new-releases')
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

export const getGenres = async () => {
  const { data } = await api.get<Genre[]>('/genres')
  return data
}
