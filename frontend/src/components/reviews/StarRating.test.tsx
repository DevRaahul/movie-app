import { render, screen } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { describe, expect, it, vi } from 'vitest'
import { StarRating } from './StarRating'

describe('StarRating', () => {
  it('calls onChange with the clicked value', async () => {
    const onChange = vi.fn()
    render(<StarRating value={3} onChange={onChange} />)
    expect(screen.getByRole('radio', { name: '3 out of 10' })).toHaveAttribute('aria-checked', 'true')
    await userEvent.click(screen.getByRole('radio', { name: '8 out of 10' }))
    expect(onChange).toHaveBeenCalledWith(8)
  })

  it('is not clickable without onChange', () => {
    render(<StarRating value={5} />)
    expect(screen.queryAllByRole('radio')).toHaveLength(0)
  })
})
