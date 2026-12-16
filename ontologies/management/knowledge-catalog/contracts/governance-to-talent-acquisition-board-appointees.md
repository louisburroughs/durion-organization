---
id: mgmt:catalog/contract/governance-to-talent-acquisition-board-appointees
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: mgmt:subdomain/talent-acquisition
  carries: "The board's appointee as successor CEO or CTO, for the usual new-hire intake"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - mgmt:subdomain/talent-acquisition
  - mgmt:capability/board-reporting
  - mgmt:capability/new-hire-intake
sources:
  - ontologies/management/domain-models/context-map.md (section 2, Governance to Talent acquisition, row 168)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (1)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-018, Q-019)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (round-2 and round-3 consent confirmed)
  - mgmt:catalog/contract/board-reporting
---

# The board's appointee to Talent acquisition: cross-domain contract

When the board has chosen and appointed a successor CEO or CTO, the appointee is passed from Governance to Talent acquisition so that the person joins through the usual new-hire intake. Only a board appointee crosses this link: no other hire, and nothing about the board's deliberations.

## Context-map link realized

| From | To | What flows | Direction |
| --- | --- | --- | --- |
| Governance | Talent acquisition | The board's appointee as successor CEO or CTO, for the usual new-hire intake | Governance to Talent acquisition |

Drawn in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (row 168). Both ends are in the Management Team, so it appears in one map only.

## Owner

Governance subdomain, Strategy & Governance domain, Management Team: it records the board's appointment. Talent acquisition (Human Resources domain) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/board-reporting` (operation `record-board-decision`, event `mgmt:event/board-reporting/successor-appointed`, a draft name given by Governance under Q-018). Receiving capability: `mgmt:capability/new-hire-intake` (receiving operation `mgmt:operation/new-hire-intake/record-selected-hire`, as its tool design names it; a design, not approved).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The board's appointee | That the board has chosen and appointed this person as successor CEO or CTO, and to which role | yes | When the board has appointed and the appointment is recorded in Governance (board reporting contract, guarantee 11) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required from Talent acquisition on this link | | no | |

## Permitted interactions

Kind of interface: published language. The link carries the appointment only; new-hire intake then runs as for any hire. It is used only for a successor CEO or CTO appointed by the board (Q-018); the team's own hires never pass this way.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Pass the board's appointee once the appointment is recorded | Pass any other hire; pass the board's deliberations or the candidates not chosen |
| Talent acquisition | Take the appointee into the usual new-hire intake | Treat the appointment as the outcome of the team's own hiring |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Successor CEO or CTO | none | From Confirmation 1 of the second open register; in no glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The appointment is asked for and the board has not decided | `mgmt.not-ready.board-decision-not-given` | Waits for the board's decision |

## Links

- Capability contracts on each side: Governance: [`board-reporting`](board-reporting.md). Talent acquisition: [`new-hire-intake`](new-hire-intake.md).

## Open questions

1. *Settled* (third open register, R-33): the board sets it at appointment, on a proposal benchmarked to the South Carolina market, and the Corporate secretary records it.
2. Confirmation 1 is to be checked against the founding documents once they are in the RAG.
