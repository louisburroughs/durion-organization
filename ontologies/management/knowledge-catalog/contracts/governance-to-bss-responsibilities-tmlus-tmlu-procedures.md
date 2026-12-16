---
id: mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: bss:subdomain/responsibilities-tmlus
  carries: "TMLU procedures"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - bss:subdomain/responsibilities-tmlus
  - mgmt:capability/tmlu-procedure-stewardship
sources:
  - "ontologies/management/domain-models/context-map.md (section 3, Other Durion teams: Business Support Team and Governance, \"TMLU procedures\", out to the team)"
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-051, option B; W-21)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (round-2 and round-3 consent confirmed)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3, Strategy & Governance 4, Strategy & Governance other 18)
  - mgmt:catalog/capability/tmlu-procedure-stewardship
  - mgmt:catalog/contract/tmlu-procedure-stewardship
  - mgmt:catalog/contract/governance-to-tmlu-facilitation-tmlu-procedures
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
---

# TMLU procedures to Business Support's Responsibilities & TMLUs: cross-domain contract

The TMLU procedures in force are made known from Governance to the Business Support Team's own Responsibilities & TMLUs, so that a Business Support member's TMLU is negotiated, agreed and recorded under them. It carries procedures only: no TMLU, no TMLU record and nothing about a member crosses this link. It realizes, for the team's own TMLUs, the row that already carries the procedures out to Business Support; the same event goes to TMLU facilitation under [`governance-to-tmlu-facilitation-tmlu-procedures`](governance-to-tmlu-facilitation-tmlu-procedures.md). One event, published once and sent to both ("published once, sent to both", Strategy & Governance other 18; Q-051 option B).

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Business Support Team | Governance | TMLU procedures, published once and sent to both TMLU facilitation and Responsibilities & TMLUs (Q-051, option B) | Out to the team |

Management `context-map.md`, section 3, Business Support Team and Governance; Business Support `context-map.md`, Responsibilities & TMLUs, "The TMLU procedures in force and their changes, from Governance" (Q-051, option B).

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the TMLU procedures. Responsibilities & TMLUs (Team Management, Business Support Team) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/tmlu-procedure-stewardship` (operation `approve-procedure-change`, event `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force`). Receiving operation, named by `bss-team-management`: `bss:operation/tmlu-negotiation/record-negotiation-opened`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The TMLU procedures in force | The procedures a TMLU negotiation, agreement, review and record follow; content recorded only as far as Strategy & Governance 4 sets the interim procedures | no | When procedures are in force: the interim procedures until the full ones are published (stewardship contract, guarantees 1 and 7) |
| That the procedures have changed | A fact about the procedures | no | When a change is agreed and published (Strategy & Governance 3) |

A drafted change is never exposed as the procedures (stewardship contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required from Responsibilities & TMLUs on this link | | no | |

## Permitted interactions

Kind of interface: a published constraint. Business Support's Responsibilities & TMLUs takes the procedures as published; Governance does not see, approve or keep any member's TMLU through this link, and no routine approval gate is added.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Publish the TMLU procedures in force and their changes | Ask for a TMLU, a TMLU record or anything said in a negotiation; pass a draft as the procedures |
| Responsibilities & TMLUs (Business Support Team) | Read the procedures and negotiate, agree and record TMLUs under them | Change the procedures |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| TMLU procedures | Management; Business Support | Named by the Management domain map; content not recorded |
| TMLU (Team Member Letter of Understanding) | Product Team | The member agreement; never "PMLU" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The procedures are asked for and none is in force | `mgmt.not-found.tmlu-procedures-not-in-force` | The interim procedures are issued in Governance; negotiation is not held back (Strategy & Governance 4) |
| *Proposed.* The procedures change while a negotiation is under way | `mgmt.undecided.tmlu-procedures-changed-mid-negotiation` | Stop and raise the open question |

## Links

- Capability contracts on each side: Governance: [`tmlu-procedure-stewardship`](tmlu-procedure-stewardship.md). Business Support: [`tmlu-negotiation`](../../../business-support/knowledge-catalog/contracts/tmlu-negotiation.md).
- Rules: [`../policies/tmlu-procedures-and-originals-sit-in-governance.md`](../policies/tmlu-procedures-and-originals-sit-in-governance.md)

## Open questions

1. Reviewed in the third open register: `bss.undecided.own-tmlu-procedures-not-available` is kept, narrowed to the procedures' content not being recorded (`bss-team-management`).
2. The content of the TMLU procedures is not recorded.
