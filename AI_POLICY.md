# AI Engineering Policy

**Framework:** Quality-First Engineering Framework  
**Version:** 0.1  
**Status:** Initial working draft

## 1. Purpose

This document defines how artificial intelligence systems, including autonomous agents, may be used throughout the engineering process.

The objective is to use AI wherever it provides a genuine advantage in producing higher-quality software while maintaining human engineering ownership and responsibility.

AI usage is not an objective in itself. Neither is minimizing human involvement.

The appropriate degree of AI involvement must be determined by the task and the expected quality of the result.

## 2. Fundamental principles

### 2.1 Human ownership

The human engineer remains ultimately responsible for all accepted software and engineering decisions.

AI may perform engineering work, provide recommendations and independently execute delegated tasks. It does not assume responsibility for the resulting software.

### 2.2 Quality-driven AI usage

AI should be used whenever it provides a meaningful advantage for the task.

It may participate in every stage of the engineering workflow, including:

- Requirements analysis.
- Technical research.
- Architecture and design.
- Implementation.
- Testing and verification.
- Debugging.
- Code review.
- Documentation.
- Maintenance and refactoring.

AI usage must be justified by its expected contribution to the result, not by convenience or novelty.

### 2.3 Human-directed operation

Human direction is the default.

AI autonomy is permitted when appropriate, but must remain within explicitly established boundaries.

### 2.4 Equal engineering standards

AI-generated code and engineering decisions must satisfy the same quality requirements as human-generated work.

The origin of an implementation does not justify lower standards.

### 2.5 No transfer of responsibility

AI-generated explanations, test results, reviews and recommendations are not inherently trustworthy.

The human engineer must evaluate the evidence and remains responsible for accepting the result.

## 3. Human authority and AI decision-making

AI autonomy and AI authority are separate concepts.

**Autonomy** describes how independently an AI system can execute a task.

**Authority** describes which decisions an AI system is permitted to make.

An agent may independently execute a substantial implementation task while having no authority to change its architecture or public interfaces.

### 3.1 Human-exclusive decisions

The following decisions always require explicit human approval:

- Significant architectural changes.
- Significant design changes.
- Changes to established system boundaries or responsibilities.
- Changes to important public interfaces or contracts when they affect the approved design.
- Changes to fundamental requirements or acceptance criteria.
- Changes to established invariants or behavioral guarantees.
- Decisions that materially alter security, reliability or other critical system properties.

AI may investigate, recommend and challenge these decisions, but must not independently authorize or implement them.

### 3.2 Delegated implementation decisions

AI may make routine implementation decisions within an approved design and clearly defined task scope.

Examples include:

- Choosing local implementation details.
- Selecting appropriate internal data structures within established constraints.
- Applying existing coding conventions.
- Organizing implementation details within an approved component.
- Writing supporting tests.
- Performing bounded refactoring.
- Resolving straightforward implementation problems.

If an implementation decision would materially affect the approved design, the agent must stop and request human approval.

### 3.3 Unclear authority

If an agent cannot determine whether a decision falls within its permitted authority, it must ask rather than assume permission.

## 4. Task evaluation and delegation

AI delegation must be a deliberate decision.

Before delegating a task, the engineer must consider whether AI is appropriate for the work and establish sufficient boundaries for its execution.

The following factors should be evaluated:

| Factor | Consideration |
|---|---|
| Scope | Is the task sufficiently defined and bounded? |
| Risk | What is the potential impact of an incorrect result? |
| Reversibility | Can changes be inspected, reverted or recovered safely? |
| Complexity | Does the task involve difficult reasoning or interactions? |
| Novelty | Does it involve unfamiliar concepts or technologies? |
| Design authority | Does it require significant architectural or design decisions? |
| Verification | Can the result be independently verified? |
| Agent reliability | Has the agent demonstrated competence in comparable tasks? |
| Quality advantage | Is AI likely to improve the result compared with alternative approaches? |

These factors determine the appropriate delegation strategy and autonomy level.

### 4.1 Delegation suitability

Tasks are suitable for delegation when:

- Their expected outcome can be described clearly.
- Their implementation boundaries can be established.
- Their results can be inspected.
- Their correctness can be evaluated.
- The agent has demonstrated sufficient reliability for the task.

Tasks involving significant unresolved design decisions must first be addressed by the human engineer.

### 4.2 Delegation is not mandatory

A task should not be delegated merely because an agent is available.

The human engineer may perform the work directly whenever that is expected to produce a better result.

AI should also not be excluded from a task merely because it is technically important. It may still provide valuable research, analysis, testing or implementation assistance within appropriate boundaries.

## 5. Autonomy levels

The framework defines three autonomy levels.

These levels describe the amount of execution freedom granted to an AI system, not its engineering authority.

### Level 1: Assisted execution

The human engineer directs the work closely.

AI provides suggestions, explanations, code, analysis or individual implementation steps.

Typical activities:

- Explaining unfamiliar code.
- Investigating a specific problem.
- Suggesting implementation approaches.
- Generating small code sections.
- Reviewing individual changes.
- Helping diagnose failures.

The human engineer remains actively involved throughout execution.

### Level 2: Bounded delegation

The human engineer delegates a clearly defined task to an AI system.

The agent independently investigates, implements and performs initial testing within the approved scope.

Typical activities:

- Implementing a specified component.
- Writing tests for established requirements.
- Performing a bounded refactoring.
- Investigating and resolving a specific defect.
- Generating documentation.
- Implementing a previously approved design.

The agent returns its work and supporting evidence for human review and independent verification.

This is the preferred default for delegated implementation work.

### Level 3: Autonomous execution

The agent receives an approved objective and is allowed to determine its own execution steps within explicitly established boundaries.

It may:

- Break down the task.
- Investigate relevant information.
- Implement multiple steps.
- Run tools and tests.
- Diagnose failures.
- Iterate on its implementation.
- Produce a final report.

Autonomous execution does not authorize the agent to make human-exclusive decisions, expand its authority or accept its own work.

The human engineer must establish the objective, boundaries, permissions and acceptance criteria before execution.

### 5.1 Selecting an autonomy level

The selected level must be appropriate to the task.

Greater autonomy requires sufficient confidence in:

- Task definition.
- Scope boundaries.
- Agent reliability.
- Reversibility.
- Verification capability.
- Available permissions and safeguards.

Level 3 is permitted but should not be the default.

The use of a higher autonomy level must never result in reduced engineering standards.

## 6. Agent calibration and reliability

Agent reliability should be established through demonstrated performance rather than assumed capability.

Calibration should be performed wherever it provides meaningful evidence about an agent's suitability for a particular category of work.

It should not become a mandatory exercise detached from practical value.

### 6.1 Calibration approach

Where calibration makes sense, a useful approach is:

1. Select representative tasks from the relevant category.
2. Establish independent reference solutions or evaluation criteria.
3. Have the agent perform comparable tasks without access to the reference solutions.
4. Evaluate the results against the established criteria.
5. Examine correctness, design quality, maintainability, completeness and verification reliability.
6. Identify recurring mistakes and limitations.

Manual implementations are useful reference points where they provide meaningful comparisons. They are not required for every calibration exercise.

### 6.2 Calibration effort

The amount of calibration should depend on:

- The complexity and novelty of the task category.
- The consequences of an incorrect result.
- The autonomy being considered.
- The agent's existing demonstrated reliability.
- The availability of independent verification.

Straightforward tasks with easily verifiable outcomes may require little or no dedicated calibration.

Substantial autonomy in complex or high-risk work requires stronger evidence of reliability.

Existing evidence from comparable tasks may be reused rather than repeatedly performing equivalent exercises.

### 6.3 Task-dependent reliability

An agent may be highly reliable at one category of work and unreliable at another.

Reliability must therefore be evaluated in relation to the delegated task.

Examples of distinct categories include:

- Research and technical investigation.
- Test generation.
- Routine implementation.
- Refactoring.
- Debugging.
- Complex algorithmic implementation.
- Architecture-related analysis.

### 6.4 Ongoing calibration

Reliability should be reassessed when relevant circumstances change, including:

- Changes to the AI model.
- Changes to agent tools or execution environments.
- Changes in task complexity.
- Repeated unexpected failures.
- Changes to the project's architecture or conventions.

Past success does not guarantee future reliability.

### 6.5 Calibration does not replace verification

Even a highly reliable agent must have its work verified.

Calibration informs delegation decisions. It does not grant permanent trust or remove quality requirements.

## 7. Delegation requirements

Every delegated engineering task must have an explicit definition of what the agent is expected to accomplish.

The delegation instruction must establish, as applicable:

1. **Objective:** What needs to be accomplished?
2. **Context:** What information does the agent need?
3. **Scope:** Which parts of the system may be changed?
4. **Constraints:** Which requirements, conventions and boundaries must be respected?
5. **Acceptance criteria:** What must be true for the result to be considered successful?
6. **Authority:** Which implementation decisions may the agent make independently?
7. **Permissions:** Which tools, resources and actions may the agent use?
8. **Reporting:** What information and evidence must the agent return?

The amount of detail should be sufficient to prevent ambiguity without unnecessarily prescribing routine implementation details.

The agent must not invent missing requirements or silently resolve significant ambiguities.

## 8. Agent concurrency

The default operating model is one active engineering agent at a time.

This follows a deliberate preference for focused execution, reduced coordination overhead and easier inspection of delegated work.

### 8.1 Default operation

- Prefer one active engineering agent for delegated implementation work.
- Avoid unnecessary parallel agent execution.
- Keep task ownership and responsibility clear.
- Prefer sequential delegation when tasks depend on one another.
- Avoid multiple agents modifying the same implementation simultaneously.

### 8.2 Parallel execution

Multiple agents are permitted when parallel execution offers a concrete advantage.

Potential use cases include:

- Independent technical research.
- Separate investigations of a problem.
- Independent reviews of an implementation.
- Tasks that can be isolated without conflicting changes.
- Work that demonstrably benefits from parallel execution.

Parallel execution must account for coordination, integration, consistency and verification.

### 8.3 Future evolution

The one-agent-at-a-time approach is the initial default, not a permanent restriction.

The policy may evolve toward broader parallel agent usage if practical experience demonstrates that it improves overall engineering outcomes.

## 9. Agent permissions and operational boundaries

Agents must receive only the permissions necessary to complete their assigned tasks.

### 9.1 Scope restrictions

Agents must not:

- Modify unrelated components without justification and approval.
- Expand the task scope independently.
- Introduce unapproved architectural changes.
- Modify project requirements or acceptance criteria.
- Hide or silently discard existing functionality.
- Remove tests or checks merely to make an implementation pass.
- Introduce unnecessary dependencies or external services.

### 9.2 Sensitive operations

The following actions require explicit human authorization unless a specific permission has already been granted:

- Destructive operations.
- Irreversible changes.
- Changes to CI/CD security or protection mechanisms.
- Changes to access controls or security policies.
- Exposure or transmission of secrets and sensitive information.
- Publishing or deploying software.
- Operations with significant external consequences.
- Changes to dependencies that materially affect the system's security or architecture.

### 9.3 Environment safety

Where possible:

- Use isolated or restricted execution environments.
- Keep secrets out of agent-visible contexts unless strictly necessary.
- Maintain recoverable version-control checkpoints.
- Restrict filesystem and network access to the task's needs.
- Preserve the ability to inspect and revert changes.

An agent's ability to perform an operation does not imply authorization to perform it.

## 10. Agent execution and stop conditions

Agents must stop and request human input when:

- Requirements are materially ambiguous.
- A significant design decision is necessary.
- The approved scope is insufficient.
- A new architectural dependency is required.
- The task reveals a contradiction in the approved design.
- A security or safety concern is discovered.
- Necessary permissions are missing.
- Repeated attempts fail to resolve an issue reliably.
- The implementation requires a materially different approach from the approved solution.

Agents must report:

- What they discovered.
- Why they cannot proceed safely.
- Which decisions require human involvement.
- What alternatives they recommend.

Agents must not conceal uncertainty, fabricate successful results or silently work around restrictions.

## 11. Implementation and iteration

Delegated implementation must follow the standard engineering workflow.

In particular:

- Implementation must follow the approved design.
- Changes must be incremental and inspectable.
- Existing project conventions must be respected.
- Tests and supporting checks must be appropriate to the implementation.
- Significant design changes require approval.
- Failed attempts and unresolved issues must be reported honestly.

Agents should not optimize for producing the largest possible change in the shortest possible time.

The objective is a correct, understandable and maintainable implementation.

## 12. Verification and review of AI-generated work

AI-generated work must undergo the same verification and review requirements as all other work.

The implementing agent's own claims are not sufficient evidence of correctness.

The following rules apply:

1. Acceptance criteria must be established independently of the agent's implementation.
2. Verification must be meaningfully independent of implementation.
3. The implementation must be reviewed as a complete change set.
4. Relevant tests and verification evidence must be examined.
5. Explanations supplied by the agent must be checked against the actual implementation.
6. Known limitations and unresolved issues must be disclosed.
7. Final acceptance requires an explicit human decision.

AI may participate in independent review and verification, but it cannot approve its own work.

## 13. Handover requirements

When an agent finishes a delegated task, it must provide a handover containing:

- A summary of the work performed.
- The files and components changed.
- Important implementation decisions.
- Deviations from the original instructions.
- Tests and checks performed, including their actual results.
- Known limitations and unresolved issues.
- Assumptions made during implementation.
- Potential risks or areas requiring additional attention.

The agent must distinguish between checks it actually executed and checks it merely recommends.

The human engineer uses this information as input to the verification and review stages.

## 14. AI contribution transparency

Material AI contributions should be traceable.

The project must use an appropriate mechanism to record AI-generated or substantially AI-modified work.

Relevant information may include:

- The nature of the AI contribution.
- The date.
- The model or agent used.
- The responsible human reviewer.

The exact attribution format is defined by project conventions.

Recording AI contributions does not reduce the human engineer's responsibility for the resulting code.

## 15. Learning from agent failures

Recurring agent mistakes should be treated as opportunities to improve the engineering environment.

When an agent makes a relevant mistake, consider whether the underlying cause can be addressed through:

- More explicit instructions.
- Improved task templates.
- Updated project documentation.
- Additional automated checks.
- Better tooling or execution constraints.
- Improved verification procedures.
- Changes to delegation or autonomy policies.

Corrections should address recurring causes rather than accumulating arbitrary instructions for isolated symptoms.

Useful improvements should be preserved in the appropriate project or framework documentation.

## 16. Final authority

The human engineer retains final authority over:

- Requirements and acceptance criteria.
- Significant architectural and design decisions.
- Scope and permissions.
- Acceptance or rejection of engineering work.
- Release and deployment decisions.
- Responsibility for the resulting software.

AI may provide substantial assistance and independently execute delegated work.

It must never become the final authority on whether its own work is acceptable.

## 17. Guiding principle

**Delegate execution, not responsibility. Grant autonomy, not unrestricted authority. Calibrate where it matters. Trust demonstrated capability, not convincing output. Verify independently. Accept explicitly.**

AI exists to improve engineering outcomes, not to replace the engineer responsible for them.
