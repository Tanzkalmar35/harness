# Engineering Task Template

**Framework:** Quality-First Engineering Framework  
**Version:** 0.1  
**Status:** Initial working draft

## 1. Task Overview

**Task title:**  
[Short, descriptive title]

**Objective:**  
[What needs to be accomplished and why?]

**Expected outcome:**  
[What should be true when the task is complete?]

**Scope:**  
[What is included in this task?]

**Out of scope:**  
[What is explicitly excluded, if relevant?]

## 2. Requirements and Constraints

### Requirements

[List the functional and non-functional requirements.]

### Constraints

[List relevant technical, architectural, operational, compatibility, or other constraints.]

### Acceptance Criteria

[Define observable and verifiable conditions that must be satisfied for the task to be accepted.]

### Ambiguities and Assumptions

[Record unresolved questions, assumptions, and decisions needed before implementation.]

Significant ambiguities affecting requirements, architecture, design, or scope must be resolved before proceeding with the affected work.

## 3. Investigation

**Relevant system context:**

[Describe existing components, interfaces, dependencies, and conventions relevant to the task.]

**Findings:**

[Record relevant investigation results.]

**Verified facts:**

[Distinguish confirmed information from assumptions.]

**Risks and potential interactions:**

[Record identified risks, dependencies, and possible effects on the wider system.]

## 4. Design

**Proposed solution:**

[Describe the intended approach.]

**Affected components and interfaces:**

[List relevant components, modules, APIs, data structures, and boundaries.]

**Important design decisions:**

[Record significant decisions and their rationale.]

**Alternatives and trade-offs:**

[Document relevant alternatives and why the proposed approach was selected.]

**Design approval:**

[Record human approval for significant architectural and design decisions.]

## 5. Implementation

**Implementation approach:**

[Describe how the work will be divided into small, coherent, independently inspectable increments.]

**Implementation constraints:**

[Record relevant conventions, technical restrictions, permissions, and boundaries.]

**Implementation notes:**

[Record important implementation details, deviations, and decisions.]

Implementation must follow the approved design. Significant design changes require renewed human approval before proceeding.

## 6. Verification

**Verification strategy:**

[Describe how the acceptance criteria and relevant system behavior will be independently verified.]

**Tests and checks:**

[List relevant automated tests, manual tests, integration checks, static analysis, and other verification methods.]

**Verification results:**

[Record what was actually executed and the observed results.]

**Regression assessment:**

[Record how potential regressions and unintended effects on the wider system were investigated.]

**Limitations of verification:**

[Document relevant gaps, constraints, or areas that could not be adequately verified.]

## 7. Quality Assessment

Every task must receive an explicit assessment against all eight quality dimensions.

For each dimension, record:
- Assessment: What was evaluated?
- Findings: What concerns or positive findings were identified?
- Evidence: What supports the assessment?
- Assessment depth: Baseline, focused, or deep.
- Remaining concerns: What limitations or risks remain?

| Quality dimension | Assessment |
|---|---|
| Correctness | [Assessment, findings, and evidence] |
| Reliability and robustness | [Assessment, findings, and evidence] |
| Security | [Assessment, findings, and evidence] |
| Maintainability | [Assessment, findings, and evidence] |
| Simplicity | [Assessment, findings, and evidence] |
| Performance and efficiency | [Assessment, findings, and evidence] |
| Consistency | [Assessment, findings, and evidence] |
| Testability | [Assessment, findings, and evidence] |

The assessment must also consider potential effects on the wider system.

An assessment concluding that no meaningful impact is expected must still be supported by an explicit evaluation.

## 8. Defects and Known Limitations

Record identified defects and limitations, including those outside the immediate task scope.

For each relevant issue, document:

- Description.
- Severity: Critical, Medium, or Low.
- Impact and affected functionality.
- Relationship to the current task.
- Blocking or non-blocking disposition.
- Decision-maker and rationale.
- Follow-up work, if applicable.

Task-related defect dispositions require an engineer's decision.

AI may classify, defer, and document clearly non-blocking, out-of-scope defects within its delegated authority.

## 9. Review

**Review scope:**

[Describe the complete change set and areas reviewed.]

**Review findings:**

[Record findings related to correctness, design, maintainability, simplicity, security, and other relevant concerns.]

**Outstanding issues:**

[Record unresolved issues and their dispositions.]

**Human review:**

[Record the responsible engineer's review and any required follow-up.]

## 10. AI Contribution

Complete this section when AI materially contributes to the task.

**AI tools and agents:**

[Identify relevant tools, agents, and models where useful.]

**Delegated responsibilities:**

[Describe what was delegated and the granted authority.]

**Human-directed decisions:**

[Record significant decisions made or approved by the engineer.]

**AI contributions:**

[Summarize material AI contributions.]

**Deviations and issues:**

[Record relevant deviations, mistakes, limitations, and corrective actions.]

**Calibration considerations:**

[Record relevant calibration evidence or explain why additional calibration was unnecessary.]

## 11. Final Acceptance

**Acceptance criteria satisfied:**  
[Confirm whether the acceptance criteria have been met.]

**Quality assessments completed:**  
[Confirm that all eight dimensions have been assessed.]

**Outstanding defects and limitations:**  
[Summarize remaining issues and accepted risks.]

**Verification evidence reviewed:**  
[Confirm that the available evidence has been examined.]

**Final decision:**  
[Accepted / Rejected / Requires further work]

**Responsible engineer:**  
[Human decision-maker]

**Decision rationale:**  
[Explain the final decision, including any relevant exceptions or accepted limitations.]

Final acceptance must always be an explicit human decision.

## 12. Record and Follow-up

**Documentation updated:**

[List relevant documentation changes.]

**Architectural or technical decisions recorded:**

[List decisions that should be preserved.]

**Deferred work:**

[List follow-up tasks and known limitations.]

**Version-control state:**

[Record relevant commits, branches, or other version-control references.]

**Lessons and process improvements:**

[Record recurring issues, useful findings, and potential improvements to the framework or project workflow.]

---

## Usage Rules

1. Use this template as the standard structure for engineering tasks.
2. Keep entries proportionate to the task. Avoid unnecessary detail, but do not omit required assessments or decisions.
3. Do not silently skip workflow stages or quality dimensions.
4. Distinguish verified facts from assumptions and unverified claims.
5. Record significant design decisions and their human approval.
6. Record actual verification activities and results, not merely intended checks.
7. Document unresolved defects, limitations, and deferred work.
8. Preserve traceability of material AI contributions.
9. Complete final acceptance only through an explicit human decision.

The template supports the framework's seven-stage workflow. It does not replace the requirements of `WORKFLOW.md`, `AI_POLICY.md`, or `QUALITY_GATES.md`.
