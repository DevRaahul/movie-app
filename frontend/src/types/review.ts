export interface Review {
  id: number
  rating: number
  comment: string | null
  created_at: string
  updated_at: string
  user: { id: number; name: string }
}

export interface MovieReviews {
  average_rating: number | null
  count: number
  reviews: Review[]
}

export interface ReviewInput {
  rating: number
  comment: string
}
