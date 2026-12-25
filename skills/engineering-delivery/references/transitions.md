# Compatibility and cutover

Read this when work changes an interface or data format, replaces a system, upgrades a runtime or dependency, converts data, or moves a release. It applies to planning, design, verification, and the task record.

## Compare before and after

- Identify the compatibility assumptions that the change affects.
- Define repeatable before-and-after comparisons under comparable conditions. Cover toolchain and dependency support, build and startup, external integrations, data, and performance as applicable.

## Prepare the cutover

- Set readiness criteria, cutover steps, rollback triggers, a feasible recovery path, and post-cutover checks before an authorized cutover.
- Identify irreversible steps, recovery limits, untested recovery paths, and missing evidence before proceeding.
- Report irreversible steps and untested recovery paths to the user, and get explicit approval before executing them unless the user already accepted that specific risk.
- Planning or testing these steps does not authorize production execution.

## Report the state

- Check the agreed compatibility and recovery criteria before calling the work done.
- Record whether each step is planned, rehearsed, or executed in an authorized environment.
- A completed build or a successful rehearsal does not prove a migration, deployment, or production cutover.
