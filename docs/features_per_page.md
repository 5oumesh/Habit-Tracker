# 📋 Features Per Page — HabitFlow

Every feature on every page. Sourced from screenshots + design docs.

---

## Page 1 — Dashboard (`/dashboard`)

### Navbar
- [ ] HabitFlow logo (sparkle star icon + wordmark) — left
- [ ] Nav links: Dashboard · Habits · Analytics · Coach · Settings — center
- [ ] Active nav link highlighted with purple pill
- [ ] Global streak badge top-right: 🔥 N — orange pill

### Greeting Header
- [ ] Time-aware greeting: "Good Morning / Afternoon / Evening, [name]!"
- [ ] Subtitle: "Let's make today count"

### Weekly Calendar Strip
- [ ] 7-day strip: Mon–Sun with date numbers
- [ ] Current day highlighted as purple rounded pill
- [ ] Left / right arrows to navigate weeks
- [ ] Month + year label above strip ("Feb 27, 2026")

### Streak Banner
- [ ] Full-width amber banner: "🔥 N Days Streak. Keep it up!"
- [ ] "Details" button on right — navigates to Analytics

### Today's Progress Card (left column)
- [ ] Circular donut progress chart (purple stroke)
- [ ] Center label: "X% Completed"
- [ ] "X/Y completed" count above chart
- [ ] Motivational quote text beside chart

### Habit Tracker Section (left column)
- [ ] "Habit Tracker" heading + "View All" link → `/habits`
- [ ] Lists up to 4 habits (most recent / due today)
- [ ] Each habit card:
  - [ ] Colored emoji circle (category color bg)
  - [ ] Habit name (strikethrough when completed)
  - [ ] Category badge (colored pill)
  - [ ] Frequency + time label (e.g., "Everyday · 07:00")
  - [ ] Completion dot row (past N days, color = category)
  - [ ] 🔥 streak count — orange pill — top right
  - [ ] ⋮ three-dot context menu — top right
  - [ ] Completed state: purple checkmark circle replaces emoji

### Right Sidebar
- [ ] Level card: "Level N" badge + XP bar (blue fill) + "X/Y XP" label
- [ ] 2×2 stat tile grid:
  - [ ] Completion Rate (%) — teal arrow icon
  - [ ] Best Streak (days) — green arrow icon
  - [ ] Days Active — calendar icon
  - [ ] Badges Earned — badge/trophy icon
- [ ] AI Coach card:
  - [ ] Sparkle avatar + "AI Coach" label + "● Online" green status
  - [ ] Latest coach message preview text
  - [ ] "Chat with Coach" full-width purple button → `/coach`
- [ ] Badges section:
  - [ ] 3 earned badges (colored icon, name, earned date)
  - [ ] 3 locked badges (gray icon, name only)

---

## Page 2 — Habits (`/habits`)

### Navbar
- [ ] Same global navbar, "Habits" active

### Habit List (grouped by category)
- [ ] Category group header: colored pill (e.g., "Mindfulness") + "N habits" count
- [ ] Each habit card (full width):
  - [ ] Emoji in colored circle (left)
  - [ ] Habit name
  - [ ] Category badge (colored pill)
  - [ ] Frequency label (e.g., "Everyday") + time (e.g., "06:30")
  - [ ] Completion dot row below (past days, color matches category)
  - [ ] 🔥 streak count — orange pill — top right
  - [ ] ⋮ three-dot context menu (edit / delete options)
  - [ ] Completed card: purple checkmark circle replaces emoji icon

### Empty State
- [ ] Illustration or emoji
- [ ] "No habits yet" message
- [ ] CTA button → `/habits/new`

### Add Habit Button
- [ ] Floating or top-right "+ New Habit" button → `/habits/new`

---

## Page 3 — Habit Form — New (`/habits/new`)

- [ ] Page/card title: "Create New Habit"
- [ ] Name text input (required, max 60 chars, inline validation)
- [ ] Category select (health / productivity / mindfulness / fitness / learning)
- [ ] Frequency day-chip selector (Mon–Sun chips + "Daily" shortcut)
- [ ] Time picker (optional reminder time)
- [ ] Emoji picker grid (24 preset emojis, selectable)
- [ ] Color swatch picker (8 colors)
- [ ] "Create Habit" primary button → `POST /api/habits` → redirect `/habits`
- [ ] "Cancel" secondary button → back to `/habits`

---

## Page 4 — Habit Form — Edit (`/habits/:id/edit`)

- [ ] Same form as New, pre-filled with existing habit data
- [ ] "Save Changes" primary button → `PUT /api/habits/:id`
- [ ] "Cancel" → back to `/habits`
- [ ] "Delete Habit" danger button → confirmation modal → `DELETE /api/habits/:id`

---

## Page 5 — Analytics (`/analytics`)

### Navbar
- [ ] "Analytics" active nav

### Page Header
- [ ] Title: "Your Analytics"
- [ ] Subtitle: "Track your journey, celebrate your wins, and find areas to improve."
- [ ] Time period toggle: **Week | Month | Year** (blue active pill)

### Top Stat Cards (3 in a row)
- [ ] **Completed this week** — purple-tinted card, big number, blue positive-change text (e.g., "↑ 12% this week")
- [ ] **Days Active** — standard card, calendar icon top-right
- [ ] **Streak Days** — standard card, flame icon in amber circle top-right

### Charts (2 side by side)
- [ ] **Activity Rate Over Time** — line chart, purple line + area fill, W1–W8 x-axis, 0–100% y-axis
- [ ] **Year to Date Progress** — bar chart, blue bars, Jan–Dec x-axis

### Streak Leaderboard (full-width table card)
- [ ] Table columns: Habit | Current Streak | Best Streak | Progress
- [ ] Current streak: amber/orange filled pill bar with 🔥 + count
- [ ] Best streak: plain text (e.g., "45 days")
- [ ] Progress: purple fill bar + % label
- [ ] Rows sorted by current streak descending

### Monthly Calendar (full-width)
- [ ] "Month YYYY" heading + prev/next month navigation
- [ ] Legend: 🔵 Success Day · 🟠 Skipped Day
- [ ] Mo–Su column headers
- [ ] Large square tiles per day:
  - [ ] **Success** = dark blue tile `#1e3a5f`, blue date number
  - [ ] **Skipped** = no tile, orange/amber date number
  - [ ] **No data** = no tile, white date number

---

## Page 6 — AI Coach Chat (`/coach`)

### Navbar
- [ ] "Coach" active nav

### Coach Sub-header (below navbar)
- [ ] Purple sparkle avatar + "AI Coach" title
- [ ] `● Online` green status indicator
- [ ] Tone selector tabs (right side): 🔥 Motivational · 📊 Analytical · 🌸 Gentle
  - [ ] Active tab: colored border + tinted bg
  - [ ] Switching tone → saves preference + updates future AI responses

### Chat Area (scrollable)
- [ ] Full conversation history loaded on mount
- [ ] AI bubbles: left-aligned, dark surface bg, sparkle avatar, timestamp below
- [ ] User bubbles: right-aligned, solid purple fill, timestamp below
- [ ] Auto-scroll to latest message
- [ ] Streaming: AI reply appears token-by-token

### Quick Reply Chips (above input)
- [ ] 4 preset prompts as pill chips:
  - "How am I doing this week?"
  - "Give me motivation"
  - "Suggest a new habit"
  - "Review my streaks"
- [ ] Clicking a chip sends it as a user message

### Message Input Bar (fixed bottom)
- [ ] Full-width pill input field
- [ ] Placeholder: "Ask your coach anything..."
- [ ] 📎 Paperclip icon (left) — attachment (UI only)
- [ ] 🎤 Microphone icon (right) — voice input (UI only)
- [ ] Purple circle send button (right of input)
- [ ] Enter key sends message
- [ ] Send button disabled when input is empty

---

## Page 7 — Settings (`/settings`)

### Navbar
- [ ] "Settings" active nav (gear icon)

### Section 1 — Profile Info
- [ ] Display name text input (editable)
- [ ] Email (read-only, from Clerk)
- [ ] Bio/description textarea
- [ ] "Save Changes" purple button

### Section 2 — Coach Tone
- [ ] Section title + subtitle
- [ ] 3 equal tone cards: Motivational 🔥 · Analytical 📊 · Gentle 🌸
- [ ] Selected card: green border + green bg tint + "✓ Active" badge
- [ ] Inactive cards: dark surface, no border highlight
- [ ] Click card → sets active tone

### Section 3 — Preferences
- [ ] **Push Notifications** — bell icon, toggle (green = ON)
- [ ] **Dark Mode** — moon icon, toggle (green = ON, "Currently active" subtitle)
- [ ] **Language** — globe icon, "English ›" link in blue (clickable)

### Section 4 — Security
- [ ] **Change Password** — clickable row with chevron →
- [ ] **Two-Factor Authentication** — clickable row with chevron →
- [ ] Both rows link to Clerk's hosted security management

### Section 5 — Danger Zone
- [ ] Red-tinted card with red heading "Danger Zone"
- [ ] **"Delete All Data"** — dark red button with trash icon (confirmation modal before action)
- [ ] **"Log Out"** — dark red button with exit icon → Clerk `signOut()` → redirect to `/sign-in`
