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

The diagram shows delegation relationships, not execution order. Friday stays in the main context and also acts as engineering lead. Specialists start only when needed; small requests can run directly in the selected workflow.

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

Claude Code discovers `agents/` automatically. Codex uses generic subagents with the same role files and does not enforce Claude's `disallowedTools`; written role limits are not a filesystem sandbox.

## Engineering team

| Role | Responsibility |
|---|---|
| Lead (Friday) | Set scope and acceptance, plan, dispatch, and check the integrated result |
| System architect | Assess structure and design contracts and boundaries; no code edits |
| Developer | Investigate, implement, and maintain automated tests |
| Reviewer | Independently assess code, design, and test quality |
| Verifier | Independently check actual behavior against requirements |

The highest applicable risk sets the default roles:

| Task and risk | Default roles |
|---|---|
| Explanation or simple documentation edits | Lead directly |
| Local logic, ordinary bugs, or role/workflow instruction changes | Developer, then independent Reviewer; Verifier only when the Reviewer cannot run the changed behavior |
| Architecture, cross-module behavior, API contracts, replacements, upgrades, or release transitions | Architect, Developer, independent Reviewer and Verifier |
| Permissions, sensitive data, data migrations, or deployment behavior | Same four roles, plus relevant security, compatibility, rollback, and authorized-environment checks |

A fresh review round follows blocking findings, and fixes that change a contract or have wider effects. The lead confirms other fixes. Implementation alone does not authorize merge or deployment.

- [Engineering delivery](skills/engineering-delivery/SKILL.md) defines planning, handoffs, corrections, and the definition of done.
- [Engineering principles](rules/engineering.md) apply to every language. [Python rules](rules/languages/python.md) load only for Python work. The target repository's instructions, tool configuration, and established conventions override both.

### Resumable work

Friday saves resumable tasks under `~/.local/share/friday/tasks/`; see the [task record](skills/engineering-delivery/references/task-record.md). It keeps no separate role memory, so any lasting memory comes from the host's own feature. Files that earlier versions saved under `~/.config/friday/projects/` are left untouched and no longer read.

## Structure

| Path | Purpose |
|---|---|
| `agents/*.md` | Role ownership, restrictions, and outputs |
| `rules/` | Shared team rules and engineering principles; loaded only through explicit links from skills and roles |
| `rules/languages/` | Language-specific rules linked from the engineering principles |
| `skills/*/SKILL.md` | Workflow entry points and discovery metadata |
| `skills/friday/team.json` | Friday-owned role index with plugin-root-relative paths |
| `skills/friday/references/` | Connection setup |
| `skills/engineering-delivery/references/` | Task record, and compatibility and cutover checks |
| `.agents/plugins/`, `.codex-plugin/` | Codex marketplace and plugin manifests |
| `.claude-plugin/` | Claude marketplace and plugin manifests (agents auto-discovered from `agents/`) |

## Develop and update

Follow [AGENTS.md](AGENTS.md).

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
