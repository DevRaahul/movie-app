import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { toast } from 'sonner'
import { createReview, deleteReview, getReviews, updateReview } from '@/api/reviews'
import type { ReviewInput } from '@/types/review'

const reviewsKey = (movieId: number) => ['reviews', movieId] as const

export const useReviews = (movieId: number) =>
  useQuery({
    queryKey: reviewsKey(movieId),
    queryFn: () => getReviews(movieId),
    enabled: movieId > 0,
  })

/** Create, edit and delete reviews of one movie; each refreshes the list afterwards. */
export const useReviewMutations = (movieId: number) => {
  const queryClient = useQueryClient()
  const refresh = () => queryClient.invalidateQueries({ queryKey: reviewsKey(movieId) })
  const onError = (error: Error) => toast.error(error.message)

  return {
    create: useMutation({
      mutationFn: (body: ReviewInput) => createReview(movieId, body),
      onSuccess: () => {
        refresh()
        toast.success('Thanks! Your review was posted')
      },
      onError,
    }),
    update: useMutation({
      mutationFn: ({ id, body }: { id: number; body: ReviewInput }) => updateReview(id, body),
      onSuccess: () => {
        refresh()
        toast.success('Review updated')
      },
      onError,
    }),
    remove: useMutation({
      mutationFn: (id: number) => deleteReview(id),
      onSuccess: () => {
        refresh()
        toast('Review deleted')
      },
      onError,
    }),
  }
}
