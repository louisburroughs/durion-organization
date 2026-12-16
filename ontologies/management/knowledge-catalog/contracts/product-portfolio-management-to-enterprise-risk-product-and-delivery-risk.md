---
id: mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/product-portfolio-management
  to: mgmt:subdomain/enterprise-risk
  carries: "Product and delivery risk; risk insight back"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/product-portfolio-management
  - mgmt:subdomain/enterprise-risk
  - mgmt:capability/team-failure-determination
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Product portfolio management to Enterprise risk)
  - ontologies/management/domain-models/domain-map.md (Product portfolio management; Enterprise risk)
  - ontologies/management/domain-models/journey-map.md (Determining and responding to a failing Product Team, stage 5)
  - mgmt:catalog/capability/team-failure-determination
  - mgmt:catalog/specification/team-failure-determination
  - mgmt:catalog/contract/team-failure-determination
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
---

# Product and delivery risk: cross-domain contract

Product portfolio management passes the product and delivery risk it sees in the portfolio to Enterprise risk. This contract covers the risk that comes with a determination that a Product Team is failing; other portfolio capabilities may pass risk on the same row and are not governed here.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Product portfolio management | Enterprise risk | Product and delivery risk | Portfolio bets carry risk |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team, in different domains (Strategy & Governance; Risk & Compliance).

## Owner

Product portfolio management subdomain, Strategy & Governance domain, Management Team. It owns the meaning of what it passes: its own view of the risk a product or its team carries. Enterprise risk (Risk & Compliance domain) is its customer and owns the risk register and the assessment. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability covered: `mgmt:capability/team-failure-determination` (graph edge to Enterprise risk, "destination of product and delivery risk").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The product and delivery risk of a product whose team is determined to be failing | A risk about the product and its delivery; never a fact about a named member | no | When the determination is recorded (determination contract, guarantee 5) |
| *Proposed.* That a determination was recorded, and which way | A fact about the team and its product | no | The same |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Risk insight back | Enterprise risk's insight on the risk reported | no | After Enterprise risk has assessed the risk (decided 7 December 2026) |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product portfolio management | Pass the product and delivery risk and the fact of a determination | Assess or treat the risk for the corporation, or pass a fact about a named member |
| Enterprise risk | Take the risk into the risk register and assess and treat it | Make, change or withdraw a determination that a team is failing |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Portfolio | Management | Always the product portfolio |
| Product results | Management | What a determination rests on, with risk signals |
| Product and delivery risk | Management | |
| Failing (of a Product Team) | none | A failing team shows signs of poor decision-making, unlike a failing product (The Board, P-31); criteria not defined |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Enterprise risk asks for a determination and none is recorded for the team | `mgmt.not-found.team-failure-determination-not-found` | Treats the absence as no finding either way |
| *Proposed.* The criteria for "failing" are needed to read the risk and are not defined | `mgmt.undecided.failing-criteria-not-defined` | Stop and raise the open question |

## Links

- Capability contracts on each side: Product portfolio management: [`team-failure-determination`](team-failure-determination.md). Enterprise risk: [`enterprise-risk-register`](enterprise-risk-register.md), then [`risk-assessment-and-treatment`](risk-assessment-and-treatment.md).
- Specifications: [`../specifications/team-failure-determination.feature`](../specifications/team-failure-determination.feature)
- Rules: [`../policies/team-failure-determination-reserved-to-the-management-team.md`](../policies/team-failure-determination-reserved-to-the-management-team.md)
- Decisions: none specific to this row.

## Open questions

1. Which other Product portfolio management capabilities pass risk on this row (investment cases, succession, cover), and whether one contract should cover them all.
2. Risk signals reach the determination from the enterprise risk register in the journey (`mgmt:journey/failing-team-response`, stage 1), and they reach it on the row Enterprise risk to Product portfolio management (the register summary, for the portfolio review; Strategy & Governance 11). The row back carries risk insight (decided 7 December 2026); whether it carries the risk signals the determination uses is open.
3. What form the risk takes, and whether a determination that a team is not failing is passed at all.
