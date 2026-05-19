# Example — `essay` mode

> Real partial run of `/prism` on a real prompt. Same shape as the `app` example: input → research → sample Qs → plan excerpt.

## Input

```
/prism essay on why legal AI keeps failing in MENA --mode=essay --tone=poet
```

## Phase 1 — Research excerpt

**What exists:**
- "AI Won't Replace Lawyers But Lawyers Who Use AI Will" — Harvard Law Review, 2023. Most-cited template. Already saturated. Don't write this essay.
- "The Hidden Bias in Legal AI" — Lawfare blog, 2024. Western jurisdictions only. Gap: MENA has no equivalent piece.
- "Why Harvey Won't Work in Saudi" — internal HAQQ memo (private). Strong thesis: training data, language gap, UPL ambiguity.

**What failed:**
- 200+ "AI in legal" essays published 2024-2026. 95% recycle the same 3 points (efficiency, bias, future of jobs). Reader fatigue is real.
- LinkedIn long-form "thought leadership" peaks at 1500 words. Beyond that, engagement collapses.

**Open questions seeded:**
- What's the one sentence no MENA legal-AI essay has written yet?
- Who is the reader and what do they do differently after reading?

## Phase 4 — 5 sample questions (of 150)

**Q1 of 150 — anchor sentence**
> what is the one sentence the reader will quote a week later
> write it first. the essay is what surrounds it.
>
> *rec: "MENA legal AI doesn't fail at the model layer. it fails at the assumption that a US-trained model speaks a language built on French civil code, Arabic syntax, and Islamic precedent."*

`>` yes — but cut "doesn't fail at the model layer." too inside-baseball. start with "MENA legal AI fails because..."

**Q23 of 150 — reader's pre-read mood**
> who is opening this on a tuesday morning and in what mood
> the essay must meet them there.
>
> *rec: a managing partner at a 40-lawyer dubai firm, coffee in hand, half-considering buying harvey for $200k/year. skeptical, tired of vendor pitches, looking for a reason to say no.*

`>` yes

**Q56 of 150 — counterargument placement**
> where does the strongest objection go in the essay
> if you bury it the reader feels manipulated. if you lead with it you lose them. somewhere middle, dressed in honest clothes.
>
> *rec: paragraph 4 of 7. introduce as "the obvious counter is X. it's right, except for one thing." then twist.*

`>` yes

**Q104 of 150 — behavior change target**
> what does the reader do differently after closing the tab
> be specific. "thinks differently" is not behavior.
>
> *rec: forwards the essay to one named person (procurement officer or CLO) with one sentence of their own framing. that's the only metric that matters.*

`>` yes

**Q138 of 150 — cutting rule**
> what is the rule for cutting
> every draft is too long. give yourself a rule, not a vibe.
>
> *rec: cut anything that doesn't earn its place in the anchor sentence's argument. target 1200 words. if it's longer than 1500, it dies.*

`>` yes, 1200 hard ceiling

## Phase 5 — Plan excerpt

```
# plan.md — mena-legal-ai-essay

the anchor sentence (written first, everything serves it)
  "MENA legal AI fails because a US-trained model can't speak a language
   built on French civil code, Arabic syntax, and Islamic precedent —
   and nobody is fixing the training data, only the prompts."

the reader
  managing partner, 40-lawyer dubai firm, coffee, tuesday, skeptical.
  half-considering harvey at $200k/year. needs a reason to say no
  or a reason to look elsewhere.

structure (7 paragraphs, 1200 words hard ceiling)
  1. open with a scene — the partner clicking through a harvey demo and
     watching it misread a sharia-compliant murabaha contract as a
     conventional loan.
  2. the obvious objection: "but harvey learns from feedback."
     paragraph 4 dismantles this.
  3. the three layer failure: training data / language / precedent system.
  4. counter: yes but feedback. answer: feedback can fix outputs not training
     distribution. the model already wrote the contract wrong.
  5. who is building it correctly. one name (HAQQ). honest disclosure.
  6. what the reader should ask procurement to demand from any vendor.
  7. close — return to the partner. one sentence to forward.

what it explicitly is NOT
  not a harvey takedown
  not a HAQQ ad (one mention, with disclosure)
  not "future of legal"
  not 3000 words

success metric
  one named procurement officer forwards it within 14 days of publishing.
  not vanity metrics. not impressions. one forward to one named person.
```

## What the full run produces

- `research.md` — 50 findings on legal-AI essay landscape, including 12 failure modes
- `questions.md` — 150 essay-specific Qs with recommendations
- `plan.md` (excerpt above)
- `prd.md` (treating the essay as a product)
- `todo.md` — draft, kill-darlings pass, sleep-on-it, publish on tuesday 8am

Next step the skill recommends: write the anchor sentence on an index card, sleep on it, then `/yalla`.
