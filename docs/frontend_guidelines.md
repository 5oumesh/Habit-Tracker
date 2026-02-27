# 🎨 Frontend Guidelines — Habit Tracker with AI Coach

Design system locked. Every value here is the source of truth — no deviations.

---

## 1. Typography

**Font:** [Inter](https://fonts.google.com/specimen/Inter) — loaded via Google Fonts

```css
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap');
```

| Role | Size | Weight | Line Height |
|---|---|---|---|
| Page title (h1) | `2rem` (32px) | 800 | 1.2 |
| Section heading (h2) | `1.5rem` (24px) | 700 | 1.3 |
| Card heading (h3) | `1.125rem` (18px) | 600 | 1.4 |
| Body text | `1rem` (16px) | 400 | 1.6 |
| Secondary / label | `0.875rem` (14px) | 500 | 1.5 |
| Caption / metadata | `0.75rem` (12px) | 400 | 1.5 |

---

## 2. Color Palette

### Base (always dark — no light mode)

| Token | Hex | Usage |
|---|---|---|
| `--color-bg` | `#0a0a0f` | Page background |
| `--color-surface` | `#13131a` | Card / panel background |
| `--color-surface-2` | `#1c1c28` | Elevated cards, modals |
| `--color-border` | `#2a2a3d` | All borders and dividers |
| `--color-border-subtle` | `#1e1e2e` | Subtle separators |

### Text

| Token | Hex | Usage |
|---|---|---|
| `--color-text-primary` | `#f0f0ff` | Headings, important labels |
| `--color-text-secondary` | `#9494b8` | Body text, descriptions |
| `--color-text-muted` | `#5a5a7a` | Placeholders, disabled text |

### Brand Gradient

The primary accent is a **purple → blue → teal** gradient, used on CTAs, streaks, and XP bars.

```css
--gradient-brand: linear-gradient(135deg, #7c3aed, #2563eb, #0d9488);
--gradient-brand-subtle: linear-gradient(135deg, #7c3aed22, #2563eb22, #0d948822);
```

### Accent Colors (solid, for interactive elements)

| Token | Hex | Usage |
|---|---|---|
| `--color-accent` | `#7c3aed` | Primary buttons, active states |
| `--color-accent-hover` | `#6d28d9` | Hover on primary buttons |
| `--color-accent-blue` | `#2563eb` | Links, info states |
| `--color-success` | `#22c55e` | Completed habits, positive feedback |
| `--color-warning` | `#f59e0b` | Missed day warning, caution |
| `--color-danger` | `#ef4444` | Delete actions, errors |

### Category Colors

Each habit category has a fixed background + text + border combination.

| Category | Badge BG | Badge Text | Icon BG |
|---|---|---|---|
| `health` | `#14532d` | `#4ade80` | `#166534` |
| `productivity` | `#1e3a5f` | `#60a5fa` | `#1e40af` |
| `mindfulness` | `#3b0764` | `#c084fc` | `#4c1d95` |
| `fitness` | `#431407` | `#fb923c` | `#7c2d12` |

---

## 3. Spacing Scale

Based on a **4px base unit**. All spacing must use these values — no arbitrary pixels.

| Token | Value | CSS Variable |
|---|---|---|
| `xs` | 4px | `--space-xs: 0.25rem` |
| `sm` | 8px | `--space-sm: 0.5rem` |
| `md` | 16px | `--space-md: 1rem` |
| `lg` | 24px | `--space-lg: 1.5rem` |
| `xl` | 32px | `--space-xl: 2rem` |
| `2xl` | 48px | `--space-2xl: 3rem` |
| `3xl` | 64px | `--space-3xl: 4rem` |

---

## 4. Border Radius

| Token | Value | Usage |
|---|---|---|
| `--radius-sm` | `6px` | Badges, chips, tags |
| `--radius-md` | `12px` | Buttons, input fields |
| `--radius-lg` | `16px` | Cards |
| `--radius-xl` | `24px` | Modals, large panels |
| `--radius-full` | `9999px` | Avatars, toggle pills |

---

## 5. Shadows & Glassmorphism

### Standard card shadow
```css
--shadow-card: 0 4px 24px rgba(0, 0, 0, 0.4);
--shadow-hover: 0 8px 32px rgba(124, 58, 237, 0.15);
```

### Glassmorphism (used on overlay cards and coach card)
```css
backdrop-filter: blur(12px);
background: rgba(19, 19, 26, 0.7);
border: 1px solid rgba(255, 255, 255, 0.06);
```

---

## 6. Components

### Button

Three variants. No others.

#### Primary
```css
background: var(--gradient-brand);
color: #ffffff;
padding: 0.625rem 1.5rem;     /* 10px 24px */
border-radius: var(--radius-md);
font-size: 0.9375rem;          /* 15px */
font-weight: 600;
transition: opacity 0.2s ease, transform 0.15s ease;

hover: opacity 0.9, translateY(-1px)
active: translateY(0)
disabled: opacity 0.4, cursor not-allowed
```

#### Secondary (ghost)
```css
background: transparent;
border: 1px solid var(--color-border);
color: var(--color-text-primary);
/* same padding/radius as primary */

hover: border-color var(--color-accent), background rgba(124,58,237,0.08)
```

#### Danger
```css
background: transparent;
border: 1px solid var(--color-danger);
color: var(--color-danger);

hover: background rgba(239,68,68,0.1)
```

---

### Card

Base card applied to all surface containers.

```css
background: var(--color-surface);
border: 1px solid var(--color-border);
border-radius: var(--radius-lg);   /* 16px */
padding: var(--space-lg);          /* 24px */
box-shadow: var(--shadow-card);
transition: box-shadow 0.25s ease, transform 0.25s ease;

hover: box-shadow var(--shadow-hover), translateY(-2px)
```

---

### Badge / Chip

Used for categories, streak count, and status labels.

```css
display: inline-flex;
align-items: center;
gap: 0.25rem;
padding: 0.25rem 0.625rem;       /* 4px 10px */
border-radius: var(--radius-sm); /* 6px */
font-size: 0.75rem;               /* 12px */
font-weight: 600;
text-transform: uppercase;
letter-spacing: 0.04em;
/* Colors come from category table in §2 */
```

---

### Input Field

```css
background: var(--color-surface-2);
border: 1px solid var(--color-border);
border-radius: var(--radius-md);
padding: 0.75rem 1rem;           /* 12px 16px */
color: var(--color-text-primary);
font-size: 1rem;
font-family: Inter, sans-serif;
transition: border-color 0.2s ease;

focus: border-color var(--color-accent), outline none
placeholder: color var(--color-text-muted)
error: border-color var(--color-danger)
```

---

### Toggle (Habit check-in button)

Large tap target. Full state spec:

| State | Background | Border | Icon |
|---|---|---|---|
| Incomplete | `transparent` | `2px solid var(--color-border)` | dim circle |
| Hover | `rgba(124,58,237,0.1)` | `var(--color-accent)` | purple circle |
| Complete | `var(--gradient-brand)` | none | ✓ white checkmark |

Animation on completion: `scale(1) → scale(1.15) → scale(1)` over `300ms`.

---

### Streak Flame Counter

```
🔥 {N} days
```

```css
font-size: 0.875rem;
font-weight: 700;
color: #fb923c;  /* orange-400 */
animation: flamePulse 2s ease-in-out infinite;

@keyframes flamePulse {
  0%, 100% { filter: brightness(1); }
  50% { filter: brightness(1.3) drop-shadow(0 0 6px #fb923c); }
}
```

Streak = 0: hidden entirely (do not show "🔥 0").

---

### XP Progress Bar

```css
/* Container */
background: var(--color-surface-2);
border-radius: var(--radius-full);
height: 8px;

/* Fill */
background: var(--gradient-brand);
border-radius: var(--radius-full);
height: 100%;
transition: width 0.6s cubic-bezier(0.34, 1.56, 0.64, 1); /* spring easing */
```

---

### Coach Message Card

Uses glassmorphism. Distinct from regular cards.

```css
backdrop-filter: blur(12px);
background: rgba(124, 58, 237, 0.08);
border: 1px solid rgba(124, 58, 237, 0.2);
border-radius: var(--radius-xl);
padding: var(--space-lg);
```

AI avatar: 36px circle, gradient background, robot emoji centered.

---

### Chat Bubble

| Sender | Alignment | Background | Border radius |
|---|---|---|---|
| Coach (AI) | Left | `var(--color-surface-2)` | `4px 16px 16px 16px` |
| User | Right | `var(--color-accent)` @ 20% opacity | `16px 4px 16px 16px` |

Max width: `72%` of chat panel width.

---

### Calendar Heatmap Cell

```css
width: 12px;
height: 12px;
border-radius: 3px;
```

| Completion % | Color |
|---|---|
| 0% (no data / missed) | `#1c1c28` |
| 1–25% | `#3b1f6e` |
| 26–50% | `#5b2fa8` |
| 51–75% | `#7c3aed` |
| 76–100% | `#a78bfa` |

---

## 7. Motion & Animation

All transitions use `ease` or custom cubic-bezier. No linear transitions on UI elements.

| Interaction | Duration | Easing |
|---|---|---|
| Button hover / active | `150ms` | `ease` |
| Card hover lift | `250ms` | `ease` |
| Modal open | `200ms` | `cubic-bezier(0.16, 1, 0.3, 1)` |
| XP bar fill | `600ms` | `cubic-bezier(0.34, 1.56, 0.64, 1)` |
| Habit toggle complete | `300ms` | `cubic-bezier(0.34, 1.56, 0.64, 1)` |
| Page transition | `200ms` | `ease` |
| Streak flame pulse | `2s` | `ease-in-out` (infinite) |
| Skeleton shimmer | `1.5s` | `ease-in-out` (infinite) |

**No `transition: all`** — always specify the exact property being transitioned.

---

## 8. Layout

### Max Width
```css
--max-width-content: 1200px;
/* All pages centered with auto horizontal margin */
```

### Navbar
- Height: `64px`
- Position: `sticky top-0`
- Background: `rgba(10, 10, 15, 0.85)` with `backdrop-filter: blur(16px)`
- Z-index: `100`

### Page Padding
```css
padding: var(--space-xl) var(--space-lg);  /* 32px 24px */

/* Mobile (<640px) */
padding: var(--space-md);  /* 16px all sides */
```

### Grid Systems Used

| Layout | Grid |
|---|---|
| Dashboard check-in cards | `repeat(auto-fill, minmax(280px, 1fr))` |
| Analytics charts | `2-column, 1fr 1fr` (stacks to 1 on mobile) |
| Badge grid | `repeat(auto-fill, minmax(120px, 1fr))` |
| Settings | Single column, max-width 640px |

---

## 9. Iconography

Use **emoji** for habit icons (user-selected from preset grid).
Use **Lucide React** (`lucide-react`) for UI icons (nav, buttons, actions).

| Icon | Usage |
|---|---|
| `LayoutDashboard` | Dashboard nav |
| `CheckSquare` | Habits nav |
| `BarChart3` | Analytics nav |
| `Bot` | Coach nav |
| `Settings` | Settings |
| `Plus` | New habit |
| `Pencil` | Edit |
| `Trash2` | Delete |
| `ChevronRight` | Navigation arrows |
| `Flame` | Streak (supplement to emoji) |
| `Trophy` | Achievements |
| `Send` | Send chat message |
| `Sparkles` | AI / generate insight |

Lucide icon size: `20px` for nav/UI, `16px` for inline within text.

---

## 10. Responsive Breakpoints

| Name | Min Width | Tailwind prefix |
|---|---|---|
| Mobile | `0px` | (default) |
| Tablet | `640px` | `sm:` |
| Desktop | `1024px` | `lg:` |
| Wide | `1280px` | `xl:` |

Mobile-first. All components designed for mobile width first, then enhanced at `sm:` and `lg:`.

---

## 11. Loading States

All data-fetching components must show a skeleton while loading. No spinners except for button submit states.

```css
/* Skeleton shimmer */
background: linear-gradient(
  90deg,
  var(--color-surface) 25%,
  var(--color-surface-2) 50%,
  var(--color-surface) 75%
);
background-size: 200% 100%;
animation: shimmer 1.5s ease-in-out infinite;

@keyframes shimmer {
  0% { background-position: -200% 0; }
  100% { background-position: 200% 0; }
}
```

Button loading state: replace label text with a `18px` spinner SVG (white, `spin` animation).
