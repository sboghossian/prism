# changelog

all notable changes to prism. follows [keep a changelog](https://keepachangelog.com/en/1.1.0/) loosely and [semver](https://semver.org/) strictly.

## [unreleased]

## [0.1.0] — 2026-05-19 (public launch)

### shipped
- `install.sh` — one-line installer fetching SKILL.md from raw.githubusercontent.com → `~/.claude/skills/prism/`
- `index.html` — single-file landing page (no deps, OG meta, rainbow prism mark) served at https://prism.dashable.dev
- `examples/cast.txt` — static asciinema-style cast of a full run (recorded video lands in v0.2)
- `.github/ISSUE_TEMPLATE/` — 5 issue templates (bug, mode-request, persona-request, template-request, research-source-request)
- `.github/PULL_REQUEST_TEMPLATE.md` — PR checklist with style bar + MIT acknowledgement
- public repo: https://github.com/sboghossian/prism (MIT, Discussions on, default branch main)
- Cloudflare tunnel: https://prism.dashable.dev → local Python http.server on port 8731 via dashable-ctl manifest

### verified
- `curl -fsSL https://prism.dashable.dev/install.sh` returns 200 ✓
- `curl -fsSL https://raw.githubusercontent.com/sboghossian/prism/main/SKILL.md` returns the SKILL.md ✓
- launchd plist `dev.dashable.prism` loaded and KeepAlive ✓

## [0.0.1] — 2026-05-19

initial scaffold. local-only. proves the skill works end-to-end on one machine.

### added
- SKILL.md with 5-phase pipeline (research / skeleton / fill / answer / emit)
- 18 mode-specific question packs (app, landing, mobile, library, essay, novel, talk, image, video, business, legal, life, dataset, event, brand, campaign, course, podcast)
- 12 persona voice specs (direct, savage, geek, poet, mentor, surgeon, drill-sergeant, philosopher, comedian, oracle, peer, freeform)
- 8 doc templates (prd, readme, design-spec, marketing-brief, research-brief, technical-architecture, user-flow, launch-plan)
- 3 worked examples (app, essay, life-decision)
- `.prismrc.json` config schema with 6 knobs
- MIT license
- README with comparison table, 10-example gallery, persona showcase, methodology, install, quickstart
- ROADMAP through v1.0
- CONTRIBUTING guide

### not yet
- live websearch wiring (research phase data is mocked in v0 examples)
- standalone cli (`pipx install prism-cli`)
- `--export card.png` shareable cards
- `/prism audit <repo>` retroactive mode
- cloudflare tunnel to prism.dashable.dev
- github push to sboghossian/prism

see [ROADMAP.md](./ROADMAP.md) for what each upcoming milestone unlocks.
