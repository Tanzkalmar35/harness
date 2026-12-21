# Harness
 
Mechanical gates and review tooling for `docs/FRAMEWORK.md` (v0.2). One bash script, `bin/gate`, reads git state and files only, so it works for any language. Git hooks and CI call the same script. Language-specific checks (lint, complexity, mutation score) come from per-project ratchets.
 
## Layout
 
| Path | Purpose |
|---|---|
| `bin/gate` | All checks and commands |
| `harness.conf` | Every parameter (FRAMEWORK section 7). Change only through a rule PR (R8.3) |
| `docs/FRAMEWORK.md` | Canonical rules |
| `templates/` | `AGENTS.md`, `CORE_PATHS`, `ORACLE_PATHS`, gate record, ratchet and project config examples, CI workflow |
| `tests/run.sh` | Meta-tests: each check fails on a seeded violation and passes on clean input (R6.2) |
 
## Set up a project
 
Do this on a human branch. Most of these paths are protected from agents.
 
```
git submodule add <this-repo-url> .harness/core        # pinned; upgrading is an explicit commit (R6.4)
cp .harness/core/templates/{AGENTS.md,CORE_PATHS,ORACLE_PATHS} .
mkdir -p .harness/ratchets.d                            # add <name>.conf files, see templates/ratchet.conf.example
.harness/core/bin/gate ratchet --init                   # record baselines, commit them
.harness/core/bin/gate install-hooks                    # pre-push runs `gate check`
mkdir -p .github/workflows && cp .harness/core/templates/ci-github-actions.yml .github/workflows/gate.yml
```
 
Optional: `.harness/project.conf` (see `templates/project.conf.example`) can override only `CORE_MANIFESTS`, `CORE_TRIGGER_REGEX`, `SIZE_EXCLUDE`, `NONCODE_GLOBS`, `BASE_REF`. Projects can strengthen the triggers but cannot loosen the limits.
 
## Workflow
 
```
gate agent-start <name>     # worktree on agent/<name>; refused while another agent branch is unaccepted (R7.2)
                            # agent works; it cannot touch oracle, core, gate or CI paths (R1.3, R2.1, R6.6)
gate check                  # lenient; also runs on pre-push
gate start                  # you: open a review session, creates .harness/gates/<branch>.md (R7.3)
                            # write the Explain-back FIRST, then read the agent's summary; fill the tier's sections
gate done --defects N       # timestamps the session, records pace and metrics (R4.5, R8.2)
                            # set reviewer: in the record and reviewer= in the annotations; commit; open the PR
gate check --strict         # CI: record complete, reviewer filled, annotations complete, ratchets not worse
gate ratchet --update       # human only: tighten baselines (never loosens without --force)
gate status                 # unaccepted agent branches, drift from main, open sessions (R7.4)
gate audit                  # every @ai-generated annotation has a reviewer
```
 
Annotation format: `@ai-generated date=YYYY-MM-DD model=<name> reviewer=<name>` on one line, in a comment. Branch convention: agent branches start with `agent/`.
 
## What each rule maps to
 
| Rule | Enforced by |
|---|---|
| R1.3, R2.1, R6.6 | `check`: agent branches may not change oracle, core, gate, CI or harness paths |
| R2.3 | `tier`: core paths, dependency manifests, trigger regex. A lower declared tier is refused |
| R4.2 | `check --strict`: tier-specific record sections must exist and contain no TODO |
| R4.4 | `check`: changed-line limit per tier |
| R4.5, R8.2 | `start` / `done`: tooling timestamps, pace flag, `metrics.csv` |
| R7.2, R7.3 | `agent-start`, `start`: caps from `harness.conf` |
| R7.4 | `status`: drift reported, no threshold |
| R8.1 | `check`, `audit`: annotation format, reviewer, per-file on agent branches |
| H3 | ratchets in `check` |
 
## Known limits
 
These are not enforced, and some cannot be:
 
- **The gate record can be forged** by anyone who can run `gate` or edit files, including an agent with shell access. Requiring signed commits for `.harness/gates/**` would close this. It is not implemented.
- **Understanding is not verified.** The record proves the explain-back text exists. The order (explain-back before reading the agent's summary) is honor system.
- **Unannotated AI code on a human branch goes undetected.** On agent branches the annotation is enforced per file, which is coarse: one annotation per changed file.
- **Unaccepted-branch detection uses git ancestry.** After a squash or rebase merge, delete the agent branch (`gate agent-drop`) or it keeps counting.
- **Core triggers are regex and path based.** They are noisy (for example `unsafe` in a comment) and language specific. Wrong `CORE_PATHS` weakens R2.1. Unknown paths default to Standard.
- **Ratchet commands are arbitrary shell** stored in the repo. They are protected from agents, but CI executes them.
- **The open-rule-PR cap (R6.2) is not enforced.** Counting PRs needs the git host's API.
- **Platform:** tested on Linux with bash 5.2 and git 2.43. Needs bash 4+ and git 2.31+. macOS is untested.
 
## Tests
 
`tests/run.sh` builds throwaway repos and checks each rule fails on a seeded violation. 54 checks pass. Not yet tested: a real `git push` firing the hook (the sandbox ignores hooks; the hook script was run directly), the GitHub Actions template, or any real project.
