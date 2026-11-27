---
id: 00-example
role: researcher | designer | menu | webdev | critic
status: todo            # todo -> in_progress -> done
round: 1
depends_on: []          # e.g. [01-research]
inputs:
  - brief/client-brief.md
outputs:
  - output/example.md
notes: ""               # agent writes a 1-line summary here when done
verdict: ""             # critic only: APPROVED | NEEDS_REVISION
---

# Task: <short title>

## Goal
One sentence.

## Context (only what this role needs)
- fact 1
- fact 2
- fact 3

## Deliverables
- `output/...` — format / schema reference

## Acceptance criteria
- [ ] Yes/no check 1
- [ ] Yes/no check 2
- [ ] Yes/no check 3
- [ ] Yes/no check 4

## Out of scope
- What this role must NOT do

## Revision issues (revision rounds only)
- R1-01: <copied from output/reviews/round-1.md>
