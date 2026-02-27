# 🎨 Design Checklist — Habit Tracker with AI Coach

---

## Settings / Profile Page — Design from Screenshots

### Layout
Single centered column. Max-width ~560px. Cards stacked vertically with `24px` gap.

---

### Section 1 — Profile Info (partial, top of page — scrolled)
- Contains: display name input, bio/description textarea
- Bio textarea shows placeholder: *"Building better habits, one day at a time."*
- **"Save Changes" button** — `background: #7c3aed` (solid purple fill), white text, pill-shaped, `padding: 10px 24px`

---

### Section 2 — Coach Tone

**Card header:**
- Title: "Coach Tone" — `#f0f0ff`, `font-weight: 700`, `font-size: 1.125rem`
- Subtitle: "Choose how your AI coach communicates with you" — `#9494b8`, `font-size: 0.875rem`

**3 equal-width tone cards in a row:**

**Motivational card (SELECTED state):**
| Element | Value |
|---|---|
| Background | `#14532d` (dark green) |
| Border | `2px solid #22c55e` (bright green) |
| Icon | 🔥 large emoji, top-left of card |
| Title | "Motivational" — `color: #4ade80` (green), `font-weight: 700` |
| Description | "Energetic, action-oriented, and encouraging" — `#86efac` (lighter green) |
| Active badge | `✓ Active` — small pill, bg `rgba(34,197,94,0.2)`, text `#4ade80`, border `#22c55e` |

**Analytical card (INACTIVE state):**
| Element | Value |
|---|---|
| Background | `#1c1c28` |
| Border | `1px solid #2a2a3d` |
| Icon | 📊 bar chart emoji |
| Title | "Analytical" — `#f0f0ff`, `font-weight: 600` |
| Description | "Data-driven insights and detailed feedback" — `#9494b8` |

**Gentle card (INACTIVE state):**
| Element | Value |
|---|---|
| Background | `#1c1c28` |
| Border | `1px solid #2a2a3d` |
| Icon | 🌸 blossom emoji |
| Title | "Gentle" — `#f0f0ff`, `font-weight: 600` |
| Description | "Warm, patient, and compassionate guidance" — `#9494b8` |

> Clicking a card: applies selected styling to clicked card, removes from others. No button needed — card click saves automatically or a Save button below.

---

### Section 3 — Preferences

Card: `#13131a` bg, `#2a2a3d` border, `border-radius: 16px`, `padding: 24px`  
Section title: "Preferences" — `#f0f0ff`, `font-weight: 700`

**Row layout:** icon (left) + label block (center, flex-grow) + control (right)

| Row | Icon | Title | Subtitle | Control |
|---|---|---|---|---|
| Push Notifications | 🔔 bell | "Push Notifications" | "Get reminded about your habits" — `#9494b8` | **Green toggle ON** |
| Dark Mode | 🌙 moon | "Dark Mode" | "Currently active" — `#9494b8` | **Green toggle ON** |
| Language | 🌐 globe | "Language" | "English" — `#9494b8` | "English ›" — `#2563eb` blue, `font-size: 0.875rem` |

**Toggle switch (ON state):**
- Track: `#22c55e` (green fill)
- Knob: white circle
- Width: `44px`, height: `24px`, border-radius: `9999px`

**Row separators:** `border-bottom: 1px solid #1e1e2e` between each row

---

### Section 4 — Security

Card: same as Preferences section card style

Section title: "Security" — `#f0f0ff`, `font-weight: 700`

**Two action rows (full-width clickable):**

| Row | Icon | Label | Right side |
|---|---|---|---|
| Change Password | 🛡 shield | "Change Password" — `#f0f0ff` | `›` chevron `#5a5a7a` |
| Two-Factor Authentication | 🛡 shield | "Two-Factor Authentication" — `#f0f0ff` | `›` chevron `#5a5a7a` |

Row bg: `#1c1c28`, border-radius `10px`, padding `14px 16px`
Row hover: bg `#222235`

---

### Section 5 — Danger Zone

Card: **red-tinted** — `border: 1px solid rgba(239,68,68,0.3)`, bg `rgba(239,68,68,0.05)`, `border-radius: 16px`, `padding: 24px`

Section title: **"Danger Zone"** — `color: #ef4444` (red), `font-weight: 700`

**Two buttons side by side:**

| Button | Icon | Label | Style |
|---|---|---|---|
| Delete All Data | 🗑 trash | "Delete All Data" | bg `#7f1d1d` (dark red), text `#f87171`, border `rgba(239,68,68,0.3)` |
| Log Out | ↪ exit arrow | "Log Out" | same dark red style |

Both buttons: `border-radius: 8px`, `padding: 10px 16px`, `font-weight: 500`

---



### Layout
Full-height single column. No sidebar. Below the global navbar sits a **Coach sub-header**, then the scrollable chat area, then a fixed input bar at bottom.

---

### Sub-header (directly below Navbar)
| Element | Spec |
|---|---|
| AI avatar | Same purple sparkle star icon as logo, `36px` circle, brand gradient bg |
| Title | "AI Coach" — `font-size: 1.25rem`, `font-weight: 700`, `#f0f0ff` |
| Status | `● Online` — green dot `#22c55e` + text `#22c55e`, `font-size: 0.75rem` |
| **Tone tabs** (right side) | 3 pill tabs: `🔥 Motivational` · `📊 Analytical` · `🌸 Gentle` |

**Tone tab states:**
| State | Background | Border | Text |
|---|---|---|---|
| Active — Motivational | `rgba(124,58,237,0.25)` | `#7c3aed` | `#a78bfa`, 🔥 icon |
| Active — Analytical | `rgba(37,99,235,0.25)` | `#2563eb` | `#60a5fa`, 📊 icon |
| Active — Gentle | `rgba(236,72,153,0.2)` | `#ec4899` | `#f9a8d4`, 🌸 icon |
| Inactive | `#1c1c28` | `#2a2a3d` | `#9494b8` |

> **⚠️ Tone options renamed from docs:** `Motivational` · `Analytical` · `Gentle` — **not** Friendly/Motivational/Strict. Update PRD and backend_structure.md accordingly.

---

### Chat Scroll Area
- Background: `#0a0a0f` (page bg, no card wrapper around individual messages)
- Scrollable, auto-scrolls to latest message
- Padding: `24px` horizontal, `16px` vertical between bubbles

---

### AI Coach Bubble (left-aligned)
| Element | Spec |
|---|---|
| Avatar | Purple sparkle icon, `32px` circle, brand gradient `#7c3aed → #2563eb`, top-left of message |
| Bubble bg | `#1c1c28` (dark elevated surface) |
| Bubble border | none visible (or very subtle `#2a2a3d`) |
| Border radius | `4px 16px 16px 16px` (sharp top-left) |
| Text color | `#f0f0ff` |
| Max width | `~70%` of chat width |
| Timestamp | Below bubble, `#5a5a7a`, `font-size: 0.75rem` (e.g., "9:00 AM") |

---

### User Bubble (right-aligned)
| Element | Spec |
|---|---|
| Bubble bg | **Solid purple** — `#7c3aed` (NOT transparent, fully opaque purple) |
| Border radius | `16px 4px 16px 16px` (sharp top-right) |
| Text color | `#ffffff` |
| Max width | `~70%` of chat width |
| Timestamp | Below bubble, right-aligned, `#5a5a7a`, `font-size: 0.75rem` |
| No avatar | User messages have no avatar |

---

### Quick Reply Chips (above input bar, always visible)
Row of 4 preset prompt chips:
- "How am I doing this week?"
- "Give me motivation"
- "Suggest a new habit"
- "Review my streaks"

| Element | Spec |
|---|---|
| Chip bg | `#1c1c28` |
| Chip border | `1px solid #2a2a3d` |
| Chip text | `#9494b8`, `font-size: 0.8125rem` |
| Border radius | `9999px` (full pill) |
| Padding | `6px 14px` |
| Hover | border `#7c3aed`, text `#a78bfa` |
| Layout | Horizontal scrollable row, `gap: 8px` |

---

### Message Input Bar (fixed bottom)
| Element | Spec |
|---|---|
| Bar bg | `#13131a` with `border-top: 1px solid #2a2a3d` |
| Input field bg | `#1c1c28` |
| Input border | `1px solid #2a2a3d` |
| Input border-radius | `9999px` (full pill shape) |
| Input padding | `12px 48px` (space for icons on each side) |
| Placeholder text | "Ask your coach anything..." — `#5a5a7a` |
| Left icon | 📎 Paperclip — `color: #5a5a7a`, hover `#9494b8` |
| Right icon | 🎤 Microphone — `color: #5a5a7a`, hover `#9494b8` |
| Send button | **Purple filled circle** `background: #7c3aed`, white arrow icon, `40px` diameter |
| Send button hover | `background: #6d28d9` |
| Send button disabled | `background: #2a2a3d`, icon `#5a5a7a` |

---



### Layout
Single full-width column. No sidebar (unlike Dashboard).

---

### Section 1 — Page Header
- Title: **"Your Analytics"** — `font-size: 2rem`, `font-weight: 800`, `color: #f0f0ff`
- Subtitle: *"Track your journey, celebrate your wins, and find areas to improve."* — `color: #9494b8`
- Below subtitle: **Time period toggle** — 3 pill buttons: `Week` | `Month` | `Year`

**Time period toggle spec:**
| State | Background | Text color |
|---|---|---|
| Active (selected) | `#2563eb` (solid blue) | `#ffffff` |
| Inactive | `#1c1c28` | `#9494b8` |
| Container bg | `#1c1c28` pill group | border-radius full |

---

### Section 2 — Top Stat Cards (3 cards, horizontal row)

**Card 1 — Completed this week**
- Background: **dark purple tint** — `rgba(124, 58, 237, 0.15)` with `border: 1px solid rgba(124,58,237,0.3)`
- Large number: `8` — `font-size: 3rem`, `font-weight: 800`, `color: #f0f0ff`
- Label: "Completed this week" — `#9494b8`
- Positive change text: "Your completion rate is up 12% this week!" — `color: #60a5fa` (blue)

**Card 2 — Days Active**
- Background: standard card `#13131a`, border `#2a2a3d`
- Large number: `16` — `#f0f0ff`
- Label: "Days Active" — `#9494b8`
- Icon top-right: calendar icon `🗓` — `color: #2563eb`

**Card 3 — Streak Days**
- Background: standard card `#13131a`, border `#2a2a3d`
- Large number: `24` + 🔥 flame emoji inline
- Label: "Streak Days" — `#9494b8`
- Icon top-right: flame icon in a **dark amber circle** — `background: rgba(245,158,11,0.15)`, icon `#f59e0b`

---

### Section 3 — Charts Row (2 charts side by side, 50/50)

**Chart 1 — "Activity Rate Over Time" (Line chart)**
- Card bg: `#13131a`, border `#2a2a3d`
- Title: "Activity Rate Over Time" — `#f0f0ff`, `font-weight: 600`
- Chart type: **Line chart** with area fill underneath
- Line color: `#7c3aed` (brand purple)
- Area fill: `rgba(124, 58, 237, 0.15)` (dark purple tint under line)
- Data points: small purple filled circles on the line
- X-axis labels: W1–W8 (weekly) — `#5a5a7a`
- Y-axis labels: 0%, 25%, 50%, 75%, 100% — `#5a5a7a`
- Grid lines: `#2a2a3d`
- Tooltip bg: `#1c1c28`, border `#2a2a3d`

**Chart 2 — "Year to Date Progress" (Bar chart)**
- Card bg: `#13131a`, border `#2a2a3d`
- Title: "Year to Date Progress" — `#f0f0ff`, `font-weight: 600`
- Chart type: **Bar chart** — single color bars
- Bar color: `#2563eb` (solid blue — **not** brand purple, specifically blue)
- X-axis: Jan–Dec month labels — `#5a5a7a`
- Y-axis: numerical count (0–24) — `#5a5a7a`
- Grid lines: `#2a2a3d`
- Bar border radius: ~4px (slightly rounded tops)

---

### Section 4 — Streak Leaderboard (full-width card)

Card: `#13131a` bg, `#2a2a3d` border, `border-radius: 16px`, padding `24px`

**Table columns:** Habit | Current Streak | Best Streak | Progress

**Column header row:**
- Text: `#9494b8`, `font-size: 0.75rem`, uppercase, `letter-spacing: 0.06em`
- Separator line below: `#2a2a3d`

**Each habit row:**
| Element | Spec |
|---|---|
| Habit emoji | Small circle icon, left-aligned |
| Habit name | `#f0f0ff`, `font-weight: 500` |
| Current Streak | **Amber/orange filled pill bar** — background `rgba(180,120,0,0.35)`, border `rgba(245,158,11,0.4)`, text `#f59e0b`, 🔥 flame then number |
| Best Streak | Plain text — `"45 days"` — `#9494b8` |
| Progress | Purple filled bar + `%` label. Bar track: `#1c1c28`, fill: `#7c3aed`, label: `#9494b8` |

**Row separator:** `border-bottom: 1px solid #1e1e2e`

**Habits in leaderboard:** Morning Workout, Drink Water, Read a Book, Meditate, Eat Healthy (these are real habit records, not fixed — just displayed in streak order)

---

### Section 5 — Monthly Calendar (full-width)

**Header row:**
- Left: Month + Year — e.g., **"October, 2025"** — `#f0f0ff`, `font-weight: 700`, `font-size: 1.25rem`
- Right: Legend — `🔵 Success Day` · `🟠 Skipped Day`

**Legend:**
| Item | Dot color | Label color |
|---|---|---|
| Success Day | `#2563eb` (blue filled circle) | `#9494b8` |
| Skipped Day | `#f59e0b` (amber filled circle) | `#9494b8` |

**Calendar grid:** 7 columns (Mo Tu We Th Fr Sa Su), full month rows

**Day cell types:**

| Day type | Tile background | Date number color | Border radius |
|---|---|---|---|
| **Success** (all habits done) | `#1e3a5f` (dark blue fill) | `#60a5fa` (blue) | `10px` large rounded square |
| **Skipped** (missed habits) | none (no fill tile) | `#f59e0b` (amber/orange) | — |
| **Empty / no data** | none | `#f0f0ff` (white) | — |
| **Today** | slightly brighter blue tile | `#f0f0ff` | `10px` |

**Cell size:** Large squares ~80–100px wide, with ~4px gap between them.
**Day header labels:** Mo, Tu, We, Th, Fr, Sa, Su — `#5a5a7a`, centered above columns.

> This is a **full monthly calendar grid**, NOT a GitHub-style small square heatmap. Each day is a large clickable tile.

> Everything you need to design before or alongside development.

---

## Screens to Design (7 pages)

### 1. Login / Sign-up (`/sign-in`, `/sign-up`)
- Auth card centered on dark background
- App logo + tagline above the Clerk widget
- Background: subtle gradient or animated particle effect

### 2. Dashboard (`/dashboard`)
- **Navbar** — logo, nav links, avatar dropdown
- **Greeting header** — "Good morning, [name]"
- **Today's check-in grid** — habit cards with toggle, streak flame, category badge
- **XP progress bar** — level badge + fill bar
- **AI Coach card** — glassmorphism, latest message, two CTA buttons
- **Quick stats row** — 3 stat tiles (habits done, longest streak, total XP)
- **Recent badges strip** — last 3 unlocked achievements

### 3. Habits Page (`/habits`)
- **List grouped by category** — each row: icon, name, frequency, streak, active toggle, edit/delete buttons
- **Empty state** — illustration + CTA button

### 4. Habit Form (`/habits/new` and `/habits/:id/edit`)
- **Form layout** — name input, category select, frequency day-chip selector
- **Emoji picker grid** — 24 emojis in a popup/inline grid
- **Color swatch picker** — 8 color circles
- **Footer actions** — Create/Save + Cancel buttons

### 5. Analytics (`/analytics`)
- **Calendar heatmap** — full 52-week grid, color legend below
- **Weekly bar chart** — one bar group per habit, last 7 days
- **Monthly trend line** — 30-day completion rate
- **Streak records table** — current + best streak per habit
- **Category pie/donut chart** — health vs productivity vs mindfulness vs fitness

### 6. AI Coach Chat (`/coach`)
- **Chat panel** — coach bubbles (left) + user bubbles (right)
- **Message input bar** — textarea + Send button
- **Tone badge** — top-right, clickable to reveal 3-option inline picker
- **"Generate New Insight" button** — top of panel

### 7. Settings (`/settings`)
- **Profile section** — name field (editable), email (read-only)
- **Coach tone selector** — 3 radio cards (Friendly / Motivational / Strict)
- **Account section** — Manage Account link, Sign Out button

---

## Reusable Components to Design (10)

| Component | Notes |
|---|---|
| `HabitCard` | Default, hover, completed states |
| `Streak flame badge` | Orange, 0 = hidden |
| `Category badge` | 4 color variants |
| `XP Bar` | Empty, partial, full |
| `Badge tile` | Locked (grayscale) + unlocked (color) |
| `Coach message bubble` | AI (left) + User (right) |
| `Confirmation modal` | Delete habit dialog |
| `Toast notification` | Success (green), Error (red), Info (purple) |
| `Skeleton loader` | Card-shaped shimmer placeholder |
| `Empty state` | Illustration + message + CTA |

---

## Visual Assets to Decide

| Asset | Decision needed |
|---|---|
| App logo / wordmark | Simple text logo or icon? |
| Empty state illustrations | Custom SVG or simple emoji-based? |
| 24 preset habit emojis | Curated list to finalize |
| 6 badge icons | Custom icons or emoji-based? |
| Background treatment | Solid `#0a0a0f`, subtle grid, or animated gradient? |

---

## What's Already Locked (no design needed)

Everything in `frontend_guidelines.md` is already decided:
- All hex colors, spacing, type scale, border radius, shadows
- All animation durations and easings
- Component states (toggles, buttons, inputs)
- Grid layouts and breakpoints
- Glassmorphism values

---

## Colors Per Page

### All Pages — Shared Base
| Element | Color | Hex |
|---|---|---|
| Page background | Deep near-black | `#0a0a0f` |
| Card / panel | Dark surface | `#13131a` |
| Elevated card / modal | Slightly lighter | `#1c1c28` |
| All borders | Dim purple-gray | `#2a2a3d` |
| Primary text | Soft white | `#f0f0ff` |
| Secondary text | Muted lavender | `#9494b8` |
| Muted / placeholder | Dark gray | `#5a5a7a` |
| Navbar background | `#0a0a0f` @ 85% opacity + `blur(16px)` | `rgba(10,10,15,0.85)` |

---

### Page 1 — Login / Sign-up
| Element | Color | Hex |
|---|---|---|
| Page background | Deep near-black | `#0a0a0f` |
| Auth card background | Dark surface | `#13131a` |
| Auth card border | Dim purple-gray | `#2a2a3d` |
| App logo text | Brand gradient text | `#7c3aed → #2563eb` |
| Tagline text | Muted lavender | `#9494b8` |
| Clerk widget background | Matches card | `#1c1c28` |
| Primary button (Clerk) | Brand purple | `#7c3aed` |
| Background glow accent | Subtle radial blur | `#7c3aed` @ 8% opacity |

---

### Page 2 — Dashboard
| Element | Color | Hex |
|---|---|---|
| Page background | `#0a0a0f` | |
| Greeting text | Soft white | `#f0f0ff` |
| Sub-greeting | Muted lavender | `#9494b8` |
| **Habit cards** — default bg | Dark surface | `#13131a` |
| **Habit cards** — hover bg | Slightly lighter | `#1c1c28` |
| **Habit cards** — completed bg | Brand gradient overlay | `linear-gradient(135deg, #7c3aed22, #2563eb22)` |
| Habit card border — default | `#2a2a3d` | |
| Habit card border — completed | `#7c3aed` @ 40% | `rgba(124,58,237,0.4)` |
| Toggle — incomplete | Border only | `#2a2a3d` |
| Toggle — complete | Brand gradient fill | `#7c3aed → #2563eb → #0d9488` |
| Checkmark icon (completed) | White | `#ffffff` |
| Streak flame text | Orange | `#fb923c` |
| **XP bar** — track | Elevated surface | `#1c1c28` |
| **XP bar** — fill | Brand gradient | `#7c3aed → #2563eb → #0d9488` |
| Level badge bg | Brand purple @ 20% | `rgba(124,58,237,0.2)` |
| Level badge text | Bright lavender | `#a78bfa` |
| **AI Coach card** bg | Purple tint glass | `rgba(124,58,237,0.08)` |
| AI Coach card border | Purple subtle | `rgba(124,58,237,0.2)` |
| Coach avatar bg | Brand gradient | `#7c3aed → #2563eb` |
| Coach message text | Soft white | `#f0f0ff` |
| "Get AI Coaching" button | Brand gradient fill | primary button spec |
| "Chat with Coach" button | Ghost / secondary | `transparent` + `#2a2a3d` border |
| **Stat tiles** bg | Dark surface | `#13131a` |
| Stat value text | Soft white | `#f0f0ff` |
| Stat label text | Muted lavender | `#9494b8` |
| ⚠️ Missed day label | Warning amber | `#f59e0b` |

---

### Page 3 — Habits
| Element | Color | Hex |
|---|---|---|
| Page background | `#0a0a0f` | |
| Section heading (category) | Muted lavender | `#9494b8` |
| Habit row bg | Dark surface | `#13131a` |
| Habit row border | `#2a2a3d` | |
| Habit name | Soft white | `#f0f0ff` |
| Frequency label | Muted | `#5a5a7a` |
| Active toggle — ON | Success green | `#22c55e` |
| Active toggle — OFF | Border gray | `#2a2a3d` |
| Edit button | Accent blue | `#2563eb` |
| Delete button | Danger red | `#ef4444` |
| Empty state text | Muted lavender | `#9494b8` |
| Empty state CTA button | Primary brand gradient | |
| **Category: health** badge bg | Dark green | `#14532d` |
| **Category: health** badge text | Light green | `#4ade80` |
| **Category: productivity** badge bg | Dark blue | `#1e3a5f` |
| **Category: productivity** badge text | Light blue | `#60a5fa` |
| **Category: mindfulness** badge bg | Dark purple | `#3b0764` |
| **Category: mindfulness** badge text | Light purple | `#c084fc` |
| **Category: fitness** badge bg | Dark orange | `#431407` |
| **Category: fitness** badge text | Light orange | `#fb923c` |

---

### Page 4 — Habit Form (New / Edit)
| Element | Color | Hex |
|---|---|---|
| Page background | `#0a0a0f` | |
| Form card bg | `#13131a` | |
| Input bg | Elevated surface | `#1c1c28` |
| Input border — default | `#2a2a3d` | |
| Input border — focused | Brand purple | `#7c3aed` |
| Input border — error | Danger red | `#ef4444` |
| Input text | `#f0f0ff` | |
| Input placeholder | `#5a5a7a` | |
| Label text | `#9494b8` | |
| Error message text | Danger red | `#ef4444` |
| **Emoji picker** bg | `#1c1c28` | |
| Emoji cell — selected bg | Brand purple @ 20% | `rgba(124,58,237,0.2)` |
| Emoji cell — selected border | `#7c3aed` | |
| **Day chip** — unselected bg | `#1c1c28` | |
| **Day chip** — unselected border | `#2a2a3d` | |
| **Day chip** — selected bg | `rgba(124,58,237,0.2)` | |
| **Day chip** — selected border | `#7c3aed` | |
| **Day chip** — selected text | `#a78bfa` | |
| Create/Save button | Primary gradient | |
| Cancel button | Ghost secondary | |
| Delete button (edit page) | Danger ghost | `#ef4444` border + text |

---

### Page 5 — Analytics
| Element | Color | Hex |
|---|---|---|
| Page background | `#0a0a0f` | |
| Section card bg | `#13131a` | |
| Chart container bg | `#13131a` | |
| Chart grid lines | `#2a2a3d` | |
| Chart axis labels | `#5a5a7a` | |
| Chart tooltip bg | `#1c1c28` | |
| Chart tooltip border | `#2a2a3d` | |
| **Heatmap** — 0% cell | Near-black | `#1c1c28` |
| **Heatmap** — 1–25% cell | Dark purple | `#3b1f6e` |
| **Heatmap** — 26–50% cell | Mid purple | `#5b2fa8` |
| **Heatmap** — 51–75% cell | Brand purple | `#7c3aed` |
| **Heatmap** — 76–100% cell | Bright lavender | `#a78bfa` |
| **Bar chart** — health bars | `#4ade80` | |
| **Bar chart** — productivity bars | `#60a5fa` | |
| **Bar chart** — mindfulness bars | `#c084fc` | |
| **Bar chart** — fitness bars | `#fb923c` | |
| **Trend line** | Brand gradient stroke | `#7c3aed` |
| **Trend area fill** | `rgba(124,58,237,0.1)` | |
| Streak table — current streak | Success green | `#22c55e` |
| Streak table — best streak | Brand purple | `#a78bfa` |
| **Pie chart** — health slice | `#4ade80` | |
| **Pie chart** — productivity slice | `#60a5fa` | |
| **Pie chart** — mindfulness slice | `#c084fc` | |
| **Pie chart** — fitness slice | `#fb923c` | |
| Badge — unlocked bg | Per-category or brand | see Category Colors |
| Badge — locked bg | Grayscale | `#1c1c28` |
| Badge — locked icon tint | `#2a2a3d` | |

---

### Page 6 — AI Coach Chat
| Element | Color | Hex |
|---|---|---|
| Page background | `#0a0a0f` | |
| Chat panel bg | `#13131a` | |
| **Coach bubble** bg | Elevated surface | `#1c1c28` |
| **Coach bubble** border | `#2a2a3d` | |
| **Coach bubble** text | `#f0f0ff` | |
| **User bubble** bg | Brand purple @ 20% | `rgba(124,58,237,0.2)` |
| **User bubble** border | `rgba(124,58,237,0.3)` | |
| **User bubble** text | `#f0f0ff` | |
| Coach avatar circle bg | Brand gradient | `#7c3aed → #2563eb` |
| Timestamp text | `#5a5a7a` | |
| Message input bg | `#1c1c28` | |
| Message input border — default | `#2a2a3d` | |
| Message input border — focused | `#7c3aed` | |
| Send button | Brand gradient | |
| Send button — disabled | `#2a2a3d` fill, `#5a5a7a` icon | |
| **Tone badge** — Friendly | Green tint | bg `#14532d`, text `#4ade80` |
| **Tone badge** — Motivational | Purple tint | bg `rgba(124,58,237,0.2)`, text `#a78bfa` |
| **Tone badge** — Strict | Red tint | bg `#431407`, text `#fb923c` |
| "Generate Insight" button | Ghost secondary | |
| Streaming cursor | Brand purple | `#7c3aed` blinking |

---

### Page 7 — Settings
| Element | Color | Hex |
|---|---|---|
| Page background | `#0a0a0f` | |
| Section card bg | `#13131a` | |
| Section heading | `#f0f0ff` | |
| Name input bg | `#1c1c28` | |
| Name input border — focused | `#7c3aed` | |
| Email field bg | `#0a0a0f` (read-only) | |
| Email field text | `#5a5a7a` | |
| **Tone card** — unselected bg | `#13131a` | |
| **Tone card** — unselected border | `#2a2a3d` | |
| **Tone card** — Friendly selected | bg `#14532d`, border `#4ade80` | |
| **Tone card** — Motivational selected | bg `rgba(124,58,237,0.15)`, border `#7c3aed` | |
| **Tone card** — Strict selected | bg `#431407`, border `#fb923c` | |
| Save button | Primary gradient | |
| Manage Account link | Accent blue | `#2563eb` |
| Sign Out button | Danger ghost | `#ef4444` border + text |
| Dividers | `#1e1e2e` | |

---

## Colors Per Reusable Component

### `HabitCard`
| State | Background | Border | Text |
|---|---|---|---|
| Default | `#13131a` | `#2a2a3d` | `#f0f0ff` |
| Hover | `#1c1c28` | `#2a2a3d` | `#f0f0ff` |
| Completed | `linear-gradient(135deg,#7c3aed22,#2563eb22)` | `rgba(124,58,237,0.4)` | `#f0f0ff` |

### `StreakBadge` (🔥 N days)
| Element | Color |
|---|---|
| Flame + number | `#fb923c` |
| Glow (pulsed) | `#fb923c` drop-shadow |
| Hidden when 0 | — |

### `CategoryBadge`
| Category | Background | Text |
|---|---|---|
| health | `#14532d` | `#4ade80` |
| productivity | `#1e3a5f` | `#60a5fa` |
| mindfulness | `#3b0764` | `#c084fc` |
| fitness | `#431407` | `#fb923c` |

### `XPBar`
| Element | Color |
|---|---|
| Track | `#1c1c28` |
| Fill | `linear-gradient(135deg, #7c3aed, #2563eb, #0d9488)` |
| Level badge bg | `rgba(124,58,237,0.2)` |
| Level badge text | `#a78bfa` |

### `BadgeTile`
| State | Background | Icon tint | Text |
|---|---|---|---|
| Locked | `#1c1c28` | `#2a2a3d` | `#5a5a7a` |
| Unlocked | `rgba(124,58,237,0.15)` | Full color | `#f0f0ff` |
| Unlocked border | `rgba(124,58,237,0.3)` | | |

### `CoachBubble` (AI)
| Element | Color |
|---|---|
| Background | `#1c1c28` |
| Border | `#2a2a3d` |
| Text | `#f0f0ff` |
| Border radius | `4px 16px 16px 16px` |

### `UserBubble`
| Element | Color |
|---|---|
| Background | `rgba(124,58,237,0.2)` |
| Border | `rgba(124,58,237,0.3)` |
| Text | `#f0f0ff` |
| Border radius | `16px 4px 16px 16px` |

### `ConfirmationModal`
| Element | Color |
|---|---|
| Overlay | `rgba(0,0,0,0.6)` |
| Modal bg | `#13131a` |
| Modal border | `#2a2a3d` |
| Title text | `#f0f0ff` |
| Body text | `#9494b8` |
| Confirm (delete) button | `#ef4444` fill |
| Cancel button | Ghost secondary |

### `Toast`
| Type | Background | Border | Icon color |
|---|---|---|---|
| Success | `#14532d` | `#4ade80` | `#4ade80` |
| Error | `#450a0a` | `#ef4444` | `#ef4444` |
| Info | `rgba(124,58,237,0.2)` | `#7c3aed` | `#a78bfa` |
| Text | `#f0f0ff` | | |

### `SkeletonLoader`
| Element | Color |
|---|---|
| Base | `#13131a` |
| Shimmer highlight | `#1c1c28` |
| Animation | sweeps left to right |

### `EmptyState`
| Element | Color |
|---|---|
| Illustration / emoji | `#2a2a3d` tint |
| Heading | `#f0f0ff` |
| Subtext | `#9494b8` |
| CTA button | Primary gradient |

### `Navbar`
| Element | Color |
|---|---|
| Background | `rgba(10,10,15,0.85)` + blur |
| Logo text | `#f0f0ff` |
| Nav link — default | `#9494b8` |
| Nav link — active | `#f0f0ff` |
| Nav link active indicator | `#7c3aed` underline or dot |
| Avatar border | `#2a2a3d` |
| Dropdown bg | `#1c1c28` |
| Dropdown border | `#2a2a3d` |
| Dropdown item hover | `rgba(124,58,237,0.1)` |
| Dropdown text | `#f0f0ff` |
| Sign Out in dropdown | `#ef4444` |
