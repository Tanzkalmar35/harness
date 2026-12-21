#!/usr/bin/env bash
# Meta-tests for bin/gate (FRAMEWORK R6.2): each check must fail on a seeded
# violation and pass on clean input. Run: tests/run.sh
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
GATE="$ROOT/bin/gate"
PASS=0; FAILN=0
TMPBASE="$(mktemp -d)"
trap 'rm -rf "$TMPBASE"' EXIT
T=""

report() { # report <ok:0|1> <name> <detail>
  if [ "$1" -eq 1 ]; then PASS=$((PASS + 1)); printf 'ok   %s\n' "$2"
  else FAILN=$((FAILN + 1)); printf 'FAIL %s\n%s\n' "$2" "$3"; fi
}
expect() { # expect <pass|fail> <name> <cmd...>
  local want="$1" name="$2"; shift 2
  local out rc ok=0; out="$("$@" 2>&1)"; rc=$?
  if [ "$want" = pass ] && [ "$rc" -eq 0 ]; then ok=1; fi
  if [ "$want" = fail ] && [ "$rc" -ne 0 ]; then ok=1; fi
  report "$ok" "$name" "wanted $want, got exit $rc
$out"
}
expect_out() { # expect_out <pass|fail> <name> <regex> <cmd...>
  local want="$1" name="$2" re="$3"; shift 3
  local out rc ok=1; out="$("$@" 2>&1)"; rc=$?
  if [ "$want" = pass ] && [ "$rc" -ne 0 ]; then ok=0; fi
  if [ "$want" = fail ] && [ "$rc" -eq 0 ]; then ok=0; fi
  grep -qE "$re" <<<"$out" || ok=0
  report "$ok" "$name" "wanted $want with /$re/, got exit $rc
$out"
}

ann() { printf '// @ai-generated date=2026-12-21 model=test reviewer=%s\n' "${1:-}"; }
lines() { seq 1 "$1" | sed 's/^/line /'; }
commit() { git add -A; git commit -qm "${1:-c}"; }

setup() {
  T="$TMPBASE/repo-$RANDOM$RANDOM"; mkdir -p "$T"; cd "$T"
  git init -q -b main; git config user.email t@t; git config user.name t
  mkdir -p src/core tests
  echo 'fn main(){}' > src/main.rs
  echo 'engine' > src/core/engine.rs
  echo 'oracle' > tests/oracle_test.rs
  echo 'src/core/' > CORE_PATHS
  echo 'tests/oracle_test.rs' > ORACLE_PATHS
  git add -A; git commit -qm init
}
agent_branch() { git switch -qc "agent/$1"; }
fill_record() { sed -i -e '/a fault or mutation/!s/^TODO.*/Filled in./' -e 's/^reviewer: TODO/reviewer: tester/' "$1"; }

echo "--- paths (R1.3, R2.1, R6.6)"
setup; git switch -qc feature/h; echo x >> src/main.rs; commit
expect pass "human branch without AI content passes strict" "$GATE" check --strict
setup; agent_branch p; { ann; echo code; } > src/a.rs; commit
expect pass "clean agent branch passes (lenient)" "$GATE" check
setup; agent_branch p; echo y >> tests/oracle_test.rs; { ann; echo code; } > src/a.rs; commit
expect_out fail "agent edits an oracle file" "protected path" "$GATE" check
setup; agent_branch p; echo y >> src/core/engine.rs; { ann; echo code; } > src/a.rs; commit
expect_out fail "agent edits a core file" "core path" "$GATE" check
setup; agent_branch p; echo '# x' >> CORE_PATHS; { ann; echo code; } > src/a.rs; commit
expect_out fail "agent edits CORE_PATHS itself" "protected path" "$GATE" check
setup; agent_branch p; mkdir -p .harness/ratchets.d; echo 1 > .harness/ratchets.d/w.baseline; { ann; echo code; } > src/a.rs; commit
expect_out fail "agent edits a ratchet baseline" "protected path" "$GATE" check
setup; agent_branch p; mkdir -p .github/workflows; echo x > .github/workflows/g.yml; { ann; echo code; } > src/a.rs; commit
expect_out fail "agent edits CI config" "protected path" "$GATE" check
setup; agent_branch p; mkdir -p .harness/gates; echo x > .harness/gates/agent-p.md; { ann; echo code; } > src/a.rs; commit
expect pass "gate records are exempt from protection" "$GATE" check
setup; git rm -q CORE_PATHS; commit; agent_branch p; { ann; echo code; } > src/a.rs; commit
expect_out fail "missing CORE_PATHS on an agent branch" "CORE_PATHS is missing" "$GATE" check

echo "--- annotations (R8.1)"
setup; agent_branch a; echo code > src/a.rs; commit
expect_out fail "agent file without annotation" "without an @ai-generated" "$GATE" check
setup; agent_branch a; { echo '// @ai-generated model=x reviewer=r'; echo code; } > src/a.rs; commit
expect_out fail "annotation missing date" "missing date" "$GATE" check
setup; agent_branch a; { echo '// @ai-generated date=2026-12-21 reviewer=r'; echo code; } > src/a.rs; commit
expect_out fail "annotation missing model" "missing model" "$GATE" check
setup; agent_branch a; { ann; echo code; } > src/a.rs; commit
expect pass "empty reviewer passes in lenient mode" "$GATE" check
expect_out fail "empty reviewer fails in strict mode" "no reviewer" "$GATE" check --strict
setup; git switch -qc feature/h; { ann; echo code; } > src/a.rs; commit
expect_out fail "AI lines on a human branch require the gate" "gate record" "$GATE" check --strict

echo "--- tier and size (R2.3, R4.4)"
setup; agent_branch s; { ann; lines 449; } > src/big.rs; commit
expect_out fail "450 lines exceeds the standard limit" "exceeds the standard limit" "$GATE" check
setup; agent_branch s; { ann; lines 299; } > src/mid.rs; commit
expect pass "300 lines is within the standard limit" "$GATE" check
setup; git switch -qc feature/c; { ann; lines 250; } >> src/core/engine.rs; commit
expect_out fail "250 lines in a core path exceeds the core limit" "exceeds the core limit" "$GATE" check
setup; git switch -qc feature/u; echo 'unsafe { }' >> src/main.rs; commit
expect_out pass "unsafe is a mechanical core trigger" "minimum tier: core" "$GATE" tier
setup; git switch -qc feature/d; echo '[package]' > Cargo.toml; commit
expect_out pass "a dependency manifest is a core trigger" "minimum tier: core" "$GATE" tier
setup; git switch -qc feature/n; echo x >> src/main.rs; commit
expect_out pass "ordinary change has no mechanical trigger" "minimum tier: none" "$GATE" tier
setup; agent_branch l; { ann; lines 150; } > src/l.rs; commit
expect fail "light tier refuses more than 100 lines" "$GATE" start --tier light
setup; agent_branch l; { ann; echo 'unsafe { }'; } > src/l.rs; commit
expect fail "core trigger refuses a lower declared tier" "$GATE" start --tier standard

echo "--- gate record and review timer (H4, R4.5, R7.3, R8.2)"
setup; agent_branch f; { ann tester; lines 20; } > src/f.rs; commit
expect_out fail "strict: missing record" "missing" "$GATE" check --strict
HARNESS_NOW=1000 "$GATE" start >/dev/null
expect_out fail "strict: TODO left in the record" "TODO|incomplete" "$GATE" check --strict
fill_record .harness/gates/agent-f.md
HARNESS_NOW=1600 "$GATE" done --defects 1 >/dev/null
commit
expect pass "strict: complete record passes" "$GATE" check --strict
sed -i 's/^review_minutes: .*/review_minutes: 1/' .harness/gates/agent-f.md; commit
expect_out fail "strict: hand-edited minutes are caught" "does not match" "$GATE" check --strict

setup; agent_branch g; { ann tester; lines 120; } > src/g.rs; commit
HARNESS_NOW=2000 "$GATE" start >/dev/null; fill_record .harness/gates/agent-g.md
out="$(HARNESS_NOW=2060 "$GATE" done)"; commit
grep -q 'FLAG' <<<"$out" && report 1 "pace above 500 lines/hour is flagged" "" || report 0 "pace above 500 lines/hour is flagged" "$out"
grep -q '^pace_flag: true' .harness/gates/agent-g.md && report 1 "flag is written to the record" "" || report 0 "flag is written to the record" "$(cat .harness/gates/agent-g.md)"
grep -q 'agent/g,standard' .harness/metrics.csv && report 1 "metrics log row appended" "" || report 0 "metrics log row appended" "$(cat .harness/metrics.csv 2>&1)"
expect pass "a flagged pace does not block" "$GATE" check --strict

setup; agent_branch a; { ann tester; lines 5; } > src/a.rs; commit
HARNESS_NOW=1000 "$GATE" start >/dev/null
git switch -q main; git switch -qc agent/b; { ann tester; lines 5; } > src/b.rs; commit
expect_out fail "second open review session is refused" "R7.3" "$GATE" start

setup; git switch -qc feature/c; { ann tester; lines 50; } >> src/core/engine.rs; commit
HARNESS_NOW=1000 "$GATE" start >/dev/null
expect_out pass "core tier is assigned mechanically" "tier: core" cat .harness/gates/feature-c.md
sed -i -e '/a fault or mutation/!s/^TODO.*/Filled in./' -e 's/^reviewer: TODO/reviewer: tester/' .harness/gates/feature-c.md
HARNESS_NOW=2000 "$GATE" done >/dev/null; commit
expect_out fail "core tier needs the Break-it section" "Break-it" "$GATE" check --strict
sed -i 's/^TODO.*/Filled in./' .harness/gates/feature-c.md; commit
expect pass "core tier passes with every section filled" "$GATE" check --strict

echo "--- ratchets (H3)"
setup; mkdir -p .harness/ratchets.d; echo 'CMD="cat warnings.txt"' > .harness/ratchets.d/warn.conf; echo 5 > warnings.txt; commit
expect_out fail "ratchet without a baseline fails" "no baseline" "$GATE" check
"$GATE" ratchet --init >/dev/null; commit
expect pass "ratchet at baseline passes" "$GATE" check
echo 6 > warnings.txt
expect_out fail "ratchet that got worse fails" "got worse" "$GATE" check
echo 3 > warnings.txt
expect_out pass "improvement is reported" "improved" "$GATE" check
"$GATE" ratchet --update >/dev/null
[ "$(cat .harness/ratchets.d/warn.baseline)" = 3 ] && report 1 "update tightens the baseline" "" || report 0 "update tightens the baseline" "$(cat .harness/ratchets.d/warn.baseline)"
echo 5 > warnings.txt; "$GATE" ratchet --update >/dev/null
[ "$(cat .harness/ratchets.d/warn.baseline)" = 3 ] && report 1 "update refuses to loosen the baseline" "" || report 0 "update refuses to loosen the baseline" ""
setup; mkdir -p .harness/ratchets.d; printf 'CMD="cat cov.txt"\nDIR=up\n' > .harness/ratchets.d/cov.conf; echo 80 > cov.txt; echo 80 > .harness/ratchets.d/cov.baseline; commit
echo 79 > cov.txt
expect_out fail "up-ratchet fails when the value drops" "got worse" "$GATE" check
echo 81 > cov.txt
expect pass "up-ratchet passes when the value rises" "$GATE" check
setup; mkdir -p .harness/ratchets.d; printf 'CMD="echo 12"\nMODE=measure\n' > .harness/ratchets.d/mut.conf; commit
expect_out pass "measure-only ratchet never fails" "measure only" "$GATE" check
setup; mkdir -p .harness/ratchets.d; echo 'CMD="echo hello"' > .harness/ratchets.d/bad.conf; commit
expect_out fail "non-numeric ratchet output fails" "did not print a number" "$GATE" check

echo "--- work-in-progress cap (R7.2, R7.4)"
setup
expect pass "agent-start creates a branch and worktree" "$GATE" agent-start a
( cd "$T.agent-a" && echo x > f && git add -A && git commit -qm a )
expect_out fail "second agent branch is refused while one is unaccepted" "R7.2" "$GATE" agent-start b
expect_out pass "status shows drift" "ahead" "$GATE" status
git merge -q agent/a
expect pass "agent-start is allowed after acceptance" "$GATE" agent-start b
expect pass "agent-drop discards a branch" "$GATE" agent-drop b

echo "--- audit and hooks"
setup; { ann; echo code; } > src/a.rs; commit
expect_out fail "audit finds an annotation without a reviewer" "no reviewer" "$GATE" audit
setup; { ann tester; echo code; } > src/a.rs; commit
expect pass "audit passes when every annotation has a reviewer" "$GATE" audit
setup; "$GATE" install-hooks >/dev/null
grep -q "hooksPath = .githooks" .git/config && [ -x .githooks/pre-push ] && report 1 "install-hooks writes and enables the hook" "" || report 0 "install-hooks writes and enables the hook" ""
expect pass "the installed hook runs the same checks" ./.githooks/pre-push

echo
echo "passed: $PASS, failed: $FAILN"
[ "$FAILN" -eq 0 ]
