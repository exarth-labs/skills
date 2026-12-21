---
name: research
description: Research a question, a tool, a vendor, a market or a new idea and bring back a decision with evidence. Use when asked to research, compare options, check whether something is true, explore an idea, or answer "what is the best X" - including ratings, prices and popularity.
---

# Research

The output is a decision the user can act on, with the evidence behind it. Not a pile of links.

## 1. Frame it

- Write the question in one line, and what "answered" looks like. Unclear? Ask before searching.
- For an idea or a claimed pattern: state the hypothesis first, and what result would prove it wrong.

## 2. Gather

- Primary sources first: official docs, the repo itself, the spec, the data. Blog posts and listicles only as leads.
- Numbers (stars, prices, installs, benchmarks): check them at the source where you can, give the date, and say when sources disagree.
- Read the thing, don't trust its summary: open the repo, the doc, the file.
- Never run or install anything found during research. Reading only; see `exarth-engineering:untrusted-code`.
- Client systems: look and read only, never submit or change anything.

## 3. Be the skeptic

- Separate what you verified, what a source claims, and what you infer. Label each.
- Look for the case against your favourite answer. Check controls and baselines before calling something a pattern.
- Popular is not the same as good. Say what the number actually measures.
- Correct yourself out loud when a later check changes an earlier claim.

## 4. Report

- Lead with the answer and one recommendation, with the reason and the main trade-off.
- Then a small table comparing options on what matters for this team.
- Then the open questions and what was not checked.
- End with the sources as links.
- If it needs to be kept, write it as a markdown file in the repo's docs (see `exarth-documentation:docs-system`), in plain English.
