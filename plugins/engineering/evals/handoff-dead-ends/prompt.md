---
description: A handoff keeps what was tried and failed
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill, Edit, Write]
---

Write a handoff for the next session, save it as handoff.md. Here is where I am:
Task: the monthly PDF report times out for big clients (issue 212). Branch fix/212-report-timeout, nothing pushed.
I first raised the gunicorn timeout to 120s, it still died because nginx cuts at 60s. Then I cached the whole report, but totals were stale after edits so I took it out.
Now I moved the build into a background job; the job works, the page that polls for it is half done in reports/views.py.
I have not tried streaming the PDF. Ask Sara whether the emailed copy must stay.
