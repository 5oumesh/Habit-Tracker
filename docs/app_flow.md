# 🗺️ App Flow — Habit Tracker with AI Coach

Every page, every route, every user path. No guessing.

---

## Route Map

```
/                          → Landing / redirect gate
/sign-in                   → Clerk sign-in page
/sign-up                   → Clerk sign-up page
/dashboard                 → Main dashboard (protected)
/habits                    → Habit management (protected)
/habits/new                → Create habit form (protected)
/habits/:id/edit           → Edit habit form (protected)
/analytics                 → Analytics & charts (protected)
/coach                     → AI coach chat (protected)
/settings                  → User profile & preferences (protected)
```

**Protected** = Clerk auth required. Unauthenticated users hitting any protected route are redirected to `/sign-in`.

---

## Page-by-Page Breakdown

---

### `/` — Root / Redirect Gate

**Purpose:** Entry point. Determines where to send the user.

**Logic:**
- If user is **not signed in** → redirect to `/sign-in`
- If user is **signed in** → redirect to `/dashboard`

**No UI rendered.** Pure redirect logic via Clerk's auth state.

---

### `/sign-in` — Sign In

**Rendered by:** Clerk `<SignIn />` component (hosted UI)

**What the user sees:**
- Email + password fields
- "Continue with Google" OAuth button
- Link: "Don't have an account? Sign up" → navigates to `/sign-up`

**On success:**
- Clerk sets session
- User is redirected to `/dashboard`

**If already signed in:**
- Redirect to `/dashboard` immediately

---

### `/sign-up` — Sign Up

**Rendered by:** Clerk `<SignUp />` component (hosted UI)

**What the user sees:**
- Name, email, password fields
- "Continue with Google" OAuth button
- Link: "Already have an account? Sign in" → navigates to `/sign-in`

**On success:**
- Clerk creates account + sets session
- A `profiles` row is created in Supabase (via backend webhook or first-load logic)
- User is redirected to `/dashboard`

**Default profile values on creation:**
- `coach_tone` = `friendly`
- `xp` = 0
- `level` = 1

---

### `/dashboard` — Main Dashboard

**The home base after login.**

**Sections on this page:**

#### A. Header Bar
- App logo + name (left)
- Nav links: Dashboard · Habits · Analytics · Coach (center)
- User avatar (right) → clicking opens dropdown:
  - "Settings" → navigates to `/settings`
  - "Sign Out" → Clerk `signOut()` → redirected to `/sign-in`

#### B. Today's Date + Greeting
- "Good morning, [name]! Here's your day."
- Dynamically picked (morning / afternoon / evening) based on local time

#### C. Today's Habits — Check-in Panel
- Lists all **active habits** for today (based on their frequency/schedule)
- Each habit card shows:
  - Emoji icon + habit name
  - Category color badge
  - Current streak (🔥 N days)
  - Toggle button: **Mark Done** / **Undo**
- Clicking **Mark Done** → `POST /api/logs` → card animates to completed state, XP awarded
- Clicking **Undo** → `POST /api/logs` (toggle off) → card returns to incomplete state
- Habits missed yesterday are flagged with a ⚠️ "Missed yesterday" label

#### D. XP & Level Bar
- Shows: Level N · [████░░░░] X / Y XP to next level
- Animates when XP is gained from check-in

#### E. AI Coach Card
- Shows the latest coach message (fetched on page load via `GET /api/coach/messages`)
- If no message exists yet → shows "Get your first coaching insight" prompt
- Button: **"Get AI Coaching"** → `POST /api/coach/generate` → card updates with new message
- Button: **"Chat with Coach"** → navigates to `/coach`

#### F. Quick Stats Row
- Today's completion: X / Y habits done
- Longest active streak across all habits
- Total XP earned

#### G. Recent Achievements
- Last 3 badges unlocked, with icon and name
- Link: "View all badges" → navigates to `/analytics` (badges section)

---

### `/habits` — Habit Management

**Lists all habits the user has created.**

**Sections:**

#### A. Header
- Title: "My Habits"
- Button: **"+ New Habit"** → navigates to `/habits/new`

#### B. Habit List
- Grouped by category (Health, Productivity, Mindfulness, Fitness)
- Each habit row shows:
  - Emoji icon + name + frequency label
  - Category color
  - Current streak
  - Active / Archived toggle switch
  - **Edit** button → navigates to `/habits/:id/edit`
  - **Delete** button → shows confirmation modal → `DELETE /api/habits/:id` → removed from list

#### C. Empty State
- If no habits exist: "You haven't created any habits yet. Start your journey →" button → navigates to `/habits/new`

---

### `/habits/new` — Create Habit

**A focused form page (not a modal) for creating a new habit.**

**Form fields:**
| Field | Input type | Notes |
|---|---|---|
| Name | Text input | Required, max 60 chars |
| Category | Select | health / productivity / mindfulness / fitness |
| Frequency | Multi-select | daily / weekdays / weekends / select specific days |
| Icon (emoji) | Emoji picker grid | Choose from preset list |
| Color | Color swatch picker | 8 preset colors |

**Footer actions:**
- **"Create Habit"** → `POST /api/habits` → on success, navigate to `/habits`
- **"Cancel"** → navigate back to `/habits`

**Validation:**
- Name is required
- At least one frequency day must be selected
- Inline error messages shown below each field

---

### `/habits/:id/edit` — Edit Habit

**Same form as `/habits/new`, pre-filled with existing habit data.**

**On load:** `GET /api/habits` (already cached) or fetch single habit by ID.

**Footer actions:**
- **"Save Changes"** → `PUT /api/habits/:id` → on success, navigate to `/habits`
- **"Cancel"** → navigate back to `/habits`
- **"Delete Habit"** → confirmation modal → `DELETE /api/habits/:id` → navigate to `/habits`

---

### `/analytics` — Analytics Dashboard

**Full data view of all habit progress.**

**Sections:**

#### A. Calendar Heatmap
- GitHub-style contribution grid
- One square per day for the last 365 days
- Color intensity = % of habits completed that day (0% = gray, 100% = deep purple)
- Hover tooltip: "Feb 27 — 4/5 habits completed"

#### B. Habit Completion Chart (Weekly)
- Recharts bar chart
- X-axis = last 7 days, Y-axis = % completed
- One bar group per habit, color-coded by category

#### C. Monthly Trend Line
- Line chart showing daily completion rate over the past 30 days
- Toggle between individual habits or "All habits" aggregate

#### D. Streak Records Table
| Habit | Current Streak | Best Streak |
|---|---|---|
| Morning Run | 🔥 6 days | 21 days |

#### E. Category Breakdown
- Pie/donut chart: proportion of completed vs. missed per category

#### F. Badges & Achievements
- Grid of all possible badges
- Unlocked = full color + unlock date
- Locked = grayscale with "???" label

---

### `/coach` — AI Coach Chat

**Full-page persistent chat with the AI coach.**

**Layout:**
- Left sidebar: Previous coaching messages / sessions (by date)
- Right panel: Active conversation

**Chat panel:**
- Messages rendered as chat bubbles:
  - Coach messages: left-aligned, avatar of robot icon
  - User messages: right-aligned, user avatar
- Timestamps shown on each message
- Scroll position maintained (auto-scroll to latest message)

**Message input (bottom):**
- Text area, multi-line
- **Send** button (or `Enter` key)
- On send → `POST /api/coach/chat` → response streams in, bubble appears token-by-token

**On page load:**
- `GET /api/coach/messages` → loads full conversation history
- If empty, coach sends an opening greeting automatically

**"Generate New Insight" button (top of panel):**
- `POST /api/coach/generate` → forces coach to re-analyze recent habit data and add a new message to the chat

**Coach tone indicator:**
- Badge in top-right of chat panel showing current tone (Friendly / Motivational / Strict)
- Clicking it → inline tone selector (3 options) → saves to profile via `PUT /api/settings`

---

### `/settings` — Profile & Preferences

**Sections:**

#### A. Profile
- Display name (editable text field)
- Email (read-only, from Clerk)
- Avatar (managed by Clerk, link to Clerk profile)

#### B. Coach Preferences
- **Coach tone:** Radio buttons → Friendly · Motivational · Strict
- **Save** button → `PUT /api/settings` → updates `profiles` table

#### C. Account
- **"Manage Account"** → opens Clerk's hosted account management UI (email change, password change, connected accounts)
- **"Sign Out"** → Clerk `signOut()` → redirect to `/sign-in`

---

## Navigation Structure

```
/sign-in ──────────────────────────────────────────┐
/sign-up ──────────────────────────────────────────┤
                                                   ▼
                                            /dashboard
                                           /     |     \
                                          /      |      \
                                    /habits  /analytics  /coach
                                   /    \
                            /habits/new  /habits/:id/edit
                                           
                    (from header avatar dropdown)
                                  /settings
```

---

## Navigation Bar (Persistent — all protected pages)

The top navigation bar is present on **every protected page**.

| Item | Destination | Active state |
|---|---|---|
| 🏠 Dashboard | `/dashboard` | Highlighted when on `/dashboard` |
| ✅ Habits | `/habits` | Highlighted on `/habits`, `/habits/new`, `/habits/:id/edit` |
| 📊 Analytics | `/analytics` | Highlighted when on `/analytics` |
| 🤖 Coach | `/coach` | Highlighted when on `/coach` |
| Avatar → Settings | `/settings` | No active highlight |
| Avatar → Sign Out | Clerk signOut | — |

---

## Key User Journeys

### Journey 1: New User First Visit
1. Lands on `/` → not signed in → redirected to `/sign-in`
2. Clicks "Sign up" → goes to `/sign-up`
3. Creates account → Supabase profile created → redirected to `/dashboard`
4. Dashboard shows empty state: "No habits yet" + CTA button
5. Clicks CTA → goes to `/habits/new`
6. Creates first habit → redirected to `/habits`
7. Navigates to `/dashboard` → sees today's check-in card

### Journey 2: Daily Check-in (Returning User)
1. Opens app → `/` → signed in → `/dashboard`
2. Sees today's habits in check-in panel
3. Clicks "Mark Done" on each → XP animates up, streak increments
4. Clicks "Get AI Coaching" → coach message appears
5. Clicks "Chat with Coach" → goes to `/coach`
6. Sends a message → AI replies

### Journey 3: Reviewing Progress
1. From dashboard → clicks "Analytics" in nav → `/analytics`
2. Scans calendar heatmap
3. Views weekly bar chart per habit
4. Checks streak records table
5. Sees locked/unlocked badges

### Journey 4: Editing a Habit
1. Clicks "Habits" in nav → `/habits`
2. Finds the habit → clicks "Edit" → `/habits/:id/edit`
3. Changes frequency → clicks "Save Changes"
4. Redirected back to `/habits`

### Journey 5: Changing Coach Tone
1. Goes to `/coach`
2. Sees tone badge "Friendly" top-right
3. Clicks it → tone picker appears
4. Selects "Strict" → saved → coach tone badge updates
5. Next AI message will use strict tone
