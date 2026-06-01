---
paths:
  - "src/api/**"
  - "app/api/**"
  - "**/route.ts"
  - "**/routes/**"
---
# API rules

- Rate-limit public endpoints. Return typed errors, never stack traces.
- AuthN + authZ on every route; default deny.
- Validate payloads at the boundary (zod / pydantic / valibot).
- Stripe webhooks: verify signatures and make handlers idempotent.
- Never log secrets or full request bodies.
