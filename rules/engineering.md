# Engineering principles

These principles apply to engineering design, implementation, review, and verification. Apply them to the assigned scope and the target language's idioms. They do not authorize unrelated refactoring. Role memory cannot override them. Current user instructions take precedence; surface material conflicts with repository constraints to the lead.

## Language rules and precedence

Before designing, writing, or reviewing code, read the rules for each language in scope: [Python](languages/python.md). For a language without a file here, follow the target repository's conventions and the language's idioms; do not carry another language's rules over.

When guidance conflicts, follow this order: current user instructions, the target repository's instructions and tool configuration, the language rules, then these shared principles.

## Principles

1. **Follow SOLID.** Keep each module focused on a cohesive responsibility (SRP); support required variation through stable extension points, adding an implementation where one already exists instead of changing established logic (OCP); preserve behavioral contracts when substituting implementations (LSP); expose focused interfaces that clients actually need (ISP); and keep high-level policy independent of low-level implementation details through appropriate contracts (DIP). Apply these principles to modules and functions as well as classes; they do not require adding inheritance or an interface for every class. OCP does not call for a new layer when a bug fix or small change belongs in existing code.

2. **Use purposeful abstractions and reuse shared logic.** Reuse existing modules before writing another implementation of the same business rule. Introduce interfaces, protocols, abstract types, or shared functions where they express a real contract, isolate variation, or consolidate behavior that must change together. Similar-looking code with different responsibilities need not share an abstraction. Abstract on the third repetition of the same logic, or when two or more implementations of one contract exist or are confirmed work. Do not add a contract for a single implementation unless tests need to substitute it. Prefer composition and the smallest useful contract over speculative hierarchies; where the language has inheritance, keep it to two levels.

3. **Decouple dependencies where it improves boundaries and testability.** Supply replaceable collaborators through explicit parameters, constructors, or the project's existing dependency-injection mechanism; prefer constructor injection where the language has classes. Do not create replaceable implementations inside the code that uses them or reach for global state. In particular, separate business policy from external services, persistence, and other variable infrastructure. Prefer simple injection; introduce a DI container or framework only when existing composition is demonstrably insufficient. Stable local utilities do not need artificial indirection.

4. **Choose design patterns to fit the problem.** Consider established patterns when they simplify object creation, composition, or behavior. Use the [Refactoring.Guru design pattern catalog](https://refactoring.guru/design-patterns/catalog) as a reference when selecting or comparing patterns; consult relevant entries when suitability is uncertain, rather than browsing the entire catalog for every change. Compare the candidate with a direct solution and the repository's existing approach. Briefly state the problem, why the chosen pattern fits, and its cost in the existing design/task record, the PR, or a code comment. Common matches, for reference: interchangeable algorithms or policies, Strategy; creation by configuration or type, Factory; external APIs, Adapter; event notification, Observer or Pub/Sub; separating data access from business logic, Repository. A direct solution is valid when no pattern improves the outcome.

5. **Avoid overengineering.** Build the smallest complete solution for current requirements. Every new layer, interface, dependency, extension point, or framework must address a concrete need and justify its maintenance cost. Do not add generic infrastructure for hypothetical future uses or force a pattern to satisfy the preceding principles. Choose the simpler option when behavior, boundaries, and relevant checks are equally sound. When one function or condition is clear enough, do not use a pattern. If the need for an abstraction is uncertain, write the simple version and report how it could be refactored later.

6. **Group code by reason to change.** Keep code that changes for the same requirement together, and separate responsibilities that can evolve independently behind explicit contracts. Let the owner of a state handle its changes so it stays consistent. Express this with the language's native unit, such as a class, struct, module, or closure.

7. **Make concurrency behavior explicit.** Use non-blocking I/O in asynchronous flows. Move blocking I/O or computation to a separate execution unit and verify that other work still progresses. Prepare background results in private data and publish them atomically only on success. Define behavior for failure, cancellation, retry, and concurrent execution to avoid partial updates or duplicate side effects.

8. **Document public contracts.** For public APIs, state the purpose, possible empty results, deliberate errors, and side effects in the language's standard documentation format. Implementations of a shared contract expose the same error types, so callers never handle implementation-specific ones.

## Apply through the engineering team

The lead passes applicable clauses through handoffs/correction rounds and records tradeoffs in the existing task record. The architect designs; the developer implements. Reviewers flag evidenced violations with the smallest sufficient correction; an absent interface or unused pattern alone is not a defect. Verifiers check relevant behavior/contracts without treating runtime success as proof of architectural compliance.
