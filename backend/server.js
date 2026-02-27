import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import morgan from 'morgan';

// Auth middleware
import { clerkAuth, requireAuth } from './middleware/auth.js';

// Route imports
import habitsRouter from './routes/habits.js';
import logsRouter from './routes/logs.js';
import coachRouter from './routes/coach.js';
import gamificationRouter from './routes/gamification.js';
import settingsRouter from './routes/settings.js';

const app = express();
const PORT = process.env.PORT || 3001;

// ---- Middleware ----
app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:5173',
  credentials: true,
}));
app.use(express.json());
app.use(morgan('dev'));

// Clerk JWT verification (runs on all requests, but doesn't block)
app.use(clerkAuth);

// ---- Health Check (no auth required) ----
app.get('/health', (req, res) => {
  res.json({ status: 'ok', timestamp: new Date().toISOString() });
});

// ---- API Routes (auth required) ----
app.use('/api/habits', requireAuth, habitsRouter);
app.use('/api/logs', requireAuth, logsRouter);
app.use('/api/coach', requireAuth, coachRouter);
app.use('/api/gamification', requireAuth, gamificationRouter);
app.use('/api/settings', requireAuth, settingsRouter);

// ---- Global Error Handler ----
app.use((err, req, res, next) => {
  console.error('Unhandled error:', err);
  res.status(err.status || 500).json({
    error: err.message || 'Internal server error',
    code: err.code || 'INTERNAL_ERROR',
  });
});

// ---- Start Server ----
app.listen(PORT, () => {
  console.log(`🚀 HabitFlow API running on http://localhost:${PORT}`);
});

export default app;
