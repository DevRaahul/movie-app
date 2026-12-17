import { QueryClient } from '@tanstack/react-query'

export const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      staleTime: 1000 * 60 * 5, // data counts as fresh for 5 min (no refetch)
      gcTime: 1000 * 60 * 30, // unused data stays in cache for 30 min
      retry: 1,
      refetchOnWindowFocus: false,
    },
  },
})
