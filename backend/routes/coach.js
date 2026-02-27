import { Router } from 'express';
const router = Router();

// GET /api/coach/messages — fetch chat history
router.get('/messages', (req, res) => {
  res.json([]);
});

// POST /api/coach/generate — generate AI insight
router.post('/generate', (req, res) => {
  res.json({ message: 'TODO: generate insight' });
});

// POST /api/coach/chat — chat with AI coach
router.post('/chat', (req, res) => {
  res.json({ message: 'TODO: chat reply' });
});

export default router;
