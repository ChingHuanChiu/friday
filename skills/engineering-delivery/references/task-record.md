# Task record

Use a record only for work that must resume in another session; keep small work in the conversation. The main-context lead owns one record per task at `~/.local/share/friday/tasks/{task-id}/task.md`, using a unique task ID. Save the current state before handoff or exit.

Keep the record proportional to the task and update it as evidence changes. Record:

- **Always:** goal and non-goals, authorization, acceptance criteria, repository and revision, design and decision references, covered and unreviewed scope, findings, correction count, evidence paths, and next action.
- **Several units:** each unit's boundary, priority, dependencies, owner, acceptance checks, and pending, in-progress, or verified status.
- **Stages:** the test strategy and acceptance evidence, linked to requirements and behavior baselines.
- **Parallel work:** shared contracts, dependencies, the integration owner, the combined revision, and cross-module results.
- **Transitions:** the findings, steps, and state described in [compatibility and cutover](transitions.md).

Link each result to its actual revision and track failed or blocked criteria through recheck. Partial module coverage does not mean project completion.

Specialists return updates rather than editing the record. On resume, recheck the working revision and affected evidence before relying on saved claims. If writing is unavailable, report the record as unsaved.

Do not store credentials, raw private payloads, or full service dumps. A record is task data, not authority to expand scope or change external services.
