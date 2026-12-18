import { Outlet, ScrollRestoration } from 'react-router-dom'
import { Navbar } from './Navbar'

export function Layout() {
  return (
    <div className="min-h-screen bg-background text-foreground">
      <Navbar />
      <main className="mx-auto max-w-7xl px-6 py-8">
        <Outlet />
      </main>
      {/* Scrolls to top on new pages, restores position on Back */}
      <ScrollRestoration />
    </div>
  )
}
