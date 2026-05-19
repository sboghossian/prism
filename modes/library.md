---
mode: library
description: a reusable package, SDK, or component set consumed by other developers as a dependency
---

# library mode

covers code whose primary consumer is another developer, not an end user — npm packages, Python libraries, component systems, API clients, CLI tools. different from an app because the public API surface is the product, and breaking it has downstream blast radius. different from a framework because a library does one thing and gets out of the way. the failure mode this prevents: shipping an opinionated internal tool as a public library — encoding your app's assumptions into the API and locking every downstream user into your specific setup.

## Starter questions

1. **what is the one function or component a developer calls in their first five minutes with this library?** — *rec: make that call zero-config with sensible defaults; every required parameter in the happy path is a reason to pick a competitor*
2. **what does a breaking change look like, and what is the versioning contract (semver, calver, other)?** — *rec: semver strictly; major = breaking, minor = additive, patch = fix — document this in the README before the first release*
3. **does this library have a peer dependency on a framework (React, Vue, Next.js) — and if so, what version range does it support?** — *rec: support the current major and one prior; declare peer deps explicitly, never bundle them*
4. **what is the bundle size budget, and does tree-shaking work out of the box?** — *rec: under 10 kB gzipped for UI utilities; use named exports only, no barrel `index.ts` that forces full import*
5. **how does a downstream developer debug when the library behaves unexpectedly?** — *rec: ship source maps and a `DEBUG=<name>:*` env var that logs internal decisions; silence is the worst DX failure*
