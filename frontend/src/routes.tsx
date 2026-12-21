import { createBrowserRouter } from 'react-router-dom'
import { Layout } from '@/components/layout/Layout'
import { RequireAdmin, RequireAuth } from '@/components/auth/RequireAuth'
import HomePage from '@/pages/HomePage'
import SearchPage from '@/pages/SearchPage'
import MovieDetailsPage from '@/pages/MovieDetailsPage'
import WatchlistPage from '@/pages/WatchlistPage'
import LoginPage from '@/pages/LoginPage'
import RegisterPage from '@/pages/RegisterPage'
import AdminMoviesPage from '@/pages/admin/AdminMoviesPage'
import MovieFormPage from '@/pages/admin/MovieFormPage'
import NotFoundPage from '@/pages/NotFoundPage'
import ErrorPage from '@/pages/ErrorPage'

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Layout />,
    errorElement: <ErrorPage />,
    children: [
      // Anyone
      { index: true, element: <HomePage /> },
      { path: 'search', element: <SearchPage /> },
      { path: 'movie/:id', element: <MovieDetailsPage /> },
      { path: 'login', element: <LoginPage /> },
      { path: 'register', element: <RegisterPage /> },

      // Logged-in users
      {
        element: <RequireAuth />,
        children: [{ path: 'watchlist', element: <WatchlistPage /> }],
      },

      // Admins
      {
        path: 'admin',
        element: <RequireAdmin />,
        children: [
          { index: true, element: <AdminMoviesPage /> },
          { path: 'movies/new', element: <MovieFormPage /> },
          { path: 'movies/:id/edit', element: <MovieFormPage /> },
        ],
      },

      { path: '*', element: <NotFoundPage /> },
    ],
  },
])
