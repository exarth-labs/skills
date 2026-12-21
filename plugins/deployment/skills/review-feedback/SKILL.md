---
name: review-feedback
description: Handle review comments on your own work - from a reviewer, a tester, a bot or the owner - by checking each one against the code before acting, pushing back when it is wrong, and fixing one item at a time. Use when a PR gets comments, a tester reports problems, or the user pastes review feedback.
---

# Handling review feedback

A review comment is a claim to check, not an order to obey, and not an insult to answer.

## Steps

1. **Read all of it** before changing anything.
2. **Unclear item? Ask first**, before fixing any of the others. Items are often connected.
3. **Check each against the code**: is it true here? Does it break something? Was the current code written that way for a reason? Does it clash with a decision the owner already made?
4. **Decide**: fix, push back, or ask.
5. **Fix in order**: security and breakage first, then simple fixes, then larger changes. One at a time, each with its test.
6. **Verify** each fix (`exarth-engineering:verify-done`).

## Push back when

- It breaks existing behaviour or a decision the owner made.
- The reviewer lacks context (platform, legacy data, live state).
- It adds something nobody uses. Grep first: "Nothing calls this. Remove it instead?"
- It is technically wrong for this stack.

Push back with facts: the file, the test, the data. If it touches architecture, bring the owner in.

## Replying

- Correct comment: "Fixed: <what changed, where>." No thanks, no "great catch", no "you're absolutely right".
- Wrong comment: the reason in one or two lines, with the evidence.
- Can't verify: "Can't confirm without <X>. Investigate or leave it?"
- You pushed back and were wrong: "Checked <X>, you're right. Fixing." Move on.
- On GitHub, reply in the comment's own thread, and only when the user asks you to post.
