import { Star } from 'lucide-react'
import { cn } from '@/lib/utils'

/** Shows a 1-10 rating as 10 small stars. If onChange is given, the stars can be clicked. */
export function StarRating({
  value,
  onChange,
  size = 'sm',
}: {
  value: number
  onChange?: (value: number) => void
  size?: 'sm' | 'lg'
}) {
  const icon = size === 'lg' ? 'size-6' : 'size-3.5'
  return (
    <div className="flex items-center gap-0.5" role={onChange ? 'radiogroup' : undefined} aria-label="Rating">
      {Array.from({ length: 10 }, (_, i) => i + 1).map((n) => {
        const star = (
          <Star className={cn(icon, n <= value ? 'fill-yellow-400 text-yellow-400' : 'text-muted-foreground/40')} />
        )
        return onChange ? (
          <button key={n} type="button" role="radio" aria-checked={n === value} aria-label={`${n} out of 10`}
            onClick={() => onChange(n)} className="rounded p-0.5 hover:scale-110 focus-visible:outline-2">
            {star}
          </button>
        ) : (
          <span key={n}>{star}</span>
        )
      })}
    </div>
  )
}
