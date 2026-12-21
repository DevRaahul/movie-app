import axios from 'axios'
import { clearSession, getToken } from '@/lib/authStorage'

// One shared axios instance for the whole app. All requests go to our Java backend.
export const api = axios.create({
  baseURL: import.meta.env.VITE_API_URL ?? 'http://localhost:8080/api',
  timeout: 15000,
})

// Send the login token (if any) with every request
api.interceptors.request.use((config) => {
  const token = getToken()
  if (token) config.headers.Authorization = `Bearer ${token}`
  return config
})

// Turn API errors into readable messages.
// The backend sends errors like { status: 404, detail: "Movie not found" }.
api.interceptors.response.use(
  (response) => response,
  (error) => {
    const status = error.response?.status
    // Token expired or invalid: log out locally (login errors are just wrong passwords)
    if (status === 401 && error.config?.headers?.Authorization && !error.config.url?.includes('/auth/login')) {
      clearSession()
    }
    const message = error.response
      ? (error.response.data?.detail ?? `Request failed (${status})`)
      : 'Cannot reach the server. Is the backend running?'
    return Promise.reject(new Error(message))
  },
)
