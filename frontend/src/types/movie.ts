// These match the JSON from our Java backend (see backend dto/ folder)

export interface Movie {
  id: number
  title: string
  overview: string | null
  poster_url: string | null
  backdrop_url: string | null
  release_date: string | null
  vote_average: number
}

export interface Genre {
  id: number
  name: string
}

export interface CastMember {
  id: number
  name: string
  character: string | null
  profile_url: string | null
}

export interface MovieDetails extends Movie {
  tagline: string | null
  runtime: number | null
  trailer_key: string | null
  genres: Genre[]
  cast: CastMember[]
}

export interface PagedResponse<T> {
  page: number
  results: T[]
  total_pages: number
  total_results: number
}
