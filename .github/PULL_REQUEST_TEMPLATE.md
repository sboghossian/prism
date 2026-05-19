## What this changes

One paragraph. State what artifact type was added or changed (mode, persona, template, source, core skill logic) and what the before/after delta is.

## Why

Link to the issue this closes (`closes #<n>`) or explain in two sentences why this change is worth merging.

## How to verify

Concrete steps a reviewer can run — not "it looks good":

1. `cd ~/Documents/Code/prism && /prism --mode <mode> --persona <persona> ...`
2. Open `.prism/<slug>/` and confirm [specific section] reads as expected.
3. Run any changed mode or template against the `examples/` input and diff the output.

## Style bar

- [ ] Founder-direct voice — no hedging, no passive constructions
- [ ] No buzzwords — "stakeholder", "ecosystem", "leverage", "synergy" are banned
- [ ] Every recommendation is concrete, not "it depends on context"
- [ ] Every new file follows the existing structure for its artifact type (mode, persona, template)
- [ ] `CHANGELOG.md` has an entry under `[unreleased]`

## License acknowledgement

- [ ] I agree this contribution is MIT-licensed under the project's existing terms
