import { useState } from 'react'
import { Button } from '@/components/ui/button'
import { Textarea } from '@/components/ui/textarea'
import { StarRating } from './StarRating'
import type { ReviewInput } from '@/types/review'

interface ReviewFormProps {
  initial?: ReviewInput
  submitLabel: string
  pending: boolean
  onSubmit: (value: ReviewInput) => void
  onCancel?: () => void
}

export function ReviewForm({ initial, submitLabel, pending, onSubmit, onCancel }: ReviewFormProps) {
  const [rating, setRating] = useState(initial?.rating ?? 0)
  const [comment, setComment] = useState(initial?.comment ?? '')

  return (
    <form
      className="space-y-3"
      onSubmit={(e) => {
        e.preventDefault()
        if (rating > 0) onSubmit({ rating, comment })
      }}
    >
      <div className="flex flex-wrap items-center gap-3">
        <StarRating value={rating} onChange={setRating} size="lg" />
        <span className="text-sm text-muted-foreground">{rating ? `${rating}/10` : 'Pick a rating'}</span>
      </div>
      <Textarea
        value={comment}
        onChange={(e) => setComment(e.target.value)}
        placeholder="What did you think? (optional)"
        maxLength={2000}
        rows={3}
        aria-label="Comment"
      />
      <div className="flex gap-2">
        <Button type="submit" disabled={pending || rating === 0}>
          {pending ? 'Saving…' : submitLabel}
        </Button>
        {onCancel && (
          <Button type="button" variant="ghost" onClick={onCancel}>
            Cancel
          </Button>
        )}
      </div>
    </form>
  )
}
