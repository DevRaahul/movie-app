import { render, screen } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { describe, expect, it, vi } from 'vitest'
import { MovieForm } from './MovieForm'

// The form loads genres from the API; give it fixed ones instead
vi.mock('@/hooks/useMovies', () => ({
  useGenres: () => ({ data: [{ id: 1, name: 'Action' }, { id: 2, name: 'Drama' }] }),
}))

describe('MovieForm', () => {
  it('turns the form into the API request', async () => {
    const onSubmit = vi.fn()
    render(<MovieForm submitLabel="Add movie" pending={false} onSubmit={onSubmit} onCancel={() => {}} />)
    const user = userEvent.setup()

    await user.type(screen.getByLabelText('Title *'), '  My Movie  ')
    await user.type(screen.getByLabelText('Runtime (minutes)'), '120')
    await user.type(screen.getByLabelText(/YouTube trailer/), 'https://www.youtube.com/watch?v=dQw4w9WgXcQ')
    await user.click(screen.getByRole('button', { name: 'Drama' }))
    await user.click(screen.getByRole('button', { name: /Add actor/ }))
    await user.type(screen.getByLabelText('Actor 1 name'), 'Ann')
    await user.click(screen.getByRole('button', { name: /Add actor/ })) // an empty row is ignored
    await user.click(screen.getByRole('button', { name: 'Add movie' }))

    expect(onSubmit).toHaveBeenCalledWith({
      title: 'My Movie',
      tagline: null,
      overview: null,
      release_date: null,
      runtime: 120,
      vote_average: null,
      trailer_key: 'dQw4w9WgXcQ', // the id is taken out of the link
      poster_url: null,
      backdrop_url: null,
      genre_ids: [2],
      cast: [{ name: 'Ann', character: null, profile_url: null }],
    })
  })
})
