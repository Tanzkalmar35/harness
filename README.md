# Quality-First Engineering Framework

**Version:** 0.1  
**Status:** Initial working draft

## Purpose

This framework defines a consistent, quality-first approach to software engineering, including the use of artificial intelligence and autonomous agents.

Its purpose is to maximize software quality throughout the entire software lifecycle while preserving human engineering ownership and independent engineering capability.

The framework is designed to be project-independent. It establishes common engineering principles and practices that can be applied across different programming languages, technologies, architectures and software projects.

## Core philosophy

AI should amplify engineering capabilities, not replace engineering judgment or responsibility.

The objective is not to maximize AI usage, minimize human involvement or optimize development speed. The objective is to produce the highest-quality software possible.

AI, conventional tools and human engineering should be used wherever they provide the greatest advantage for the task at hand.

The human engineer remains ultimately responsible for the resulting software.

## Objectives

The framework has two objectives, in order of priority:

1. **Software quality:** Maximize the quality of the software throughout its lifecycle.
2. **Engineering capability:** Preserve and develop the engineer's ability to perform engineering work independently, without relying on AI.

Software quality takes priority. Engineering capability remains an important secondary objective, but the framework is not intended to become a training curriculum or impose artificial restrictions on AI usage.

## Structure

The framework is organized into several documents:

| Document | Purpose |
|---|---|
| `README.md` | Overview, purpose and framework structure |
| `PRINCIPLES.md` | Fundamental engineering principles |
| `WORKFLOW.md` | Standard engineering workflow |
| `AI_POLICY.md` | AI usage, delegation and autonomy |
| `QUALITY_GATES.md` | Quality requirements and acceptance criteria |
| `TASK_TEMPLATE.md` | Standard engineering task definition |
| `REVIEW_CHECKLIST.md` | Consistent review procedure |

Additional documents, templates and automation may be introduced as the framework evolves.

## Standard engineering workflow

Every engineering task follows the same fundamental sequence:

1. **Understand** — Establish the problem, requirements, expected behavior and constraints.
2. **Investigate** — Research relevant information and understand the existing system.
3. **Design** — Define the solution, acceptance criteria and relevant trade-offs. Obtain human approval for significant design decisions.
4. **Implement** — Execute the approved solution using the most appropriate combination of human engineering, AI and conventional tools.
5. **Verify** — Establish evidence that the implementation satisfies its requirements and quality criteria.
6. **Review** — Examine the resulting changes, their implementation, design and broader consequences.
7. **Record** — Document relevant decisions, update project knowledge and capture lessons.

The fundamental sequence is consistent across tasks. The depth of work within individual stages may vary where appropriate.

## Project independence

This repository contains the canonical framework.

Individual projects may introduce additional requirements, conventions and quality standards. These may strengthen the framework's requirements but should not silently weaken its fundamental principles.

Project-specific instructions should remain separate from the canonical framework.

## Evolution

This framework is expected to evolve through practical application.

Changes should be deliberate and based on experience, identified weaknesses, new evidence and improvements in engineering practices or tools.

The framework should favor explicit, deterministic rules over vague recommendations wherever doing so does not introduce unnecessary negative effects.

The goal is not to create the largest possible set of rules. The goal is to establish a reliable engineering process that consistently produces excellent software.

## Guiding principle

**Quality first. Human ownership always. AI wherever it provides a genuine advantage.**
