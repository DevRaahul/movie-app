import { Link } from 'react-router-dom'
import { Card, CardContent } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import { Skeleton } from '@/components/ui/skeleton'
import { IMAGE_BASE, type Movie } from '@/types/movie'
import type { WatchlistItem } from '@/api/watchlist'

interface MovieCardProps {
  movie: Movie | WatchlistItem
  action?: React.ReactNode // optional extra button (e.g. "Remove" on the watchlist page)
}

export function MovieCard({ movie, action }: MovieCardProps) {
  return (
    <Card className="group gap-0 overflow-hidden p-0 transition-transform hover:scale-[1.03]">
      <Link to={`/movie/${movie.id}`} className="block">
        {movie.poster_path ? (
          <img
            src={IMAGE_BASE + movie.poster_path}
            alt={movie.title}
            className="aspect-[2/3] w-full object-cover"
            loading="lazy"
          />
        ) : (
          <div className="flex aspect-[2/3] w-full items-center justify-center bg-muted p-4 text-center text-sm text-muted-foreground">
            No poster
          </div>
        )}
      </Link>
      <CardContent className="space-y-2 p-3">
        <Link to={`/movie/${movie.id}`} className="line-clamp-1 font-medium hover:underline">
          {movie.title}
        </Link>
        <div className="flex items-center justify-between text-sm text-muted-foreground">
          <span>{movie.release_date?.slice(0, 4) || '—'}</span>
          <Badge variant="secondary">★ {movie.vote_average.toFixed(1)}</Badge>
        </div>
        {action}
      </CardContent>
    </Card>
  )
}

export function MovieCardSkeleton() {
  return (
    <div className="space-y-2">
      <Skeleton className="aspect-[2/3] w-full rounded-xl" />
      <Skeleton className="h-4 w-3/4" />
    </div>
  )
}
