---
id: pt:catalog/contract/profit-participation-allocation-to-marketing-marketing-fund
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/profit-participation-allocation
  to: pt:subdomain/marketing
  carries: marketing fund
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/profit-participation-allocation, pt:subdomain/marketing]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/marketing-fund-allocation
  - pt:catalog/specification/marketing-fund-allocation
  - pt:catalog/contract/marketing-fund-allocation
  - pt:catalog/contract/campaign-management
  - pt:catalog/contract/marketing-goal-setting
  - pt:catalog/policy/team-allocates-its-own-profit-participation
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 13)
---

# Profit participation allocation to Marketing, marketing fund: cross-domain contract

Promises Marketing (Product Team, Go-to-Market) that the marketing fund it is given is what the team itself committed from its agreed marketing portion to named marketing work. The link is inside one team but between two of its domains (Finance and Go-to-Market), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Profit participation allocation | Marketing | marketing fund | The profit share can fund marketing" (`ontologies/product-team/domain-models/context-map.md`).
- At domain level the same map has no Finance → Go-to-Market funding row; the nearest is "Finance → Product Evolution | Funding | The profit share can fund R&D (and marketing)." (open question 3).

The graph gives the same link as the capability's relation to Marketing: "destination of the marketing fund" (`pt:capability/marketing-fund-allocation`).

## Owner

Profit participation allocation (Product Team, Finance) owns the meaning of "marketing fund". Marketing is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The committed marketing fund | What the team committed from its marketing portion, and to which named marketing work | no | When the team has agreed by consensus the profit-share split that holds the commitment; that consensus commits it (`pt:catalog/contract/marketing-fund-allocation`, guarantee 1; Go-to-Market 13). A purchase paid from the fund is checked against it (guarantee 7) |
| That no marketing fund has been committed for the period | The absence of a fund | no | When asked |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* The named marketing work | What the fund is to be committed to | no | Open: the map shows nothing flowing this way; the graph names the Product marketer's "Proposals for the use of the marketing fund, for the team to agree" (capability contract, open question 5) |

## Permitted interactions

An **agreed message** between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Profit participation allocation | Make the committed marketing fund available, and say when none has been committed | Approve a campaign plan or its spend; give a proposed commitment as the marketing fund |
| Marketing | Use the marketing fund as an input to campaign plans (`pt:catalog/contract/campaign-management`, input "The marketing fund committed") *Proposed:* and to marketing goals (`pt:catalog/contract/marketing-goal-setting`, input "The marketing fund committed") | Change the commitment or commit more of the profit share; that takes the team's own decision in Profit participation allocation |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Marketing portion (marketing fund) | Product Team | In the glossary. Whether unspent funds carry over is not decided |
| Split (of the profit share) | Product Team | In the glossary; the marketing portion is part of it |
| Campaign plan | Product Team | In the glossary; the fund is an input to it, and the plan's spend is approved in Marketing |
| *Proposed.* Committed marketing fund | Product Team | In the glossary; proposed name |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| No marketing fund has been committed for the period | `pt.not-found.marketing-fund-not-found` | Before a profit share exists, funds the campaign from the team's agreed operating budget (Go-to-Market 13) |
| A commitment has been proposed and the team has not agreed the split that holds it | `pt.not-ready.marketing-fund-commitment-not-agreed` | Waits; a proposal is not the marketing fund |
| *Proposed.* Unspent marketing funds are to be carried into a later period | `pt.undecided.marketing-fund-carry-over` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`marketing-fund-allocation.md`](marketing-fund-allocation.md); [`campaign-management.md`](campaign-management.md); [`marketing-goal-setting.md`](marketing-goal-setting.md).
- Specifications: [`../specifications/marketing-fund-allocation.feature`](../specifications/marketing-fund-allocation.feature)
- Rules: [`../policies/team-allocates-its-own-profit-participation.md`](../policies/team-allocates-its-own-profit-participation.md) (point 4)
- Decisions: Product Team steward survey, Go-to-Market 13 (the split's consensus commits the fund; the operating budget funds campaigns before a profit share).

## Open questions

1. What "named marketing work" is (a campaign, a goal, a channel or other) and whether anything flows back from Marketing into Profit participation allocation. The map shows one direction only.
2. Whether unspent funds carry over.
3. The domain-level coupling: the context map's section 2 has no Finance → Go-to-Market funding row, while section 1 has this subdomain row. Parked for the Product Team context map.
