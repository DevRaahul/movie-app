import { render, screen } from '@testing-library/react'
import { MemoryRouter } from 'react-router-dom'
import { describe, expect, it } from 'vitest'
import { MovieCard } from './MovieCard'
import type { Movie } from '@/types/movie'

const movie: Movie = {
  id: 7,
  title: 'Inception',
  overview: 'Dreams',
  poster_url: 'https://img.example/p.jpg',
  backdrop_url: null,
  release_date: '2010-07-15',
  vote_average: 8.37,
}

const renderCard = (m: Movie) =>
  render(
    <MemoryRouter>
      <MovieCard movie={m} />
    </MemoryRouter>,
  )

describe('MovieCard', () => {
  it('shows title, year, rating and links to the details page', () => {
    renderCard(movie)
    expect(screen.getByText('Inception')).toHaveAttribute('href', '/movie/7')
    expect(screen.getByText('2010')).toBeInTheDocument()
    expect(screen.getByText('★ 8.4')).toBeInTheDocument()
    expect(screen.getByAltText('Inception')).toHaveAttribute('src', movie.poster_url)
  })

  it('shows a placeholder when there is no poster or date', () => {
    renderCard({ ...movie, poster_url: null, release_date: null })
    expect(screen.getByText('No poster')).toBeInTheDocument()
    expect(screen.getByText('—')).toBeInTheDocument()
  })
})
