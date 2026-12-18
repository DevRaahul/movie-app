import { createBrowserRouter } from 'react-router-dom'
import { Layout } from '@/components/layout/Layout'
import HomePage from '@/pages/HomePage'
import SearchPage from '@/pages/SearchPage'
import MovieDetailsPage from '@/pages/MovieDetailsPage'
import WatchlistPage from '@/pages/WatchlistPage'
import NotFoundPage from '@/pages/NotFoundPage'
import ErrorPage from '@/pages/ErrorPage'

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Layout />,
    errorElement: <ErrorPage />,
    children: [
      { index: true, element: <HomePage /> },
      { path: 'search', element: <SearchPage /> },
      { path: 'movie/:id', element: <MovieDetailsPage /> },
      { path: 'watchlist', element: <WatchlistPage /> },
      { path: '*', element: <NotFoundPage /> },
    ],
  },
])
