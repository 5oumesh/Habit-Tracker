# 🧠 Habit Tracker with AI Coach — Product Requirements Document

**Version:** 1.0  
**Date:** 2026-02-27  
**Status:** Approved for Development

---

## 1. Overview

A full-stack web application that helps users build and maintain daily habits through consistent tracking, visual progress, gamification rewards, and a personalized AI coach powered by Claude (Anthropic). The AI coach analyzes habit patterns over time and provides context-aware advice, motivation, and accountability — like a personal coach in your pocket.

---

## 2. Tech Stack

| Layer | Technology |
|---|---|
| Frontend | React 18 + Vite + Tailwind CSS v3 |
| Backend | Node.js + Express |
| Database | Supabase (PostgreSQL) |
| Auth | Clerk (email/password, Google OAuth) |
| AI | Claude API (`claude-3-5-haiku`) via Anthropic SDK |
| Charts | Recharts |
| Deployment | Frontend → Vercel / Backend → Render / DB → Supabase |

---

## 3. Project Structure

```
habit_tracker/
├── frontend/                # Vite + React + Tailwind
│   └── src/
│       ├── pages/           # Login, Dashboard, Habits, Analytics, Coach
│       ├── components/      # Reusable UI components
│       ├── hooks/           # useAuth, useHabits
│       └── lib/             # Supabase client, API helper
│
├── backend/                 # Node.js + Express REST API
│   ├── routes/              # habits, logs, coach, gamification
│   ├── services/            # aiCoach.js, gamification.js
│   └── middleware/          # JWT auth verification
│
├── supabase/
│   └── schema.sql           # Full DB schema + RLS policies
│
└── PRD.md
```

---

## 4. Database Schema

```sql
profiles       → id, name, email, coach_tone, xp, level
habits         → id, user_id, name, category, frequency, color, icon, active
habit_logs     → id, habit_id, date, completed
coach_messages → id, user_id, role, content, created_at
achievements   → id, user_id, badge_key, unlocked_at
```

---

## 5. Features

### 5.1 Authentication
- Email/password and Google OAuth via **Clerk**
- Clerk `<SignIn />` and `<SignUp />` components handle the full auth UI
- React routes protected with Clerk's `<SignedIn>` / `<RedirectToSignIn>` guards
- Clerk JWT passed from frontend to backend; backend verifies using Clerk SDK

---

### 5.2 Habit Management
Users can create, edit, and delete personalized habits.

**Habit fields:**
- Name (e.g. "Morning Run")
- Category: `health` | `productivity` | `mindfulness` | `fitness`
- Frequency: `daily` | `weekdays` | `weekends` | `custom days`
- Color + emoji icon
- Active/archived toggle

**API Endpoints:**
```
GET    /api/habits          → list user's habits
POST   /api/habits          → create a habit
PUT    /api/habits/:id      → update a habit
DELETE /api/habits/:id      → archive/delete a habit
```

---

### 5.3 Daily Check-in System
- Dashboard shows all active habits for today
- One-click toggle to mark a habit complete/incomplete
- Streak counter per habit (🔥 flame like Duolingo)
- Missed day detection — flags habits not completed yesterday

**API Endpoints:**
```
GET  /api/logs?start=&end=  → fetch logs in date range
POST /api/logs               → toggle completion for a date
GET  /api/logs/streaks       → current streak + best streak per habit
```

---

### 5.4 AI Coach Engine *(star feature)*

**How it works:**
1. User opens the app, or clicks "Get Coaching"
2. Backend fetches last 30 days of habit logs
3. A context-aware prompt is built with user data, streaks, and patterns
4. Claude returns a personalized message
5. Message is stored in `coach_messages` table and displayed on the dashboard
6. User can chat back-and-forth with the coach in a dedicated Chat page

**Example coach messages:**
- *"You've crushed your Morning Run 6 days in a row — incredible consistency!"*
- *"You tend to skip Reading on Fridays. Want to shift it to Saturday?"*
- *"Your exercise and sleep habits are highly correlated — great insight!"*

**Coach tone** (user-configurable in profile):
- `friendly` — warm and casual
- `motivational` — energetic and hype
- `strict` — direct and no-nonsense

**API Endpoints:**
```
GET  /api/coach/messages    → fetch chat history
POST /api/coach/generate    → trigger AI analysis + store message
POST /api/coach/chat        → send a message, get AI reply
```

---

### 5.5 Analytics Dashboard

**Visualizations:**
- **Calendar Heatmap** — GitHub-style contribution grid showing daily completion intensity
- **Weekly Bar Chart** — completion rate per habit over the past 7 days
- **Monthly Trend Line** — habit performance trend over 30 days
- **Streak Records** — current streak vs. all-time best streak per habit
- **Category Breakdown** — pie chart of activity distribution (health, productivity, etc.)

---

### 5.6 Gamification

| Mechanic | Details |
|---|---|
| XP Points | +10 XP per habit completed, +50 XP for milestone streaks |
| Levels | 1–50, each level requires progressively more XP |
| Badges | Unlocked for achievements (e.g. "7-day streak", "All habits done", "30-day grind") |
| Weekly Challenges | System-generated e.g. "Complete all habits 5 days this week" |

**Badges List:**

| Badge | Condition |
|---|---|
| 🔥 First Flame | First 7-day streak on any habit |
| 💪 Iron Will | 30-day streak on any habit |
| ✅ Perfect Day | All habits completed in a single day |
| 🌙 Night Owl | Logged habit after 10 PM |
| 🚀 Launchpad | Created your first habit |
| 🧠 Deep Work | 10 consecutive days of "productivity" habits |

---

## 6. Pages & UI

| Page | Route | Description |
|---|---|---|
| Login / Signup | `/` | Auth form with tab toggle |
| Dashboard | `/dashboard` | Today's check-ins, AI coach card, XP bar |
| Habits | `/habits` | Manage all habits (CRUD) |
| Analytics | `/analytics` | Charts, heatmap, streak records |
| AI Coach Chat | `/coach` | Full persistent chat with AI coach |

**Design System:**
- Dark theme with gradient accents (purple → blue → teal)
- Glassmorphism cards with backdrop blur
- Smooth animations: streak flame pulse, XP bar fill, card hover lift
- Font: Inter (Google Fonts)
- Category color coding: health=green, productivity=blue, mindfulness=purple, fitness=orange

---

## 7. API Summary

### Backend Base URL: `http://localhost:3001`

```
/api/habits
  GET    /               → list habits
  POST   /               → create habit
  PUT    /:id            → update habit
  DELETE /:id            → delete habit

/api/logs
  GET    /               → fetch logs by date range
  POST   /               → toggle habit for a date
  GET    /streaks         → streak data for all habits

/api/coach
  GET    /messages        → chat history
  POST   /generate        → generate AI coaching message
  POST   /chat            → chat with AI coach

/api/gamification
  GET    /profile         → XP, level, badges
  POST   /award-xp        → grant XP and check badge unlocks
```

---

## 8. Environment Variables

### Backend `.env`
```env
PORT=3001
SUPABASE_URL=your_supabase_url
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key
ANTHROPIC_API_KEY=your_claude_api_key
CLERK_SECRET_KEY=your_clerk_secret_key
```

### Frontend `.env`
```env
VITE_CLERK_PUBLISHABLE_KEY=your_clerk_publishable_key
VITE_SUPABASE_URL=your_supabase_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
VITE_API_URL=http://localhost:3001
```

---

## 9. Build Phases

| Phase | Scope |
|---|---|
| **Phase 1** | Project setup, Supabase schema, auth |
| **Phase 2** | Habit CRUD + daily check-in + streak logic |
| **Phase 3** | AI Coach integration + chat interface |
| **Phase 4** | Analytics dashboard + heatmap + charts |
| **Phase 5** | Gamification (XP, badges, challenges) |
| **Phase 6** | Polish, mobile responsiveness, README |

---

## 10. What Makes This Advanced

- **Context-aware AI coaching** — Claude receives structured habit data, streaks, and patterns before generating insights
- **Correlation analysis** — AI identifies links between habits (e.g. exercise → better sleep)
- **Persistent coach memory** — full conversation history stored in DB, coach remembers past chats
- **Gamification loop** — XP + badges tied to real habit completion data
- **GitHub-style heatmap** — visual proof of consistency that's deeply satisfying to fill in
