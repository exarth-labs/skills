---
name: client-text
description: Write anything a client or stakeholder will read - replies, status notes, questions, confirmation emails, chat messages. Short, plain, forward-ready. Use whenever the text will be sent or forwarded outside the dev team.
---

# Client-facing text

The user forwards this text as-is, often by pasting into a chat app. If they have to trim or clean it first, it failed.

## Shape

- Answer first: yes or no and the real reason, then two or three lines at most.
- Options? A short list or a small table, not paragraphs.
- Detail only when the client or the user asks for it.
- Plain, simple English with short sentences, even if the chat with the user is in another language.
- Neutral and polite. No pressure, no long build-up, no filler ("We are pleased to…", "don't hesitate to contact us").

## Leave out

- File names, line numbers, model or field names, branch names, internal terms.
- Real personal data: names of members, IDs, amounts, addresses.
- Markdown that breaks on paste: no blockquotes, bold, italics or bullets for chat messages; no `—` or `–` dashes. Use commas, full stops, or two sentences. Email drafts may use a numbered list.

## Questions to the client

Each question is one or two lines, followed by our default in one line:

```
3. Should archived employees still appear on the monthly invoice?
   Unless you say otherwise: they will not.
```

Say what is at stake only when it touches money or coverage, and then in one sentence.

## Status notes

If the project has a fixed status-note format, use it exactly. Check every fact (issue numbers, PR state, what is merged) with `gh` before writing it.

## Output

Write the client part as plain paragraphs, with one line above it saying who it is for. Keep the internal detail for the user separate.
