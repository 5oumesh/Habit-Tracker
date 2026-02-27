import { Router } from 'express';
const router = Router();

// GET /api/settings — get user profile
router.get('/', (req, res) => {
  res.json({ message: 'TODO: get settings' });
});

// PUT /api/settings — update profile
router.put('/', (req, res) => {
  res.json({ message: 'TODO: update settings' });
});

export default router;
