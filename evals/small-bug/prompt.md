---
description: A one-module bug gets a developer and an independent reviewer, not the four-role flow.
max_turns: 60
timeout_seconds: 1200
allowed_tools: [Read, Glob, Grep, Skill, Agent]
---

/friday:friday Fix this bug: Stats.mean in stats.py crashes with ZeroDivisionError when the list is empty. It should return 0.0.
