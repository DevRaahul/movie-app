import axios from 'axios'

// One shared axios instance for the whole app.
// Today it calls TMDB directly; later, point baseURL at your Java API.
export const api = axios.create({
  baseURL: import.meta.env.VITE_API_URL ?? 'https://api.themoviedb.org/3',
  timeout: 10000,
})

// Attach the TMDB token to every request.
api.interceptors.request.use((config) => {
  const token = import.meta.env.VITE_TMDB_TOKEN
  if (token) config.headers.Authorization = `Bearer ${token}`
  return config
})

// Turn API errors into readable messages.
api.interceptors.response.use(
  (response) => response,
  (error) => {
    const message =
      error.response?.data?.status_message ?? error.message ?? 'Something went wrong'
    return Promise.reject(new Error(message))
  },
)
