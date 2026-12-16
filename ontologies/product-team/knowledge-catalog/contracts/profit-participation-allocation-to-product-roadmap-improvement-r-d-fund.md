---
id: pt:catalog/contract/profit-participation-allocation-to-product-roadmap-improvement-r-d-fund
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/profit-participation-allocation
  to: pt:subdomain/product-roadmap-improvement
  carries: R&D fund
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/profit-participation-allocation, pt:subdomain/product-roadmap-improvement]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/r-d-fund-allocation
  - pt:catalog/specification/r-d-fund-allocation
  - pt:catalog/contract/r-d-fund-allocation
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/policy/team-allocates-its-own-profit-participation
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 6)
---

# Profit participation allocation to Product roadmap & improvement, R&D fund: cross-domain contract

Promises Product roadmap & improvement (Product Team, Product Evolution) that the R&D fund it is given is what the team itself committed from its agreed R&D portion to named R&D work. The link is inside one team but between two of its domains (Finance and Product Evolution), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Profit participation allocation | Product roadmap & improvement | R&D fund | The profit share can fund R&D" (`ontologies/product-team/domain-models/context-map.md`).
- Same map, section 2, Between domains: "Finance → Product Evolution | Funding | The profit share can fund R&D (and marketing)."

The graph gives the same link as the capability's relation to Product roadmap & improvement: "destination of the R&D fund" (`pt:capability/r-d-fund-allocation`).

## Owner

Profit participation allocation (Product Team, Finance) owns the meaning of "R&D fund". Product roadmap & improvement is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The committed R&D fund | What the team committed from its R&D portion, and to which named R&D work | no | When the team has agreed by consensus the profit-share split that holds the commitment; that consensus commits it (`pt:catalog/contract/r-d-fund-allocation`, guarantee 1; Product Evolution 6). Before a profit share exists there is none, and trials come from the operating budget (guarantee 7) |
| That no R&D fund has been committed for the period | The absence of a fund, so the roadmap is prioritized without one | no | When asked |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* The named R&D work | What the fund is to be committed to | no | Open: the map shows nothing flowing this way; the journey "Committing profit-share funds to marketing and R&D" names the Roadmap steward at the commitment stage (capability contract, open question 5) |

## Permitted interactions

An **agreed message** between two domains of one team (domain coupling: "Funding").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Profit participation allocation | Make the committed R&D fund available, and say when none has been committed | Order the roadmap or approve a roadmap item; give a proposed commitment as the R&D fund |
| Product roadmap & improvement | Use the R&D fund *Proposed:* as an input to the prioritization proposal (`pt:catalog/contract/roadmap-prioritization`, input "The R&D fund") | Change the commitment or commit more of the profit share; that takes the team's own decision in Profit participation allocation |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| R&D fund | Product Team | In the glossary. Whether unspent funds carry over is not decided |
| Split (of the profit share) | Product Team | In the glossary; the R&D portion is part of it |
| Roadmap (agreed roadmap) | Product Team | In the glossary |
| *Proposed.* Committed R&D fund | none | *Proposed* name; reported for the Product Team glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| No R&D fund has been committed for the period | `pt.not-found.r-d-fund-not-found` | Prioritizes without one |
| A commitment has been proposed and the team has not agreed it | `pt.not-ready.r-d-fund-commitment-not-agreed` | Waits; a proposal is not the R&D fund |
| *Proposed.* Unspent R&D funds are to be carried into a later period | `pt.undecided.r-d-fund-carry-over` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`r-d-fund-allocation.md`](r-d-fund-allocation.md); [`roadmap-prioritization.md`](roadmap-prioritization.md).
- Specifications: [`../specifications/r-d-fund-allocation.feature`](../specifications/r-d-fund-allocation.feature)
- Rules: [`../policies/team-allocates-its-own-profit-participation.md`](../policies/team-allocates-its-own-profit-participation.md) (point 4)
- Decisions: Product Team steward survey, Product Evolution 6 (the split's consensus commits the fund; the operating budget funds trials before a profit share).

## Open questions

1. What "named R&D work" is (a roadmap item, an innovation trial or other) and whether anything flows back from Product roadmap & improvement into Profit participation allocation. The map shows one direction only.
2. *Settled for Product roadmap & improvement:* Roadmap prioritization receives the fund (its input "The R&D fund"; graph). Still open: the journey "Committing profit-share funds to marketing and R&D" also uses Local innovation trials (Local innovation subdomain), which no row connects to Profit participation allocation.
3. Whether unspent funds carry over.
