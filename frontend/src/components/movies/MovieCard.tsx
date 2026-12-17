import { Card, CardContent } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import { IMAGE_BASE, type Movie } from '@/types/movie'

export function MovieCard({ movie }: { movie: Movie }) {
  return (
    <Card className="overflow-hidden p-0 gap-0 transition-transform hover:scale-[1.03]">
      {movie.poster_path ? (
        <img
          src={IMAGE_BASE + movie.poster_path}
          alt={movie.title}
          className="aspect-[2/3] w-full object-cover"
          loading="lazy"
        />
      ) : (
        <div className="aspect-[2/3] w-full bg-muted" />
      )}
      <CardContent className="space-y-1 p-3">
        <p className="line-clamp-1 font-medium">{movie.title}</p>
        <div className="flex items-center justify-between text-sm text-muted-foreground">
          <span>{movie.release_date?.slice(0, 4) || '—'}</span>
          <Badge variant="secondary">★ {movie.vote_average.toFixed(1)}</Badge>
        </div>
      </CardContent>
    </Card>
  )
}

export function MovieCardSkeleton() {
  return (
    <div className="space-y-2">
      <div className="aspect-[2/3] w-full animate-pulse rounded-xl bg-muted" />
    </div>
  )
}
