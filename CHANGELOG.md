# Changelog

## 2026-12-30-1

- Add `claude plugin eval` cases for a small bug, review-only work, an irreversible migration, and missing Gmail access, and document how to run them.
- Treat invoking Friday as the request to start the required engineering roles. In the migration eval, the lead had skipped them because the host starts subagents only when the user asks.

## 2026-12-29-1

- Define blocking findings and the specialist report fields once in the shared engineering principles, and link to them from the roles and engineering delivery.
- Remove `skills/friday/team.json`; the workflow tables link to the role files directly.
- Run mail, calendar, and project workflows in the main context by default, and state when to delegate them.
- Block notebook edits for the architect, reviewer, and verifier, and the claude.ai Gmail, Google Calendar, and Asana connectors for all engineering roles.
- Make the Python docstring example follow the class-based module rule.

## 2026-12-26-5

- Quote acceptance criteria from the user, target project, or cutover rules instead of restating them, and let requested restructuring count as a criterion.
- Tie blocking structural findings to the assigned design, since no step approves a design.
- Correct the README: only simple documentation edits skip the specialists.

## 2026-12-26-4

- Keep acceptance criteria no stricter than the user or target project asks.

## 2026-12-26-3

- Require at least one independent reviewer for review-only work.

## 2026-12-26-2

- Keep structure out of acceptance criteria so that structural findings follow the blocking rule.

## 2026-12-26-1

- Require reviewers to report the result of each structure check, even without findings.

## 2026-12-25-11

- Define when to split code in the shared principles, and add Python rules for files, folders, and existing module-level functions.
- Allow an abstraction for a clearly foreseen second implementation that is named.
- Have architects describe module boundaries, developers justify new structure, and reviewers check it; structural problems block only when they violate written project rules or an approved design.

## 2026-12-25-10

- Require an explicit command to start irreversible data migrations instead of running them at application startup.

## 2026-12-25-9

- Rewrite the README around install, use, and engineering behavior; drop the diagram, duplicate role and risk tables, and validation commands already in `AGENTS.md`.
- Remove the example profile's "independent review when useful" preference, which could override the risk-based review rules.
- Clarify precedence and the Python rule for function-based modules, and remove guidance repeated across team rules, roles, and workflows.

## 2026-12-25-8

- Remove role memory, the project-memory script, and its tests; rely on the host's own memory feature.
- Keep resumable engineering state in one task record under `~/.local/share/friday/tasks/`. Existing files under `~/.config/friday/projects/` are left untouched and no longer read.

## 2026-12-25-7

- Give reviewers the definition of a blocking finding, and require a verifier or a partial result when the key safety fact is unproven.
- Require user approval before irreversible steps or untested recovery paths, and classify replacements, upgrades, and release transitions as higher risk.
- Keep existing Python module-level functions in place unless the task restructures them; respect established repository conventions, authorization checks, and destructive-operation safeguards.

## 2026-12-25-6

- Correct conflicting guidance on README updates, review rounds, and role-file loading; state when to use engineering delivery.
- Move migration and cutover checks to an on-demand reference, keep one handoff list, and split dense role and memory instructions into lists.
- Shorten the README by linking to canonical engineering guidance.
- Treat false success reports as blocking findings, and additive changes within one module as local logic.

## 2026-12-25-5

- Trim outdated and repeated development instructions in `AGENTS.md`; require README updates only when its descriptions are affected.

## 2026-12-25-4

- Stop reloading role files that Claude Code's registered agents already carry.
- Validate at system boundaries only, and encode scattered domain rules in a fitting data structure.
- Require reviewers to prove the key safety fact or mark it unproven, tests to survive internal refactoring, and failed corrections to test their shared premise.
- Add a Verifier to ordinary changes only when the Reviewer cannot run the behavior, and reserve fresh review rounds for blocking findings.

## 2026-12-25-3

- Require consistent error types across implementations of a shared contract; exempt Python tests from docstrings and apply the 100-column default only when a project sets none.
- Merge repeated guidance in the shared engineering principles without dropping rules.

## 2026-12-25-2

- Extend the shared engineering principles with abstraction thresholds, injection and inheritance guidance, common pattern matches, cohesive modules, concurrency behavior, and public contract documentation.
- Add `rules/languages/python.md` for Python style, class-based module structure, and docstrings; load language rules only for languages in scope.
- Define precedence: user instructions, target repository, language rules, then shared principles.

## 2026-12-25-1

- Move shared team rules to `rules/team.md` and engineering principles to `rules/engineering.md` with unchanged content; update all skill, role, and README links.
- Select engineering roles and acceptance checks by risk. Local logic and role/workflow instruction changes now default to independent review.
- Add behavior baselines, runnable increments, test and integration planning, and compatibility/cutover/recovery checks to engineering delivery, specialist roles, and shared task records.
- Scale bug investigation to evidence and uncertainty instead of always requiring two eliminated causes; clarify correction routing and rechecks.
- Add a shared five-field specialist report format and a definition of done.
- Align plugin versions at `0.2.0`.

## 2026-11-30-1

- Define reusable engineering-role responsibilities, inputs, outputs, and write limits; strengthen existing-system assessment, behavior baselines, cross-module review, and integration verification.
- Replace task-category recipes and fixed role stages with scope/acceptance-based lead planning and shared handoff, correction, and completion rules; retain independent checks and authorization boundaries.
- Make the main-context lead the owner of the engineering task record; record resumable coverage, work-unit dependencies/status, versioned evidence, and next actions there without adding memory stores.
- Let reviewers resolve project-memory paths without `--init`; document Claude model escalation and Codex model handling.
- Align Friday routing guidance and README diagrams.
- Retain bug reproduction with failing checks and candidate-cause elimination, lead inspection of the integrated patch before delivery, and current HEAD as the default review range.

## 2026-11-26-1

- Start the public baseline: Friday coordination plus mail summary, meeting scheduling, project status, and engineering delivery workflows, with admin, PM, system architect, developer, reviewer, and verifier roles.
- Run the engineering lead in the main context; reviewers and verifiers start fresh each correction round with only the changed range and prior findings.
