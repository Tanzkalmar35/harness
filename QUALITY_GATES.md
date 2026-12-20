# Quality Gates

**Framework:** Quality-First Engineering Framework  
**Version:** 0.1  
**Status:** Initial working draft

## 1. Purpose

This document defines the quality requirements and acceptance gates that apply to engineering work performed under this framework.

Its purpose is to ensure that every task is evaluated consistently against the framework's quality standards, that sufficient evidence supports acceptance, and that defects and known limitations are handled deliberately.

Quality gates apply equally to human-written and AI-generated work.

## 2. Fundamental Principles

The following principles govern all quality assessments:

1. Every task must be assessed against every defined quality dimension.
2. No quality dimension may be silently excluded based on assumptions about the task's scope or apparent relevance.
3. Assessment depth and verification methods may vary according to risk, complexity, scope, and available evidence.
4. Assessment conclusions must be supported by evidence rather than unsupported claims.
5. The implementation itself cannot be the sole source of evidence for its correctness.
6. Quality dimensions cannot compensate for one another. A strong result in one dimension does not excuse a serious failure in another.
7. Defects and known limitations must be explicitly evaluated and appropriately handled.
8. Passing technical quality gates does not automatically constitute acceptance.
9. Final acceptance always requires an explicit human decision.

## 3. Quality Dimensions

Every task must be assessed against all eight quality dimensions.

### 3.1 Correctness

Assess whether the implementation satisfies its requirements and produces the intended behavior.

Consider:
- Functional requirements and acceptance criteria.
- Expected behavior and edge cases.
- Correctness of business logic and algorithms.
- Invariants and system assumptions.
- Unexpected or unintended behavior.
- Regressions in existing functionality.

### 3.2 Reliability and Robustness

Assess whether the implementation behaves reliably under expected operating conditions and relevant failure scenarios.

Consider:
- Error handling and recovery.
- Boundary conditions and unexpected inputs.
- Resource management.
- Concurrency and synchronization where applicable.
- Failure propagation.
- Resilience to partial failures.
- Stability under relevant operating conditions.

### 3.3 Security

Assess whether the implementation preserves or improves the security of the system.

Consider:
- Authentication and authorization.
- Input validation and output handling.
- Data protection and confidentiality.
- Trust boundaries.
- Access control.
- Dependency and integration risks.
- Exposure of sensitive information.
- New or modified attack surfaces.

### 3.4 Maintainability

Assess whether the resulting implementation can be understood, modified, debugged, and maintained.

Consider:
- Code clarity and organization.
- Appropriate separation of responsibilities.
- Dependency management.
- Consistency with established conventions.
- Ease of debugging and modification.
- Appropriate documentation.
- Long-term maintenance implications.

### 3.5 Simplicity

Assess whether the solution is unnecessarily complicated and whether its complexity is justified by actual requirements.

Consider:
- Unnecessary abstractions.
- Overengineering.
- Duplicated logic.
- Unnecessary dependencies.
- Excessive indirection.
- Unjustified architectural complexity.
- Simpler alternatives.

### 3.6 Performance and Efficiency

Assess whether the implementation introduces unacceptable performance or resource-efficiency problems.

Consider:
- Computational complexity.
- Memory usage.
- CPU and I/O consumption.
- Latency and throughput where relevant.
- Resource leaks.
- Scalability implications.
- Performance regressions.

### 3.7 Consistency

Assess whether the implementation remains consistent with the wider system and its established conventions.

Consider:
- Architectural consistency.
- API and interface conventions.
- Data models and formats.
- Error-handling patterns.
- Naming and organizational conventions.
- Behavior across components.
- Compatibility with existing functionality.

### 3.8 Testability

Assess whether the implementation can be adequately verified and whether its behavior is sufficiently observable and testable.

Consider:
- Appropriate test coverage.
- Test quality and reliability.
- Clear verification boundaries.
- Reproducibility of relevant behavior.
- Testability of failure conditions.
- Observability and diagnostic capabilities.
- Whether important behavior can be independently verified.

## 4. Assessment Depth

Every quality dimension must be assessed, but the depth of assessment should be proportionate to the task and its risks.

The framework distinguishes three practical assessment levels.

### 4.1 Baseline Assessment

Every quality dimension receives an explicit baseline assessment.

This establishes whether there are meaningful concerns, potential impacts, or reasons for further investigation.

A conclusion that no meaningful impact is expected is still an assessment and must not be based solely on an assumption that a dimension is irrelevant.

### 4.2 Focused Assessment

A dimension receives additional investigation or verification when there are plausible risks, relevant interactions, or potential quality implications.

This may involve targeted analysis, additional tests, code inspection, or other appropriate verification methods.

### 4.3 Deep Assessment

A dimension receives extensive investigation and verification when the task's risk, complexity, novelty, or potential impact warrants it.

This may include:
- Additional automated testing.
- Manual testing and realistic execution scenarios.
- Static and dynamic analysis.
- Security analysis.
- Performance measurements.
- Stress and failure testing.
- Independent technical review.
- Other specialized verification methods.

The assessment level must be justified by the task's characteristics and available evidence.

## 5. Assessment of the Wider System

Quality assessments must consider potential effects on the wider system, not only the components directly modified by the task.

Changes can introduce regressions or unexpected behavior in areas that appear unrelated to the implementation.

Therefore:
- Assess potential interactions with existing components and functionality.
- Consider indirect effects and dependencies.
- Look for unexpected regressions.
- Do not assume that apparently unrelated functionality is unaffected.
- Use appropriate regression and integration verification.

The depth of wider-system assessment should reflect the potential impact and risk of the change.

## 6. Verification Evidence

Quality assessments must be supported by meaningful evidence.

The appropriate evidence depends on the quality dimension and the nature of the task.

Possible evidence includes:
- Automated tests.
- Regression and integration tests.
- Manual testing.
- Realistic execution scenarios.
- Code inspection.
- Static analysis.
- Dynamic analysis.
- Security analysis.
- Performance measurements.
- Documentation and interface validation.
- Independent technical review.

Executing a verification tool does not automatically establish that a quality requirement has been satisfied.

For example:
- Passing tests does not prove complete correctness.
- Running a security scanner does not establish that the system is secure.
- Passing static analysis does not establish maintainability.
- Receiving an AI-generated review does not constitute independent verification.

The evidence must actually support the conclusion being made.

Verification must be sufficiently independent of the implementation. The implementer or implementing agent cannot be the sole source of evidence for the correctness of its own work.

## 7. Defect Classification

Identified defects should be classified using three severity levels.

### 7.1 Critical

Major defects with potentially severe consequences for the software or its users.

Examples may include:
- Serious correctness failures.
- Significant security weaknesses.
- Data integrity problems.
- Major failures of essential functionality.
- Other defects with substantial consequences.

Critical defects generally warrant blocking acceptance and require particular scrutiny.

### 7.2 Medium

Defects that impair functionality or quality but have less severe consequences than critical defects.

Examples may include:
- Limited functional failures.
- Significant edge-case problems.
- Noticeable reliability issues.
- Maintainability problems with meaningful future consequences.
- Performance degradation that affects relevant usage.

Medium defects require contextual evaluation to determine their disposition.

### 7.3 Low

Minor defects with limited impact and relatively little importance.

Examples may include:
- Minor inconsistencies.
- Small usability issues.
- Cosmetic problems.
- Minor maintainability concerns.

Low defects are generally non-blocking and can often be deferred.

Severity is a guideline for evaluating impact. It does not automatically determine whether a defect blocks acceptance.

## 8. Defect Disposition

Every identified defect must receive an explicit disposition.

Possible dispositions include:
- Resolve before acceptance.
- Accept as a non-blocking defect.
- Defer for future work.
- Escalate for further investigation or decision.

### 8.1 Blocking and Non-Blocking Defects

Whether a defect blocks acceptance depends on its actual impact and context.

Consider:
- Its relationship to the task's requirements and acceptance criteria.
- Its effect on the wider system.
- Its severity and potential consequences.
- Security, reliability, and data-integrity implications.
- The risks of leaving it unresolved.
- Whether accepting it is a reasonable engineering decision.

Critical defects generally block acceptance, medium defects may or may not block, and low defects are generally non-blocking.

These are guidelines rather than automatic rules. Engineering judgment determines the actual disposition.

### 8.2 Human Decision-Making

Defects related to the actual task must be evaluated and dispositioned by the responsible engineer.

AI may investigate defects, assess their impact, and recommend a disposition, but must not independently decide to accept task-related defects.

AI may classify, defer, and document clearly non-blocking defects outside the task's scope when this falls within its delegated authority.

Uncertain, potentially significant, or consequential defects must be escalated to the engineer.

### 8.3 Hard Quality Requirements

A defect that violates a hard quality requirement cannot be made acceptable simply by classifying it as out of scope or non-blocking.

Such defects require explicit engineering attention and must be resolved or otherwise handled according to the framework's governing requirements.

## 9. Known Limitations and Deferred Work

Non-blocking defects and known limitations that remain after a task must be documented appropriately.

Documentation should include:
- Description of the issue.
- Its known impact and severity.
- Why it does not block the current task.
- Its disposition.
- Relevant risks or limitations.
- Follow-up work, if appropriate.

Deferring an issue must not make it disappear from consideration.

The responsible engineer must be able to understand which limitations remain and what consequences they may have.

## 10. Quality Gate Evaluation

Before a task can be accepted:

1. Every quality dimension must have received an explicit assessment.
2. The assessment depth must be appropriate for the task and its risks.
3. Relevant verification must have been performed.
4. The available evidence must support the assessment conclusions.
5. The wider system must have been considered for unintended consequences.
6. Identified defects must have received appropriate dispositions.
7. Remaining limitations and deferred work must be documented where relevant.
8. The complete change must have undergone critical review.

A quality gate is not passed merely because a checklist was completed. Its underlying quality requirement must actually be satisfied.

## 11. Final Acceptance

Passing the quality gates establishes that sufficient evidence exists to support acceptance.

It does not itself constitute acceptance.

The responsible human engineer must explicitly decide whether to accept or reject the result.

The engineer retains responsibility for:
- Evaluating the quality assessments and supporting evidence.
- Reviewing identified defects and their dispositions.
- Understanding known limitations and remaining risks.
- Deciding whether the result satisfies the task's requirements.
- Accepting or rejecting the completed work.

No AI agent, automated test suite, or verification tool can independently make the final acceptance decision.

## 12. Project-Specific Requirements

Projects may define additional quality requirements, verification procedures, and acceptance gates.

Project-specific requirements may strengthen the requirements of this framework but must not silently weaken or bypass its fundamental quality standards.

Additional requirements should be documented in the relevant project documentation.

## 13. Guiding Principle

> Assess every quality dimension. Verify with evidence. Consider the wider system. Treat severity as guidance, not an automatic decision. Resolve or explicitly disposition defects. Accept only through deliberate human judgment.
