---
id: mgmt:catalog/contract/governance-to-tmlu-facilitation-tmlu-procedures
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: bss:subdomain/tmlu-facilitation
  carries: "TMLU procedures"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - bss:subdomain/tmlu-facilitation
  - mgmt:capability/tmlu-procedure-stewardship
sources:
  - "ontologies/management/domain-models/context-map.md (section 3, Other Durion teams: Business Support Team and Governance, \"TMLU procedures\")"
  - "ontologies/business-support/domain-models/context-map.md (Management Team: TMLU facilitation, \"TMLU procedures\")"
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, "Who owns the TMLU procedures?")
  - mgmt:catalog/capability/tmlu-procedure-stewardship
  - mgmt:catalog/specification/tmlu-procedure-stewardship
  - mgmt:catalog/contract/tmlu-procedure-stewardship
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
  - bss:catalog/contract/tmlu-commitment-negotiation-support
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3, Strategy & Governance 4)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-050, Q-051)
---

# TMLU procedures: cross-domain contract

The TMLU procedures in force are made known from Governance to Business Support's TMLU facilitation, so that TMLUs are facilitated under them. It carries procedures only: no TMLU, no TMLU record and nothing about a member crosses this link.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Business Support Team | Governance | TMLU procedures | Out to the team |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3) and in [`ontologies/business-support/domain-models/context-map.md`](../../../business-support/domain-models/context-map.md), which names the receiving subdomain: "TMLU facilitation | TMLU procedures | Into Business Support". The two maps word what flows the same way.

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the TMLU procedures. TMLU facilitation (Coaching & Advice, Business Support Team) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/tmlu-procedure-stewardship` (graph edge to TMLU facilitation, "facilitation of TMLUs under the procedures").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The TMLU procedures in force | The procedures a TMLU negotiation, agreement, review and record follow; content recorded only as far as Strategy & Governance 4 sets the interim procedures | no | When procedures are in force: the interim procedures until the full ones are published (stewardship contract, guarantees 1 and 7; Strategy & Governance 4) |
| That the procedures have changed | A fact about the procedures | no | When a change is agreed and published (Strategy & Governance 3) |

A drafted change is never exposed as the procedures (stewardship contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from TMLU facilitation on this link | Open: whether facilitation reports back what in the procedures does not work for teams (open question 2) | no | Open |

## Permitted interactions

Kind of interface: a published constraint with help to meet it. Business Support takes the procedures as published and explains them to the teams it facilitates; it does not gate a team's TMLU.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Publish the TMLU procedures in force and their changes | Ask TMLU facilitation for a TMLU, a TMLU record or anything said in a negotiation; pass a draft as the procedures |
| TMLU facilitation (Business Support Team) | Read the procedures and facilitate TMLUs under them | Change the procedures; hold a TMLU record (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| TMLU procedures | Management; Business Support | Named by the Management domain map; content not recorded |
| TMLU (Team Member Letter of Understanding) | Product Team | The member agreement; never "PMLU" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The procedures are asked for and none is in force | `mgmt.not-found.tmlu-procedures-not-in-force` | Governance's interim TMLU procedures apply until the full ones are published (Strategy & Governance 4). The team may go on without facilitation, which is never a condition of a TMLU (`bss:catalog/contract/tmlu-commitment-negotiation-support`, guarantee 5) |
| *Proposed.* The procedures change while a facilitated negotiation is under way | `mgmt.undecided.tmlu-procedures-changed-mid-negotiation` | Stop and raise the open question |

## Links

- Capability contracts on each side: Governance: [`tmlu-procedure-stewardship`](tmlu-procedure-stewardship.md). TMLU facilitation: `bss:catalog/contract/tmlu-commitment-negotiation-support` (its precondition 3), `bss:catalog/contract/tmlu-procedure-guidance` (its precondition 1), `bss:catalog/contract/tmlu-needs-identification` (its precondition 2) and `bss:catalog/contract/quarterly-tmlu-review-facilitation` (its precondition 2).
- Specifications: [`../specifications/tmlu-procedure-stewardship.feature`](../specifications/tmlu-procedure-stewardship.feature)
- Rules: [`../policies/tmlu-procedures-and-originals-sit-in-governance.md`](../policies/tmlu-procedures-and-originals-sit-in-governance.md)
- Decisions: Management domain map, Decisions from review, "Who owns the TMLU procedures?".

## Open questions

1. The content of the TMLU procedures is not recorded, so nothing can yet be exposed.
2. Whether anything flows back to Governance (what teams find unworkable in the procedures). The row is one-way.
3. The Product Teams' Responsibilities & TMLUs have no row for the procedures; whether they receive them only through Business Support's facilitation and guidance, or directly, is not recorded (the Business Support and Management Teams' Responsibilities & TMLUs receive the one event, Q-050 and Q-051 option B; the Technical Team has its own row). Needs agreement from `pt-management`.
