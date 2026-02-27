import { Router } from 'express';
const router = Router();

// GET /api/habits — list user's habits
router.get('/', (req, res) => {
  res.json([]);
});

// POST /api/habits — create habit
router.post('/', (req, res) => {
  res.status(201).json({ message: 'TODO: create habit' });
});

// PUT /api/habits/:id — update habit
router.put('/:id', (req, res) => {
  res.json({ message: 'TODO: update habit' });
});

// DELETE /api/habits/:id — delete habit
router.delete('/:id', (req, res) => {
  res.json({ message: 'TODO: delete habit' });
});

export default router;
