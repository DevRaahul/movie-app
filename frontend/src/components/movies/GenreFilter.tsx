import { Button } from '@/components/ui/button'
import { useGenres } from '@/hooks/useMovies'

interface GenreFilterProps {
  selected?: number
  onChange: (genreId?: number) => void
}

/** A row of genre buttons. "All" clears the filter. */
export function GenreFilter({ selected, onChange }: GenreFilterProps) {
  const { data: genres } = useGenres()
  if (!genres?.length) return null

  return (
    <div className="flex gap-2 overflow-x-auto pb-2" role="group" aria-label="Filter by genre">
      <Button size="sm" variant={selected ? 'outline' : 'default'} onClick={() => onChange(undefined)}
        aria-pressed={!selected}>
        All
      </Button>
      {genres.map((g) => (
        <Button key={g.id} size="sm" variant={selected === g.id ? 'default' : 'outline'}
          onClick={() => onChange(g.id)} aria-pressed={selected === g.id} className="shrink-0">
          {g.name}
        </Button>
      ))}
    </div>
  )
}
