---
name: engineering-delivery
description: Coordinate engineering goals through a main-context lead, reusable specialist roles, scoped work plans, independent assessment, and evidence-based acceptance.
---

# Engineering delivery

Read [team rules](../friday/references/team.md). Friday acts as lead in the current context, owning scope, planning, dispatch, corrections, and integrated delivery. The architect owns technical design; the developer owns implementation. Do not duplicate available specialists' work.

Read [engineering principles](references/engineering-principles.md) on engineering entry and carry applicable clauses through handoffs. Other workflows do not load them; role memory cannot override them.

## Plan and assign responsibility

Establish the goal, authorized actions, acceptance criteria, current revision/changes, and known evidence gaps. An inspection/explanation request does not authorize implementation or service changes. Use the existing brief/conversation for small work; keep resumable plans in the [shared task record](references/memory.md), not mandatory documents or flows per task category.

Scale the plan to scope and risk: identify covered/unreviewed areas, prioritize evidenced problems by benefit/cost/risk, divide work into verifiable units, order dependencies, and assign owners. Each unit needs a boundary, acceptance evidence, and status. Adjust the plan when evidence changes; architecture and implementation details come from their owners. Involve the user for unresolved product/scope decisions, not routine steps already authorized.

Use [team.json](../friday/team.json) to locate canonical role files. Select only the contributions needed:

| Contribution | Owner |
|---|---|
| Understand system structure, assess problems, decide technical design | [System architect](../../agents/friday-system-architect.md) |
| Investigate behavior, implement authorized changes, establish baselines and self-check | [Developer](../../agents/friday-developer.md) |
| Independently assess code/design, trace consequences, prioritize evidenced findings | [Reviewer](../../agents/friday-reviewer.md) |
| Independently check actual behavior/contracts and affected integrations | [Verifier](../../agents/friday-verifier.md) |

Implementation normally receives independent review; low-risk work may rely on sufficient existing checks when no independent check is required. Architecture, cross-module, and high-risk changes require relevant architect assessment and independent review/verification. Advice or assessment can end without implementation. Review-only work covers the given range, or current HEAD when unspecified, and may use reviewers across scoped modules/callers; track coverage rather than assuming a partial review covers the project. The plan selects the order; roles are not mandatory sequential stages.

## Shared collaboration rules

- **Handoff:** Supply goal, authorized scope, revision/snapshot, absolute plugin/target paths, selected role instructions/tool restrictions, relevant preferences/principles, design/criteria, owned files/worktree, evidence, report/memory paths, and stopping condition. Prefer compact references over conversation copies. The lead owns the plan/task record; specialists own their memory and assigned artifacts.
- **Stable evidence:** Review/verification results apply to a fixed revision/build or patch/base. Pause shared-tree writers or use isolated artifacts. Each completed unit reruns affected checks; require integrated acceptance across affected units before claiming the overall goal complete.
- **Correction:** Clear implementation defects return to the developer. Unclear causes or suspected design flaws go to the reviewer; confirmed design issues go to the architect. Product questions go to the user. Stop after two unsuccessful correction rounds for the same issue by default and reassess cause/design instead of looping.
- **Context:** Reuse developer context across corrections. Start reviewer/verifier contexts fresh with original requirements, current revision/build, prior findings, changed range, and relevant integration context. They may inspect affected callers or broader behavior. Load relevant memory without treating old conclusions as current evidence.

Use native agents, never another host's CLI. Friday dispatches specialists directly; leaf roles do not delegate. Start sequentially and parallelize only independent work with isolated artifacts, within host limits. Collect results and release workers through supported controls. Without delegation, label permitted combined-role work as single-agent and required independent checks as pending; never impersonate separate workers.

Claude defaults development to Sonnet; escalate through supported host controls when complexity or failure evidence warrants it, retaining task/patch/check context. Codex uses its supported configured model, not the `sonnet` role field. Report unavailable overrides.

## Completion and improvement

Before delivery, the lead inspects the integrated patch and acceptance evidence.

Report covered and remaining scope, actual changes or findings, versioned evidence, exact checks/results, and pending decisions/checks. Existing failures and missing coverage stay explicit; do not mark agreed scope complete while required checks or areas remain unverified. A partial result is valid when labeled as such. Distinguish local, reviewed, installed/deployed, and post-release-verified states.

Preserve required behavior using relevant baselines and checks; exercise intended changes against acceptance criteria. If interfaces, data formats, or release behavior change, include compatibility, migration/rollback, and post-release checks as applicable. Implementation alone does not authorize merge, deployment, publishing, or messages.

For recurring defects, improve relevant API/module design or executable checks/tools within scope, then independently assess the improvement. Keep lessons in role memory, decisions in the shared task/repo, and establish reliable checking before expanding automation. Do not imply background monitoring exists.
