# contributing

prism is MIT. fork it, sell it, deploy it, modify it. and if you want changes upstream, here's how.

## what we accept

- **new mode question packs** — if you have a build domain we don't cover (e.g., `infrastructure`, `dataset-paper`, `regulation-comment`), open a PR adding `modes/<name>.md` following the existing structure (5+ starter Qs, each mode-specific, each with a concrete recommendation).
- **new personas** — voice specs that pass the screenshot test (a single rendered question reveals the persona). PR adds `personas/<name>.md` following the existing structure.
- **new doc templates** — opinionated, short, ≤8 sections, no enterprise bloat. PR adds `templates/<name>.md`.
- **example outputs** — fully-worked example runs in `examples/<mode>-<slug>.md` showing input → research → sample Qs → plan excerpt.
- **bug fixes** — anything that's broken.
- **docs** — typos, clarifications, missing tradeoffs in README.

## what we don't accept (without prior discussion)

- changes to the 5-phase pipeline structure
- changes to the hard caps (50 research queries, 150 questions)
- new top-level commands or flags
- vendor-specific integrations
- LLM-judged voice rewrites of existing personas

## the style bar

- founder-direct, terse, lowercase comfortable
- no buzzwords (no "leverage", "synergy", "stakeholder", "ecosystem", "value prop")
- concrete and testable — "what does the lawyer do in the first 10 seconds?" not "what is the user experience?"
- every question has a tight, opinionated recommendation — not "depends on context"
- every persona must pass the screenshot test

if your PR breaks the style bar, we'll ask you to fix it before merging.

## PR checklist

- [ ] one logical change per PR (no kitchen-sink PRs)
- [ ] follows existing file structure for the artifact type
- [ ] adds/updates a line in CHANGELOG.md under `[unreleased]`
- [ ] passes the style bar above
- [ ] no new dependencies without a discussion issue first

## discussions first, code second

for anything bigger than a typo or one-file addition, open a GitHub Discussion before writing the code. saves both sides time.

## license

by contributing, you agree your contribution is MIT-licensed under the same terms as the rest of the project.

## thank-you

every accepted contribution gets credited in the README contributors list and in the CHANGELOG entry for the version it ships in.
