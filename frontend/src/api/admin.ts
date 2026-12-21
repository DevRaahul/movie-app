import { api } from './client'
import type { MovieDetails } from '@/types/movie'

// Admin-only calls (the backend rejects them for normal users)

export interface MovieInput {
  title: string
  overview: string | null
  tagline: string | null
  poster_url: string | null
  backdrop_url: string | null
  release_date: string | null
  runtime: number | null
  vote_average: number | null
  trailer_key: string | null
  genre_ids: number[]
  cast: { name: string; character: string | null; profile_url: string | null }[]
}

export const createMovie = async (body: MovieInput) => {
  const { data } = await api.post<MovieDetails>('/movies', body)
  return data
}

export const updateMovie = async (id: number, body: MovieInput) => {
  const { data } = await api.put<MovieDetails>(`/movies/${id}`, body)
  return data
}

export const deleteMovie = async (id: number) => {
  await api.delete(`/movies/${id}`)
}

/** Uploads an image file and returns its public URL. */
export const uploadImage = async (file: File) => {
  const form = new FormData()
  form.append('file', file)
  const { data } = await api.post<{ url: string }>('/uploads', form)
  return data.url
}
