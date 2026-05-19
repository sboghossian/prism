# prism v0 — yalla acceptance criteria

Run: 2026-05-19
Branch: `feat/prism-v0`
Slug: `prism`

## Done = these 3 are true

### 1. Skill is installed and self-describing
- `~/.claude/skills/prism/SKILL.md` exists with valid frontmatter (`name`, `description`, allowed-tools)
- Description triggers on slash command `/prism` + 3 natural-language phrases ("research everything before…", "fully scope this", "saturate this prompt")
- SKILL.md documents the full 5-phase pipeline: (1) research [50 queries cap, web+local+failures], (2) seeded skeleton question generation [15 dimensions], (3) LLM fill-in to 150 Qs, (4) user answers all Qs one-at-a-time with recommendations, (5) emit `plan.md` + `prd.md` + `todo.md` and recommend `/yalla` as next step
- SKILL.md lists all 18 modes (`app`, `landing`, `mobile`, `library`, `essay`, `novel`, `talk`, `image`, `video`, `business`, `legal`, `life`, `dataset`, `event`, `brand`, `campaign`, `course`, `podcast`) and all 12 personas (`direct`, `savage`, `geek`, `poet`, `mentor`, `surgeon`, `drill-sergeant`, `philosopher`, `comedian`, `oracle`, `peer`, freeform)
- State persistence path documented: `.prism/<slug>/{research,questions,answers,plan,prd,todo}.md`

**Verification:** `cat ~/.claude/skills/prism/SKILL.md | head -5` shows frontmatter; grep for "18 modes", "12 personas", "150", "50 queries" returns hits.

### 2. Repo scaffolded with the full surface
- `~/Documents/Code/prism/` tree exists with: `README.md`, `LICENSE` (MIT), `ROADMAP.md`, `SKILL.md` (mirror of installed), `.prismrc.json` (schema with 6 knobs: mode, persona, depth, q-count, templates-dir, model), `.gitignore`
- `modes/` — 18 files (`app.md` … `podcast.md`), each containing ≥5 mode-specific starter questions and a short "what this mode covers" header
- `personas/` — 12 files (`direct.md` … `peer.md`), each containing a short voice spec + 2 example question rewrites (default vs persona)
- `templates/` — 8 doc templates (`prd.md`, `readme.md`, `design-spec.md`, `marketing-brief.md`, `research-brief.md`, `technical-architecture.md`, `user-flow.md`, `launch-plan.md`) — stubs with section headers
- `examples/` — 3 fully-worked example outputs (one app, one essay, one life-decision) so newcomers see "what does prism actually produce"
- Git: initialized, branch `feat/prism-v0` checked out (NOT main), one conventional commit (`feat: scaffold prism v0`)

**Verification:** `find ~/Documents/Code/prism -type f | wc -l` ≥ 50; `git -C ~/Documents/Code/prism log --oneline` shows 1+ commits on `feat/prism-v0`; `git -C ~/Documents/Code/prism branch --show-current` returns `feat/prism-v0`.

### 3. README is star-magnet grade
- Tagline at top: "Refract the prompt. Then build."
- Hook (≤100 words, 1 concrete stat)
- "Why this works" section: 5–7 bullets covering saturation, anchoring/pre-commitment, the cost of unscoped builds, why 150 Qs beat 0 Qs, why personas beat monotone, why research-first kills generic answers
- Comparison table: `prism` vs `/grill-me` vs `/forkcast` vs naked prompting vs Manus — axes: research / question count / personas / templates / exit gate
- 10-example gallery section ("one prompt → many possibilities → pick yours") with 10 short example one-liners
- `--tone` knob showcase: same question rendered 3 ways (direct / savage / poet) side-by-side
- 8-template index with one-line description per template
- `.prismrc.json` config block (full schema, commented)
- Install one-liner + 90-second quickstart
- Links to LICENSE (MIT) and ROADMAP

**Verification:** Render README, confirm all 9 required sections present; section-count check via grep on `## ` headers.

## Out of scope for v0 (explicit non-goals)

- Actually wiring the research phase to live WebSearch (skill defines protocol, v0 example data is mocked)
- Publishing to `prism.dashable.dev` (Cloudflare tunnel comes in v0.2)
- `pipx install prism-cli` standalone CLI (v0.2)
- `--export card.png` shareable card generator (v0.2)
- GitHub repo push to `sboghossian/prism` (v0.1 — after `tayyeb` on local v0)

## Hard caps for this run

- Outer loops: 2
- Inner fixes: 3
- Wall time: 30 min (warn at 20)
- Sub-agent fanout per step: 5
