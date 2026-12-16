---
id: pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/profit-participation-allocation
  to: pt:subdomain/responsibilities-tmlus
  carries: bonus structure
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/profit-participation-allocation, pt:subdomain/responsibilities-tmlus]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/product-team/knowledge-graph/graph.yaml, pt:catalog/capability/bonus-structure-design, pt:catalog/specification/bonus-structure-design, pt:catalog/policy/bonus-structure-within-corporate-rules, pt:catalog/policy/team-keeps-its-own-tmlu-records]
---

# Profit participation allocation to Responsibilities & TMLUs, bonus structure: cross-domain contract

Promises Responsibilities & TMLUs (Product Team, Management domain) that the bonus structure it is given is the one the team agreed by consensus. The link is inside one team but between two of its domains (Finance and Management), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Profit participation allocation | Responsibilities & TMLUs | bonus structure | The team sets its bonus structure within corporate rules" (`ontologies/product-team/domain-models/context-map.md`).

The graph gives the same link as the capability's relation to Responsibilities & TMLUs: "destination of the bonus structure, alongside members' responsibilities".

## Owner

Profit participation allocation (Product Team, Finance) owns the meaning of "bonus structure". Responsibilities & TMLUs is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The team's bonus structure | The structure the team agreed by consensus, within corporate rules | *Proposed:* Open: depends on whether a structure names members (capability contract, question 5) | When the team has reached consensus on it (`pt:catalog/contract/bonus-structure-design`, guarantee 3), on the event `pt:event/bonus-structure-design/bonus-structure-agreed` |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* The allocation of responsibilities | Which member holds which responsibility | yes; held in the team's own records, in Responsibilities & TMLUs | Open: the map shows nothing flowing this way; the journey names the TMLU steward at stage 2 and uses Responsibility allocation there (question 2) |

## Permitted interactions

An **agreed message** between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Profit participation allocation | Make the agreed bonus structure available | Read or change a member's TMLU; the team's TMLU records stay in Responsibilities & TMLUs (`pt:catalog/policy/team-keeps-its-own-tmlu-records`) |
| Responsibilities & TMLUs | *Proposed:* Use the bonus structure alongside members' responsibilities. What it does with it is Open (question 1) | Change the structure; that takes the team's consensus |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Bonus structure | Product Team | In the glossary (candidate term) |
| Responsibility | Product Team | In the glossary |
| TMLU (Team Member Letter of Understanding) | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team has no bonus structure agreed by consensus | `pt.not-ready.bonus-structure-not-agreed` | Waits; a draft is not the team's structure |

## Links

- Capability contracts on each side: [`bonus-structure-design.md`](bonus-structure-design.md); [`tmlu-negotiation.md`](tmlu-negotiation.md).
- Specifications: [`../specifications/bonus-structure-design.feature`](../specifications/bonus-structure-design.feature)
- Rules: [`../policies/bonus-structure-within-corporate-rules.md`](../policies/bonus-structure-within-corporate-rules.md); [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md)
- Decisions: steward survey, Finance 1 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).

## Open questions

1. Settled in part: the negotiation may draw on the structure and never changes it (TMLU negotiation contract, guarantee 5); whether it is written into TMLUs is still open.
2. Whether the allocation of responsibilities, or anything from a TMLU, flows back into the design of the structure. The context map shows one direction only.
3. Settled: `pt:capability/tmlu-negotiation` receives it (event `pt:event/bonus-structure-design/bonus-structure-agreed`; open register 2, confirmation 23).
