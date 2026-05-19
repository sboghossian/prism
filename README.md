# prism

> Refract the prompt. Then build.

Most AI builds fail at the prompt, not the model. `prism` refracts one fuzzy prompt into 50 research findings, 150 specific questions, and one fully-scoped plan — so you ship the right thing, not the first thing.

```
$ /prism build me a tool that helps lawyers work faster --mode=app --tone=savage

Phase 1/5 — Researching ✓ (50 queries, 12 known failures surfaced)
Phase 2/5 — Skeleton ✓ (30 Qs across 15 dimensions)
Phase 3/5 — Fill ✓ (150 Qs, 38 with strong research backing)
Phase 4/5 — Answering... [Q 1 of 150]

  "What number, measured weekly, will tell you this worked?
   Be specific. 'Engagement' is not a number."

>
```

Full static cast: [`examples/cast.txt`](./examples/cast.txt). A recorded asciinema video lands with the public launch.

## Why this works

- **Saturation beats inspiration.** A scoped prompt outperforms a clever one. 150 answered questions kill ambiguity that no amount of clever wording can.
- **Research-first kills generic answers.** When the model knows what's already been tried (and failed), it stops suggesting the obvious.
- **Pre-commitment is anchor-proof.** Decisions made under questioning, before code, don't drift mid-build the way mid-build pivots do.
- **One-at-a-time forces the thinking.** A 150-question form gets skimmed. 150 questions one at a time gets answered.
- **Personas drive shareability.** Same scope, twelve voices, twelve different screenshots. `--tone=savage` outputs get tweeted. Tweeted skills get starred.
- **Templates compound.** Eight doc types ship with the skill. Your plan.md feeds your prd.md feeds your launch-plan.md without restating context.
- **It hands off, it doesn't lock in.** `prism` scopes. `/yalla` (or your runner of choice) ships. No vendor coupling.

## How it compares

| | naked prompt | `/grill-me` | `fabric` patterns | `/forkcast` | Manus | **prism** |
|---|---|---|---|---|---|---|
| Research first | — | — | — | — | partial | **50 queries** |
| Question count | 0 | flexible | template-bound | 0 | ~20 | **150** |
| Personas | — | — | — | — | — | **12 + freeform** |
| Mode packs | — | — | ~200 patterns | — | — | **18 modes** |
| Templates | — | — | partial | — | partial | **8 doc types** |
| Exit gate | — | — | — | — | — | **`/yalla` handoff** |

`fabric` is the closest peer — both ship reusable scoping artifacts. The difference is depth: fabric's patterns produce one prompt; prism's pipeline produces a plan answerable in 150 grounded questions, with a research phase, persona voice, and template emission. Use fabric when you know the question. Use prism when you don't.

## One prompt → many possibilities → pick yours

Same input, ten plausible builds. `prism` walks you through the questions that pick *yours*.

> **Input:** "build something that helps lawyers work faster"

1. **`app`** — vertical Claude-for-litigation drafting workspace, MENA-first
2. **`mobile`** — voice-first hearing-prep companion for solo practitioners
3. **`library`** — open-source matter-journal skill set, AGPL-3.0
4. **`landing`** — comparison site for legal AI tools, lead-magnet model
5. **`business`** — billable-hour-recovery audit-as-a-service, $5k/audit
6. **`essay`** — long-form "why legal tech keeps failing in MENA"
7. **`talk`** — 18-minute conference talk, "the ambiguity index"
8. **`course`** — 4-week curriculum for lawyers learning prompt design
9. **`event`** — half-day hackathon, 50 lawyers × 10 Claude skills
10. **`campaign`** — 30-day LinkedIn series, one statute audited per day

The right answer is the one you survive 150 questions defending.

## Personas — same question, three voices

> **Question 7 of 150 — success metric**

`--tone=direct`
> What number, measured weekly, will tell you this worked?

`--tone=savage`
> What's the number that proves this isn't another portfolio item nobody used? Be specific. "Engagement" is not a number.

`--tone=poet`
> what would you measure on the worst day, when no one's watching, to know it mattered

Twelve personas ship out of the box; `--tone="<freeform>"` accepts anything. `"Jiro Ono auditing my sushi"` is real.

## Templates

Every prism run can emit any of these:

- `prd.md` — product requirements doc
- `readme.md` — public README starter
- `design-spec.md` — design system / brand spec
- `marketing-brief.md` — campaign brief
- `research-brief.md` — research / analysis output
- `technical-architecture.md` — system design doc
- `user-flow.md` — user journey doc
- `launch-plan.md` — go-to-market plan

Fork, customize, contribute back via PR.

## Install

> **v0 is manual install — `prism.dashable.dev` and the one-line installer go live with v0.1.**

```bash
git clone https://github.com/sboghossian/prism ~/prism-src
mkdir -p ~/.claude/skills/prism
cp ~/prism-src/SKILL.md ~/.claude/skills/prism/
```

Then in Claude Code:

```
/prism build me a tool that helps lawyers work faster --mode=app --tone=savage
```

Coming in v0.1:

```bash
curl -fsSL https://prism.dashable.dev/install.sh | bash
```

Standalone CLI (`pipx install prism-cli`) ships in v0.2.

## Config — `.prismrc.json`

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

`depth`: `quick` (75 Qs) | `standard` (150 Qs, default) | `deep` (250 Qs — reserved for v0.2).

## Quickstart (90 seconds)

1. Install (above).
2. `/prism <your prompt>` — pick `--mode` if you have one, or let prism auto-detect.
3. Answer 150 questions.
4. Get `plan.md` + `prd.md` + `todo.md`.
5. `/yalla` to ship — or hand to the runner of your choice.

## Roadmap

See [ROADMAP.md](./ROADMAP.md). v0 ships SKILL.md + 18 modes + 12 personas + 8 templates + 3 examples. v0.1 adds GitHub + Cloudflare tunnel. v0.2 adds standalone CLI + shareable cards + retroactive audit mode. v1.0 wires live WebSearch and opens persona contributions.

## License

MIT. Templates also MIT. Fork, sell, deploy, modify — go.

## Who built this

Stephane Boghossian, Head of Growth at HAQQ Legal AI. Built after watching twelve prototypes fail at the prompt stage. The model wasn't the problem; the question was.
