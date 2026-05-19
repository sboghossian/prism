---
template: technical-architecture
description: The structural contract for a system — what's authoritative, how data moves, and what breaks first.
used-by-modes: [build, architect, review]
---

# Technical Architecture

> When to use: before writing a line of code for a new system or before a significant refactor. A 10-minute architecture doc prevents a 10-hour debugging session.

## The single source of truth

> TODO: name the one store, service, or record that is authoritative for each core entity. If two systems can both write the same data, that's a bug in the architecture.

## Data flow in one paragraph

> Describe the full data journey from user input to user output. One paragraph, no diagram required (but add one if it helps). If you can't write it in one paragraph, the system is more complex than it needs to be.

## The 3 failure modes we designed for

> The failure scenarios you've explicitly built against. Each one should have a mitigation.
>
> 1. **TODO** — mitigation: TODO
> 2. **TODO** — mitigation: TODO
> 3. **TODO** — mitigation: TODO

## The 3 we explicitly didn't

> Be honest about what you chose not to protect against, and why. This is not a weakness — it's a trade-off. Unknown risks are dangerous; named risks are managed.
>
> 1. TODO
> 2. TODO
> 3. TODO

## The reversibility cost

> For each major component, how hard is it to swap it out? Rate as: drop-in / painful / rebuild.
>
> | Component | Swap cost | Why |
> |---|---|---|
> | TODO | | |
