---
name: prism
description: Refract a prompt through 50 research queries + 150 questions + 12 personas before building. Use when the user says "/prism", "research everything before…", "fully scope this", "saturate this prompt", "open my eyes to this", or describes a non-trivial build with no defined scope, audience, success metric, or constraints (app, essay, novel, talk, image, video, business, legal doc, life decision, dataset, event, brand, campaign, course, podcast, library, mobile app, landing page). Output is plan.md + prd.md + todo.md, then hand off to /yalla.
---

# prism — refract the prompt before you build

A prism takes one beam of input and refracts it into the full spectrum. `/prism` takes one fuzzy prompt and refracts it into 50 research findings, 150 specific questions, and one fully-scoped plan — so you ship the right thing, not the first thing.

## When to use this skill

Trigger:
- Slash command: `/prism <free-text prompt>`
- Natural language: "research everything before…", "fully scope this", "saturate this prompt", "open my eyes to this"
- Proactive: the user describes a non-trivial build with no scope, success metric, audience, or constraints defined

Do NOT trigger:
- Already-scoped builds → use `/yalla` directly
- Trivial one-shot edits
- Pure debugging → use `/investigate`
- Implementation requests (prism scopes; it does not write code)

## The 5-phase pipeline

### Phase 1 — Research (cap: 50 queries)

Parallel work:
- **30 web queries** via WebSearch + WebFetch — existing initiatives, competitors, **known failures**, academic prior art, current state of the art
- **20 local queries** via Agent-Explore — similar code in the working tree, conflicting code, prior attempts in the vault

Output: `.prism/<slug>/research.md` with three sections:
1. **What exists** — top 10 existing initiatives with links
2. **What failed** — known failures and why (more useful than wins)
3. **Open questions** — gaps in the research that become Phase 3 question seeds

If research returns low signal (esoteric domain): flag `[low-signal]` in research.md, fall back to first-principles question pack for Phase 3.

### Phase 2 — Seeded skeleton (15 dimensions × 2 Qs = 30)

Generate 2 baseline questions per dimension:

1. Audience
2. Problem-truth (is this real?)
3. Success metric
4. Failure mode
5. Scope boundary
6. Legal / compliance constraints
7. Technical constraints
8. Time / budget constraints
9. Distribution / GTM
10. Monetization
11. Dependencies
12. Risk / reversibility
13. Done-definition
14. Future-proofing
15. Tone / aesthetic / soul

### Phase 3 — LLM fill (skeleton → 150 total)

Generate 120 additional questions from research findings + chosen mode:
- 40 of the final 150 are **mode-specific** (from `modes/<mode>.md` pack)
- 110 are **universal** scoping questions

Each question gets a **recommended answer** derived from research. If research strongly supports an answer, tag `[research:strong]`. User still answers every question — recommendations make accept-with-`yes` fast.

Output: `.prism/<slug>/questions.md` with all 150 numbered, recommendations attached, dimension + mode + research-tag annotations.

### Phase 4 — User answers all 150 (one-at-a-time)

For each question:
- Print question in current persona voice (from `--tone=`)
- Print recommendation
- Wait for user response
- Accept `yes` to take the recommendation, free-text to override, `skip` ONLY if user explicitly requests
- **No adaptive trimming. No early exit on confidence. User answers all 150.**

Mid-flow controls:
- `pause` — flush progress to `.prism/<slug>/answers.md`, exit cleanly
- `change-tone <persona>` — rewrite remaining Qs in new voice without restarting
- `back N` — return to question N to revise

### Phase 5 — Emit plan

Generate three files in `.prism/<slug>/`:
- `plan.md` — narrative plan, written in chosen persona voice
- `prd.md` — PRD using `templates/prd.md`
- `todo.md` — `/yalla`-compatible checklist with 3 acceptance criteria

Print the recommended next step: **`/yalla`** to ship the plan.

## 18 modes

Auto-detected from prompt; override with `--mode=<name>`. Each mode swaps in a 40-Q mode-specific pack.

| Mode | Covers |
|---|---|
| `app` | Web / SaaS application |
| `landing` | One-page marketing site |
| `mobile` | iOS / Android |
| `library` | Open-source library / package |
| `essay` | Long-form writing |
| `novel` | Fiction (chapter or book) |
| `talk` | Conference talk / keynote / deck |
| `image` | Single visual / asset |
| `video` | Short film / clip / animation |
| `business` | Business plan / GTM strategy |
| `legal` | Legal doc / contract / statute audit |
| `life` | Life decision (move, hire, marriage, real estate) |
| `dataset` | Research dataset / ML pipeline |
| `event` | Conference / launch / retreat |
| `brand` | Brand identity / naming |
| `campaign` | Marketing campaign / PR push |
| `course` | Educational curriculum |
| `podcast` | Audio show / series |

Full question packs in `modes/<mode>.md`.

## 12 personas (`--tone=`)

Same scope work, radically different shareable outputs.

| Persona | Voice |
|---|---|
| `direct` (default) | Founder-direct, terse, lowercase comfortable |
| `savage` | Roast mode, receipts, no comfort |
| `geek` | RFC-style, footnotes, type signatures |
| `poet` | Aphoristic, lowercase, metaphor-heavy |
| `mentor` | Warm, Socratic |
| `surgeon` | Cold, precise, no emotional content |
| `drill-sergeant` | Imperative, short, demanding |
| `philosopher` | Reframes every question as an assumption to test |
| `comedian` | Disarming setup, sharp punchline |
| `oracle` | Prophetic, riddling, makes you uncomfortable |
| `peer` | Lateral colleague, "have you considered…" |
| `freeform` | `--tone="<freeform>"` — e.g. `"Jiro Ono auditing my sushi"` |

Per-phase override:
```
--tone-research=direct --tone-questions=savage --tone-plan=mentor
```

Full voice specs in `personas/<persona>.md`.

## Config: `.prismrc.json`

```json
{
  "mode": "auto",
  "persona": "direct",
  "depth": "standard",
  "qCount": 150,
  "templatesDir": "./templates",
  "outputDir": "./.prism",
  "model": {
    "research": "sonnet",
    "questions": "opus",
    "plan": "opus"
  },
  "research": {
    "webQueries": 30,
    "localQueries": 20,
    "includeFailures": true
  },
  "personaPerPhase": {
    "research": null,
    "questions": null,
    "plan": null
  }
}
```

`depth`: `quick` (75 Qs) | `standard` (150 Qs — default, only fully-supported depth in v0) | `deep` (250 Qs — **reserved for v0.2**; split between mode-specific and universal Qs is not yet spec'd).

## State persistence

```
.prism/<slug>/
├── research.md     # Phase 1 output
├── questions.md    # Phase 2-3 final 150 Qs with recs
├── answers.md      # Phase 4 progress (resumable)
├── plan.md         # Phase 5 narrative
├── prd.md          # Phase 5 PRD
└── todo.md         # Phase 5 yalla-compatible checklist
```

`/prism resume <slug>` re-enters at the last incomplete phase.

## Integration with other skills

- **Composes** `/grill-me` during Phase 4 (one-at-a-time question primitive)
- **Composes** `/plan-ceo-review` as optional gate before Phase 5
- **Hands off to** `/yalla` after Phase 5 (recommended next step in `todo.md`)
- **Does NOT replicate** `/forkcast` (decision-tree simulation) or `/goap-plan` (action search) — those run *after* prism, not instead of

## Model routing

| Phase | Model | Why |
|---|---|---|
| Research | Sonnet | Cheap, web-search-heavy, bulk |
| Question generation | Sonnet | Bulk text gen |
| User-facing Q&A | Opus 4.7 | Voice and taste matter |
| Plan finalization | Opus 4.7 | Load-bearing artifact |

## Hard caps

- Research queries: 50 (30 web + 20 local)
- Question pool: 150 (250 in `deep`, 75 in `quick`)
- Wall time per phase: 30 min (warn at 20)
- Sub-agent fanout per step: 5

## What prism refuses to do

- Skip Phase 1 (research) — even in `quick` mode
- Skip Phase 4 (user answers all Qs) — no early exit, no confidence trim
- Generate code (it scopes; `/yalla` builds)
- Run on prompts longer than 5000 chars — asks for trim or splits

## Failure modes

| Symptom | Cause | Fix |
|---|---|---|
| Research returns nothing | Esoteric domain | Flag `[low-signal]`, switch to first-principles Q pack |
| User pauses indefinitely | Lost flow | `/prism resume <slug>` re-enters at last Q |
| Persona feels off | Voice mismatch | `change-tone <new>` mid-flow rewrites remaining Qs |
| Q recommendation contradicts answered Qs | Research stale | Skill flags, asks user to confirm or override |
| Mode mis-detected | Ambiguous prompt | User overrides with `--mode=<name>`; skill apologizes, regenerates Phase 3 pack |

## Why this works (the methodology in one paragraph)

Saturation beats inspiration. A scoped prompt outperforms a clever one. Research-first kills generic answers (the model knows what's been tried, stops suggesting the obvious). Pre-commitment is anchor-proof: decisions made under questioning, before code, don't drift mid-build the way mid-build pivots do. One-at-a-time forces the thinking — a 150-question form gets skimmed; 150 questions one at a time gets answered. Personas drive shareability: same scope, twelve voices, twelve different screenshots. Templates compound: plan.md feeds prd.md feeds launch-plan.md without restating context.
