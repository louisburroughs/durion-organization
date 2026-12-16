---
id: bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews
status: accepted
steward: bss:role/tmlu-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/tmlu-facilitation
  to: pt:subdomain/responsibilities-tmlus
  carries: TMLU negotiation & reviews
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/tmlu-facilitation, pt:subdomain/responsibilities-tmlus]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/tmlu-commitment-negotiation-support, bss:catalog/specification/tmlu-commitment-negotiation-support, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, pt:catalog/policy/team-keeps-its-own-tmlu-records, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 12), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20)]
---

# TMLU facilitation to Responsibilities & TMLUs, TMLU negotiation & reviews: cross-domain contract

Promises a Product Team support for the process of its TMLU work, at its request, with the TMLU and its record staying in the team. For this journey (`mgmt:journey/product-team-rebuild`) it covers the facilitation of commitment negotiation only; needs identification and the quarterly reviews cross the same link and are outside this slice.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "TMLU facilitation | TMLU negotiation & reviews | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Responsibilities & TMLUs | TMLU negotiation & reviews | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree.

## Owner

TMLU facilitation (Business Support Team, Coaching & Advice) owns the facilitation service. Responsibilities & TMLUs (Product Team) is its customer, and owns the negotiation itself, the commitments and the TMLU record. The TMLU procedures are Governance's (Management Team). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Facilitation of a commitment negotiation | The facilitated discussion between a member and the team | no | When the team asks |
| Wording options | Options for how a commitment could be worded | yes; what is chosen is held in Responsibilities & TMLUs (Product Team) | During a facilitated negotiation |
| *Proposed.* That the facilitation has ended | A fact about the facilitation, never a commitment or anything said. Event `bss:event/tmlu-commitment-negotiation-support/facilitation-ended` (Q-052) | yes: it is about a named member's negotiation; held in TMLU facilitation | When the facilitated negotiation has ended |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for facilitation | That the team wants a negotiation facilitated | yes: it shows that a named member's negotiation is open; no content of a TMLU | To start |
| The member whose TMLU is negotiated | Which member's commitments are to be negotiated | yes; held in Responsibilities & TMLUs (Product Team) | To start |
| What the member and the team say in the negotiation | The proposals and expectations put forward | yes; stays in the negotiation and the team's records. What TMLU facilitation may note of it is open | During the negotiation |

## Permitted interactions

This is a **service the team requests**. It is never a routine approval gate: a team may negotiate a TMLU without it (capability contract, guarantee 5).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Responsibilities & TMLUs (Product Team) | Ask for facilitation, or not; take or leave any wording option; agree the commitments; keep the TMLU record | Hand a commitment to Business Support to set or decide; hand its TMLU records to Business Support to hold |
| TMLU facilitation | Facilitate the negotiation; offer wording options, with the help of AI | Set, agree or decide a commitment; hold a TMLU record; pass on what was said; make facilitation a condition of a TMLU |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team Member Letter of Understanding (TMLU) | Business Support; Product Team | Both glossaries hold it; the wording differs and neither contradicts the other |
| First commitments | Product Team | |
| *Proposed.* TMLU commitment | none yet | *Proposed* term; reported for the glossary. The Product Team glossary notes that the relation of a responsibility to a TMLU commitment is not defined |
| *Proposed.* Facilitation (of a TMLU negotiation) | none yet | *Proposed* term; reported for the glossary |
| Confidentiality wall | Business Support | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team asks Business Support to set, agree or decide a commitment | `bss.declined.tmlu-commitments-stay-with-member-and-team` | The member and the team agree it themselves |
| The team asks Business Support to keep or supply a TMLU | `bss.not-permitted.tmlu-record-not-held-in-business-support` | Keeps it in its own TMLU records |
| The TMLU procedures have not reached TMLU facilitation | `bss.not-ready.tmlu-procedures-not-received` | Negotiates without facilitation, or waits; the matter goes to Governance (Management Team) |
| Those affected (the member and the colleagues the TMLU affects) do not reach agreement | `pt.declined.consensus-not-reached` | Records nothing, since a TMLU is recorded only after agreement of those affected (whole-team consensus applies only to a dispute; OUTCOME.md, conflict 20); asks for consensus facilitation; if still not agreed, its Consensus facilitator sends the matter to the Management Team for a decision, which does not set the member's TMLU (The Board, K-05; steward survey, Coaching & Advice 1 and 12; The Board, E-0 to E-3, 10 December 2026, superseding "escalates to Governance") |

## Links

- Capability contracts on each side: [`tmlu-commitment-negotiation-support.md`](tmlu-commitment-negotiation-support.md); Product Team side: the contract for `pt:capability/tmlu-negotiation`, written by the Product Team's agent.
- Specifications: [`../specifications/tmlu-commitment-negotiation-support.feature`](../specifications/tmlu-commitment-negotiation-support.feature)
- Rules: [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md); [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "What is shared on escalation?".

## Open questions

1. Closed: the request crosses through Service request intake, as a catalog service (steward survey, Coaching & Advice 4). The context-map rows it needs are not yet added.
2. Closed: without agreement nothing is recorded, and the matter goes to consensus facilitation, then to the Management Team for a decision (steward survey, Coaching & Advice 1 and 12; The Board, E-0 to E-3).
3. What TMLU facilitation may note of a negotiation without holding a TMLU record.
4. The same link carries needs identification and the quarterly reviews; a contract for those waits for their journeys.
5. Closed (FINAL-SET.md, bss-065; open register 2, bss2-008): rows carry TMLU facilitation to the Technical, Management and Business Support Teams' Responsibilities & TMLUs, advice only and no approval (steward survey, Coaching & Advice 6 and 13).
6. The request for facilitation arrives from the Product Team's `pt:operation/tmlu-negotiation/request-facilitation`; it emits `pt:event/tmlu-negotiation/facilitation-requested` (third open register, pt3-014); Business Support is to confirm it and add its `consumes` entry. This contract carries only the fact of the request (Required, first row); the id is to be agreed with `pt-management`.
