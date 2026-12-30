# Friday

An engineering manager's assistant team for Codex and Claude Code. Friday runs in your main conversation, routes each request, and starts specialists only when needed.

| Role | Responsibility |
|---|---|
| Friday | Route requests; lead engineering work from scope to delivery |
| Administrative assistant | Gmail summaries, calendar availability, and meeting bookings |
| PM | Asana status, planning, deadlines, and blockers |
| System architect | Assess structure and design contracts; no code edits |
| Developer | Investigate, implement, and maintain tests |
| Reviewer | Independently assess code, design, and test quality |
| Verifier | Independently check actual behavior against requirements |

## Install

Keep the checkout in a directory named `friday` and run these commands from it.

Codex:

```sh
codex plugin marketplace add "$PWD"
codex plugin add friday@friday-local
```

Claude Code:

```sh
claude plugin marketplace add "$PWD"
claude plugin install friday@friday-local
```

Then open a new session.

## Use

Start with `$friday:friday` in Codex or `/friday:friday` in Claude Code:

```text
/friday:friday Summarize today's Gmail.
/friday:friday Summarize Asana tickets for team Platform.
/friday:friday Fix this bug and arrange an independent review.
```

You can also call a workflow directly: `mail-summary`, `schedule-meeting`, `project-status`, or `engineering-delivery`, for example `/friday:mail-summary`.

- **Preferences:** Optional. Copy [profile.example.md](profile.example.md) to `~/.config/friday/profile.md`. Never put credentials in it.
- **Connections:** Gmail, Google Calendar, and Asana use the host's own integrations. See [connection setup](skills/friday/references/connections.md) if access fails.

## Engineering work

Friday selects specialists by risk. Simple documentation edits need none, ordinary fixes get a developer and an independent reviewer, and cross-module or sensitive changes use all four. It does not merge or deploy without your authorization.

- [Engineering delivery](skills/engineering-delivery/SKILL.md): role selection, corrections, and the definition of done.
- [Engineering principles](rules/engineering.md): apply to every language; [Python rules](rules/languages/python.md) load only for Python work. The target repository's own conventions take precedence.
- [Task records](skills/engineering-delivery/references/task-record.md): saved under `~/.local/share/friday/tasks/` only for work that must resume in another session. Friday keeps no other memory.

In Claude Code, the engineering roles cannot use the claude.ai Gmail, Google Calendar, and Asana connectors; the same services registered under other server names are not blocked. Codex does not enforce the roles' `disallowedTools`; there, role limits are written instructions only.

## Structure

| Path | Purpose |
|---|---|
| `agents/` | Role ownership, restrictions, and outputs |
| `rules/` | Shared team, engineering, and language rules, loaded through explicit links |
| `skills/` | Workflows and their references |
| `evals/` | Behavior tests for routing, role selection, and authorization |
| `.agents/plugins/`, `.codex-plugin/`, `.claude-plugin/` | Marketplace and plugin manifests |

## Update, remove, and develop

Pull the checkout, then open a new session. Claude Code reads the local checkout directly; for Codex, first run `codex plugin add friday@friday-local` again.

Remove the plugin with the command for your host. Your profile and task records remain.

```sh
codex plugin remove friday@friday-local
claude plugin uninstall friday@friday-local
```

To change Friday, follow [AGENTS.md](AGENTS.md).
