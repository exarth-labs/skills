---
name: diagrams
description: Draw diagrams that live in the repo - ERDs, flows, sequence and architecture diagrams in Mermaid inside markdown. Use when a design note, doc or explanation needs a picture of data, a flow, states or system boundaries.
---

# Diagrams

A diagram earns its place when it shows something prose can't: how data relates, the order of steps, who calls whom, which states exist. Otherwise skip it.

## Format

- Mermaid in a fenced block inside the markdown doc, so it is versioned, diffable and renders on GitHub.
- One diagram, one question. Two ideas → two diagrams.
- Use the real names from the code (model, service, endpoint), so a reader can find each box.
- Under ~15 nodes. Bigger means split it.

## Which kind

| Need | Mermaid |
| --- | --- |
| Tables & relations | `erDiagram`, with keys and cardinality |
| A process with decisions | `flowchart TD` |
| Calls between systems over time | `sequenceDiagram` |
| Lifecycle of a record | `stateDiagram-v2` |
| System parts & boundaries | `flowchart LR` with `subgraph` per boundary |

## Rules

- Show the real mechanism, not a marketing picture. Every arrow means a call, a write or a foreign key.
- Mark what is new or changing (a note or a class) next to what exists.
- Put a one-line caption above it saying what it answers.
- Check the diagram against the code before calling it done; a wrong diagram is worse than none.
- For a client-facing diagram: plain English labels, no internal names.
