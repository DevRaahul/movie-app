import { api } from './client'
import type { MovieReviews, Review, ReviewInput } from '@/types/review'

export const getReviews = async (movieId: number) => {
  const { data } = await api.get<MovieReviews>(`/movies/${movieId}/reviews`)
  return data
}

export const createReview = async (movieId: number, body: ReviewInput) => {
  const { data } = await api.post<Review>(`/movies/${movieId}/reviews`, body)
  return data
}

export const updateReview = async (reviewId: number, body: ReviewInput) => {
  const { data } = await api.put<Review>(`/reviews/${reviewId}`, body)
  return data
}

export const deleteReview = async (reviewId: number) => {
  await api.delete(`/reviews/${reviewId}`)
}
