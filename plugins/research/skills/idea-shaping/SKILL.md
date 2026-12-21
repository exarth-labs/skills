---
name: idea-shaping
description: Turn a rough idea, feature wish or product direction into a one-page decision - the real problem, a few options, hidden assumptions, the smallest useful version and what we will not do. Use when an idea is still vague, when asked to brainstorm, refine, stress-test or "think through" something before planning.
---

# Idea shaping

From "we could…" to a one-pager the owner can say yes or no to. Honest, not supportive: a weak idea is called weak, with the reason.

## 1. Understand

- Restate the idea as a problem: "How might we <outcome> for <who>?"
- Ask 3–5 sharp questions at most: who it is for, what success looks like, the hard limits (time, money, data, law), and what exists today.
- In a codebase, read what is already there first, so options build on real code.

## 2. Widen

Give 5–8 short variations: simpler, opposite, for a different user, using what we already have, the version with no new code, the "do nothing" option.

## 3. Narrow

- Group them into 2–3 real directions.
- Check each on: value to the user, effort and risk, how it fits what exists.
- Name the hidden assumptions of each, and how to test the riskiest one cheaply.
- Pick one and say why. Stay simple: the smallest version that solves the real problem.

## 4. One-pager

Save in the repo (`docs/maintenance/future/` or `docs/maintenance/feat/`, see `exarth-documentation:docs-system`), plain English:

```
# <Idea>
Problem: ...
Recommendation: ... (why, main trade-off)
Assumptions to test: ...
First version (MVP): ...
Not doing: ...
Open questions: ...
```

The **Not doing** list matters as much as the scope. If the owner says yes, the next step is a plan (`exarth-architecture:design-first` for risky work) or requirements (`exarth-requirements`).
