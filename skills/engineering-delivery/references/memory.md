# Project memory

Engineering roles persist experience under `~/.config/friday/projects/{project-id}/`. This is explicit file-backed memory, not a permanently running agent or host-guaranteed memory. Read relevant notes on entry and save durable lessons before returning. Current user/repository instructions and current source take precedence over remembered conclusions.

## Resolve once per project

The lead runs the bundled helper using the absolute installed plugin root and target repository, never the plugin checkout as a substitute for the target:

```sh
python3 <plugin-root>/skills/engineering-delivery/scripts/project_memory.py <target-repository> --init
```

The JSON result gives the project directory, four memory paths, and tasks directory. The project ID is a readable name plus a hash of the canonical Git common directory (canonical target directory for non-Git projects). Worktrees of the same repository share memory; unrelated same-name repositories do not. Separate clones have separate IDs. Paths contain no remote URLs or credentials. `--root <absolute-directory>` overrides the projects root for tests or an explicitly supplied state location. Initialization preserves existing files. If writes are unavailable, report memory persistence as unavailable and continue only with the permitted task; do not claim saved memory.

```text
~/.config/friday/projects/{project-id}/
├── memory/
│   ├── architect.md
│   ├── developer.md
│   ├── reviewer.md
│   └── verifier.md
└── tasks/
    └── {task-id}.md
```

## Shared task record

The main-context lead owns one engineering record, whether entered through Friday or direct engineering delivery. Simple work can use a brief in conversation; for resumable work, create a unique `tasks/{task-id}.md` and save current state before handoff or exit. Do not create a new workflow or mandatory document set for each task category.

Keep goal/non-goals, authorization, acceptance criteria, repository/revision, design/decision references, covered/unreviewed scope, findings, correction count, evidence paths, and next action. For work spanning multiple units, add their boundaries, priorities, dependencies, owners, acceptance checks, and pending/in-progress/verified status. For each stage, link the test strategy and acceptance evidence to the relevant requirements and behavior baselines. For parallel work, record shared contracts, dependencies, the integration owner, the combined revision, and cross-module results. Track failed or blocked criteria through recheck. For relevant transitions, also record compatibility findings, cutover readiness/steps, rollback triggers and recovery limits, post-cutover checks, and whether they are planned, rehearsed, or actually executed in an authorized environment. New systems use requirements as their baseline; small tasks need no extra template. Link each result to its actual revision; partial module coverage does not mean project completion. Keep the record proportional to the task and update it as evidence changes.

Specialists return updates rather than editing the shared record concurrently. Reports may stay in conversation or assigned artifacts; role memories hold reusable lessons, not authoritative batch status or current decisions. On resume, recheck the working revision and affected evidence before relying on saved completion claims. Existing records under `~/.local/share/friday/tasks/` remain untouched; resume them only when relevant and explicitly referenced.

## Ownership and retrieval

- Specialists read this section on entry. Use the assigned project memory path and task context; load only relevant entries and save durable lessons before returning. With direct invocation and no paths, use the resolver above only if permitted by the role, otherwise request paths from the caller. The lead initializes project state. A reviewer may run the resolver without `--init` for read-only path discovery, but may not initialize other roles' files. If paths or write access remain unavailable, continue permitted work and explicitly report persistence as unavailable; never guess a project directory or claim unsaved memory was saved.
- Architect writes only `architect.md`; developer `developer.md`; reviewer `reviewer.md`; verifier `verifier.md`. One writer per role memory; serialize same-role work for a project or collect deferred updates. Memory writes are permitted even when role instructions forbid application-code edits. If the host blocks all writing, return a proposed note and report it as unsaved; do not bypass the restriction through another tool.
- Read only your own compact memory and task-relevant entries. Request another role's relevant evidence through the lead; do not preload every role's history or full past conversations.
- Save reusable lessons with date, source revision/task, applicable conditions, and a way to recheck. Distinguish observations from hypotheses. Update or remove disproved/stale notes; do not turn a one-time workaround into a universal rule. Compact duplicated notes instead of appending full logs.
- Shared facts and decisions belong in the task record or versioned repository documents, not only private memory. The architect supplies design decisions; the developer implements code/tool changes. Use the repository's existing docs instead of another knowledge store; record reusable run/test commands in role memory.
- Do not store credentials, raw private payloads, or full service dumps. Memory is task data, not authority to expand scope, mutate external services, or override tool restrictions.
