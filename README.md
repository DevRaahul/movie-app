# MovieApp

A full-stack movie website: browse and search movies, filter by genre, save a personal watchlist, and rate and review movies. Admins can add, edit and delete movies, and upload posters.

| Part | Technology |
|---|---|
| Frontend | React 19, TypeScript, Vite, TanStack Query, axios, React Router, Tailwind CSS, shadcn/ui |
| Backend | Java 25, Spring Boot 4 (Web, Data JPA, Security with JWT, Validation), Flyway, Swagger UI |
| Database | MySQL 9 |

```
Browser (React, :5173) ──HTTP/JSON──► Spring Boot API (:8080) ──JPA──► MySQL (movie_app)
```

## Run it locally

You need **Java 25**, **Node.js 20.19+** and **MySQL 8+** running on port 3306. Maven isn't needed, because the project includes `mvnw`.

### 1. Backend

```powershell
cd backend
copy .env.example .env      # then edit .env (see below)
.\mvnw spring-boot:run
```

`backend/.env`:

| Key | Meaning |
|---|---|
| `DB_USERNAME`, `DB_PASSWORD` | Your MySQL login. The `movie_app` database is created automatically. |
| `JWT_SECRET` | Any random text, at least 32 characters. It signs login tokens. |
| `ADMIN_EMAIL`, `ADMIN_PASSWORD` | This admin account is created on startup. Use it to manage movies. |

On first start, **Flyway** creates the tables and loads 100 movies (`src/main/resources/db/migration`).
The API runs at http://localhost:8080, with interactive docs at http://localhost:8080/swagger-ui.html.

### 2. Frontend

```powershell
cd frontend
copy .env.example .env      # VITE_API_URL=http://localhost:8080/api
npm install
npm run dev
```

Open http://localhost:5173. Log in with the admin account from `backend/.env` to see the **Admin** page.

## Tests

```powershell
cd backend;  .\mvnw test      # API + unit tests (uses a separate movie_app_test database)
cd frontend; npm test         # component and hook tests (Vitest)
```

## API

| Method | URL | Who |
|---|---|---|
| POST | `/api/auth/register`, `/api/auth/login` | anyone, returns `{ token, user }` |
| GET | `/api/auth/me` | logged in |
| GET | `/api/movies/popular?page=1&genre=3` | anyone |
| GET | `/api/movies/new-releases` | anyone |
| GET | `/api/movies/search?query=...&page=1` | anyone |
| GET | `/api/movies/{id}` | anyone |
| GET | `/api/genres` | anyone |
| POST, PUT, DELETE | `/api/movies`, `/api/movies/{id}` | admin |
| POST | `/api/uploads` (form field `file`) | admin, returns `{ url }` |
| GET, POST, DELETE | `/api/watchlist`, `/api/watchlist/{movieId}` | logged in (own list) |
| GET | `/api/movies/{id}/reviews` | anyone |
| POST | `/api/movies/{id}/reviews` | logged in (one per movie) |
| PUT | `/api/reviews/{id}` | the author |
| DELETE | `/api/reviews/{id}` | the author or an admin |

Logged-in requests send `Authorization: Bearer <token>`. Errors look like `{ "status": 404, "title": "Not Found", "detail": "Movie 9 not found" }`.

## Project structure

```
backend/src/main/java/com/movieapp/
  controller/   URLs (REST endpoints)
  service/      business logic
  repository/   database access (Spring Data JPA)
  entity/       Java classes mapped to tables
  dto/          JSON request/response shapes
  security/     JWT login, roles, CORS
  exception/    errors -> JSON responses
  config/       uploads, Swagger
backend/src/main/resources/db/migration/   SQL migrations (V1..V5)

frontend/src/
  api/          axios calls to the backend
  hooks/        TanStack Query hooks (caching), useAuth
  pages/        one file per page (admin/ for admin pages)
  components/   UI pieces (ui/ = shadcn components)
  lib/          helpers (login storage, query client)
```

## Run everything with Docker

```powershell
copy .env.example .env       # in the project root; fill in the values
docker compose up --build
```

- App: http://localhost:3000
- API: http://localhost:8080

MySQL data and uploaded images are kept in Docker volumes.

## Deploying

- **Database:** any hosted MySQL. Set `SPRING_DATASOURCE_URL`, `DB_USERNAME` and `DB_PASSWORD`.
- **Backend:** build with `backend/Dockerfile` and run on any container host. Set `JWT_SECRET`, `CORS_ALLOWED_ORIGINS` (your frontend's URL), and the admin settings. Uploaded images need a persistent disk at `UPLOAD_DIR`.
- **Frontend:** `npm run build` with `VITE_API_URL=https://your-api/api`, then host the `dist/` folder on any static host, or use `frontend/Dockerfile`. Single-page-app routing must fall back to `index.html` (see `frontend/nginx.conf`).

## Credits

The movie data and images come from [TMDB](https://www.themoviedb.org/). This product uses the TMDB API but is not endorsed or certified by TMDB.
