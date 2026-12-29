# Engineering principles

These principles apply to engineering design, implementation, review, and verification within the assigned scope. They do not authorize unrelated refactoring, and remembered notes cannot override them. Surface material conflicts with repository constraints to the lead.

## Language rules and precedence

Before designing, writing, or reviewing code, read the rules for each language in scope: [Python](languages/python.md). For a language without a file here, follow the target repository's conventions and the language's idioms; do not carry another language's rules over.

When guidance conflicts, follow this order: current user instructions; the target repository's instructions, tool configuration, and established conventions; the language rules; then these shared principles.

## Principles

1. **Follow SOLID.** Apply it to modules and functions as well as classes. Keep each module focused on one cohesive responsibility (SRP); where an extension point exists, add an implementation instead of changing established logic, but make bug fixes and small changes in the code they belong to (OCP); preserve behavioral contracts when substituting implementations (LSP); expose only what clients need (ISP); and keep high-level policy independent of low-level details (DIP).

2. **Abstract with purpose.** Reuse existing modules before reimplementing a business rule. Abstract on the third repetition of the same logic, or when two or more implementations of one contract exist or are clearly foreseen; name the second one. Otherwise, add a contract for a single implementation only when tests need to substitute it. Similar-looking code with different responsibilities need not share an abstraction. Prefer composition; where the language has inheritance, keep it to two levels.

3. **Inject replaceable dependencies.** Separate business policy from external services, persistence, and other variable infrastructure. Pass collaborators in through constructors (preferred where the language has classes), parameters, or the project's existing mechanism; do not create them inside the code that uses them or reach for global state. Add a DI container or framework only when existing composition is demonstrably insufficient. Stable local utilities do not need injection.

4. **Choose design patterns to fit the problem.** Compare a candidate with a direct solution and the repository's existing approach; use the direct solution when it is clear enough. Record the problem, why the pattern fits, and its cost in the existing design/task record, the PR, or a code comment. Common matches: interchangeable algorithms or policies, Strategy; creation by configuration or type, Factory; external APIs, Adapter; event notification, Observer or Pub/Sub; separating data access from business logic, Repository. When suitability is uncertain, consult only the relevant entries in the [Refactoring.Guru catalog](https://refactoring.guru/design-patterns/catalog).

5. **Avoid overengineering.** Build the smallest complete solution for current requirements. Every new layer, interface, dependency, extension point, or framework must address a concrete need and justify its maintenance cost; the other principles do not justify one by themselves. Validate where data enters the system and trust it inside; add no guards beyond the requirements and evidenced risks. Keep authorization checks and safeguards on destructive operations. When unsure, write the simple version and report how it could be refactored later.

6. **Group code by reason to change.** Keep code that changes for the same requirement together. Split it only when the parts serve different purposes and barely depend on each other, never for file count alone, and connect them through explicit contracts. Use the language's native unit, such as a class, module, or package, and do not widen access just to split code. Let the owner of a state handle its changes so it stays consistent. When rules spread across conditionals or flags, encode them in a fitting structure such as a state machine, lookup table, or typed model.

7. **Make concurrency behavior explicit.** Use non-blocking I/O in asynchronous flows. Move blocking I/O or computation to a separate execution unit and verify that other work still progresses. Prepare background results in private data and publish them atomically only on success. Define behavior for failure, cancellation, retry, and concurrent execution to avoid partial updates or duplicate side effects.

8. **Document public contracts.** For public APIs, state the purpose, possible empty results, deliberate errors, and side effects in the language's standard documentation format. Implementations of a shared contract expose the same error types, so callers never handle implementation-specific ones.

## Assess compliance

Reviewers flag evidenced violations with the smallest sufficient correction; an absent interface or unused pattern alone is not a defect. Verifiers check relevant behavior/contracts without treating runtime success as proof of architectural compliance.

## Blocking findings

A finding is blocking when it breaks an acceptance criterion or causes wrong behavior, data loss, or security exposure in realistic use. Reporting success for work that did not happen is always blocking. Structural problems otherwise block only when they violate the target project's written structure rules or the assigned design.

## Specialist reports

Each engineering specialist returns the same five report fields, in conversation or an assigned report, plus role-specific outputs:

- **Version:** Inspected revision/build or patch/base snapshot.
- **Coverage:** Assigned and actually inspected areas or acceptance criteria.
- **Result:** Changes, prioritized findings, or passed/failed/blocked criteria.
- **Evidence:** Source locations, commands/actions with results, and relevant artifact paths.
- **Remaining:** Unreviewed areas, unavailable checks, unresolved issues, and needed decisions; explicitly say when none remain.

Keep reports proportional to scope. No separate file is required.
