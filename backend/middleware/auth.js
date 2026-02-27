import { clerkMiddleware, getAuth } from '@clerk/express';

/**
 * Clerk middleware — verifies JWT from Authorization header.
 * Attach to Express app or individual routes.
 */
export const clerkAuth = clerkMiddleware();

/**
 * requireAuth — middleware that blocks unauthenticated requests.
 * Must be used AFTER clerkAuth in the middleware chain.
 * Attaches req.userId for downstream route handlers.
 */
export function requireAuth(req, res, next) {
  const auth = getAuth(req);

  if (!auth || !auth.userId) {
    return res.status(401).json({
      error: 'Authentication required',
      code: 'UNAUTHORIZED',
    });
  }

  // Attach userId directly for convenience
  req.userId = auth.userId;
  next();
}
