---
mode: app
description: a web or desktop application with persistent state, user accounts, and core workflows
---

# app mode

covers products where users log in, do something, and come back. different from a landing page because it has sessions, data, and repeated actions. different from mobile because layout and input assumptions change. the failure mode this prevents: building a marketing-brain product instead of a tool-brain product — over-investing in polish on first impressions and shipping a broken core loop.

## Starter questions

1. **what does a user do in the first 10 seconds after a successful login?** — *rec: they land on their last active resource, not a generic dashboard*
2. **what does the app show when the user has zero data (brand-new account)?** — *rec: a single CTA to create the first item, no empty tables or disabled buttons*
3. **what is the one action that, if it breaks, users leave and never come back?** — *rec: name it explicitly and add a canary test on it before any other test*
4. **is the app session-based (daily habit) or task-based (open when needed)?** — *rec: task-based; most B2B tools are opened reactively, so optimize for load speed and context restoration, not daily re-engagement*
5. **where does auth live — custom, Supabase, Clerk, or other?** — *rec: Supabase Auth for new builds; it gives you RLS, JWTs, and social providers with no glue code*
