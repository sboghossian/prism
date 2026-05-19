# Example — `app` mode

> Real partial run of `/prism` on a real prompt. Showing input → research → sample Qs → plan excerpt. The full run would walk through all 150 Qs and emit `plan.md` + `prd.md` + `todo.md`.

## Input

```
/prism build me a tool that helps lawyers work faster --mode=app --tone=savage
```

## Phase 1 — Research excerpt

**What exists** (top 10 surfaced, 3 shown):
- HAQQ Legal AI — drafting + research workspace, MENA-first, ~$2M ARR (2026-05). Closed-source.
- Harvey.ai — high-end litigation drafting, BigLaw, US/UK. $5B valuation, $20k+/seat/year.
- CoCounsel (Thomson Reuters) — research + drafting bolted onto Westlaw. Slow adoption, low NPS.

**What failed** (more useful than wins):
- ROSS Intelligence — shut down 2021 after Westlaw lawsuit. Building on top of a competitor's data is suicidal.
- Atrium (Justin Kan) — $75M raised, killed 2020. Tried to be both software and a law firm; couldn't pick.
- DoNotPay — sued 2024 by class action for unauthorized practice of law. UPL is the hidden landmine in every legal-AI startup.

**Open questions seeded for Phase 3:**
- Which jurisdiction first? (UPL rules differ wildly)
- Solo / small / mid / BigLaw? (each has different price elasticity)
- Drafting / research / matter-management / billing recovery?

## Phase 4 — 5 sample questions (of 150)

**Q1 of 150 — audience [research:strong]**
> Which exact lawyer opens this on Monday morning and uses it for 90 minutes? Don't give me a demographic. Give me a person who exists.
>
> *rec: A solo immigration lawyer in Beirut handling 40 active matters, billing $150/hr, currently losing 6 hrs/week to drafting boilerplate.*

`>` yes, but make it Dubai not Beirut — bigger ACV

**Q14 of 150 — problem-truth [research:strong]**
> Are these lawyers slow because of bad tools, or slow because billable hours reward slowness? If the latter, your tool is fighting their incentives. What's your answer?
>
> *rec: Fixed-fee work is the wedge. ~30% of MENA solo work is fixed-fee (immigration filings, simple contracts, real-estate closings). Start there; ignore hourly-billing segments for v1.*

`>` yes

**Q47 of 150 — failure mode**
> What happens when your tool hallucinates a citation and the lawyer files it? Be specific about the chain of liability and your insurance posture.
>
> *rec: Every output has a "verify before filing" banner that cannot be dismissed. Liability sits with the lawyer per ToS. No malpractice insurance offered. Citation-checker as a separate paid feature in v0.2.*

`>` yes, add a one-click "cite-check" pass to every draft button

**Q89 of 150 — monetization**
> $X per seat per month — what's X, and what's the price-anchor competitor that justifies it?
>
> *rec: $99/mo. Anchor: HAQQ Pro at $149/mo. Position as "the same workspace, less than Pro, designed for solos who can't justify Pro." Annual at $990 (~$82/mo) to lock-in.*

`>` yes

**Q140 of 150 — done-definition**
> Three testable acceptance criteria that, if met, mean v0 is done. Not "users love it." Concrete and measurable.
>
> *rec:*
>   *(1) 10 paying solos signed up in first 30 days at $99/mo.*
>   *(2) Median time-to-first-draft <60 sec from prompt.*
>   *(3) Zero UPL-related legal threats received in first 90 days.*

`>` yes

## Phase 5 — Plan excerpt

```
# plan.md — dubai-solo-fixed-fee-drafting

what it is
  a drafting workspace for dubai-based solo lawyers handling fixed-fee work
  (immigration, simple contracts, real-estate). claude under the hood. one
  workspace, no integrations in v0.

why now
  HAQQ proved enterprise appetite at $2M ARR. solo segment is unserved at
  this price point. dubai picked because (1) fixed-fee work is common,
  (2) english-language drafting reduces translation risk, (3) UPL rules are
  light vs US.

the wedge
  fixed-fee work specifically. not hourly. not litigation. not bigLaw.
  the 30% of solo work where slow = lost money, not billable hours.

first 10 seconds
  user pastes a client email. one screen. one button: "draft response."
  60-second budget to first usable draft. no onboarding. no settings.

what we explicitly are NOT
  not a research tool (use HAQQ Pro)
  not a billing system (use existing time-tracker)
  not a case-management system
  not multi-jurisdictional in v0 — dubai only

the done-state (30-day)
  10 paying solos at $99/mo
  median time-to-first-draft <60 sec
  zero UPL-related legal threats
```

## What the full run produces

- `.prism/dubai-solo-drafting/research.md` — 50 findings, 12 failures documented
- `.prism/dubai-solo-drafting/questions.md` — 150 Qs with recommendations
- `.prism/dubai-solo-drafting/answers.md` — user's 150 answers
- `.prism/dubai-solo-drafting/plan.md` — 2-page narrative plan (excerpt above)
- `.prism/dubai-solo-drafting/prd.md` — full PRD via `templates/prd.md`
- `.prism/dubai-solo-drafting/todo.md` — `/yalla`-compatible 3-criterion checklist

Next step the skill recommends: `/yalla`.
