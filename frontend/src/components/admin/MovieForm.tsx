import { useState } from 'react'
import { Plus, X } from 'lucide-react'
import type { MovieInput } from '@/api/admin'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Textarea } from '@/components/ui/textarea'
import { useGenres } from '@/hooks/useMovies'
import type { MovieDetails } from '@/types/movie'
import { ImageField } from './ImageField'

// The form keeps every field as text; it is converted to MovieInput on submit.
interface FormState {
  title: string
  tagline: string
  overview: string
  release_date: string
  runtime: string
  vote_average: string
  trailer_key: string
  poster_url: string
  backdrop_url: string
  genre_ids: number[]
  cast: { name: string; character: string; profile_url: string }[]
}

const fromMovie = (m?: MovieDetails): FormState => ({
  title: m?.title ?? '',
  tagline: m?.tagline ?? '',
  overview: m?.overview ?? '',
  release_date: m?.release_date ?? '',
  runtime: m?.runtime?.toString() ?? '',
  vote_average: m ? m.vote_average.toString() : '',
  trailer_key: m?.trailer_key ?? '',
  poster_url: m?.poster_url ?? '',
  backdrop_url: m?.backdrop_url ?? '',
  genre_ids: m?.genres.map((g) => g.id) ?? [],
  cast: m?.cast.map((c) => ({ name: c.name, character: c.character ?? '', profile_url: c.profile_url ?? '' })) ?? [],
})

const orNull = (s: string) => (s.trim() ? s.trim() : null)
const numOrNull = (s: string) => (s.trim() ? Number(s) : null)

/** Accepts a YouTube link or just the video id, returns the id. */
const toYoutubeKey = (s: string) => {
  const match = s.match(/(?:v=|youtu\.be\/|embed\/)([\w-]{6,})/)
  return orNull(match ? match[1] : s)
}

const toInput = (f: FormState): MovieInput => ({
  title: f.title.trim(),
  tagline: orNull(f.tagline),
  overview: orNull(f.overview),
  release_date: orNull(f.release_date),
  runtime: numOrNull(f.runtime),
  vote_average: numOrNull(f.vote_average),
  trailer_key: toYoutubeKey(f.trailer_key),
  poster_url: orNull(f.poster_url),
  backdrop_url: orNull(f.backdrop_url),
  genre_ids: f.genre_ids,
  cast: f.cast
    .filter((c) => c.name.trim())
    .map((c) => ({ name: c.name.trim(), character: orNull(c.character), profile_url: orNull(c.profile_url) })),
})

interface MovieFormProps {
  movie?: MovieDetails
  submitLabel: string
  pending: boolean
  error?: string
  onSubmit: (input: MovieInput) => void
  onCancel: () => void
}

export function MovieForm({ movie, submitLabel, pending, error, onSubmit, onCancel }: MovieFormProps) {
  const [form, setForm] = useState<FormState>(() => fromMovie(movie))
  const { data: genres } = useGenres()

  const set = <K extends keyof FormState>(key: K, value: FormState[K]) => setForm((f) => ({ ...f, [key]: value }))
  const text = (key: Exclude<keyof FormState, 'genre_ids' | 'cast'>) => ({
    id: key,
    value: form[key],
    onChange: (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) => set(key, e.target.value),
  })

  const toggleGenre = (id: number) =>
    set('genre_ids', form.genre_ids.includes(id) ? form.genre_ids.filter((g) => g !== id) : [...form.genre_ids, id])

  const updateCast = (i: number, field: keyof FormState['cast'][number], value: string) =>
    set('cast', form.cast.map((c, j) => (j === i ? { ...c, [field]: value } : c)))

  return (
    <form
      className="space-y-8"
      onSubmit={(e) => {
        e.preventDefault()
        onSubmit(toInput(form))
      }}
    >
      {/* Basic info */}
      <section className="grid gap-4 md:grid-cols-2">
        <div className="space-y-2 md:col-span-2">
          <Label htmlFor="title">Title *</Label>
          <Input {...text('title')} required maxLength={255} />
        </div>
        <div className="space-y-2 md:col-span-2">
          <Label htmlFor="tagline">Tagline</Label>
          <Input {...text('tagline')} maxLength={500} />
        </div>
        <div className="space-y-2 md:col-span-2">
          <Label htmlFor="overview">Overview</Label>
          <Textarea {...text('overview')} rows={5} />
        </div>
        <div className="space-y-2">
          <Label htmlFor="release_date">Release date</Label>
          <Input {...text('release_date')} type="date" />
        </div>
        <div className="space-y-2">
          <Label htmlFor="runtime">Runtime (minutes)</Label>
          <Input {...text('runtime')} type="number" min={1} />
        </div>
        <div className="space-y-2">
          <Label htmlFor="vote_average">Rating (0–10)</Label>
          <Input {...text('vote_average')} type="number" min={0} max={10} step={0.1} />
        </div>
        <div className="space-y-2">
          <Label htmlFor="trailer_key">YouTube trailer (link or video id)</Label>
          <Input {...text('trailer_key')} placeholder="https://www.youtube.com/watch?v=…" />
        </div>
      </section>

      {/* Images */}
      <section className="grid gap-6 md:grid-cols-2">
        <ImageField id="poster_url" label="Poster" value={form.poster_url} onChange={(v) => set('poster_url', v)} />
        <ImageField id="backdrop_url" label="Backdrop (wide image)" value={form.backdrop_url}
          onChange={(v) => set('backdrop_url', v)} previewClassName="h-20 w-36" />
      </section>

      {/* Genres */}
      <section className="space-y-2">
        <Label>Genres</Label>
        <div className="flex flex-wrap gap-2">
          {genres?.map((g) => (
            <Button key={g.id} type="button" size="sm" variant={form.genre_ids.includes(g.id) ? 'default' : 'outline'}
              aria-pressed={form.genre_ids.includes(g.id)} onClick={() => toggleGenre(g.id)}>
              {g.name}
            </Button>
          ))}
        </div>
      </section>

      {/* Cast */}
      <section className="space-y-3">
        <div className="flex items-center justify-between">
          <Label>Cast (in order of importance)</Label>
          <Button type="button" size="sm" variant="outline"
            onClick={() => set('cast', [...form.cast, { name: '', character: '', profile_url: '' }])}>
            <Plus /> Add actor
          </Button>
        </div>
        {form.cast.length === 0 && <p className="text-sm text-muted-foreground">No cast added.</p>}
        {form.cast.map((c, i) => (
          <div key={i} className="grid gap-2 rounded-lg border p-3 md:grid-cols-[1fr_1fr_1.5fr_auto]">
            <Input placeholder="Actor name" aria-label={`Actor ${i + 1} name`} value={c.name}
              onChange={(e) => updateCast(i, 'name', e.target.value)} />
            <Input placeholder="Character" aria-label={`Actor ${i + 1} character`} value={c.character}
              onChange={(e) => updateCast(i, 'character', e.target.value)} />
            <Input placeholder="Photo URL" aria-label={`Actor ${i + 1} photo URL`} value={c.profile_url}
              onChange={(e) => updateCast(i, 'profile_url', e.target.value)} />
            <Button type="button" size="icon" variant="ghost" aria-label={`Remove actor ${i + 1}`}
              onClick={() => set('cast', form.cast.filter((_, j) => j !== i))}>
              <X />
            </Button>
          </div>
        ))}
      </section>

      {error && <p className="text-destructive">{error}</p>}
      <div className="flex gap-3">
        <Button type="submit" disabled={pending}>
          {pending ? 'Saving…' : submitLabel}
        </Button>
        <Button type="button" variant="ghost" onClick={onCancel}>
          Cancel
        </Button>
      </div>
    </form>
  )
}
