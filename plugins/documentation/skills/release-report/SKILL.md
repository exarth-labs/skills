---
name: release-report
description: Write the release report (HTML to PDF) for a shipped version - what changed, what to check before going live, what is still open. Use when asked for a release report, version report, or a PDF summary of a release.
---

# Release report

A short PDF for the people who run and use the system. Every claim in it must match the code.

## Content

1. **Title and version**, release date.
2. **What changed**, grouped by area, one line each, in the reader's words, not ours.
3. **Before going live**: migrations, new settings or env vars, one-time commands. Check this list against the real diff (`git diff <last-tag>..HEAD`), not memory.
4. **Still open**: what was deferred and why, one line each.

## Rules

- Every number, column, timing and "never/always" is checked against the code line or the data before it goes in. Open the file and confirm.
- Write for the team running the system; if the project's own wording avoids "client" in reports, follow it.
- No filler: no "We are pleased to…", no thanks, no "contact us".
- No internal process: who built or reviewed it, how many models or fields were added.
- No real personal data.

## Build

- Keep the project's existing report template and design. Don't redesign it.
- Source is HTML with `@page { size: A4; }` in its CSS (Chrome defaults to Letter otherwise), rendered with headless Chrome: `--headless --print-to-pdf=<out>.pdf --no-pdf-header-footer <file>.html`.
- Open the PDF and check page breaks and tables before handing it over.
- Save it where the project keeps reports (usually `docs/reports/Release_X.Y.Z.pdf`).
