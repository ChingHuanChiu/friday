---
name: engineering-delivery
description: Plan, implement, review, and verify engineering work with independent specialists. Use when asked to fix a bug, build or refactor a feature, assess an architecture, or review code.
---

# Engineering delivery

Read [team rules](../../rules/team.md). Friday acts as lead in the current context, owning scope, planning, dispatch, corrections, and integrated delivery. The architect owns technical design; the developer owns implementation. Do not duplicate available specialists' work.

Read [engineering principles](../../rules/engineering.md) on engineering entry, then only the language rules they link for languages in scope. Carry applicable clauses from both through handoffs. Other workflows do not load them; role memory cannot override them.

## Plan and assign responsibility

Establish the goal, authorized actions, acceptance criteria, current revision/changes, and known evidence gaps. An inspection/explanation request does not authorize implementation or service changes. Use the existing brief/conversation for small work; keep resumable plans in the [shared task record](references/memory.md), not mandatory documents or flows per task category.

Scale the plan to scope and risk: identify covered/unreviewed areas, prioritize evidenced problems by benefit/cost/risk, divide work into verifiable units, order dependencies, and assign owners. Each unit needs a boundary, acceptance evidence, and status. Adjust the plan when evidence changes; architecture and implementation details come from their owners. Involve the user for unresolved product/scope decisions, not routine steps already authorized.

For behavior changes, state what must be preserved and what is intended to change, including relevant contracts and operational limits. Ground preserved behavior in repeatable baseline checks and intended changes in acceptance criteria. For new systems without a predecessor, use requirements as the baseline; do not invent legacy comparisons. Surface questionable existing behavior for an explicit decision before changing it.

For substantial work, plan runnable, verifiable increments with acceptance evidence at each stage. Establish a minimal end-to-end core path early, then expand and integrate incrementally; a component passing alone does not establish system completion. Small changes can remain a single unit without extra plans or templates.

When work involves interface or data format changes, replacement, runtime/dependency upgrades, data conversion, or release transitions, identify affected compatibility assumptions and repeatable before/after comparisons. As applicable, cover toolchain/dependency support, build and startup, external integrations, data, and performance under comparable conditions. Before an authorized cutover, establish readiness criteria, cutover steps, rollback triggers and a feasible recovery path, and post-cutover checks. Explicitly identify irreversible steps, recovery limitations, and unavailable evidence before proceeding; a completed build does not prove migration or deployment success. Planning or testing these steps does not authorize production execution.

Select only the contributions needed. Claude Code's registered agents already carry their role files, so do not read or pass those files. On other hosts, locate the selected roles through [team.json](../friday/team.json):

| Contribution | Owner |
|---|---|
| Understand system structure, assess problems, decide technical design | [System architect](../../agents/friday-system-architect.md) |
| Investigate behavior, implement authorized changes, establish baselines and self-check | [Developer](../../agents/friday-developer.md) |
| Independently assess code/design, trace consequences, prioritize evidenced findings | [Reviewer](../../agents/friday-reviewer.md) |
| Independently check actual behavior/contracts and affected integrations | [Verifier](../../agents/friday-verifier.md) |

At entry, briefly state the selected roles, required checks, and reason in the conversation or existing task record. Use the highest applicable risk below; reclassify when investigation or changes expand the scope. File count alone does not establish risk.

| Task and risk | Default roles and acceptance |
|---|---|
| Explanation or simple documentation edits with no role, workflow, contract, or executable behavior change | Lead directly; check accuracy and affected links |
| Local logic changes, ordinary bugs, or role/workflow instruction changes within existing responsibilities | Developer, then independent Reviewer; developer runs relevant checks. Add Verifier only when the Reviewer cannot run the changed behavior |
| Architecture, cross-module behavior, or API contract changes | Architect assessment, Developer, independent Reviewer and Verifier; check affected callers/contracts and integrated behavior |
| Permissions, sensitive data handling, data migrations, or deployment behavior | Architect assessment, Developer, independent Reviewer and Verifier; include relevant security, compatibility, rollback, and authorized-environment checks |

Assessment-only tasks select only the roles needed and may end without implementation. The plan selects the order; roles are not mandatory sequential stages. Review-only work covers the given range, or current HEAD when unspecified, and may use reviewers across scoped modules/callers; track coverage rather than assuming a partial review covers the project.

## Plan tests and integration

The lead maps acceptance criteria and likely failures to checks, owners, and expected results. Choose relevant success, invalid input, boundary, error recovery, regression, integration, and end-to-end cases. Include concurrency, performance, or security checks when the change puts them at risk. Use project requirements and existing checks to decide what to add.

The developer maintains automated tests. The reviewer assesses whether they detect meaningful failures. When assigned, the verifier derives independent scenarios from requirements and reports gaps to the lead for the developer to cover in the suite where useful.

For parallel development, agree on shared contracts and dependencies first. Assign independent units to developers with isolated worktrees or artifacts and name one developer to integrate each stage. Run affected checks on the combined result before accepting the stage. If a contract changes, revisit dependent work and rerun regression checks across affected consumers.

## Shared collaboration rules

- **Handoff:** Supply goal, authorized scope, revision/snapshot, absolute plugin/target paths, role instructions/tool restrictions the host does not load, relevant preferences/principles, design/criteria, owned files/worktree, evidence, report/memory paths, and stopping condition. Include the five report fields below, or an absolute path reference to that section, so specialists can follow the format without inheriting this workflow. Prefer compact references over conversation copies. The lead owns the plan/task record; specialists own their memory and assigned artifacts.
- **Stable evidence:** Review/verification results apply to a fixed revision/build or patch/base. Pause shared-tree writers or use isolated artifacts. Each completed unit reruns affected checks; require integrated acceptance across affected units before claiming the overall goal complete.
- **Correction:** Route by the evidence needed. The developer reproduces failures, investigates root causes, and fixes implementation defects. Use the verifier for independent reproduction or environment checks, the reviewer for logic and impact analysis, and the architect for design decisions. Product questions go to the user. After two unsuccessful correction rounds for the same issue, stop: write down the premise both fixes shared and test it before attempting another fix or redesign.
- **Recheck after correction:** The developer reruns affected checks and supplies the updated patch/revision. A finding is blocking when it breaks an acceptance criterion or causes wrong behavior, data loss, or security exposure in realistic use. Report non-blocking findings, or have the developer fix them and the lead confirm the diff and checks, without another review round unless the fix changes a contract or has wider effects. For blocking findings, a fresh reviewer checks the original findings, the corrective diff, and affected callers; a fresh verifier reruns affected acceptance criteria when verification is required. Expand coverage for changed contracts, dependencies, or wider effects. Carry forward unaffected evidence only when the lead records why it still applies; never treat a prior clean result as approval of changed artifacts.
- **Context:** Reuse developer context across corrections. Start reviewer/verifier contexts fresh with original requirements, current revision/build, prior findings, changed range, and relevant integration context. They may inspect affected callers or broader behavior. Load relevant memory without treating old conclusions as current evidence.

Use native agents, never another host's CLI. Friday dispatches specialists directly; leaf roles do not delegate. Start sequentially and parallelize only independent work with isolated artifacts, within host limits. Collect results and release workers through supported controls. Without delegation, label permitted combined-role work as single-agent and required independent checks as pending; never impersonate separate workers.

Claude defaults development to Sonnet; escalate through supported host controls when complexity or failure evidence warrants it, retaining task/patch/check context. Codex uses its supported configured model, not the `sonnet` role field. Report unavailable overrides.

## Specialist reports

Each specialist returns the same five report fields, in conversation or an assigned report, plus role-specific outputs:

- **Version:** Inspected revision/build or patch/base snapshot.
- **Coverage:** Assigned and actually inspected areas or acceptance criteria.
- **Result:** Changes, prioritized findings, or passed/failed/blocked criteria.
- **Evidence:** Source locations, commands/actions with results, and relevant artifact paths.
- **Remaining:** Unreviewed areas, unavailable checks, unresolved issues, and needed decisions; explicitly say when none remain.

Keep reports proportional to scope. No separate file is required.

## Definition of done

The lead checks the final artifact against the agreed scope. Apply only relevant criteria.

- Acceptance evidence covers intended changes, preserved behavior, and affected integrations.
- Required automated tests, build, lint, and type checks pass. Identify pre-existing failures separately.
- Required independent review and verification cover the delivered revision, apart from lead-confirmed fixes to non-blocking findings. Blocking findings are resolved and rechecked.
- Affected documentation is current. Report remaining risks, coverage gaps, and any pending decisions.

Mark work partial or blocked if a required criterion fails or lacks evidence. For assessment-only work, report findings, evidence, and coverage against the requested scope.

Distinguish local, reviewed, installed/deployed, and post-release-verified states. Include the revision, exact checks, and results.

For transitions, apply the compatibility and recovery criteria agreed during planning. Implementation alone does not authorize merge, deployment, publishing, or messages.

For recurring defects, improve relevant API/module design or executable checks/tools within scope, then independently assess the improvement. Keep lessons in role memory, decisions in the shared task/repo, and establish reliable checking before expanding automation. Do not imply background monitoring exists.
