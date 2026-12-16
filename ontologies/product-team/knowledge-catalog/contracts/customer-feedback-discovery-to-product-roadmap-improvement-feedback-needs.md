---
id: pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs
status: accepted
steward: pt:role/customer-insight-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/customer-feedback-discovery
  to: pt:subdomain/product-roadmap-improvement
  carries: feedback & needs
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/customer-feedback-discovery, pt:subdomain/product-roadmap-improvement]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/feedback-collection-and-consolidation
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/customer-discovery-research
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-140)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-024)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-024)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-054)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-26)
---

# Customer feedback & discovery to Product roadmap & improvement, feedback and needs: cross-domain contract

Promises Product roadmap & improvement (Product Team, Product Evolution) that the customer needs stated from the feedback the team has consolidated reach it as evidence for the roadmap, and that no need is ever passed off as a roadmap decision. Consolidated feedback itself crosses only through stated needs (open register 2, Q-140, confirmed by The Board on 10 December 2026). The link is inside one team but between two of its domains (Customer Experience and Product Evolution), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Customer feedback & discovery | Product roadmap & improvement | feedback & needs | Feedback drives improvement" (`ontologies/product-team/domain-models/context-map.md`).
- The same map, section 2, Between domains: "Customer Experience → Product Evolution | Customer–supplier | Feedback and needs shape the roadmap."

The graph gives the link as Customer need synthesis's relation to Product roadmap & improvement: "destination of feedback and needs for the roadmap".

## Owner

Customer feedback & discovery (Product Team, Customer Experience) owns the meaning of "feedback" and "needs" as they cross, and so governs this contract. Product roadmap & improvement is its customer (Customer–supplier). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Stated needs | Customer needs stated from the feedback, for the roadmap to act on | *Proposed:* Open: whether a stated need can identify a customer or a person is not recorded (glossary, *Stated need*) | *Proposed:* Open: once stated in Customer need synthesis (`pt:capability/customer-need-synthesis`); whether a person confirms each first rests on the candidate mode (its contract) |
| Feedback evidence on a delivered improvement | What the body of feedback holds about one improvement under review, aggregated and anonymised; the Q-140 fallback (open register 3, pt3-024). Sent by *Proposed:* `pt:operation/feedback-collection-and-consolidation/issue-improvement-feedback-evidence` as the event `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued` (event id accepted, open register 5, pt5-054; operation id *Proposed*; open register 4, pt4-024); aggregated as P-26 says (open register 5: *Proposed:* each figure draws on at least a minimum number of customers and of people, both not yet set; a figure below either is left out), for Improvement outcome review only, which consumes the event (`improvement-outcome-review.yaml`, open register 5, pt5-054) | no: it names no person unless the privacy check (`bss:capability/data-protection-impact-checks`) has been done for that use | When an improvement is under review and the Customer insight steward issues it |

Not exposed: the body of feedback itself. Consolidated feedback crosses only through stated needs, and through the fallback above for one improvement under review; it stays in Customer feedback & discovery (open register 2, Q-140, confirmed by The Board on 10 December 2026; open register 3, pt3-024).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing recorded | Nothing flows back on this row; the roadmap outcome travels on its own row, "Product roadmap & improvement → Customer feedback & discovery: The roadmap outcome" (open register 3, pt3-046 code 56; open question 1) | no | Not applicable |

## Permitted interactions

An **agreed message** between two domains of one team (Customer–supplier).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Customer feedback & discovery (Customer insight steward) | Make the stated needs available for the roadmap, and carry them to the team's roadmap discussions (role description); issue aggregated, anonymised feedback evidence on one improvement under review (pt3-024) | Pass the body of feedback across on its own (Q-140); name a person in the feedback evidence without the privacy check; present feedback or a need as a roadmap decision; order the roadmap (the role has no authority over roadmap decisions) |
| Product roadmap & improvement (Roadmap steward) | Use the stated needs as evidence when the roadmap is prioritized, or take one in as a candidate scope change (Scope change initiation); use the feedback evidence in Improvement outcome review | Treat a need or the feedback evidence as the team's decision; the roadmap is decided by the team's consensus (`pt:catalog/invariant/consensus-not-voting`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Stated need | Product Team | In the glossary |
| Body of feedback | Product Team | In the glossary |
| Roadmap (agreed roadmap) | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Feedback is asked for as a stated need | `pt.declined.feedback-is-not-a-stated-need` | Waits for Customer need synthesis to state the need |
| Feedback or a need is asked for as the roadmap | `pt.declined.analysis-findings-are-not-a-decision` | Takes it to Roadmap prioritization and the team's consensus |

## Links

- Capability contracts on each side: [`feedback-collection-and-consolidation.md`](feedback-collection-and-consolidation.md); Customer need synthesis (`pt:catalog/contract/customer-need-synthesis`, written in the run for *Agreeing the product roadmap*); [`roadmap-prioritization.md`](roadmap-prioritization.md); [`scope-change-initiation.md`](scope-change-initiation.md).
- Specifications: [`../specifications/feedback-collection-and-consolidation.feature`](../specifications/feedback-collection-and-consolidation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: open register 2, Q-140 (The Board, 10 December 2026); open register 3, pt3-024 and pt3-046 code 56; open register 4, pt4-024; open register 5, pt5-054

## Open questions

1. What flows back: the roadmap outcome that Feedback loop closure reports to customers travels on its own row, "Product roadmap & improvement → Customer feedback & discovery: The roadmap outcome" (open register 3, pt3-046 code 56), not on this one. No cross-domain contract is written for that row (`pt-product-evolution` owns it).
2. Whether stated needs may name a customer or a person; no privacy requirement is published to either subdomain.
3. Whether needs are pushed as they are stated or read when the roadmap is prioritized.
4. Settled (open register 2, Q-140, confirmed by The Board on 10 December 2026): consolidated feedback crosses only through stated needs; Product roadmap & improvement adds no consumer for the body of feedback, and the event `pt:event/feedback-collection-and-consolidation/feedback-consolidated` is dropped. Fallback both sides can live with, accepted as an optional addition (open register 3, pt3-024) and now written on this side (open register 4, pt4-024): the feedback evidence row in Exposed, consumed by Improvement outcome review only, naming no person unless a privacy check has been done (condition of `bss-data-management-security`). The event id is accepted (open register 5, pt5-054, option A); `pt-product-evolution` adds the conditional input and the `consumes` entry in `improvement-outcome-review.yaml`. The journeys that put the Roadmap steward beside the gathering of feedback (*Agreeing the product roadmap*, stage 2; *Reviewing whether an improvement achieved its aim*, stage 3) are listed for the Product Team steward.
