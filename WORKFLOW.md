# Engineering Workflow

**Framework:** Quality-First Engineering Framework  
**Version:** 0.1  
**Status:** Initial working draft

## 1. Purpose

This document defines the standard engineering workflow.

Every engineering task performed under this framework must follow the stages defined below, regardless of programming language, technology or project.

The workflow establishes a consistent and repeatable process intended to maximize software quality.

The process is human-directed by default. AI and other tools may participate in any stage where they provide a meaningful advantage.

## 2. General rules

The following rules apply throughout the entire workflow:

1. All seven stages must be addressed for every task.
2. Stages must be completed in the defined order unless a genuine exception makes this impractical.
3. A stage must not be considered complete merely because its activities were attempted. Its completion criteria must be satisfied.
4. Human approval is required for significant architectural and design decisions.
5. AI-generated work is subject to the same quality requirements as human-generated work.
6. AI involvement does not transfer responsibility away from the human engineer.
7. Decisions, assumptions and unresolved issues must not be silently treated as established facts.
8. The workflow must produce sufficient information and evidence to support subsequent stages.
9. Implementation must proceed incrementally, using small, coherent and independently verifiable changes.
10. Verification must be meaningfully independent of implementation.
11. Final acceptance always requires an explicit decision by the responsible human engineer.

The depth of investigation, implementation, verification and documentation may vary according to the task. However, the fundamental stages remain mandatory.

## 3. Workflow overview

The engineering workflow consists of seven stages:

1. Understand
2. Investigate
3. Design
4. Implement
5. Verify
6. Review
7. Record

Each stage produces the information or results required by the following stage.

## 4. Stage 1: Understand

### Objective

Establish a clear understanding of the problem before investigating or implementing a solution.

### Required activities

- Identify the problem or desired outcome.
- Establish the expected behavior and requirements.
- Identify relevant constraints and dependencies.
- Identify ambiguities, missing information and assumptions.
- Clarify what constitutes successful completion.
- Establish the scope of the task.

Requirements should describe the desired outcome rather than prematurely prescribe an implementation, unless the implementation itself is constrained.

### Completion criteria

The engineer can clearly explain:

- What problem is being addressed.
- Why the work is necessary.
- What the expected outcome is.
- What constraints apply.
- What is included and excluded from the task.
- How successful completion will be recognized.

Unresolved ambiguities that materially affect the solution must be addressed before proceeding.

### AI involvement

AI may assist with:

- Clarifying requirements.
- Identifying missing information.
- Challenging assumptions.
- Identifying edge cases.
- Breaking down complex problems.
- Improving task definitions.

The human engineer remains responsible for establishing and accepting the actual requirements.

## 5. Stage 2: Investigate

### Objective

Develop a sufficient understanding of the relevant technical and contextual information before selecting a solution.

### Required activities

- Examine the existing system and relevant components.
- Identify affected interfaces, dependencies and integration points.
- Research relevant technologies, algorithms and approaches.
- Investigate existing conventions and architectural decisions.
- Identify potential risks, limitations and failure modes.
- Evaluate relevant existing solutions before introducing new ones.
- Distinguish verified information from assumptions.

Research should be based on appropriate sources and evidence. Unverified AI-generated explanations must not be treated as authoritative.

### Completion criteria

The engineer has sufficient information to:

- Understand the relevant existing system.
- Identify the areas affected by the task.
- Recognize relevant technical constraints.
- Evaluate plausible implementation approaches.
- Identify important risks and unknowns.

Investigation does not need to eliminate every uncertainty, but material uncertainties must be understood and accounted for.

### AI involvement

AI may assist with:

- Codebase exploration.
- Technical research.
- Documentation analysis.
- Comparing technologies and approaches.
- Identifying potential failure modes.
- Investigating unfamiliar concepts.
- Producing prototypes or experiments where useful.

Research findings must be evaluated before they influence engineering decisions.

## 6. Stage 3: Design

### Objective

Establish an appropriate solution before implementation begins.

### Required activities

- Define the proposed solution.
- Identify affected components and their responsibilities.
- Define relevant interfaces and interactions.
- Establish important invariants and behavioral expectations.
- Evaluate relevant alternatives and trade-offs.
- Consider correctness, reliability, security, maintainability, simplicity and performance.
- Define acceptance criteria.
- Identify the verification strategy.
- Determine whether the proposed solution introduces significant architectural or design changes.

Significant architectural and design decisions require explicit human approval before implementation.

The design should be sufficiently detailed to guide implementation without unnecessarily prescribing every implementation detail.

### Completion criteria

- The proposed solution addresses the established requirements.
- Important design decisions are understood and justified.
- Relevant interfaces, responsibilities and constraints are established.
- Acceptance criteria are defined.
- Verification can be planned.
- Significant design decisions have received human approval.

If important design decisions remain unresolved, implementation must not proceed on the assumption that they have been approved.

### AI involvement

AI may assist with:

- Generating alternative designs.
- Challenging proposed solutions.
- Identifying architectural weaknesses.
- Evaluating trade-offs.
- Exploring edge cases.
- Producing diagrams and specifications.
- Reviewing proposed interfaces and invariants.

AI may recommend decisions, but significant design decisions remain human-owned.

## 7. Stage 4: Implement

### Objective

Translate the approved design into a correct, maintainable and high-quality implementation.

### Required activities

- Follow the approved design and acceptance criteria.
- Respect existing project conventions and architectural boundaries.
- Prefer simple, understandable solutions.
- Avoid unnecessary abstractions and complexity.
- Implement appropriate error handling and defensive behavior.
- Consider security and resource management.
- Keep changes focused and controlled.
- Implement incrementally using small, coherent changes.
- Ensure each increment can be inspected and verified independently where practical.
- Maintain consistency with the existing system.

Implementation must not silently introduce significant design changes.

If implementation reveals a flaw, contradiction or important omission in the approved design, work on the affected part must pause until the issue is resolved and any necessary human approval is obtained.

Large, opaque implementation changes that are difficult to inspect, understand or verify should be avoided.

### Completion criteria

- The implementation addresses the defined requirements.
- The implementation follows the approved design or has received approval for necessary changes.
- Changes have been made incrementally and remain reviewable.
- No known unresolved implementation issues are silently ignored.
- The changes are ready for independent verification.

Completion of implementation does not imply acceptance of the work.

### AI involvement

AI may:

- Implement complete features or bounded components.
- Generate boilerplate and supporting code.
- Refactor existing implementations.
- Write tests and supporting tools.
- Investigate and resolve implementation problems.
- Perform repetitive or well-defined engineering work.

The permitted degree of autonomy depends on the task and must follow `AI_POLICY.md`.

## 8. Stage 5: Verify

### Objective

Establish sufficient evidence that the implementation satisfies its requirements and relevant quality criteria.

### Required activities

- Verify the acceptance criteria established during design.
- Establish a verification approach independent of the implementation process.
- Run relevant tests and checks.
- Examine edge cases and failure conditions.
- Verify important invariants and behavioral properties.
- Check integration with affected components.
- Investigate failures and unexpected behavior.
- Evaluate relevant security and performance requirements.
- Perform manual or realistic execution checks where appropriate.
- Distinguish verified behavior from untested assumptions.

Verification must be meaningfully independent of implementation.

The implementer must not be the sole source of evidence that its work is correct. In particular, verification must not consist exclusively of executing tests created by the implementer without independently assessing whether those tests adequately establish the required behavior.

Independence concerns the verification process and its criteria, not necessarily the identity of the person or tool performing it.

The verification strategy must be appropriate to the risks and characteristics of the change.

### Completion criteria

- Required acceptance criteria have been verified.
- Relevant automated checks pass.
- Important behavioral properties have supporting evidence.
- Known failures and limitations are documented.
- Unverified requirements are explicitly identified.
- Verification provides sufficient independent evidence to proceed to review.

A passing test suite alone does not establish overall software quality.

Detailed acceptance requirements are defined in `QUALITY_GATES.md`.

### AI involvement

AI may assist with:

- Generating and expanding test cases.
- Identifying missing edge cases.
- Reviewing test coverage.
- Performing adversarial testing.
- Analyzing failures.
- Finding potential defects.
- Suggesting property-based, fuzz, stress or performance tests.

AI-generated verification results must be evaluated critically. An agent's assertion that its implementation works is not sufficient evidence.

## 9. Stage 6: Review

### Objective

Evaluate the resulting changes before they are accepted.

Verification establishes evidence of behavior. Review evaluates the overall quality and suitability of the implementation.

### Required activities

- Examine the complete change set.
- Evaluate correctness and consistency with requirements.
- Review architectural and design implications.
- Assess maintainability and simplicity.
- Look for unnecessary complexity and duplication.
- Examine error handling and failure behavior.
- Consider security and performance implications.
- Check for unintended changes and scope expansion.
- Examine relevant tests and verification evidence.
- Confirm that required documentation has been updated.
- Ensure that the implementation is sufficiently understood by the responsible engineer.

All accepted code must be understood sufficiently by the responsible engineer to take ownership of it.

AI-generated code must not receive less scrutiny than human-generated code.

### Completion criteria

- The changes have been reviewed.
- No unresolved critical or unacceptable issues remain.
- The implementation is consistent with the approved design.
- Verification evidence is sufficient.
- The responsible human engineer understands the changes.
- Known limitations and trade-offs have been considered.
- The work is ready for an explicit human acceptance decision.

### AI involvement

AI may assist with:

- Independent code review.
- Identifying potential defects.
- Detecting design inconsistencies.
- Finding security weaknesses.
- Highlighting complexity and maintainability concerns.
- Challenging implementation decisions.

AI review is supplementary. It does not replace human acceptance or responsibility.

## 10. Stage 7: Record

### Objective

Preserve relevant engineering knowledge and ensure that the work leaves the project and framework in a coherent state.

### Required activities

- Record relevant architectural and technical decisions.
- Update documentation affected by the changes.
- Update project instructions and knowledge where necessary.
- Record known limitations and deferred work.
- Record relevant AI contributions according to the applicable AI policy.
- Capture recurring mistakes and opportunities for process improvement.
- Ensure that the final state of the work is represented accurately in version control.

Not every task requires a new document or architectural decision record. Documentation should preserve useful information rather than generate administrative overhead.

### Completion criteria

- Relevant documentation reflects the resulting implementation.
- Important decisions and unresolved limitations are recorded.
- Project knowledge is updated where necessary.
- Relevant process improvements have been identified.
- The final state is clear and traceable.

### AI involvement

AI may assist with:

- Preparing documentation.
- Summarizing decisions.
- Updating project instructions.
- Recording known limitations.
- Identifying recurring problems.
- Suggesting improvements to the engineering process.

The human engineer is responsible for ensuring that recorded information is accurate.

## 11. Final acceptance

Final acceptance is an explicit human decision.

The completion of implementation, successful verification, passing automated checks or approval from an AI reviewer does not constitute acceptance.

Before accepting work, the responsible human engineer must:

- Confirm that the requirements and acceptance criteria have been addressed.
- Evaluate the verification evidence.
- Review the resulting changes.
- Understand the implementation sufficiently to take responsibility for it.
- Consider known limitations and trade-offs.
- Decide whether the result meets the applicable quality requirements.

The human engineer may reject the work, request changes or explicitly accept documented limitations and trade-offs where appropriate.

AI agents and automated systems may provide evidence and recommendations, but must never independently make the final acceptance decision.

## 12. Exceptions and deviations

The workflow is intended to be consistent and repeatable.

Nevertheless, circumstances may arise where following a particular procedure would create a genuine negative effect.

In such cases:

- Deviations must be deliberate.
- The reason for the deviation must be understood.
- The resulting risks must be considered.
- Required quality and safety constraints must not be silently waived.
- Relevant deviations and deferred work must be recorded.

A deviation must not become an informal alternative workflow that gradually undermines the standard process.

## 13. Related documents

This workflow is supported by the following framework documents:

- `PRINCIPLES.md` — Fundamental engineering principles.
- `AI_POLICY.md` — AI usage, delegation and autonomy.
- `QUALITY_GATES.md` — Quality requirements and acceptance criteria.
- `TASK_TEMPLATE.md` — Standard engineering task definition.
- `REVIEW_CHECKLIST.md` — Review procedure.

These documents define additional requirements that must be followed when applicable.

## 14. Guiding principle

**Understand before investigating. Investigate before designing. Design before implementing. Implement incrementally. Verify independently. Review critically. Accept explicitly. Record what matters.**

The workflow exists to make high-quality engineering repeatable, not merely to formalize activity.
