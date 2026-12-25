# Friday

An engineering manager's assistant team for Codex and Claude Code.

| Role | Responsibility |
|---|---|
| Administrative assistant | Gmail summaries, calendar availability, and meeting bookings |
| PM | Asana status, planning, deadlines, and blockers |
| Friday as engineering lead | Scope, specialist delegation, correction loops, and integrated delivery |

## Install and use

Keep the checkout in a directory named `friday`; the local marketplace points to it. No build is required. Run installation commands from that directory.

### Codex

```sh
codex plugin marketplace add "$PWD"
codex plugin add friday@friday-local
```

Open a new session:

```text
$friday:friday Summarize Asana tickets for team Platform.
```

### Claude Code

```sh
claude plugin marketplace add "$PWD"
claude plugin install friday@friday-local --scope user
```

Open a new session:

```text
/friday:friday Summarize today's Gmail.
/friday:friday Fix this bug and arrange an independent review.
```

Store preferences in `~/.config/friday/profile.md`; see [profile.example.md](profile.example.md). Keep credentials out of profiles and the plugin. Service workflows verify the intended account through reads and use [connection setup](skills/friday/references/connections.md) only when access is unavailable.

## Request flow

The diagram shows delegation relationships, not execution order. Friday stays in the main context and also acts as engineering lead. Specialists start only when needed; small requests can run directly in the selected workflow. The engineering diagram below shows the shared planning, evidence, and correction loop.

```mermaid
flowchart TB
    C["Codex: $friday:friday"] --> F
    CC["Claude: /friday:friday"] --> F
    F["Friday: main context<br/>Engineering lead for engineering tasks"]

    F <-->|Dispatch / report| AD["Admin: Gmail / Calendar"]
    F <-->|Dispatch / report| PM["PM: Asana"]

    subgraph ENG["Engineering specialists: started as needed"]
        A["System architect"]
        D["Developer"]
        R["Reviewer"]
        V["Verifier"]
    end

    F <-->|Dispatch / report| A
    F <-->|Dispatch / report| D
    F <-->|Dispatch / report| R
    F <-->|Dispatch / report| V
    F -->|Integrate evidence| O["Deliver results"]
```

Skills can also run directly, such as `$friday:mail-summary` or `/friday:mail-summary`, without routing through Friday. Direct engineering delivery acts as the lead in the current context.

Both hosts share `agents/*.md`, `rules/`, and `skills/`. Claude auto-discovers `agents/` for the plugin in `.claude-plugin/plugin.json`; Codex uses `.codex-plugin/plugin.json` and generic subagents with the role instructions. `skills/friday/team.json` is Friday's own role index, not a platform-enforced configuration. Codex does not automatically enforce Claude's `disallowedTools`; written role limits are not a filesystem sandbox. This team avoids nested delegation: Friday acts as the engineering lead in the main context and dispatches specialists directly. Admin and PM remain independently delegated leaf roles; required independent checks remain pending if they cannot run.

## Engineering team

| Role | Responsibility |
|---|---|
| Lead | Define goals/acceptance, plan work and dependencies, dispatch, track coverage/status, and integrate evidence |
| System architect | Assess existing structure, diagnose evidenced problems, design contracts/boundaries and their test boundaries, and evaluate impact; no code edits |
| Developer | Establish relevant baselines, investigate/implement within scope, maintain automated tests, integrate assigned stages, and report patch/check evidence |
| Reviewer | Independently assess code/design, test quality, cross-module consequences, complexity, and inspected/unreviewed scope |
| Verifier | Derive independent scenarios and check actual behavior, contracts, and affected integrations against requirements; report evidence and gaps |

Friday and Lead have distinct responsibilities in the same main context. There is no separate Planner or task-category workflow. The lead selects contributions from the goal, authorization, and risk; roles are not mandatory sequential stages. Existing-system assessment can involve the architect and reviewer without authorizing implementation. The highest applicable risk sets the default roles:

| Task and risk | Default roles |
|---|---|
| Explanation or simple documentation edits | Lead directly |
| Local logic, ordinary bugs, or role/workflow instruction changes | Developer, then independent Reviewer; Verifier only when the Reviewer cannot run the changed behavior |
| Architecture, cross-module behavior, or API contracts | Architect, Developer, independent Reviewer and Verifier |
| Permissions, sensitive data, data migrations, or deployment behavior | Same four roles, plus relevant security, compatibility, rollback, and authorized-environment checks |

See [engineering delivery](skills/engineering-delivery/SKILL.md) for the full criteria, test and integration planning, and migration checks.

```mermaid
flowchart TB
    P["Friday as lead: goal, scope, acceptance, plan"] --> N{"Needed contribution?"}
    N --> A["Architect: assess / design"]
    N --> D["Developer: investigate or implement"]
    N --> R["Reviewer: independent assessment"]
    N --> V["Verifier: actual-artifact checks"]
    A --> E["Lead: integrate evidence and update plan"]
    D --> E
    R --> E
    V --> E
    E --> Q{"Acceptance and scoped coverage complete?"}
    Q -->|Yes| O["Deliver evidenced results"]
    Q -->|Further work| P
    Q -->|Blocked or partial| B["Report gaps and next action"]
```

The branches are role choices, not a requirement to start every agent. For broader work, the lead orders verifiable units by dependencies and tracks covered/unreviewed areas in the existing task record. Each unit needs affected checks, followed by integrated acceptance across affected units. Before delivery, the lead checks the final artifact against the [definition of done](skills/engineering-delivery/SKILL.md#definition-of-done). Bug fixes start with failure evidence and a focused regression check where practical; ambiguous, intermittent, or cross-module failures also require comparing plausible causes. Reviews default to current HEAD when no range is given. A partial review or local test pass does not establish whole-project completion.

The developer reproduces failures, investigates root causes, and fixes implementation defects. The verifier handles independent reproduction or environment checks, the reviewer logic and impact analysis, the architect design decisions, and the user product decisions. Only blocking findings trigger a fresh review round; the lead confirms other fixes. After two unsuccessful correction rounds for the same issue, the team tests the premise both fixes shared before trying again. Developer context can persist; reviewers/verifiers start fresh with criteria, current revision, prior findings, and relevant source/integration context. The change range does not restrict necessary caller/behavior checks. Specialists report version, coverage, result, evidence, and remaining work.

Sonnet is a Claude default, not a Codex model setting; Codex uses its supported configured model unless explicitly overridden.

The lead loads [engineering principles](rules/engineering.md) through [engineering delivery](skills/engineering-delivery/SKILL.md) and passes applicable clauses to specialists: SOLID, purposeful abstraction/reuse, dependency injection, appropriate patterns, avoiding overengineering, cohesive modules, explicit concurrency behavior, and documented public contracts. Language-specific rules load only for languages in scope; [Python](rules/languages/python.md) is the only one so far, and other languages follow the target repository and their own idioms. Repository instructions and tool configuration override both. Directly invoked specialists read the rules when not supplied. Recurring defects should improve APIs, checks, or verification tools. Implementation alone does not authorize merge or deployment; no background monitoring or automerge is configured.

### Project memory

The lead resolves project paths with:

```sh
python3 /path/to/friday/skills/engineering-delivery/scripts/project_memory.py /path/to/target-repo --init
```

```text
~/.config/friday/projects/{name}-{identity-hash}/
├── memory/
│   ├── architect.md
│   ├── developer.md
│   ├── reviewer.md
│   └── verifier.md
└── tasks/
    └── {task-id}.md
```

Each specialist owns its memory. The lead owns the task plan/record; small work can stay in conversation, while resumable scope, work-unit dependencies/status, evidence, and next actions are saved. Worktrees share a Git identity; separate clones and unrelated same-name repositories have separate state. Non-Git projects use their canonical directory. Initialization preserves existing files; omitting `--init` only prints paths. See [memory protocol](skills/engineering-delivery/references/memory.md) for overrides and handoffs.

Load relevant notes only; versioned architecture/interface documents remain in the target repo. Other resumable work uses `~/.local/share/friday/tasks/`. Existing records are not migrated or deleted, and no user state belongs in plugin caches.

## Structure

| Path | Purpose |
|---|---|
| `agents/*.md` | Role ownership, restrictions, and outputs |
| `rules/` | Shared team rules and engineering principles; loaded only through explicit links from skills and roles |
| `rules/languages/` | Language-specific rules linked from the engineering principles |
| `skills/*/SKILL.md` | Workflow entry points and discovery metadata |
| `skills/friday/team.json` | Friday-owned role index with plugin-root-relative paths |
| `skills/friday/references/` | Connection setup |
| `skills/engineering-delivery/references/` | Memory protocol |
| `skills/engineering-delivery/scripts/` | Project-memory resolver and tests |
| `.agents/plugins/`, `.codex-plugin/` | Codex marketplace and plugin manifests |
| `.claude-plugin/` | Claude marketplace and plugin manifests (agents auto-discovered from `agents/`) |

## Develop and update

Follow [AGENTS.md](AGENTS.md). Update this README and [CHANGELOG.md](CHANGELOG.md) with each change. Keep both plugin versions and the role index aligned.

Memory helper tests (the only bundled script):

```sh
python3 -m unittest discover -s skills/engineering-delivery/scripts/tests -v
```

Validate manifests:

```sh
claude plugin validate .claude-plugin/plugin.json
claude plugin validate --strict .claude-plugin/marketplace.json
```

Update the host you use, then open a new session:

```sh
codex plugin add friday@friday-local
claude plugin update friday@friday-local
```

## Remove

Use the command for your host; user-owned preferences and records remain:

```sh
codex plugin remove friday@friday-local
claude plugin uninstall friday@friday-local --scope user --keep-data
```
