---
name: solid-change-engineering
description: >-
  ALWAYS USE when implementing or changing software behavior: enhancements,
  new implementations, bug fixes, and behavior-affecting maintenance in any
  language. Apply SOLID principles deliberately to the change, preserve
  requirements and existing contracts, and verify the result. DO NOT USE for
  read-only reviews, documentation-only edits, formatting-only changes, or
  behavior-preserving refactoring requests; use the relevant review or
  refactoring workflow for those.
license: MIT
metadata:
  portability: portable
---

# SOLID Change Engineering

Use this workflow for every production-code change that affects behavior,
whether it adds a capability, implements a new feature, or fixes a defect.
Treat SOLID as practical design guidance, not a requirement to restructure
unrelated code or introduce an abstraction for every change.

## Workflow

1. **Understand the change.** Identify the expected behavior, relevant
   contracts, affected code, existing tests, and local design conventions
   before editing. For a bug fix, reproduce or otherwise pin down the
   incorrect behavior and the intended result.
2. **Check the relevant SOLID principles.** Consider each principle below;
   apply the ones that materially improve this change. A principle may already
   be satisfied or irrelevant to a small, cohesive change.
3. **Choose the smallest sound design.** Keep the change focused. Extend
   existing seams and patterns where appropriate; do not broaden the request
   into an architectural cleanup.
4. **Implement and test.** Add or update focused tests for the changed
   behavior, then run the narrowest relevant validation available in the
   repository.
5. **Review the result.** Confirm the behavior and contracts are preserved
   except for the requested change, and check that the implementation still
   follows the applicable SOLID principles. Report any principle that could
   not reasonably be addressed without expanding scope.

## Apply SOLID in context

- **Single Responsibility Principle (SRP):** Keep a unit cohesive around one
  responsibility or reason to change. Separate responsibilities when the
  change reveals independently changing concerns; do not split cohesive code
  into extra types or functions just to make them smaller.
- **Open/Closed Principle (OCP):** Allow extension without modification when
  the requirements show a real, recurring variation point. Prefer a simple
  direct implementation when no such variation is required; do not build
  speculative plug-in systems, registries, or generic frameworks.
- **Liskov Substitution Principle (LSP):** Preserve the behavioral contracts
  of base types, interfaces, and implementations. Substitutes must honor
  documented preconditions, postconditions, invariants, and error behavior.
  Do not use inheritance where the required behavior is not substitutable.
- **Interface Segregation Principle (ISP):** Keep interfaces and other
  consumer-facing contracts focused on what their clients need. Avoid forcing
  callers or implementations to depend on unrelated operations; do not split
  a useful, cohesive contract into needless fragments.
- **Dependency Inversion Principle (DIP):** Keep high-level policy independent
  of volatile implementation details where a stable abstraction provides a
  concrete benefit, such as supporting multiple implementations or isolating
  an external boundary. Prefer straightforward concrete dependencies for
  stable, local details; do not add interfaces solely for tests or ceremony.

## Change-specific safeguards

- For a **bug fix**, correct the cause with the smallest safe change. Apply a
  SOLID improvement when it is directly needed to fix or safely contain the
  defect; do not turn the fix into a broad redesign.
- For a **new feature or enhancement**, place the behavior with the
  responsibility that owns it and introduce extension points only for
  requirements that exist or are clearly established by the codebase.
- Preserve public and externally observed contracts, including error
  behavior, serialization, configuration, and compatibility, unless the
  request explicitly authorizes changing them.
- Do not claim a principle is satisfied merely because a new interface,
  class, or layer was added. The design must reduce coupling or clarify
  responsibility for this actual change.
- Do not change unrelated code to satisfy an abstract ideal. If a pre-existing
  design issue blocks a correct implementation, explain the constraint and
  make only the necessary, proportionate adjustment.

## Completion checklist

- The requested behavior is implemented, and focused tests cover the changed
  behavior and important edge cases.
- Each SOLID principle was considered; applicable principles are reflected in
  the design without speculative complexity.
- Existing relevant contracts and unrelated behavior remain intact.
- Relevant tests, builds, or checks were run and their actual results are
  reported. Do not describe unrun or failing validation as successful.
