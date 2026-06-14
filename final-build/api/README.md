# Backend API Endpoints
This folder will contain backend API files for Phase 4.

## Endpoints to Create in Phase 4:
- `contact.js` — POST /api/contact (form submission)
- `health.js` — GET /api/health (status check)
- `rate-limit.js` — Middleware for IP-based rate limiting

## Environment Variables:
- `CONTACT_EMAIL` — Recipient email
- `RESEND_API_KEY` — Email service (Resend or similar)
- `RATE_LIMIT_MAX` — Max requests per hour
