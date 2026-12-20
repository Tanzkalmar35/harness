# Review Checklist

**Framework:** Quality-First Engineering Framework  
**Version:** 0.1  
**Status:** Initial working draft

## 1. Purpose

This document defines the review checklist for engineering work performed under the Quality-First Engineering Framework.

Its purpose is to ensure that completed changes are critically examined before acceptance.

The review must evaluate the complete change, its interaction with the wider system, the quality of its implementation, and the evidence supporting its correctness.

The checklist applies equally to human-written and AI-generated work.

## 2. General Review Rules

1. Review the complete change set, not just individual implementation files.
2. Evaluate the implementation against the approved requirements and design.
3. Consider effects on the wider system, including unintended consequences.
4. Examine actual verification evidence rather than relying on implementation claims.
5. Look for defects, unnecessary complexity, and unjustified design decisions.
6. Assess all eight quality dimensions.
7. Identify and explicitly disposition unresolved defects and limitations.
8. Do not treat successful tests or automated checks as proof of overall quality.
9. Final acceptance remains an explicit human decision.

The depth of review must be proportionate to the task's complexity, risk, and potential impact. However, no review dimension may be silently omitted.

## 3. Requirements and Scope

- [ ] Does the implementation satisfy the stated requirements?
- [ ] Are all acceptance criteria addressed?
- [ ] Does the implementation remain within the approved scope?
- [ ] Does it follow the approved design?
- [ ] Were significant design changes approved by the responsible engineer?
- [ ] Are assumptions and unresolved ambiguities documented?
- [ ] Are there unintended behavior changes?
- [ ] Are any requirements only partially satisfied?

## 4. Correctness

- [ ] Does the implementation produce the intended behavior?
- [ ] Is the underlying logic correct?
- [ ] Are relevant edge cases handled?
- [ ] Are boundary conditions handled correctly?
- [ ] Are invariants preserved?
- [ ] Are error conditions handled appropriately?
- [ ] Are unexpected inputs handled safely?
- [ ] Could the implementation produce incorrect results under realistic conditions?
- [ ] Could existing functionality have regressed?

## 5. Reliability and Robustness

- [ ] Are failure conditions handled appropriately?
- [ ] Are resources managed correctly?
- [ ] Are cleanup and recovery paths correct?
- [ ] Are partial failures handled appropriately?
- [ ] Are concurrency and synchronization concerns addressed where applicable?
- [ ] Are retry and timeout behaviors appropriate where applicable?
- [ ] Does the implementation behave predictably under relevant stress or failure conditions?
- [ ] Could it introduce instability or unexpected system behavior?

## 6. Security

- [ ] Does the implementation preserve existing security boundaries?
- [ ] Are authentication and authorization handled correctly?
- [ ] Is input validated and output handled appropriately?
- [ ] Is sensitive information protected?
- [ ] Are permissions and access restrictions respected?
- [ ] Are dependencies and external integrations handled safely?
- [ ] Does the change introduce new attack surfaces?
- [ ] Could errors, logs, or diagnostics expose sensitive information?
- [ ] Are relevant security tests or analyses available?

## 7. Maintainability

- [ ] Is the implementation understandable?
- [ ] Are responsibilities appropriately separated?
- [ ] Are abstractions justified?
- [ ] Are dependencies appropriate?
- [ ] Is the code organized consistently with the project?
- [ ] Are naming and interfaces clear?
- [ ] Can the implementation be reasonably modified and debugged?
- [ ] Is relevant documentation sufficient?
- [ ] Are there unnecessary maintenance burdens?

## 8. Simplicity

- [ ] Is this the simplest reasonable solution that satisfies the requirements?
- [ ] Are there unnecessary abstractions or layers?
- [ ] Is there duplicated logic?
- [ ] Are unnecessary dependencies introduced?
- [ ] Is there avoidable indirection?
- [ ] Is the implementation more complicated than necessary?
- [ ] Are architectural decisions justified by actual requirements?
- [ ] Could unnecessary functionality or flexibility be removed?

## 9. Performance and Efficiency

- [ ] Does the implementation introduce performance regressions?
- [ ] Is resource consumption reasonable?
- [ ] Are computational and memory costs appropriate?
- [ ] Are unnecessary operations or allocations introduced?
- [ ] Are relevant I/O operations handled efficiently?
- [ ] Could the change create scalability problems?
- [ ] Are performance claims supported by measurements where necessary?

## 10. Consistency

- [ ] Is the implementation consistent with the system architecture?
- [ ] Are established interfaces and conventions respected?
- [ ] Are data structures and formats consistent?
- [ ] Are error-handling patterns consistent?
- [ ] Are naming and organizational conventions followed?
- [ ] Does the change preserve compatibility where required?
- [ ] Are interactions between components consistent?
- [ ] Does the implementation introduce unnecessary variation?

## 11. Testability

- [ ] Can the important behavior be adequately tested?
- [ ] Are tests meaningful and relevant to the requirements?
- [ ] Do tests verify actual behavior rather than implementation details unnecessarily?
- [ ] Are important edge cases covered?
- [ ] Are failure conditions tested where appropriate?
- [ ] Are tests reliable and reproducible?
- [ ] Do tests avoid depending unnecessarily on environmental conditions?
- [ ] Is important behavior sufficiently observable for diagnosis and verification?

## 12. Verification Evidence

- [ ] Were relevant baseline tests executed before changes where appropriate?
- [ ] Were relevant tests executed after implementation?
- [ ] Are actual test results available?
- [ ] Were integration and regression concerns considered?
- [ ] Was the application or affected functionality exercised in realistic scenarios where appropriate?
- [ ] Was verification sufficiently independent of the implementation?
- [ ] Were relevant automated checks executed?
- [ ] Are failures, skipped checks, and limitations disclosed?
- [ ] Does the evidence actually support the conclusions being made?
- [ ] Are there important behaviors that remain unverified?

Running a test or tool is not sufficient by itself. Reviewers must evaluate whether its results provide meaningful evidence.

## 13. Wider-System Impact

- [ ] Were potential effects on other components considered?
- [ ] Were relevant dependencies and interfaces examined?
- [ ] Could apparently unrelated functionality be affected?
- [ ] Were potential integration regressions investigated?
- [ ] Were compatibility implications considered?
- [ ] Were data and state transitions examined where applicable?
- [ ] Were indirect effects and unexpected interactions considered?

## 14. Defects and Known Limitations

- [ ] Have identified defects been recorded?
- [ ] Have defects been classified as Critical, Medium, or Low?
- [ ] Has their actual impact been evaluated?
- [ ] Has blocking status been determined based on context rather than severity alone?
- [ ] Have task-related defect dispositions been decided by the responsible engineer?
- [ ] Have AI-deferred, out-of-scope defects been kept within delegated authority?
- [ ] Are unresolved limitations and accepted risks documented?
- [ ] Is follow-up work recorded where necessary?

Severity is guidance, not an automatic acceptance decision.

Critical defects generally warrant blocking acceptance, but the actual decision must consider their circumstances and consequences.

## 15. AI-Generated Work

When AI materially contributed to the implementation, review the following:

- [ ] Is the resulting implementation understood sufficiently by the responsible engineer?
- [ ] Were AI-generated design decisions reviewed and approved where required?
- [ ] Did the AI remain within its delegated authority?
- [ ] Did the implementation follow the approved design and scope?
- [ ] Were AI-generated tests critically evaluated?
- [ ] Were AI-generated explanations and claims checked against the actual implementation?
- [ ] Were deviations and mistakes disclosed?
- [ ] Were material AI contributions recorded?
- [ ] Were relevant limitations in agent reliability and verification considered?

AI-generated work must meet the same engineering standards as human-written work.

## 16. Documentation and Records

- [ ] Is relevant documentation updated?
- [ ] Are interfaces and behavior documented where necessary?
- [ ] Are significant architectural decisions recorded?
- [ ] Are known limitations and deferred issues documented?
- [ ] Are verification activities and results recorded?
- [ ] Is the version-control state appropriate?
- [ ] Can the resulting change be understood and traced later?

## 17. Final Review and Acceptance

Before recommending acceptance:

- [ ] Have all relevant checklist sections been considered?
- [ ] Have all eight quality dimensions been explicitly assessed?
- [ ] Is the implementation consistent with the approved requirements and design?
- [ ] Is the available verification evidence sufficient?
- [ ] Have identified defects received appropriate dispositions?
- [ ] Are remaining risks and limitations understood?
- [ ] Has the responsible engineer critically reviewed the complete change?
- [ ] Is there sufficient understanding to take ownership of the resulting software?

**Final decision:**

- [ ] Accepted
- [ ] Rejected
- [ ] Requires further work

**Review notes:**

[Record relevant findings, outstanding issues, and the rationale for the decision.]

**Responsible engineer:**

[Human reviewer]

**Acceptance date:**

[Date]

Final acceptance must always be made explicitly by the responsible human engineer.

## 18. Guiding Principle

> Review the complete change. Challenge assumptions. Examine the evidence. Look beyond the apparent scope. Understand what is being accepted. Never confuse passing checks with proven quality.
