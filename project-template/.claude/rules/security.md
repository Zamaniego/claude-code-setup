# Security rules

- Never read, print, or commit secrets, tokens, or private keys.
- Secrets come from env vars only. `.env*` and `secrets/` are gitignored.
- Validate and sanitize all external input. Never log request bodies or PII.
- Parameterized queries only — never string-concatenate SQL.
- Enforce authorization on every API route. Default deny.
