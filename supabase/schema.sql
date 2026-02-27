-- ============================================
-- HabitFlow — Supabase Database Schema
-- Run this SQL in your Supabase project → SQL Editor
-- ============================================

-- ---- 1. Profiles ----
-- Extends Clerk users. Created on first API call.
CREATE TABLE IF NOT EXISTS profiles (
  id             TEXT PRIMARY KEY,                     -- Clerk user ID (e.g. user_2abc...)
  email          TEXT NOT NULL UNIQUE,
  name           TEXT NOT NULL DEFAULT '',
  bio            TEXT NOT NULL DEFAULT '',
  coach_tone     TEXT NOT NULL DEFAULT 'motivational'
                 CHECK (coach_tone IN ('motivational', 'analytical', 'gentle')),
  xp             INTEGER NOT NULL DEFAULT 0 CHECK (xp >= 0),
  level          INTEGER NOT NULL DEFAULT 1 CHECK (level >= 1),
  push_notifications BOOLEAN NOT NULL DEFAULT TRUE,
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ---- 2. Habits ----
CREATE TABLE IF NOT EXISTS habits (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  name           TEXT NOT NULL CHECK (char_length(name) BETWEEN 1 AND 60),
  category       TEXT NOT NULL
                 CHECK (category IN ('health', 'productivity', 'mindfulness', 'fitness', 'learning')),
  frequency      TEXT[] NOT NULL DEFAULT '{"daily"}',
                 -- values: 'daily' | 'mon' | 'tue' | 'wed' | 'thu' | 'fri' | 'sat' | 'sun'
  reminder_time  TEXT,                                 -- HH:MM format, nullable
  icon           TEXT NOT NULL DEFAULT '⭐',
  color          TEXT NOT NULL DEFAULT '#7c3aed',
  active         BOOLEAN NOT NULL DEFAULT TRUE,
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_habits_user_id ON habits(user_id);
CREATE INDEX IF NOT EXISTS idx_habits_active ON habits(user_id, active);

-- ---- 3. Habit Logs ----
-- One row per (habit, date) pair. No duplicates.
CREATE TABLE IF NOT EXISTS habit_logs (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  habit_id       UUID NOT NULL REFERENCES habits(id) ON DELETE CASCADE,
  user_id        TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  log_date       DATE NOT NULL,
  completed      BOOLEAN NOT NULL DEFAULT FALSE,
  completed_at   TIMESTAMPTZ,
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),

  UNIQUE (habit_id, log_date)
);

CREATE INDEX IF NOT EXISTS idx_habit_logs_user_date ON habit_logs(user_id, log_date);
CREATE INDEX IF NOT EXISTS idx_habit_logs_habit_id ON habit_logs(habit_id);

-- ---- 4. Coach Messages ----
-- Full chat history between user and AI coach.
CREATE TABLE IF NOT EXISTS coach_messages (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  role           TEXT NOT NULL CHECK (role IN ('assistant', 'user')),
  content        TEXT NOT NULL,
  message_type   TEXT NOT NULL DEFAULT 'chat'
                 CHECK (message_type IN ('chat', 'insight')),
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_coach_messages_user_id ON coach_messages(user_id, created_at DESC);

-- ---- 5. Achievements ----
-- Tracks which badges a user has unlocked.
CREATE TABLE IF NOT EXISTS achievements (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  badge_key      TEXT NOT NULL,
                 -- Values: 'launchpad' | 'first_flame' | 'iron_will' |
                 --         'perfect_day' | 'night_owl' | 'deep_work' |
                 --         'gym_rat' | 'champion' | 'superstar' | 'sharpshooter' | 'legend'
  unlocked_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),

  UNIQUE (user_id, badge_key)
);

CREATE INDEX IF NOT EXISTS idx_achievements_user_id ON achievements(user_id);

-- ---- 6. Weekly Challenges ----
CREATE TABLE IF NOT EXISTS weekly_challenges (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  title          TEXT NOT NULL,
  description    TEXT NOT NULL,
  target         INTEGER NOT NULL,
  progress       INTEGER NOT NULL DEFAULT 0,
  completed      BOOLEAN NOT NULL DEFAULT FALSE,
  week_start     DATE NOT NULL,
  week_end       DATE NOT NULL,
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),

  UNIQUE (user_id, week_start)
);

-- ---- 7. Auto-update updated_at trigger ----
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER profiles_updated_at
  BEFORE UPDATE ON profiles
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER habits_updated_at
  BEFORE UPDATE ON habits
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();

-- ============================================
-- DONE. 6 tables, 5 indexes, 2 triggers created.
-- ============================================
