---
name: frontend-ui
description: Rules for UI work in existing products, any stack (server templates, React, Vue, Next.js, Flutter) - copy the structure of an existing screen, reuse its components, never change design unasked, cover loading/empty/error states, check it running, keep web and PDF twins in sync. Use when building or changing any page, screen, template, component, style or screen text.
---

# Frontend UI

Design inconsistency is the first thing reviewers reject. The existing design is already agreed; the job is to match it, not improve it.

## Building a screen

1. Open the closest existing screen (a list, a detail, a form) and copy its structure: card, filter strip, table, spacing, pagination, empty state.
2. Use the shared pieces where they exist (template includes, React/Vue components, Flutter widgets: pagination, filter bar, not-found, confirm modal), in the same place other screens put them.
3. Reuse design tokens, theme and classes. No one-off inline styles or magic numbers.
4. State: keep it local; lift it only as far as needed; use the project's existing data-fetching and state library, never a second one.
5. Use only the content you were given. Never invent copy.

## Don't change design unasked

- Layout, CSS, headings, wrappers, fonts, colours: only when asked. Bugs may be fixed; design may not.
- Think the design has a problem? Say so and wait.
- Site-wide style change that was asked for: try it on one or two sections first, show screenshots, roll out after a yes.

## Screen text

- Short labels. Follow the product's voice; if it writes `&` in UI text ("Sign-in & security"), use `&` on screen, never "and". Code and docs keep normal prose.
- Money and numbers formatted the same way as the rest of the product (watch negatives like `$-38.26`).

## States & access

- Every screen has its loading, empty and error state, written in plain words that say what to do next.
- Forms: each input has a label, errors sit next to the field, the submit button can't send twice.
- Keyboard works: tab order, visible focus, modals trap and return focus, `Esc` closes.
- Text contrast at least 4.5:1; never colour alone to show a status.
- Long pages and tables: pagination or lazy loading, not everything at once.

## Twins

When a screen has a twin (web report and its PDF template, an email and its preview), change both in the same task. Grep the twin for every string you changed.

## Check

- Open the page in the browser and compare it side by side with the page you copied. Tests alone are not enough.
- Check empty, one-row and many-row states, a long name, and phone width.
- When a change makes a template, section, CSS rule or JS handler unused, delete it in the same change.
