---
paths:
  - "**/db/**"
  - "**/supabase/**"
  - "**/migrations/**"
  - "**/prisma/**"
  - "**/drizzle/**"
---
# Database rules

- All schema changes go through migrations. Never edit prod data by hand.
- Supabase: RLS enabled on every table. Least-privilege keys.
- Parameterized queries only.
- Back up before destructive migrations.
