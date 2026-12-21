import { api } from './client'
import type { AuthResponse, User } from '@/types/auth'

export const login = async (body: { email: string; password: string }) => {
  const { data } = await api.post<AuthResponse>('/auth/login', body)
  return data
}

export const register = async (body: { name: string; email: string; password: string }) => {
  const { data } = await api.post<AuthResponse>('/auth/register', body)
  return data
}

export const getMe = async () => {
  const { data } = await api.get<User>('/auth/me')
  return data
}
