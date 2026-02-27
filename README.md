# 🧠 HabitFlow — AI-Powered Habit Tracker

A full-stack habit tracking web app where users log daily habits and an **AI coach powered by Claude** monitors patterns, celebrates wins, calls out slumps, and gives personalized advice.

![Tech Stack](https://img.shields.io/badge/React-19-blue?logo=react)
![Tech Stack](https://img.shields.io/badge/Express-5-green?logo=express)
![Tech Stack](https://img.shields.io/badge/Supabase-PostgreSQL-darkgreen?logo=supabase)
![Tech Stack](https://img.shields.io/badge/Claude-AI_Coach-purple?logo=anthropic)
![Tech Stack](https://img.shields.io/badge/Clerk-Auth-blue?logo=clerk)
![Tech Stack](https://img.shields.io/badge/Tailwind_CSS-4-cyan?logo=tailwindcss)

---

## ✨ Features

### 🏠 Dashboard
- Time-aware greeting with weekly calendar strip
- One-click habit check-in with streak counters (🔥 Duolingo-style)
- Circular donut progress chart for today's completion
- XP progress bar with level badge
- AI Coach card with latest insight + "Chat with Coach" CTA
- Badge showcase (earned + locked)
- Quick stats: completion rate, best streak, days active

### ✅ Habit Management
- Create custom habits with emoji icons, category colors, and frequency scheduling
- Categories: Health · Productivity · Mindfulness · Fitness · Learning
- Completion dot rows showing recent history per habit
- Archive/delete with confirmation

### 🤖 AI Coach (Claude-Powered)
- Analyzes last 30 days of habit data for personalized coaching
- Three tone modes: 🔥 Motivational · 📊 Analytical · 🌸 Gentle
- Full persistent chat with streaming responses (SSE)
- Quick reply chips for common prompts
- Context-aware — knows your streaks, patterns, and missed days

### 📊 Analytics Dashboard
- Week / Month / Year toggle
- Activity rate line chart + year-to-date bar chart
- Streak leaderboard table with progress bars
- Full monthly calendar grid (Success days vs. Skipped days)
- Top stat cards with trend indicators

### 🎮 Gamification
- XP points for completing habits (+10 per habit, +50 for milestones)
- Level system with progressive thresholds
- 11 unlockable badges (7-Day Streak, Gym Rat, Champion, Legend, etc.)
- Weekly challenges

### ⚙️ Settings
- Profile editor (name, bio)
- Coach tone selector (visual cards with descriptions)
- Push notifications & dark mode toggles
- Security: Change Password, Two-Factor Auth (via Clerk)
- Danger Zone: Delete All Data, Log Out

---

## 🛠️ Tech Stack

| Layer | Technology | Version |
|---|---|---|
| Frontend | React + Vite | 19.2 / 7.3 |
| Styling | Tailwind CSS | 4.2 |
| Auth | Clerk | 5.61 |
| Backend | Node.js + Express | 5.2 |
| Database | Supabase (PostgreSQL) | 2.49 |
| AI | Anthropic Claude | claude-3-5-haiku |
| Charts | Recharts | 3.7 |
| Icons | Lucide React | latest |

---

## 📁 Project Structure

```
habit_tracker/
├── frontend/                  # React + Vite + Tailwind
│   ├── src/
│   │   ├── components/        # Reusable UI components
│   │   ├── pages/             # Route pages
│   │   ├── hooks/             # Custom React hooks
│   │   └── lib/               # API helpers, Supabase client
│   ├── .env.example
│   └── package.json
│
├── backend/                   # Express REST API
│   ├── routes/                # API route handlers
│   │   ├── habits.js
│   │   ├── logs.js
│   │   ├── coach.js
│   │   ├── gamification.js
│   │   └── settings.js
│   ├── middleware/            # Clerk auth middleware
│   ├── services/              # AI coach + gamification logic
│   ├── supabase.js            # DB client
│   ├── server.js              # Entry point
│   ├── .env.example
│   └── package.json
│
├── supabase/
│   └── schema.sql             # Full database schema
│
├── docs/
│   ├── PRD.md
│   ├── app_flow.md
│   ├── tech_stack.md
│   ├── frontend_guidelines.md
│   ├── backend_structure.md
│   ├── implementation_plan.md
│   ├── design_checklist.md
│   └── features_per_page.md
│
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

- **Node.js** 22.x LTS
- **npm** 11+
- A [Supabase](https://supabase.com) project (free tier works)
- A [Clerk](https://clerk.com) application
- An [Anthropic](https://console.anthropic.com) API key

### 1. Clone the repo

```bash
git clone https://github.com/your-username/habitflow.git
cd habitflow
```

### 2. Set up the database

1. Go to your Supabase project → **SQL Editor**
2. Paste and run the contents of `supabase/schema.sql`
3. Copy your **Project URL** and **Service Role Key** from Settings → API

### 3. Configure environment variables

**Backend** — copy and fill in:
```bash
cp backend/.env.example backend/.env
```

```env
PORT=3001
FRONTEND_URL=http://localhost:5173
CLERK_SECRET_KEY=sk_test_...
SUPABASE_URL=https://xxxx.supabase.co
SUPABASE_SERVICE_ROLE_KEY=eyJ...
ANTHROPIC_API_KEY=sk-ant-...
```

**Frontend** — copy and fill in:
```bash
cp frontend/.env.example frontend/.env
```

```env
VITE_CLERK_PUBLISHABLE_KEY=pk_test_...
VITE_SUPABASE_URL=https://xxxx.supabase.co
VITE_SUPABASE_ANON_KEY=eyJ...
VITE_API_URL=http://localhost:3001
```

### 4. Install dependencies

```bash
# Backend
cd backend && npm install

# Frontend
cd ../frontend && npm install
```

### 5. Start development servers

```bash
# Terminal 1 — Backend (port 3001)
cd backend && npm run dev

# Terminal 2 — Frontend (port 5173)
cd frontend && npm run dev
```

Open **http://localhost:5173** in your browser.

---

## 📡 API Endpoints

| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `GET` | `/health` | ❌ | Health check |
| `GET` | `/api/habits` | ✅ | List user's habits |
| `POST` | `/api/habits` | ✅ | Create a habit |
| `PUT` | `/api/habits/:id` | ✅ | Update a habit |
| `DELETE` | `/api/habits/:id` | ✅ | Delete a habit |
| `GET` | `/api/logs` | ✅ | Fetch logs by date range |
| `POST` | `/api/logs` | ✅ | Toggle habit completion |
| `GET` | `/api/logs/streaks` | ✅ | Get streak data |
| `GET` | `/api/coach/messages` | ✅ | Get chat history |
| `POST` | `/api/coach/generate` | ✅ | Generate AI insight |
| `POST` | `/api/coach/chat` | ✅ | Chat with AI (SSE stream) |
| `GET` | `/api/gamification/profile` | ✅ | Get XP, level, badges |
| `POST` | `/api/gamification/award-xp` | ✅ | Award XP |
| `GET` | `/api/settings` | ✅ | Get user profile |
| `PUT` | `/api/settings` | ✅ | Update profile |

---

## 🗄️ Database Schema

6 tables: `profiles` · `habits` · `habit_logs` · `coach_messages` · `achievements` · `weekly_challenges`

Full schema with all constraints, indexes, and triggers is in [`supabase/schema.sql`](./supabase/schema.sql).

---

## 📖 Documentation

Detailed project documentation is in the `docs/` folder:

| Document | Description |
|---|---|
| [PRD.md](./docs/PRD.md) | Product requirements |
| [app_flow.md](./docs/app_flow.md) | Every page and navigation path |
| [tech_stack.md](./docs/tech_stack.md) | Exact pinned versions |
| [frontend_guidelines.md](./docs/frontend_guidelines.md) | Design system (colors, spacing, components) |
| [backend_structure.md](./docs/backend_structure.md) | DB schema + API spec |
| [implementation_plan.md](./docs/implementation_plan.md) | Build sequence |
| [design_checklist.md](./docs/design_checklist.md) | UI design per page/component |
| [features_per_page.md](./docs/features_per_page.md) | Feature checklist |

---

## 🏗️ Build Status

- [x] Phase 1 — Project scaffolding
- [ ] Phase 2 — Frontend shell (router, navbar, layout)
- [ ] Phase 3 — Habits feature (CRUD + UI)
- [ ] Phase 4 — Daily check-in + streaks
- [ ] Phase 5 — Gamification (XP, badges)
- [ ] Phase 6 — AI Coach (Claude integration + chat)
- [ ] Phase 7 — Analytics dashboard
- [ ] Phase 8 — Settings page
- [ ] Phase 9 — Polish + responsive

---

## 📄 License

MIT

---

## 🙌 Contributing

1. Fork the repo
2. Create a feature branch (`git checkout -b feature/amazing`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing`)
5. Open a Pull Request
