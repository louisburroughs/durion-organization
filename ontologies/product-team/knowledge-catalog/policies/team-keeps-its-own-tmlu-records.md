---
id: pt:catalog/policy/team-keeps-its-own-tmlu-records
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:subdomain/responsibilities-tmlus, pt:capability/tmlu-record-keeping, pt:capability/new-member-onboarding]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
---

# The team keeps its own TMLU records

Each member's Team Member Letter of Understanding (TMLU) is a record of the member's own team. It is kept in the team's own records, in Responsibilities & TMLUs, and its content is not copied into any other capability's records, into another team, or into this repository.

## Statement

1. The team keeps its own TMLU records.
2. What is personal stays in the team: TMLU records stay with the team.
3. The Management Team, in Governance, holds the original TMLUs for cases that lead to termination; teams keep their own records otherwise.
4. A capability that is not TMLU negotiation, TMLU review or TMLU record keeping handles a TMLU only as a fact about it (for example "the new member's first TMLU negotiation is due"), never its content. *Proposed:* this point is the shape points 1 and 2 take in a contract; no source states it in one sentence.

## Where it comes from

- Product Team domain map, Management domain, subdomain *Responsibilities & TMLUs*: "The team keeps its own TMLU records." (`ontologies/product-team/domain-models/domain-map.md`).
- Product Team context map, design principle 5: "What is personal stays in the team. TMLU records stay with the team, and coaching stays confidential." (`ontologies/product-team/domain-models/context-map.md`).
- Management domain map, Decisions from review, "Who owns the TMLU procedures?": "Governance, which also holds the original TMLUs for termination cases"; and its table of reserved activities: "Holding original TMLUs for cases that lead to termination (teams keep their own records otherwise)" (`ontologies/management/domain-models/domain-map.md`).
- Operating model, "Accountability through the TMLU" (a working draft, evidence only): "Each team keeps its own TMLU records; the Management Team holds the originals for cases that lead to termination."

## Standing of this entry

A policy, not an invariant: it is a choice of the operating model that a recorded decision could change. The domain maps it cites are themselves `status: draft`. Point 3 states the Management Team's side as its domain map records it; it needs agreement from `mgmt-strategy-governance`, which owns the TMLU procedures.

## Depends on rules held elsewhere

- The TMLU procedures sit in Governance (Management Team); no catalog entry exists for them yet.
- The retention schedule and legal holds reach "the records each team keeps itself" (Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"); Records management & retention (Business Support Team) sets the rules. No catalog entry exists yet.

## Governs

- [`../capabilities/new-member-onboarding.md`](../capabilities/new-member-onboarding.md)
- [`../capabilities/tmlu-record-keeping.md`](../capabilities/tmlu-record-keeping.md)

## Open questions

1. When an original passes to Governance, and what "a case that leads to termination" covers, is not recorded.
2. Which law applies to a TMLU as an employment record (US federal and the states involved, which are not listed; Canada by province) is not in the RAG.
