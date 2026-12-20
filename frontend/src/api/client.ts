import axios from 'axios'

// One shared axios instance for the whole app.
// All requests go to our Java backend, which talks to TMDB for us
// (so the TMDB token never reaches the browser).
export const api = axios.create({
  baseURL: import.meta.env.VITE_API_URL ?? 'http://localhost:8080/api',
  timeout: 10000,
})

// Turn API errors into readable messages.
// The backend sends errors like { status: 404, detail: "Movie not found" }.
api.interceptors.response.use(
  (response) => response,
  (error) => {
    const message = error.response
      ? (error.response.data?.detail ?? `Request failed (${error.response.status})`)
      : 'Cannot reach the server. Is the backend running?'
    return Promise.reject(new Error(message))
  },
)
