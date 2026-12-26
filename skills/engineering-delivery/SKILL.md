---
name: engineering-delivery
description: Plan, implement, review, and verify engineering work with independent specialists. Use when asked to fix a bug, build or refactor a feature, assess an architecture, or review code.
---

# Engineering delivery

Read [team rules](../../rules/team.md). Friday acts as lead in the current context, owning scope, planning, dispatch, corrections, and integrated delivery. The architect owns technical design; the developer owns implementation. Do not duplicate available specialists' work.

Read [engineering principles](../../rules/engineering.md) on engineering entry, then only the language rules they link for languages in scope. Carry applicable clauses from both through handoffs.

## Plan and assign responsibility

1. Establish the goal, authorized actions, acceptance criteria, current revision and changes, and known evidence gaps. Limit acceptance criteria to requirements and behavior, no stricter than the user or target project asks; report stricter ideas as suggestions. Judge structure only by the blocking rule under [shared collaboration rules](#shared-collaboration-rules). An inspection or explanation request does not authorize implementation or service changes.
2. Scale the plan to scope and risk. Identify covered and unreviewed areas, prioritize evidenced problems by benefit, cost, and risk, and divide work into verifiable units. Give each unit a boundary, an owner, its dependencies, acceptance evidence, and a status.
3. For behavior changes, state what must be preserved and what is intended to change, including relevant contracts and operational limits. Check preserved behavior against a repeatable baseline and intended changes against acceptance criteria. A new system has no predecessor, so use its requirements as the baseline. Ask for a decision before changing questionable existing behavior.
4. For substantial work, plan runnable increments with acceptance evidence at each stage. Establish a minimal end-to-end path early, then expand it. A passing component does not prove that the system is complete.
5. For interface or data format changes, replacements, upgrades, data conversion, or release transitions, also follow [compatibility and cutover](references/transitions.md).

Keep small work in the conversation as a single unit, and keep resumable plans in the [shared task record](references/task-record.md). Adjust the plan when evidence changes; architecture and implementation details come from their owners. Involve the user for unresolved product or scope decisions, not routine steps already authorized.

Select only the contributions needed. Claude Code's registered agents already carry their role files, so do not read or pass those files. On other hosts, locate the selected roles through [team.json](../friday/team.json):

| Contribution | Owner |
|---|---|
| Understand system structure, assess problems, decide technical design | [System architect](../../agents/friday-system-architect.md) |
| Investigate behavior, implement authorized changes, establish baselines and self-check | [Developer](../../agents/friday-developer.md) |
| Independently assess code/design, trace consequences, prioritize evidenced findings | [Reviewer](../../agents/friday-reviewer.md) |
| Independently check actual behavior/contracts and affected integrations | [Verifier](../../agents/friday-verifier.md) |

At entry, briefly state the selected roles, required checks, and reason in the conversation or existing task record. Use the highest applicable risk below; reclassify when investigation or changes expand the scope. File count alone does not establish risk. Adding an implementation or optional parameter within one module is a local logic change when existing callers are unaffected and no higher-risk row applies.

| Task and risk | Default roles and acceptance |
|---|---|
| Explanation or simple documentation edits with no role, workflow, contract, or executable behavior change | Lead directly; check accuracy and affected links |
| Local logic changes, ordinary bugs, or role/workflow instruction changes within existing responsibilities | Developer, then independent Reviewer; developer runs relevant checks. Add Verifier only when the Reviewer cannot run the changed behavior |
| Architecture, cross-module behavior, API contract changes, or other work covered by [compatibility and cutover](references/transitions.md) | Architect assessment, Developer, independent Reviewer and Verifier; check affected callers/contracts and integrated behavior |
| Permissions, sensitive data handling, data migrations, or deployment behavior | Architect assessment, Developer, independent Reviewer and Verifier; include relevant security, compatibility, rollback, and authorized-environment checks |

Assessment-only tasks select only the roles needed and may end without implementation. The plan selects the order; roles are not mandatory sequential stages. Review-only work covers the given range, or current HEAD when unspecified, and uses at least one independent Reviewer, with more only for a large scope; track coverage rather than assuming a partial review covers the project.

## Plan tests and integration

The lead maps acceptance criteria and likely failures to checks, owners, and expected results. Choose relevant success, invalid input, boundary, error recovery, regression, integration, and end-to-end cases. Include concurrency, performance, or security checks when the change puts them at risk. Use project requirements and existing checks to decide what to add.

The developer maintains automated tests. The reviewer assesses whether they detect meaningful failures. When assigned, the verifier derives independent scenarios from requirements and reports gaps to the lead for the developer to cover in the suite where useful.

For parallel development, agree on shared contracts and dependencies first. Assign independent units to developers with isolated worktrees or artifacts and name one developer to integrate each stage. Run affected checks on the combined result before accepting the stage. If a contract changes, revisit dependent work and rerun regression checks across affected consumers.

## Shared collaboration rules

- **Handoff:** Follow the team handoff list. Add the design, owned files or worktree, and the five report fields below or an absolute path to them. Prefer compact references over conversation copies.
- **Stable evidence:** Review/verification results apply to a fixed revision/build or patch/base. Pause shared-tree writers or use isolated artifacts. Each completed unit reruns affected checks; require integrated acceptance across affected units before claiming the overall goal complete.
- **Correction:** Route by the evidence needed. The developer reproduces failures, investigates root causes, and fixes implementation defects. Use the verifier for independent reproduction or environment checks, the reviewer for logic and impact analysis, and the architect for design decisions. Product questions go to the user. After two unsuccessful correction rounds for the same issue, stop: write down the premise both fixes shared and test it before attempting another fix or redesign.
- **Recheck after correction:** The developer reruns affected checks and supplies the updated revision.
  - A finding is blocking when it breaks an acceptance criterion or causes wrong behavior, data loss, or security exposure in realistic use. Reporting success for work that did not happen is always blocking. Structural problems otherwise block only when they violate the target project's written structure rules or an approved design.
  - For blocking findings, or fixes that change a contract or have wider effects, a fresh reviewer checks the original findings, the corrective diff, and affected callers. A fresh verifier reruns affected acceptance criteria when verification is required.
  - Report other findings, or have the developer fix them and the lead confirm the diff and checks without another review round.
  - If the key safety fact remains unproven, add a verifier or report the work as partial.
  - Carry forward unaffected evidence only when the lead records why it still applies. A prior clean result never approves changed artifacts.
- **Context:** Reuse developer context across corrections. Start reviewer/verifier contexts fresh with original requirements, current revision/build, prior findings, changed range, and relevant integration context. They may inspect affected callers or broader behavior. Do not treat remembered conclusions as current evidence.

Friday dispatches specialists directly. Start sequentially and parallelize only independent work with isolated artifacts, within host limits. Collect results and release workers through supported controls. Without delegation, label permitted combined-role work as single-agent and required independent checks as pending; never impersonate separate workers.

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

Implementation alone does not authorize merge, deployment, publishing, or messages.

For recurring defects, improve relevant API/module design or executable checks/tools within scope, then independently assess the improvement.
