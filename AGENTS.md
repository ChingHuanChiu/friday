# Development workflow

1. Inspect the working tree and preserve existing changes. Before editing, create a branch with `git switch -c <type>/<short-description>`. Do not discard changes without a request.
2. Make the smallest change that meets the request. Edit role instructions in `agents/` and workflow behavior in `skills/<skill-name>/` directly. Both hosts use `skills/friday/SKILL.md` as the coordination entry point. Keep `skills/friday/` focused on coordination. Put role ownership and restrictions in `agents/`, shared runtime guidance in `rules/`, reusable procedures in workflow skills, and conditional detail in their references. Skills and roles must explicitly link to shared rules; the directory is not automatically loaded. Keep `rules/engineering.md` language-neutral and put language-specific rules in `rules/languages/`, linked from it. Runtime data stays outside installed plugin caches.
3. Update `CHANGELOG.md` with each change, and `README.md` when its installation, usage, or workflow descriptions are affected. Keep documentation concise and in English.
4. Add each changelog entry at the top under `## YYYY-MM-DD-index`, using the Asia/Taipei date and an unpadded index that restarts at `1` each day (for example, `2026-11-17-2`). Do not renumber existing entries.
5. When changing the plugin version, keep `.codex-plugin/plugin.json` and `.claude-plugin/plugin.json` in sync.
6. Check JSON syntax, documentation links, and version consistency. Validate Claude manifests with:

   ```sh
   claude plugin validate .claude-plugin/plugin.json
   claude plugin validate --strict .claude-plugin/marketplace.json
   ```

   When a change affects routing, role selection, authorization, or reporting, also run the evals. They make real model calls (about $10 at list price and 12 minutes for the full suite), so start with the affected case by adding `--case <name> --runs 1`:

   ```sh
   claude plugin eval . --ablation none --scaffold --no-publish -j 4 \
     --allow-tools Bash Write Edit "Read(/$PWD/**)"
   ```

7. Never bundle credentials, virtual environments, or employer-specific hosts, repositories, or data.
8. Report the changes, checks run, and remaining limitations. Commit, publish, or update installed plugins only within the user's authorization.

`CLAUDE.md` imports this file for Claude Code. Keep all development instructions in `AGENTS.md`. These are checkout development instructions, not installed-plugin runtime context. Plugin validation may warn that root `CLAUDE.md` is not runtime context; this is expected.
