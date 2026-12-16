---
id: mgmt:catalog/contract/governance-to-responsibilities-tmlus-tmlu-procedures
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: mgmt:subdomain/responsibilities-tmlus
  carries: "The TMLU procedures in force and their changes"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - mgmt:subdomain/responsibilities-tmlus
  - mgmt:capability/tmlu-procedure-stewardship
  - mgmt:capability/member-tmlu-agreement
sources:
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-050)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-050, Q-051)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (round-2 and round-3 consent confirmed)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3, Strategy & Governance 4, Strategy & Governance other 18)
  - mgmt:catalog/capability/tmlu-procedure-stewardship
  - mgmt:catalog/contract/tmlu-procedure-stewardship
  - mgmt:catalog/contract/governance-to-tmlu-facilitation-tmlu-procedures
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
---

# TMLU procedures to the Management Team's Responsibilities & TMLUs: cross-domain contract

The TMLU procedures in force, and each approved change, are made known from Governance to the Management Team's own Responsibilities & TMLUs, so that a Management Team member's TMLU is drafted and agreed under them. It carries procedures only: no TMLU, no TMLU record and nothing about a member crosses this link. It is the same event sent from Governance to Business Support (`mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force`), published once and sent to each consumer (Strategy & Governance other 18; Q-051 option B).

## Context-map link realized

| From | To | What flows | Direction |
| --- | --- | --- | --- |
| Governance | Responsibilities & TMLUs | The TMLU procedures in force and their changes | Governance to Responsibilities & TMLUs |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md), section 1 (Q-050, agreed in the second confirmation cycle, 10 December 2026). Both ends are in the Management Team, so it appears in one map only.

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the TMLU procedures. Responsibilities & TMLUs (Team Management domain) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/tmlu-procedure-stewardship` (operation `approve-procedure-change`). Receiving capability: `mgmt:capability/member-tmlu-agreement` (operations `propose-tmlu-draft`, and `record-tmlu-agreed` for the version in force, mgmt3-060, input "The TMLU procedures", named by `mgmt-team-management` in Q-050).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The TMLU procedures in force | The procedures a TMLU negotiation, agreement, review and record follow, with the identifier of the version in force (confirmed by Governance for open register 3, mgmt3-060 and R2-4.15); content recorded only as far as Strategy & Governance 4 sets the interim procedures | no | When procedures are in force: the interim procedures until the full ones are published (stewardship contract, guarantees 1 and 7) |
| That the procedures have changed | A fact about the procedures, with the version now in force | no | When a change is agreed and published (Strategy & Governance 3) |

A drafted change is never exposed as the procedures (stewardship contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required from Responsibilities & TMLUs on this link | | no | |

## Permitted interactions

Kind of interface: published language. Responsibilities & TMLUs takes the procedures as published; Governance does not see, approve or keep any member's TMLU through this link.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Publish the TMLU procedures in force and their changes | Ask for a TMLU, a TMLU record or anything said in a negotiation; pass a draft as the procedures |
| Responsibilities & TMLUs (Management Team) | Read the procedures and draft and agree TMLUs under them | Change the procedures |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| TMLU procedures | Management | Named by the Management domain map; content not recorded |
| TMLU (Team Member Letter of Understanding) | Product Team | The member agreement; never "PMLU" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The procedures are asked for and none is in force | `mgmt.not-found.tmlu-procedures-not-in-force` | The interim procedures are issued in Governance; drafting is not held back (Strategy & Governance 4) |
| *Proposed.* The procedures change while a negotiation is under way | `mgmt.undecided.tmlu-procedures-changed-mid-negotiation` | Stop and raise the open question |

## Links

- Capability contracts on each side: Governance: [`tmlu-procedure-stewardship`](tmlu-procedure-stewardship.md). Responsibilities & TMLUs: [`member-tmlu-agreement`](member-tmlu-agreement.md).
- The same event to Business Support: [`governance-to-tmlu-facilitation-tmlu-procedures`](governance-to-tmlu-facilitation-tmlu-procedures.md), [`governance-to-bss-responsibilities-tmlus-tmlu-procedures`](governance-to-bss-responsibilities-tmlus-tmlu-procedures.md).
- Rules: [`../policies/tmlu-procedures-and-originals-sit-in-governance.md`](../policies/tmlu-procedures-and-originals-sit-in-governance.md)

## Open questions

1. The content of the TMLU procedures is not recorded, so the consumer's input stays `required: open` until it is.
2. *Settled* (open register 3, mgmt3-060): `record-tmlu-agreed` records which version of the procedures was in force when the negotiation opened, read from this event; Governance confirms the event carries the version identifier (Exposed, first row). The guarantee is `mgmt-team-management`'s, in `member-tmlu-agreement`.
3. The tool-design format names one cross-domain contract per event entry; the one event is listed once per consumer in `tmlu-procedure-stewardship.yaml` (Q-051 option B, the form Governance chose). Whether the format should allow one entry naming several contracts is the format point of Q-054.
