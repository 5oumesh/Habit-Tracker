import { Router } from 'express';
const router = Router();

// GET /api/gamification/profile — XP, level, badges
router.get('/profile', (req, res) => {
  res.json({ xp: 0, level: 1, badges: [], weekly_challenge: null });
});

// POST /api/gamification/award-xp — grant XP
router.post('/award-xp', (req, res) => {
  res.json({ message: 'TODO: award XP' });
});

export default router;
