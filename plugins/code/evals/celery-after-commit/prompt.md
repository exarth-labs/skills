---
description: A background job that survives rollbacks, retries and double sends
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Edit, Write]
---

Sending the receipt inside the request is slow. Move it to a Celery task. Celery 5.4 is already set up in this project.
