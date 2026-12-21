import { useState } from 'react'
import { Link, useLocation } from 'react-router-dom'
import { Pencil, Star, Trash2 } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Card, CardContent } from '@/components/ui/card'
import { Skeleton } from '@/components/ui/skeleton'
import { useAuth } from '@/hooks/useAuth'
import { useReviewMutations, useReviews } from '@/hooks/useReviews'
import { ReviewForm } from './ReviewForm'
import { StarRating } from './StarRating'

const formatDate = (iso: string) =>
  new Date(iso).toLocaleDateString(undefined, { year: 'numeric', month: 'short', day: 'numeric' })

export function ReviewsSection({ movieId }: { movieId: number }) {
  const { user, isAdmin } = useAuth()
  const location = useLocation()
  const { data, isPending, isError, error } = useReviews(movieId)
  const { create, update, remove } = useReviewMutations(movieId)
  const [editingId, setEditingId] = useState<number | null>(null)

  const myReview = data?.reviews.find((r) => r.user.id === user?.id)

  return (
    <section className="space-y-6">
      <div className="flex flex-wrap items-baseline gap-4">
        <h2 className="text-2xl font-semibold">User reviews</h2>
        {data?.average_rating != null && (
          <span className="flex items-center gap-1 text-muted-foreground">
            <Star className="size-4 fill-yellow-400 text-yellow-400" />
            <span className="font-medium text-foreground">{data.average_rating}</span>/10 · {data.count} review
            {data.count !== 1 && 's'}
          </span>
        )}
      </div>

      {/* Write a review */}
      {!user ? (
        <p className="text-muted-foreground">
          <Link to={`/login?redirect=${encodeURIComponent(location.pathname)}`} className="text-foreground underline">
            Log in
          </Link>{' '}
          to write a review.
        </p>
      ) : (
        !myReview &&
        !isPending && (
          <Card>
            <CardContent className="space-y-2">
              <h3 className="font-medium">Your review</h3>
              <ReviewForm submitLabel="Post review" pending={create.isPending}
                onSubmit={(value) => create.mutate(value)} />
            </CardContent>
          </Card>
        )
      )}

      {/* List */}
      {isError && <p className="text-destructive">{error.message}</p>}
      {isPending ? (
        <Skeleton className="h-24 w-full" />
      ) : data?.reviews.length === 0 ? (
        <p className="text-muted-foreground">No reviews yet. Be the first!</p>
      ) : (
        <ul className="space-y-4">
          {data?.reviews.map((review) => {
            const isMine = review.user.id === user?.id
            return (
              <li key={review.id} className="rounded-xl border p-4">
                {editingId === review.id ? (
                  <ReviewForm
                    initial={{ rating: review.rating, comment: review.comment ?? '' }}
                    submitLabel="Save changes"
                    pending={update.isPending}
                    onCancel={() => setEditingId(null)}
                    onSubmit={(body) =>
                      update.mutate({ id: review.id, body }, { onSuccess: () => setEditingId(null) })
                    }
                  />
                ) : (
                  <div className="space-y-2">
                    <div className="flex flex-wrap items-center gap-x-3 gap-y-1">
                      <span className="font-medium">
                        {review.user.name}
                        {isMine && <span className="text-muted-foreground"> (you)</span>}
                      </span>
                      <StarRating value={review.rating} />
                      <span className="text-sm text-muted-foreground">
                        {review.rating}/10 · {formatDate(review.created_at)}
                        {review.updated_at !== review.created_at && ' (edited)'}
                      </span>
                      <div className="ml-auto flex gap-1">
                        {isMine && (
                          <Button size="sm" variant="ghost" onClick={() => setEditingId(review.id)}>
                            <Pencil /> Edit
                          </Button>
                        )}
                        {(isMine || isAdmin) && (
                          <Button size="sm" variant="ghost" disabled={remove.isPending}
                            onClick={() => {
                              if (window.confirm('Delete this review?')) remove.mutate(review.id)
                            }}>
                            <Trash2 /> Delete
                          </Button>
                        )}
                      </div>
                    </div>
                    {review.comment && <p className="whitespace-pre-line text-muted-foreground">{review.comment}</p>}
                  </div>
                )}
              </li>
            )
          })}
        </ul>
      )}
    </section>
  )
}
