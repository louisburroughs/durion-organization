---
id: mgmt:catalog/invariant/budget-check-result-binds-the-vacancy
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/common-operating-budget-planning]
rule_kind: invariant
sources:
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-024)
  - ontologies/management/domain-models/reviews/open-register-2/BOARD-ANSWERS.md (answer 5)
  - mgmt:catalog/capability/common-operating-budget-planning
  - mgmt:catalog/contract/common-operating-budget-planning
---

# The result of the team's own budget check binds the vacancy

Draft. Not agreed until the steward approves it.

**The result of the team's own budget check binds: the vacancy is opened only on a result of "fits".** A revised draft budget never opens the vacancy for the hire that gave "does not fit"; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check (Board answer 5, 10 December 2026).[^1]

It holds in every team's hiring journey, as an invariant of the common hiring shape (`mgmt:journey/common-member-hiring`). The check stays the team's own and gives a result only: nobody approves or confirms it.[^2]

## Open questions

- Where each result is recorded, how long a result of "fits" stands, and where it is noticed that a vacancy was opened without one are not decided. The answer records one **Proposal**, not a decision: the budget planning capability records each result with its date and the agreed-budget version, a "fits" result stands until the vacancy is opened or that budget changes, and the consensus to open the vacancy cites it. How long a "fits" result stands is for Product Team Finance to say.

[^1]: `ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md` (pt2-024) and `BOARD-ANSWERS.md`, answer 5.
[^2]: `ontologies/management/knowledge-catalog/contracts/common-operating-budget-planning.md`, guarantees 3 and 7; Management domain map, Decisions from review, 5 December 2026.
