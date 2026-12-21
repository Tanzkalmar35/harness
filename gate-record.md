---
branch: {{BRANCH}}
base: {{BASE}}
tier: {{TIER}}
started: {{STARTED}}
started_epoch: {{STARTED_EPOCH}}
finished:
finished_epoch:
review_minutes:
changed_lines:
lines_per_hour:
pace_flag:
defects_found_in_review:
reviewer: TODO
bypass:
---
 
# Gate record: {{BRANCH}}
 
<!-- Fill the timing fields with `gate done`, not by hand. Replace every TODO in the sections your tier requires. -->
<!-- Write the Explain-back BEFORE you read the agent's summary (FRAMEWORK R4.2). -->
<!-- Set `reviewer:` to your name and `bypass:` only if you override a failing check (R8.3), with the reason. -->
 
## Summary
TODO: one line, in your own words, of what this change does.
 
## Explain-back
TODO: what it does, why this design, which invariants it relies on, how it can fail. Written before reading the agent's summary.
 
## Predictions
TODO: which checks you expected to pass or fail, then what actually happened.
 
## Invariants
TODO (core tier): the invariants this code relies on or preserves, stated explicitly.
 
## Break-it
TODO (core tier): a fault or mutation that would make this code wrong, and which check catches it.
 
## Modification test
TODO (core tier): the small non-trivial change you made by hand without AI, and the result.
 
## Defects and dispositions
<!-- Optional free text. For each known defect: description, fix / accept (reason) / defer, decided by you (section 6). -->
 
