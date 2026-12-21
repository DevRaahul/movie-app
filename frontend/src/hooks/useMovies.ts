import { keepPreviousData, useQuery } from '@tanstack/react-query'
import {
  getGenres,
  getMovieDetails,
  getNewReleases,
  getPopularMovies,
  searchMovies,
} from '@/api/movies'

// Central place for cache keys, so they never get mistyped.
// Everything under ['movies'] is refreshed after an admin changes a movie.
export const movieKeys = {
  all: ['movies'] as const,
  popular: (page: number, genreId?: number) => [...movieKeys.all, 'popular', page, genreId ?? 'all'] as const,
  newReleases: () => [...movieKeys.all, 'new-releases'] as const,
  search: (query: string, page = 1) => [...movieKeys.all, 'search', query, page] as const,
  detail: (id: number) => [...movieKeys.all, 'detail', id] as const,
}

export const usePopularMovies = (page = 1, genreId?: number) =>
  useQuery({
    queryKey: movieKeys.popular(page, genreId),
    queryFn: () => getPopularMovies(page, genreId),
    placeholderData: keepPreviousData, // keep showing the old page while the next one loads
  })

export const useNewReleases = () =>
  useQuery({
    queryKey: movieKeys.newReleases(),
    queryFn: getNewReleases,
  })

export const useSearchMovies = (query: string, page = 1) =>
  useQuery({
    queryKey: movieKeys.search(query, page),
    queryFn: () => searchMovies(query, page),
    enabled: query.trim().length > 0,
  })

export const useMovieDetails = (id: number) =>
  useQuery({
    queryKey: movieKeys.detail(id),
    queryFn: () => getMovieDetails(id),
    enabled: id > 0,
  })

export const useGenres = () =>
  useQuery({
    queryKey: ['genres'],
    queryFn: getGenres,
    staleTime: 1000 * 60 * 60, // genres rarely change
  })
