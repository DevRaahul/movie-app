import { keepPreviousData, useQuery } from '@tanstack/react-query'
import {
  getMovieDetails,
  getPopularMovies,
  getTrendingMovies,
  searchMovies,
} from '@/api/movies'

// Central place for cache keys, so they never get mistyped.
export const movieKeys = {
  all: ['movies'] as const,
  popular: (page: number) => [...movieKeys.all, 'popular', page] as const,
  trending: () => [...movieKeys.all, 'trending'] as const,
  search: (query: string) => [...movieKeys.all, 'search', query] as const,
  detail: (id: number) => [...movieKeys.all, 'detail', id] as const,
}

export const usePopularMovies = (page = 1) =>
  useQuery({
    queryKey: movieKeys.popular(page),
    queryFn: () => getPopularMovies(page),
    placeholderData: keepPreviousData, // keep showing the old page while the next one loads
  })

export const useTrendingMovies = () =>
  useQuery({
    queryKey: movieKeys.trending(),
    queryFn: getTrendingMovies,
  })

export const useSearchMovies = (query: string) =>
  useQuery({
    queryKey: movieKeys.search(query),
    queryFn: () => searchMovies(query),
    enabled: query.trim().length > 0,
  })

export const useMovieDetails = (id: number) =>
  useQuery({
    queryKey: movieKeys.detail(id),
    queryFn: () => getMovieDetails(id),
    enabled: id > 0,
  })
