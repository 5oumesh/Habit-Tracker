# 🧱 Implementation Plan — Habit Tracker with AI Coach

Numbered build sequence. Every step is a concrete action, files listed, dependencies explicit.

---

## Phase 1 — Project Scaffolding

### 1.1 Initialize Frontend (Vite + React)
```bash
cd /home/soumesh/Project/habit_tracker
npm create vite@latest frontend -- --template react
cd frontend && npm install
```
**Creates:** `frontend/` with `src/main.jsx`, `src/App.jsx`, `index.html`, `vite.config.js`

---

### 1.2 Install Frontend Dependencies
```bash
cd frontend
npm install react-router-dom@7.1.3 @clerk/clerk-react@5.61.1 \
  @supabase/supabase-js@2.49.1 axios@1.13.5 recharts@3.7.0 \
  lucide-react
npm install -D tailwindcss@4.2.1 @tailwindcss/vite@4.2.1
```

---

### 1.3 Configure Tailwind v4
Edit `vite.config.js` — add `@tailwindcss/vite` plugin.  
Edit `src/index.css` — replace contents with `@import "tailwindcss"` + full `@theme` block from `frontend_guidelines.md`.

**Files changed:**
- `frontend/vite.config.js`
- `frontend/src/index.css`

---

### 1.4 Create Frontend `.env`
```
frontend/.env
frontend/.env.example
```
Populated with keys from `tech_stack.md` §6.

---

### 1.5 Initialize Backend (Express)
```bash
mkdir -p /home/soumesh/Project/habit_tracker/backend
cd backend && npm init -y
npm install express@5.2.1 cors@2.8.6 dotenv@17.3.1 morgan@1.10.0 \
  @supabase/supabase-js@2.49.1 @anthropic-ai/sdk@0.78.0 \
  @clerk/express @clerk/backend@2.32.1
npm install -D nodemon@3.1.14
```

---

### 1.6 Create Backend Entry Point
**File:** `backend/server.js`
- Express app init
- Middleware: `cors`, `morgan`, `express.json()`
- Mount all route files
- `app.listen(3001)`

**File:** `backend/package.json` — add `"dev": "nodemon server.js"` script

---

### 1.7 Create Backend `.env`
```
backend/.env
backend/.env.example
```
Populated with keys from `tech_stack.md` §5.

---

### 1.8 Supabase DB Schema
**File:** `supabase/schema.sql`  
Full SQL from `backend_structure.md` §1: all 6 tables, indexes, triggers.  
**Manual step:** Run this SQL in Supabase project → SQL Editor.

---

### 1.9 Supabase Admin Client
**File:** `backend/supabase.js`
```js
import { createClient } from '@supabase/supabase-js'
export const supabase = createClient(SUPABASE_URL, SERVICE_ROLE_KEY)
```

---

### 1.10 Auth Middleware
**File:** `backend/middleware/auth.js`  
Uses `clerkMiddleware()` + `getAuth(req)` from `@clerk/express`.  
Attaches `req.auth.userId` to every protected request.

---

## Phase 2 — Core Frontend Shell

### 2.1 App Router Setup
**File:** `frontend/src/main.jsx`
- Wrap app in `<ClerkProvider publishableKey={...}>`
- Configure `<BrowserRouter>`

**File:** `frontend/src/App.jsx`
- Define all routes matching `app_flow.md`:
  - `/` → redirect gate
  - `/sign-in` → Clerk `<SignIn />`
  - `/sign-up` → Clerk `<SignUp />`
  - `/dashboard`, `/habits`, `/habits/new`, `/habits/:id/edit`, `/analytics`, `/coach`, `/settings` → protected

---

### 2.2 Protected Route Component
**File:** `frontend/src/components/ProtectedRoute.jsx`  
Wraps `<SignedIn>` / `<RedirectToSignIn>` from Clerk.  
All protected pages are children of this component.

---

### 2.3 Persistent Navigation Bar
**File:** `frontend/src/components/Navbar.jsx`  
- Logo + app name left
- Nav links center (Dashboard, Habits, Analytics, Coach) — active state per `app_flow.md` §Navigation Bar
- User avatar right → dropdown (Settings, Sign Out)
- Glassmorphism sticky header per `frontend_guidelines.md` §8

---

### 2.4 Page Layout Wrapper
**File:** `frontend/src/components/Layout.jsx`  
Renders `<Navbar />` + `<main>` with correct max-width and padding.  
All protected pages use this wrapper.

---

### 2.5 API Helper
**File:** `frontend/src/lib/api.js`  
Axios instance pre-configured with `VITE_API_URL` base URL.  
Request interceptor: injects `Authorization: Bearer <clerk_token>` on every call using `useAuth().getToken()`.

---

### 2.6 Supabase Client (Frontend)
**File:** `frontend/src/lib/supabase.js`  
Supabase JS client with anon key. Used only for read-only data access if needed.

---

### 2.7 Design System CSS Tokens
**File:** `frontend/src/index.css` (update from 1.3)  
Add all CSS custom properties from `frontend_guidelines.md`:
- `--color-*` tokens
- `--space-*` scale
- `--radius-*` tokens
- `--shadow-*` tokens
- `--gradient-brand`
- `@keyframes shimmer`, `flamePulse`
- Base body styles: `font-family: Inter`, `background: var(--color-bg)`, `color: var(--color-text-primary)`

---

## Phase 3 — Habits Feature (Backend + Frontend)

### 3.1 Habits Route (Backend)
**File:** `backend/routes/habits.js`  
All 4 endpoints from `backend_structure.md` §2:
- `GET /api/habits`
- `POST /api/habits` (validates name, category, frequency)
- `PUT /api/habits/:id` (ownership check)
- `DELETE /api/habits/:id` (ownership check)

Mount in `server.js`: `app.use('/api/habits', habitsRouter)`

---

### 3.2 Habits Page
**File:** `frontend/src/pages/Habits.jsx`  
- `GET /api/habits` on mount
- Renders habit list grouped by category
- Each row: icon, name, frequency label, streak badge, active toggle, Edit button, Delete button with confirmation modal
- Empty state with CTA → `/habits/new`

---

### 3.3 Habit Form — Create
**File:** `frontend/src/pages/HabitNew.jsx`  
Form with: name, category select, frequency multi-select (day chips), emoji picker grid (preset 24 emojis), color swatch picker (8 colors).  
Submit → `POST /api/habits` → redirect to `/habits`.  
Inline validation matching backend rules.

---

### 3.4 Habit Form — Edit
**File:** `frontend/src/pages/HabitEdit.jsx`  
Same form as HabitNew, pre-filled from URL param `:id`.  
Submit → `PUT /api/habits/:id` → redirect to `/habits`.  
Delete button at bottom → modal → `DELETE /api/habits/:id` → redirect to `/habits`.

---

### 3.5 Reusable Form Components
**Files:**
- `frontend/src/components/EmojiPicker.jsx` — grid of 24 preset emojis, selectable
- `frontend/src/components/ColorPicker.jsx` — 8 color swatches
- `frontend/src/components/DaySelector.jsx` — Mon–Sun chip multi-select + "Daily" shortcut

---

## Phase 4 — Daily Check-in & Streaks

### 4.1 Logs Route (Backend)
**File:** `backend/routes/logs.js`  
- `GET /api/logs?start=&end=`
- `POST /api/logs` — upsert with toggle logic (if exists flip `completed`, else insert)
- `GET /api/logs/streaks` — streak computation algorithm from `backend_structure.md`

Mount in `server.js`.

---

### 4.2 `useHabits` Hook
**File:** `frontend/src/hooks/useHabits.js`  
- Fetches habits + today's logs on mount
- Exposes: `habits`, `todaysLogs`, `toggleHabit(habitId)`, `loading`
- `toggleHabit` calls `POST /api/logs`, updates local state optimistically

---

### 4.3 Dashboard — Check-in Panel
**File:** `frontend/src/pages/Dashboard.jsx` (initial version)  
Sections:
- Today's date + greeting (time-based)
- Check-in habit cards grid
- Empty state if no habits → CTA to `/habits/new`

**File:** `frontend/src/components/HabitCard.jsx`  
- Emoji icon, name, category badge, streak flame counter
- Toggle button with full state spec from `frontend_guidelines.md` §6
- Completion animation: `scale(1.15) → scale(1)` on toggle

---

### 4.4 Streak Flame Component
**File:** `frontend/src/components/StreakBadge.jsx`  
`🔥 N days` — orange, pulsing `flamePulse` animation. Hidden when streak = 0.

---

## Phase 5 — Gamification

### 5.1 Gamification Service (Backend)
**File:** `backend/services/gamification.js`  
- `awardXP(userId, amount, reason)` — adds XP, recalculates level, checks level-up
- `checkAndUnlockBadges(userId, context)` — evaluates all 6 badge conditions
- `getLevelFromXP(xp)` — threshold lookup from `backend_structure.md` §3

---

### 5.2 Gamification Route (Backend)
**File:** `backend/routes/gamification.js`  
- `GET /api/gamification/profile`
- `POST /api/gamification/award-xp`

---

### 5.3 XP Bar Component
**File:** `frontend/src/components/XPBar.jsx`  
Level badge + animated progress bar. Spring easing fill on XP gain.

---

### 5.4 Badge Grid Component
**File:** `frontend/src/components/BadgeGrid.jsx`  
All 6 badges. Unlocked = full color + unlock date. Locked = grayscale + "???" label.

---

### 5.5 Dashboard — XP + Quick Stats (update 4.3)
Add to `Dashboard.jsx`:
- XP bar section calling `GET /api/gamification/profile`
- Quick stats row: today's X/Y habits, longest streak, total XP
- Recent achievements strip (last 3 badges)

---

## Phase 6 — AI Coach

### 6.1 AI Coach Service (Backend)
**File:** `backend/services/aiCoach.js`  
- `buildPrompt(user, habits, logs, streaks, chatHistory)` — structured prompt including:
  - User name + coach_tone instruction
  - Last 30 days completion stats per habit
  - Current streaks
  - Missed day patterns (e.g. always skips Fridays)
  - Recent chat context (last 5 messages)
- `generateInsight(userId)` — calls Claude, returns text
- `streamChatReply(userId, userMessage)` — streams Claude response as SSE

---

### 6.2 Coach Route (Backend)
**File:** `backend/routes/coach.js`  
- `GET /api/coach/messages`
- `POST /api/coach/generate`
- `POST /api/coach/chat` — SSE streaming endpoint

---

### 6.3 AI Coach Card on Dashboard
Update `frontend/src/pages/Dashboard.jsx`:
- Coach card with glassmorphism from `frontend_guidelines.md`
- Shows latest `message_type: 'insight'` message
- "Get AI Coaching" button → `POST /api/coach/generate`
- "Chat with Coach" button → navigate to `/coach`

---

### 6.4 Coach Chat Page
**File:** `frontend/src/pages/Coach.jsx`  
- On mount: `GET /api/coach/messages`
- Chat panel with SSE streaming from `POST /api/coach/chat`
- Tone badge (top-right) with inline tone selector → `PUT /api/settings`
- "Generate New Insight" button

**File:** `frontend/src/components/CoachChat.jsx`  
- Chat bubble rendering (coach left, user right) per `frontend_guidelines.md`
- Auto-scroll to bottom on new message
- SSE token streaming: append delta text to last bubble in real-time
- Message input: textarea + Send button (Enter to send)

---

## Phase 7 — Analytics

### 7.1 Analytics Page
**File:** `frontend/src/pages/Analytics.jsx`  
Fetches: `GET /api/logs?start=<365daysago>&end=<today>` + `GET /api/logs/streaks`

---

### 7.2 Calendar Heatmap Component
**File:** `frontend/src/components/CalendarHeatmap.jsx`  
- 52 weeks × 7 days grid (no external library — built with `div` grid)
- Color intensity from `frontend_guidelines.md` §6 heatmap cell spec
- Hover tooltip: "Feb 27 — 4/5 habits"

---

### 7.3 Weekly Bar Chart
**File:** `frontend/src/components/WeeklyChart.jsx`  
Recharts `BarChart` — last 7 days, one bar group per habit, color from category.

---

### 7.4 Monthly Trend Line
**File:** `frontend/src/components/MonthlyTrend.jsx`  
Recharts `LineChart` — 30-day daily completion %. Toggle all-habits or per-habit.

---

### 7.5 Streak Records Table
**File:** `frontend/src/components/StreakTable.jsx`  
Renders `GET /api/logs/streaks` response as a table with current + best streak per habit.

---

### 7.6 Category Pie Chart
**File:** `frontend/src/components/CategoryChart.jsx`  
Recharts `PieChart` — completed vs missed per category over last 30 days.

---

## Phase 8 — Settings Page

### 8.1 Settings Route (Backend)
**File:** `backend/routes/settings.js`  
- `GET /api/settings`
- `PUT /api/settings` (name, coach_tone)

---

### 8.2 Settings Page
**File:** `frontend/src/pages/Settings.jsx`  
- Profile section (name editable, email read-only from Clerk)
- Coach tone radio buttons
- Save button → `PUT /api/settings`
- "Manage Account" link → Clerk hosted account UI
- Sign out button

---

## Phase 9 — Polish & Responsive

### 9.1 Skeleton Loading States
Add skeleton shimmer to: `HabitCard`, `Dashboard` coach card, `Analytics` charts, `Coach` chat panel. Spec in `frontend_guidelines.md` §11.

### 9.2 Mobile Responsiveness
Audit all pages at 375px, 640px, 1024px breakpoints. Apply `sm:` and `lg:` Tailwind prefixes per `frontend_guidelines.md` §10.

### 9.3 Error Boundaries + Toast Notifications
**File:** `frontend/src/components/Toast.jsx`  
For API errors, XP gains, badge unlocks, level-ups.

### 9.4 README
**File:** `README.md` (project root)  
Local dev setup, env vars, run commands.

---

## Build Order Dependencies

```
1.1 → 1.2 → 1.3 → 1.4         (frontend scaffold)
1.5 → 1.6 → 1.7 → 1.9 → 1.10  (backend scaffold)
1.8 (Supabase schema — manual, do before 3.1)

2.1 → 2.2 → 2.3 → 2.4 → 2.5 → 2.6 → 2.7   (shell, no data)

3.1 (backend) must precede 3.2, 3.3, 3.4      (habits feature)
4.1 (backend) must precede 4.2, 4.3           (check-in feature)
5.1 → 5.2 (backend) must precede 5.3–5.5     (gamification)
6.1 → 6.2 (backend) must precede 6.3, 6.4    (AI coach)
7.1 depends on 4.1 (logs route exists)        (analytics)
8.1 must precede 8.2                          (settings)

Phase 9 is always last.
```
