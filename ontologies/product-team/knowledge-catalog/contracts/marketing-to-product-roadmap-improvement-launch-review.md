---
id: pt:catalog/contract/marketing-to-product-roadmap-improvement-launch-review
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/marketing
  to: pt:subdomain/product-roadmap-improvement
  carries: the launch review back
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/marketing, pt:subdomain/product-roadmap-improvement]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md
  - ontologies/management/domain-models/reviews/open-register-5/README.md
  - pt:catalog/capability/product-launch-coordination
  - pt:catalog/specification/product-launch-coordination
  - pt:catalog/contract/product-launch-coordination
  - pt:catalog/contract/roadmap-item-handoff
---

# Marketing to Product roadmap & improvement, the launch review: cross-domain contract

Promises Product roadmap & improvement (Product Team, Product Evolution) that the review of each launch, once a person has recorded it in Marketing, comes back to it. The link is inside one team but between two of its domains (Go-to-Market and Product Evolution), so only an agreed message crosses. Draft, written for the fifth open register (pt5-024, 11 December 2026); `pt-product-evolution` agreed to it as written (stage 2, 11 December 2026); its receiving operation is still not named (open question 1).

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Product roadmap & improvement | Marketing (both ways) | What is released and when; the launch review back | Open register 3, pt3-048" (row drawn, fourth open register pt4-020). This contract covers the return direction only; what is released and when is `pt:catalog/contract/roadmap-item-handoff`'s.

## Owner

Marketing (Product Team, Go-to-Market) records the launch review on stage 6 (steward survey, Go-to-Market 10) and so governs this contract as the side that exposes it. Product roadmap & improvement is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The launch review | What the launch did, recorded afterwards by a person in Marketing; *Proposed:* a review AI drafted is not the launch review until a person records it | no | Once the launch has run, post-launch results have reached Marketing and the review is recorded (`pt:catalog/contract/product-launch-coordination`, precondition 4, guarantees 3 and 4) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing on this direction | What is released and when travels the other way on the same row, under `roadmap-item-handoff` | no | n/a |

## Permitted interactions

An **agreed message** between two domains of one team. It is not an approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Marketing | Pass each recorded launch review back | *Proposed:* Pass a drafted review that no person has recorded; change an agreed roadmap by the review |
| Product roadmap & improvement | Use the review in its own roadmap work | Treat the review as a roadmap decision; the team still decides by consensus |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Launch review | Product Team | Proposed here; not in a glossary yet |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A launch review is looked for and the launch has not run | `pt.not-ready.launch-not-run` | Waits for the launch |
| *Proposed.* A drafted launch review is to be relied on before a person has recorded it | `pt.not-ready.launch-review-not-recorded` | Waits; nothing is given as the launch review |

## Links

- Capability contracts on each side: [`product-launch-coordination.md`](product-launch-coordination.md); Product roadmap & improvement side: [`roadmap-item-handoff.md`](roadmap-item-handoff.md) (the other direction).
- Specifications: [`../specifications/product-launch-coordination.feature`](../specifications/product-launch-coordination.feature)
- Decisions: steward survey Go-to-Market 10; third open register pt3-048; fourth open register pt4-020; fifth open register pt5-024.

## Open questions

1. Agreement settled in part (pt5-024; `pt-product-evolution`, fifth open register stage 1, 11 December 2026): it agrees to the contract as written, that the review comes back only once a person records it and changes no roadmap. Still open: which operation on its side takes the review in. No receiving operation is named; `pt-product-evolution` has a Proposal (Roadmap prioritization's `record-prioritization-proposal` takes it as a conditional input) that needs a decision.
2. Whether an event carries the review. None is defined here.
