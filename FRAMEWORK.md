# Engineering Framework
 
**Version:** 0.2 (draft, rebuilt from eight principles)
**Date:** 2026-12-21
**Applies to:** every project, language and task. There are no tiers by "how much I care about this project".
 
This file is the source of truth. `AGENTS.md` is the short operational distillation for agents. If they conflict, this file wins and `AGENTS.md` has a bug.
 
## 1. Purpose and priority
 
The goal is to ship the highest-quality software possible and to keep growing as an engineer, with AI agents working inside the same rules as everything else.
 
1. **Quality is the objective.**
2. **Understanding is a condition of acceptance, not a competing goal.** The engineer cannot responsibly review what they do not understand, so code that is not understood is not accepted.
3. **Speed never justifies skipping a gate.** A bypass is allowed only through the logged mechanism in R8.3.
 
## 2. How to read this document
 
Every rule has an ID. Each carries an evidence tag so you can see what is tested and what is judgment:
 
- **research**: supported by a study that was read, with limits listed in section 10.
- **practitioner**: practiced and described by experienced engineers. No controlled evidence.
- **design**: a choice made for this framework. Untested.
 
Nothing here has been tested as a whole system.
 
## 3. Roles
 
- **Engineer**: owns design, core code, the oracle, every acceptance decision, and every rule.
- **Agent** (any tool): executes delegated tasks inside a frozen contract, on a branch. Never accepts its own work.
- **Gates**: git hooks and CI that enforce what can be checked mechanically. Hooks and CI call the same scripts.
- **Harness repo**: shared, versioned, generic gates and their config. Projects pin a version, read-only.
 
## 4. Principles and rules
 
### P1. The engineer owns the spec and the oracle
 
The implementer never grades its own work.
 
- **R1.1** Before any delegation, a short prose spec exists: intended behavior and invariants. `[practitioner]`
- **R1.2** The oracle (acceptance checks at behavior and invariant level, through the public contract) is written or approved by the engineer before any agent implements. AI may draft tests; the engineer reviews every assertion. `[research, practitioner]`
- **R1.3** Oracle files are protected. Agents cannot edit or delete them, and CI flags any change to them on agent branches. `[practitioner, design]`
- **R1.4** A mutation check validates the oracle before merge. Measure-only until a baseline exists, then it ratchets. `[design]`
- **R1.5** Exploration has no test requirement. Spikes are never merged (R7.4). `[design]`
 
### P2. Core work stays with the engineer; delegation follows criteria
 
- **R2.1** Core paths are declared per project in `CORE_PATHS`. Core code is written by hand. Agents may review and test it, never author it. `[practitioner]`
- **R2.2** A task is delegable only if all hold: scoped, closed-loop verifiable by the oracle, low blast radius, contract frozen, not core. `[practitioner]`
- **R2.3** Any of these triggers puts a change in the Core tier: a declared core path, a wire format or public contract, concurrency primitives, `unsafe` or FFI, security-relevant code, persistence formats, a new dependency. `[design]`
- **R2.4** Human-exclusive decisions: significant architecture or design changes, public interfaces, invariants and guarantees, security or reliability properties, requirements and acceptance criteria. Agents may investigate, recommend and challenge, never decide. `[design]`
 
### P3. Calibrate before delegating a category, and keep a record
 
- **R3.1** Before first delegating a task category, do 3 to 5 examples by hand, have the agent redo them blind, compare, and log the result in the calibration log (category, date, agent and model, outcome, notes). `[practitioner]`
- **R3.2** Recalibrate when the model, agent or tools change, or after repeated failures in that category. `[practitioner]`
- **R3.3** Calibration informs delegation. It never replaces verification. `[practitioner]`
 
### P4. Everything AI wrote is reviewed, and understanding is demonstrated
 
The review gate applies to everything AI wrote or substantially changed. Human-written code skips the explain-back but not the oracle, the ratchets, or the hard criteria in section 6.
 
- **R4.1** Nothing AI-written reaches main without passing the review gate. `[practitioner]`
- **R4.2** Gate evidence depends on the tier (section 5). The engineer must produce something. Recognizing an explanation is not evidence. `[research (one small study), design]`
- **R4.3** AI may quiz the engineer and draft explainers. It cannot grade the engineer into acceptance. `[design]`
- **R4.4** Size limit per gate: see parameters (section 7). Larger changes are split. `[research (old, vendor-published, human peer review)]`
- **R4.5** Review pace is recorded. A review faster than the flag rate is marked in the log. It is a flag, not a block. Sessions longer than the soft limit are discouraged. `[research (same caveats)]`
 
### P5. Learning mode for unfamiliar technology and for debugging
 
- **R5.1** For unfamiliar technology, AI is used for conceptual questions and explanations only. No generated code for it until the engineer can write a minimal working version unaided. After that it becomes delegable only through R3.1. `[research (one small study)]`
- **R5.2** Debugging: the engineer forms and tests their own hypotheses first. An agent may implement a fix only once there is a failing reproduction and a stated cause. `[research (one small study), practitioner]`
 
### P6. Every worthwhile agent mistake becomes a rule or a tool
 
- **R6.1** Mistakes worth preventing are logged as incidents: a concrete failing example. `[practitioner]`
- **R6.2** Rule path: the agent or the engineer may propose a rule in the harness repo by pull request. The PR contains the incident, the check, meta-tests (it fails on a seeded violation and passes on clean code) and a changelog entry. The engineer approves every rule. Agents never merge. No incident, no rule. `[practitioner, design]`
- **R6.3** Prefer computational checks (tests, linters, structural checks, hooks) over prose instructions. Each prose rule in `AGENTS.md` links to its incident. `[practitioner]`
- **R6.4** Generic rules live in the harness repo. Project-specific rules live in the project repo. Projects pin a harness version, and upgrading the pin is an explicit engineer action. `[design]`
- **R6.5** Harness and agent-instruction files are code. They are reviewed as Core tier and treated as an injection target. `[design]`
- **R6.6** Agents cannot change the gates that apply to their own task. `[design]`
 
### P7. Pace follows review capacity
 
- **R7.1** One agent at a time. `[practitioner]`
- **R7.2** One unaccepted agent branch. No new agent task starts until the previous one is accepted or rejected. `[practitioner, design]`
- **R7.3** One component in the stabilize phase at a time. `[design]`
- **R7.4** Spikes are never merged or built on. They are promoted through the full gate or deleted. Drift from main is reported. `[design]`
 
### P8. Transparency and measurement
 
- **R8.1** AI contributions are annotated with `@ai-generated` (date, model, reviewer). The reviewer field is filled only after the review gate passes. CI fails on an AI block with no reviewer. `[design]`
- **R8.2** A metrics log records, per accepted change: changed lines, tier, review minutes (timestamped by tooling, not typed), defects found in review, later fixes or reverts, and gate failures. `[research (self-assessment is unreliable), design]`
- **R8.3** All parameters live in one versioned config in the harness repo. They change only through a rule PR with data attached. A bypass is engineer-only, leaves a visible marker in the gate record with a reason, is counted in the log, and the bypassed change passes the full gate before anything builds on it. `[design]`
 
## 5. Phases and tiers
 
### Phases
 
1. **Explore.** The engineer builds, mostly by hand, with no test requirement. AI may brainstorm, research, review the engineer's work, and write throwaway spikes. The engineer keeps a few lines of prose on intended behavior and invariants. Exit: the engineer declares a component done.
2. **Stabilize.** One component at a time. State the narrow public contract. Write or approve the oracle (properties, boundary and integration tests). Optionally run an adversarial pass in a separate agent session to hunt for counterexamples, and review its findings. Run the mutation check. Pass the review gate for the tier. Merge.
3. **Frozen.** Changes within the contract may be delegated (R2.2), with the oracle read-only to the agent. Changing the contract reopens explore, by hand.
 
The unit of merge is a component with a narrow public contract, not a whole feature. A feature that cannot be split that way is a design signal. `[design]`
 
### Tiers
 
Tier assignment is mechanical:
 
- Any trigger from R2.3 means **Core**.
- Otherwise, if the change is mechanical and reversible, fully covered by the existing oracle, and within the Light line limit, it is **Light**.
- Everything else is **Standard**.
- Unknown paths default to Standard, never Light.
 
Gate evidence:
 
| Tier | Evidence required |
|---|---|
| Light | Read the diff. One-line written summary. |
| Standard | Written explain-back before reading the agent's summary (what it does, why this design, which invariants it relies on, how it can fail). Predict which checks pass or fail, then run them. |
| Core | Standard, plus the invariants listed explicitly, a break-it (name a fault or mutation that would make the code wrong and which check catches it), and a modification test (make a small non-trivial change by hand without AI). |
 
## 6. Hard acceptance criteria
 
All of these must hold. None can be traded for strength elsewhere.
 
- **H1** The oracle passes, and the mutation check meets its current bar (once a bar exists; until then the result is recorded).
- **H2** No known unresolved Critical defect (correctness, security, data integrity) in the changed code.
- **H3** The ratchets (complexity, lint and warnings) are not worse than baseline.
- **H4** The gate record is complete for the tier, with the reviewer field filled.
- **H5** Every AI-written block carries its provenance annotation.
 
Passing the gates is necessary but not sufficient. Final acceptance is an explicit decision by the engineer. No agent, test suite or tool can make it.
 
Defects: every known defect in changed code gets a disposition from the engineer (fix, accept with a recorded reason, or defer with a record). Critical defects block. Agents may not accept or defer task-related defects. They may log clearly out-of-scope ones, which the engineer sees at acceptance. `[design]`
 
## 7. Parameters
 
These are placeholders unless noted. They live in the harness config and change only per R8.3.
 
| Parameter | Value | Note |
|---|---|---|
| Max changed lines per gate, Standard | 400 | Cisco/SmartBear peer-review data. Old, vendor-published, human-written code. |
| Max changed lines per gate, Core | 200 | Design choice. Explain-back is slower than reading. |
| Max changed lines, Light | 100 | Placeholder. Not previously agreed. |
| Review pace flag | about 500 lines/hour | Flag only. Recorded in the log. |
| Soft session limit | 60 minutes | Guidance only. |
| Agents at once | 1 | |
| Unaccepted agent branches | 1 | |
| Components in stabilize | 1 | |
| Open rule PRs | 2 | |
| Complexity, lint, warnings | Ratchet against baseline | No absolute number. Tightening allowed, loosening not. |
| Mutation score | Measure only, then ratchet | No number until a baseline exists. |
| Drift from main | Reported | No threshold set yet. |
 
## 8. What is mechanical and what is honor system
 
**Mechanical (enforced by hooks, CI and scripts):** protected paths, annotation check, gate record present, size limits, ratchets, pinned harness version, work-in-progress caps, timestamped review sessions.
 
**Honor system (nothing can verify these):**
 
- Whether the engineer actually understood. Tooling can only confirm that the artifact exists.
- Declaring a component done.
- Deciding which paths are core. A wrong list weakens R2.1, which is why unknown paths default to Standard.
 
## 9. Artifacts
 
| Artifact | Where | Purpose |
|---|---|---|
| `FRAMEWORK.md` | harness repo | This file |
| `AGENTS.md` | each project | Agent-facing rules |
| `CORE_PATHS` | each project | Declared core paths |
| Harness config | harness repo | All parameters |
| Task spec | per task | Objective, scope (files allowed), frozen contract, oracle location, permissions, reporting |
| Gate record | per merge | Tier, evidence, review minutes, reviewer, bypass marker |
| Calibration log | harness repo or project | R3 results |
| Incident log | harness repo | R6.1 incidents |
| Metrics log | harness repo or project | R8.2 data |
 
## 10. Evidence notes and known gaps
 
- **Skill-formation study** (Shen and Tamkin): 52 developers, about one hour, a chat assistant, learning a new library, authors affiliated with Anthropic. AI users scored lower, and how they used the AI mattered. Hand-typing AI code versus pasting made no difference. Supports R4.2 and P5. Agentic tools were not studied.
- **METR randomized trial**: experienced developers misjudged their own speed. Supports measuring (R8.2). A 2026 follow-up was inconclusive on the size of any effect.
- **Observational studies of AI-assisted repositories**: persistent increases in static-analysis warnings and complexity. Repositories with committed AI configuration saw smaller complexity increases. Observational only. Supports ratchets and P6.
- **SWE-bench studies**: patches that pass the original tests can still be wrong. Supports R1.2.
- **Cisco/SmartBear review data**: vendor-published and old, about human peer review. Supports R4.4 and R4.5 only loosely.
- **Practitioners**: Hashimoto (calibration, the mistake-to-rule loop, one agent), antirez (spec by hand, read the code), Litt (core work by hand, comprehension tools), Zechner (hand-write architecture, limit output to review capacity), Willison (red/green TDD, unreviewed code as an anti-pattern), Böckeler (guides and sensors). Böckeler's point also applies here: a harness cannot prove that anyone understood anything. OpenAI's harness report describes an experiment with no hand-written code, which is the opposite goal. Only its mechanical-enforcement ideas are used.
- **Known gaps:** prompt-injection hardening beyond R6.5, dependency supply-chain risk, and licensing and provenance of generated code have not been researched. Tier thresholds are placeholders.
 
## Changelog
 
- 0.2 (2026-12-21): Rebuilt from eight principles. Replaces the seven-file v0.1 set.
