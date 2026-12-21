---
name: design-first
description: Write a design note and get a yes before coding risky work - money, balances, ledgers, billing, auth, permissions, sessions, data models, integrations, or anything hard to undo. Use when a change touches those areas, when choosing between approaches, or when the user asks for a plan, ERD or architecture.
---

# Design first

Some work is cheap to redo; some writes real money or real data and is not. For the second kind, the design is agreed on paper before any code.

## When it is required

- Money: balances, fees, invoices, payroll, ledgers, reports people reconcile against.
- Security: sign-in, sessions, acting as another user, permissions, API keys.
- Data model changes that touch existing rows, and any external integration.
- Anything the user calls final or long-term.

## The note

Write it in the repo (`docs/maintenance/feat/YYYY-MM-DD_topic.md`, see `exarth-documentation:docs-system`):

1. **Problem**: one paragraph, with the issue link.
2. **Source of truth**: every stored number must be derivable from source records. Name them. A value that a rebuild or reconcile job would silently overwrite needs its own source record, never an in-place edit.
3. **Model**: the tables and fields, as an ERD (`exarth-architecture:diagrams`). Additive changes preferred: new tables, nullable fields.
4. **All paths**: the happy path plus every edge case in a table: zero, negative, partial, duplicate, concurrent, retry, reversal, permission denied.
5. **Guarantees**: idempotent (the same action twice does not double up), reversible where possible, what stops a reversal.
6. **Options**: two or three, each with its trade-off, and one recommendation.
7. **Open questions** for the owner, with our default for each.

## Rules

- No shortcuts or temporary paths for this kind of work. Solve every related case, so the topic does not come back.
- Contradiction in the spec? Surface it and confirm before writing code. Ground truth is the owner's worked numbers.
- Code starts after the owner says yes to the note. Build it step by step (`exarth-engineering:engineering-rules`).
