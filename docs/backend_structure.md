# 🗄️ Backend Structure — Habit Tracker with AI Coach

Every table, every column, every constraint, every API endpoint. No guessing.

---

## 1. Database Schema (Supabase / PostgreSQL 15)

### Table: `profiles`

Extends Supabase `auth.users`. Created automatically on first sign-in via Clerk webhook or first API call.

```sql
CREATE TABLE profiles (
  id             TEXT PRIMARY KEY,         -- Clerk user ID (e.g. user_2abc...)
  email          TEXT NOT NULL UNIQUE,
  name           TEXT NOT NULL DEFAULT '',
  coach_tone     TEXT NOT NULL DEFAULT 'friendly'
                 CHECK (coach_tone IN ('friendly', 'motivational', 'strict')),
  xp             INTEGER NOT NULL DEFAULT 0 CHECK (xp >= 0),
  level          INTEGER NOT NULL DEFAULT 1 CHECK (level >= 1),
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
```

---

### Table: `habits`

```sql
CREATE TABLE habits (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  name           TEXT NOT NULL CHECK (char_length(name) BETWEEN 1 AND 60),
  category       TEXT NOT NULL
                 CHECK (category IN ('health', 'productivity', 'mindfulness', 'fitness')),
  frequency      TEXT[] NOT NULL DEFAULT '{"daily"}',
                 -- values: 'daily' | 'mon' | 'tue' | 'wed' | 'thu' | 'fri' | 'sat' | 'sun'
                 -- 'daily' is stored as ['daily'], weekdays as ['mon','tue','wed','thu','fri']
  icon           TEXT NOT NULL DEFAULT '⭐',   -- single emoji character
  color          TEXT NOT NULL DEFAULT '#7c3aed',  -- hex color string
  active         BOOLEAN NOT NULL DEFAULT TRUE,
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_habits_user_id ON habits(user_id);
CREATE INDEX idx_habits_active ON habits(user_id, active);
```

---

### Table: `habit_logs`

One row per (habit, date) pair. No duplicates.

```sql
CREATE TABLE habit_logs (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  habit_id       UUID NOT NULL REFERENCES habits(id) ON DELETE CASCADE,
  user_id        TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  log_date       DATE NOT NULL,
  completed      BOOLEAN NOT NULL DEFAULT FALSE,
  completed_at   TIMESTAMPTZ,              -- NULL if not completed
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),

  UNIQUE (habit_id, log_date)              -- one row per habit per day
);

CREATE INDEX idx_habit_logs_user_date ON habit_logs(user_id, log_date);
CREATE INDEX idx_habit_logs_habit_id  ON habit_logs(habit_id);
```

---

### Table: `coach_messages`

Stores full chat history between user and AI coach. Ordered by `created_at`.

```sql
CREATE TABLE coach_messages (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  role           TEXT NOT NULL CHECK (role IN ('assistant', 'user')),
  content        TEXT NOT NULL,
  message_type   TEXT NOT NULL DEFAULT 'chat'
                 CHECK (message_type IN ('chat', 'insight')),
                 -- 'insight' = auto-generated analysis, 'chat' = user-initiated message
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_coach_messages_user_id ON coach_messages(user_id, created_at DESC);
```

---

### Table: `achievements`

Tracks which badges a user has unlocked. One row per (user, badge).

```sql
CREATE TABLE achievements (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  badge_key      TEXT NOT NULL,
                 -- Values: 'first_flame' | 'iron_will' | 'perfect_day' |
                 --         'launchpad' | 'deep_work' | 'night_owl'
  unlocked_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),

  UNIQUE (user_id, badge_key)              -- can't unlock same badge twice
);

CREATE INDEX idx_achievements_user_id ON achievements(user_id);
```

---

### Table: `weekly_challenges`

System-generated weekly challenges per user.

```sql
CREATE TABLE weekly_challenges (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  title          TEXT NOT NULL,
  description    TEXT NOT NULL,
  target         INTEGER NOT NULL,         -- e.g. complete 5 days of all habits
  progress       INTEGER NOT NULL DEFAULT 0,
  completed      BOOLEAN NOT NULL DEFAULT FALSE,
  week_start     DATE NOT NULL,            -- Monday of the challenge week
  week_end       DATE NOT NULL,            -- Sunday of the challenge week
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),

  UNIQUE (user_id, week_start)             -- one challenge per user per week
);
```

---

### Trigger: `updated_at` auto-update

```sql
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER habits_updated_at
  BEFORE UPDATE ON habits
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER profiles_updated_at
  BEFORE UPDATE ON profiles
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();
```

---

## 2. API Endpoints

**Base URL:** `http://localhost:3001`  
**Auth:** All protected routes require `Authorization: Bearer <clerk_session_token>` header.  
**Content-Type:** `application/json`

---

### Auth Middleware

All routes below (except health check) pass through:

```
clerkMiddleware()         → verifies JWT from Clerk
getAuth(req).userId       → extracted as req.auth.userId
```

If token is missing or invalid → `401 Unauthorized`

---

### Health Check

#### `GET /health`
No auth required.

**Response `200`:**
```json
{ "status": "ok", "timestamp": "2026-02-27T04:00:00.000Z" }
```

---

### Habits — `/api/habits`

#### `GET /api/habits`
Returns all habits for the authenticated user.

**Query params:** none

**Response `200`:**
```json
[
  {
    "id": "uuid",
    "name": "Morning Run",
    "category": "fitness",
    "frequency": ["mon", "wed", "fri"],
    "icon": "🏃",
    "color": "#fb923c",
    "active": true,
    "created_at": "2026-02-01T00:00:00Z"
  }
]
```

---

#### `POST /api/habits`
Create a new habit.

**Request body:**
```json
{
  "name": "Morning Run",           // required, 1–60 chars
  "category": "fitness",           // required, enum
  "frequency": ["mon", "wed", "fri"],  // required, array of day strings
  "icon": "🏃",                    // optional, default "⭐"
  "color": "#fb923c"               // optional, default "#7c3aed"
}
```

**Response `201`:**
```json
{
  "id": "uuid",
  "name": "Morning Run",
  "category": "fitness",
  "frequency": ["mon", "wed", "fri"],
  "icon": "🏃",
  "color": "#fb923c",
  "active": true,
  "created_at": "2026-02-27T04:00:00Z"
}
```

**Error `400`** — validation failure:
```json
{ "error": "name is required and must be 1–60 characters" }
```

Side effect: awards `launchpad` badge (first habit created), +10 XP.

---

#### `PUT /api/habits/:id`
Update an existing habit. Only the owner can update.

**Request body** (all fields optional):
```json
{
  "name": "Evening Run",
  "category": "health",
  "frequency": ["daily"],
  "icon": "🌙",
  "color": "#22c55e",
  "active": false
}
```

**Response `200`:** Updated habit object (same shape as GET)

**Error `403`** — habit belongs to another user  
**Error `404`** — habit not found

---

#### `DELETE /api/habits/:id`
Hard delete the habit and all its logs.

**Response `200`:**
```json
{ "message": "Habit deleted successfully" }
```

**Error `403`** — not owner  
**Error `404`** — not found

---

### Habit Logs — `/api/logs`

#### `GET /api/logs`
Fetch habit logs for a date range.

**Query params:**

| Param | Type | Required | Description |
|---|---|---|---|
| `start` | `YYYY-MM-DD` | Yes | Start date (inclusive) |
| `end` | `YYYY-MM-DD` | Yes | End date (inclusive) |
| `habit_id` | UUID | No | Filter to a single habit |

**Response `200`:**
```json
[
  {
    "id": "uuid",
    "habit_id": "uuid",
    "log_date": "2026-02-27",
    "completed": true,
    "completed_at": "2026-02-27T06:30:00Z"
  }
]
```

---

#### `POST /api/logs`
Toggle a habit's completion for a specific date. If the log doesn't exist, it creates one. If it does, it flips `completed`.

**Request body:**
```json
{
  "habit_id": "uuid",         // required
  "log_date": "2026-02-27"    // required, YYYY-MM-DD
}
```

**Response `200`:**
```json
{
  "id": "uuid",
  "habit_id": "uuid",
  "log_date": "2026-02-27",
  "completed": true,
  "completed_at": "2026-02-27T04:10:00Z"
}
```

Side effects on `completed: true`:
- Awards +10 XP (`POST /api/gamification/award-xp` internally)
- Checks and unlocks `perfect_day` badge if all today's habits are done
- Checks and unlocks `night_owl` badge if time > 22:00 UTC

---

#### `GET /api/logs/streaks`
Returns current streak and best streak for every habit belonging to the user.

**Response `200`:**
```json
[
  {
    "habit_id": "uuid",
    "habit_name": "Morning Run",
    "current_streak": 6,
    "best_streak": 21
  }
]
```

Streak algorithm:
- Walk backwards from today through `habit_logs`
- Count consecutive days where `completed = true`
- Stop when a scheduled day has `completed = false` or no log exists
- `best_streak` = max continuous run in all-time history

---

### AI Coach — `/api/coach`

#### `GET /api/coach/messages`
Fetch the full conversation history for the user.

**Query params:**

| Param | Default | Description |
|---|---|---|
| `limit` | `50` | Max messages to return |
| `offset` | `0` | Pagination offset |

**Response `200`:**
```json
[
  {
    "id": "uuid",
    "role": "assistant",
    "content": "You've crushed your Morning Run 6 days in a row!",
    "message_type": "insight",
    "created_at": "2026-02-27T04:00:00Z"
  },
  {
    "id": "uuid",
    "role": "user",
    "content": "Thanks! Any tips for staying consistent on weekends?",
    "message_type": "chat",
    "created_at": "2026-02-27T04:01:00Z"
  }
]
```

Ordered by `created_at ASC`.

---

#### `POST /api/coach/generate`
Triggers the AI to analyze the user's recent habit data and generate a new coaching insight. Stores the result in `coach_messages`.

**Request body:** `{}` (empty, no params needed)

**Process:**
1. Fetch user's habits + last 30 days of `habit_logs`
2. Compute streak data
3. Build structured prompt (see `services/aiCoach.js`)
4. Call Claude API with user's `coach_tone`
5. Store response as `role: 'assistant', message_type: 'insight'`
6. Return the new message

**Response `200`:**
```json
{
  "id": "uuid",
  "role": "assistant",
  "content": "Your consistency this week has been exceptional...",
  "message_type": "insight",
  "created_at": "2026-02-27T04:05:00Z"
}
```

**Error `503`** — Claude API unavailable:
```json
{ "error": "AI coach is temporarily unavailable" }
```

---

#### `POST /api/coach/chat`
Send a user message to the coach and get an AI reply. Streams the response.

**Request body:**
```json
{
  "message": "Why do I always skip reading on Fridays?"
}
```

**Process:**
1. Store user message: `role: 'user', message_type: 'chat'`
2. Fetch last 20 messages as conversation context
3. Append system prompt (habit data + tone)
4. Stream response from Claude
5. On stream end, store full assistant reply to DB

**Response:** `Content-Type: text/event-stream` (SSE streaming)
```
data: {"delta": "I've noticed"}
data: {"delta": " a pattern"}
data: {"delta": " in your logs..."}
data: [DONE]
```

---

### Gamification — `/api/gamification`

#### `GET /api/gamification/profile`
Returns the user's XP, level, badges, and current weekly challenge.

**Response `200`:**
```json
{
  "xp": 340,
  "level": 4,
  "xp_to_next_level": 160,
  "xp_for_next_level": 500,
  "badges": [
    {
      "badge_key": "launchpad",
      "unlocked_at": "2026-02-01T00:00:00Z"
    },
    {
      "badge_key": "first_flame",
      "unlocked_at": "2026-02-08T00:00:00Z"
    }
  ],
  "weekly_challenge": {
    "id": "uuid",
    "title": "5-Day Streak",
    "description": "Complete all habits 5 days this week",
    "target": 5,
    "progress": 3,
    "completed": false,
    "week_start": "2026-02-23",
    "week_end": "2026-03-01"
  }
}
```

---

#### `POST /api/gamification/award-xp`
Internal endpoint (also callable from frontend in edge cases). Awards XP, checks for level-up, checks badge conditions.

**Request body:**
```json
{
  "amount": 10,
  "reason": "habit_completed"   // 'habit_completed' | 'streak_milestone' | 'challenge_complete'
}
```

**Response `200`:**
```json
{
  "xp": 350,
  "level": 4,
  "leveled_up": false,
  "badges_unlocked": []
}
```

If level-up:
```json
{
  "xp": 510,
  "level": 5,
  "leveled_up": true,
  "badges_unlocked": []
}
```

---

### Settings — `/api/settings`

#### `GET /api/settings`
Returns the user's profile (name, email, coach_tone).

**Response `200`:**
```json
{
  "id": "user_2abc...",
  "name": "Soumesh",
  "email": "soumesh@example.com",
  "coach_tone": "friendly"
}
```

---

#### `PUT /api/settings`
Update profile fields.

**Request body** (all optional):
```json
{
  "name": "Soumesh Kumar",
  "coach_tone": "strict"
}
```

**Response `200`:** Updated profile object (same shape as GET)

**Error `400`** — invalid coach_tone value

---

## 3. XP & Level Thresholds

| Level | XP Required (cumulative) |
|---|---|
| 1 | 0 |
| 2 | 100 |
| 3 | 250 |
| 4 | 500 |
| 5 | 900 |
| 6 | 1400 |
| 7 | 2000 |
| 8 | 2750 |
| … | `prev + (level * 150)` |

---

## 4. Badge Unlock Conditions

| `badge_key` | Condition | XP Bonus |
|---|---|---|
| `launchpad` | First habit created | +25 XP |
| `first_flame` | Any habit reaches 7-day streak | +50 XP |
| `iron_will` | Any habit reaches 30-day streak | +150 XP |
| `perfect_day` | All habits completed in a single day | +30 XP |
| `night_owl` | Habit logged after 22:00 local time | +15 XP |
| `deep_work` | 10 consecutive days of any `productivity` habit | +75 XP |

All badge checks happen inside `services/gamification.js`, called from log toggle and habit creation routes.

---

## 5. Folder Structure

```
backend/
├── server.js                  # Express app setup, middleware, route mounting
├── supabase.js                # Supabase admin client (service_role key)
├── .env
├── .env.example
├── package.json
│
├── middleware/
│   └── auth.js                # clerkMiddleware + getAuth → req.auth.userId
│
├── routes/
│   ├── habits.js              # GET, POST, PUT, DELETE /api/habits
│   ├── logs.js                # GET, POST /api/logs + GET /api/logs/streaks
│   ├── coach.js               # GET /messages, POST /generate, POST /chat
│   ├── gamification.js        # GET /profile, POST /award-xp
│   └── settings.js            # GET, PUT /api/settings
│
└── services/
    ├── aiCoach.js             # Claude API integration, prompt builder, streaming
    └── gamification.js        # XP award logic, level calc, badge checker
```

---

## 6. Error Response Shape

All errors follow this shape:

```json
{
  "error": "Human-readable error message",
  "code": "OPTIONAL_ERROR_CODE"
}
```

| HTTP Status | When |
|---|---|
| `400` | Validation error, bad input |
| `401` | Missing or invalid Clerk token |
| `403` | Resource belongs to a different user |
| `404` | Resource not found |
| `409` | Conflict (e.g. duplicate log for same date) |
| `503` | Claude API unavailable |
| `500` | Unexpected server error |
