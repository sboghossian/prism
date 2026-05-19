# roadmap

prism ships in 4 milestones. each milestone is a concrete set of deliverables, not a vision.

## v0 — today (2026-05-19)

local-only. proves the skill works end-to-end on one machine.

- SKILL.md installed at ~/.claude/skills/prism/
- 18 mode question packs
- 12 persona voice specs
- 8 doc templates
- 3 fully-worked examples (one app, one essay, one life-decision)
- .prismrc.json config schema
- README + LICENSE + this file
- one conventional commit on feat/prism-v0

## v0.1 — github + dashable

distribution. anyone can install with one command.

- push to github.com/sboghossian/prism
- cloudflare tunnel to prism.dashable.dev
- install one-liner published at prism.dashable.dev/install.sh
- README polish: asciinema cast, gallery screenshots
- 5 community-friendly issue templates
- discussions enabled

## v0.2 — cli + cards + audit mode

shareability + retroactive use.

- pipx install prism-cli — standalone usage outside claude code
- --export card.png — shareable result card after every prism run, opt-in tweet hook
- /prism audit <repo-path> — retroactively scopes an existing project as if you'd run prism on day 1
- 3 more example outputs (one image, one campaign, one legal doc)

## v1.0 — live wiring + community

production-grade.

- live websearch wiring (currently mocked in v0 examples)
- community templates accepted via PR, curated
- persona marketplace — community contributes new --tone= values
- benchmark: prism vs naked-prompt A/B study, published
- 1000 stars target

## explicit non-goals

- a hosted SaaS version of prism
- a vscode extension (the claude code skill IS the editor integration)
- replicating /forkcast or /goap-plan (prism scopes; those run after)
