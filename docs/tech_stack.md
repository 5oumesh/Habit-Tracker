# 🛠️ Tech Stack — Habit Tracker with AI Coach

Exact package versions pinned as of **2026-02-27**. No ranges, no vagueness.

---

## Runtime & Tooling

| Tool | Version | Purpose |
|---|---|---|
| Node.js | **22.x LTS** | Runtime for backend + build tools |
| npm | **11.11.0** | Package manager |

---

## Frontend

> Directory: `habit_tracker/frontend/`

### Core Framework

| Package | Version | Purpose |
|---|---|---|
| `react` | **18.3.1** | UI rendering |
| `react-dom` | **18.3.1** | React DOM renderer |
| `vite` | **7.2.2** | Build tool + dev server (port 5173) |
| `@vitejs/plugin-react` | **4.4.1** | Vite plugin for React JSX + HMR |

### Routing

| Package | Version | Purpose |
|---|---|---|
| `react-router-dom` | **7.1.3** | Client-side routing, `<BrowserRouter>`, `<Route>`, `useNavigate` |

### Authentication

| Package | Version | Purpose |
|---|---|---|
| `@clerk/clerk-react` | **5.61.1** | `<ClerkProvider>`, `<SignIn />`, `<SignUp />`, `useUser`, `useAuth`, `<SignedIn>`, `<RedirectToSignIn>` |

### Styling

| Package | Version | Purpose |
|---|---|---|
| `tailwindcss` | **4.2.1** | Utility-first CSS framework |
| `@tailwindcss/vite` | **4.2.1** | Vite plugin for Tailwind v4 (replaces postcss config) |

> **Note:** Tailwind v4 uses a Vite plugin, **no `postcss.config.js` or `tailwind.config.js` needed**. Configuration is done via CSS `@theme` directives.

### HTTP Client

| Package | Version | Purpose |
|---|---|---|
| `axios` | **1.13.5** | HTTP requests to backend API with auto JWT injection |

### Charts & Visualization

| Package | Version | Purpose |
|---|---|---|
| `recharts` | **3.7.0** | Bar charts, line charts, pie charts |

### Supabase (Frontend — DB only, no auth)

| Package | Version | Purpose |
|---|---|---|
| `@supabase/supabase-js` | **2.49.1** | Supabase JS client (anon key, read-only queries) |

---

## Backend

> Directory: `habit_tracker/backend/`

### Framework & Server

| Package | Version | Purpose |
|---|---|---|
| `express` | **5.2.1** | HTTP server, REST API routing |
| `cors` | **2.8.6** | Cross-origin requests from frontend |

### Authentication (Server-side)

| Package | Version | Purpose |
|---|---|---|
| `@clerk/express` | **1.x** | `clerkMiddleware()`, `getAuth()` — verifies Clerk JWT on every protected route |
| `@clerk/backend` | **2.32.1** | Clerk backend utilities (user lookup, session validation) |

> **Note:** `@clerk/clerk-sdk-node` is **deprecated** as of Jan 2025. We use `@clerk/express` instead.

### Database

| Package | Version | Purpose |
|---|---|---|
| `@supabase/supabase-js` | **2.49.1** | Supabase client with `service_role` key for all DB reads/writes |

### AI

| Package | Version | Purpose |
|---|---|---|
| `@anthropic-ai/sdk` | **0.78.0** | Claude API client — `claude-3-5-haiku-20241022` model for AI coach |

### Utilities

| Package | Version | Purpose |
|---|---|---|
| `dotenv` | **17.3.1** | Loads `.env` into `process.env` |
| `morgan` | **1.10.0** | HTTP request logger middleware |

### Dev Dependencies

| Package | Version | Purpose |
|---|---|---|
| `nodemon` | **3.1.14** | Auto-restarts server on file change (`npm run dev`) |

---

## AI Model

| Parameter | Value |
|---|---|
| Provider | Anthropic |
| Model ID | `claude-3-5-haiku-20241022` |
| Usage | Context-aware coaching messages + chat replies |
| Max tokens per response | `1024` |
| Streaming | Yes — for chat replies via `stream: true` |

---

## Database

| Parameter | Value |
|---|---|
| Provider | Supabase |
| Engine | PostgreSQL 15 |
| ORM | None — raw Supabase JS client queries |
| Auth in DB | Row Level Security (RLS) disabled on backend — service key used |

---

## Frontend Environment Variables

File: `frontend/.env`

```env
VITE_CLERK_PUBLISHABLE_KEY=pk_test_...
VITE_SUPABASE_URL=https://xxxx.supabase.co
VITE_SUPABASE_ANON_KEY=eyJ...
VITE_API_URL=http://localhost:3001
```

---

## Backend Environment Variables

File: `backend/.env`

```env
PORT=3001
CLERK_SECRET_KEY=sk_test_...
SUPABASE_URL=https://xxxx.supabase.co
SUPABASE_SERVICE_ROLE_KEY=eyJ...
ANTHROPIC_API_KEY=sk-ant-...
```

---

## Dev Ports

| Service | Port | Command |
|---|---|---|
| Frontend (Vite) | `5173` | `cd frontend && npm run dev` |
| Backend (Express) | `3001` | `cd backend && npm run dev` |

---

## `package.json` — Frontend (exact)

```json
{
  "dependencies": {
    "@clerk/clerk-react": "5.61.1",
    "@supabase/supabase-js": "2.49.1",
    "axios": "1.13.5",
    "react": "18.3.1",
    "react-dom": "18.3.1",
    "react-router-dom": "7.1.3",
    "recharts": "3.7.0"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "4.4.1",
    "@tailwindcss/vite": "4.2.1",
    "tailwindcss": "4.2.1",
    "vite": "7.2.2"
  }
}
```

---

## `package.json` — Backend (exact)

```json
{
  "dependencies": {
    "@anthropic-ai/sdk": "0.78.0",
    "@clerk/backend": "2.32.1",
    "@clerk/express": "1.3.21",
    "@supabase/supabase-js": "2.49.1",
    "cors": "2.8.6",
    "dotenv": "17.3.1",
    "express": "5.2.1",
    "morgan": "1.10.0"
  },
  "devDependencies": {
    "nodemon": "3.1.14"
  }
}
```
