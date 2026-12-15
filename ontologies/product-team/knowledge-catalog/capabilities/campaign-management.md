---
id: pt:catalog/capability/campaign-management
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/campaign-management]
sources:
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 8)
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/marketing-materials-production
  - pt:catalog/capability/marketing-goal-setting
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-110)
---

# Campaign management

Plans, runs and reviews the team's campaigns through marketing channels and agencies. Each campaign plan and its spend is approved by the accountable role before the campaign runs; AI may then run it within the approved spend.

## Where it sits

Marketing subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Product marketer (`pt:role/product-marketer`).
- Contributing: Profit participation steward (`pt:role/profit-participation-steward`: "handover of the committed marketing fund"); Business analyst (`pt:role/business-analyst`: "insights on which campaigns work").
- The journeys also name the Account executive (`pt:role/account-executive`) at campaign delivery and capture of leads (`pt:journey/marketing-campaign`, stage 5), and the Marketing methods steward (`bss:role/marketing-methods-steward`) at campaign planning (stage 2), with no graph edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with AI-autonomous as a secondary mode. Provider: in-house. Reason given in the graph: "AI plans and reviews campaigns and runs them within an agreed budget; a role approves each campaign plan and spend."

The team runs its own campaigns. Business Support supplies methods, templates and training, not campaigns (`bss:catalog/policy/marketing-and-analytics-methods-and-training-only`). Campaigns reach prospects through marketing channels and agencies, an external party that deals with Marketing through an anti-corruption layer (Product Team context map, external parties: "Marketing channels & agencies | Marketing | campaigns | Two-way"). Engaging an outside agency is a purchase the team makes in Purchasing & outside services, within its limits (domain map, Decisions from review; `pt:journey/marketing-campaign`, stage 4); this capability does not place orders.

## Starts when

The sources show these occasions:

- the team agrees marketing goals that call for a campaign, or a launch needs one (`pt:journey/marketing-campaign`, trigger; `pt:journey/product-launch`, stage 5);
- the team commits its marketing fund from the profit share (`pt:journey/profit-funded-marketing-and-r-d`, stage 1);
- the team's sales channels change and marketing is aligned to them (`pt:journey/sales-channel-review`, stage 4);
- the team uses a shared marketing method for its own marketing (`bss:journey/marketing-method-lifecycle`, stage 6).

## Ends when

The campaign has run within its approved plan and spend and its review is approved, with results passed to Business analytics for measurement; or the plan is declined at the check and no campaign runs.

## Exceptions

Settled by decision:

- **Funding.** Until a profit share exists, the agreed operating budget may fund campaigns; a purchase paid from the marketing fund is checked against the fund; agreeing the profit-share split by consensus commits the fund (steward survey, Go-to-Market 13).
- **Prices and channels.** A campaign takes the published prices and plans and the team's chosen channels as an input (Go-to-Market 14).

Settled by the graph and the maps:

- No campaign runs and nothing is spent on it until the accountable role has approved the plan and its spend (graph, mode reason; candidate).
- A campaign is not run beyond its approved spend (graph, mode reason: "within an agreed budget").
- A campaign uses only material the accountable role has approved (`pt:catalog/capability/marketing-materials-production`).
- Business Support is asked to run the campaign: it supplies methods, templates and training only.

Not settled; each is an open question:

- Which advertising and marketing-consent rules a campaign must meet when it contacts prospects (open question 3). Who checks material is settled (below).

Settled by decision (steward survey, Marketing & Analytics Enablement 8):

- The Product marketer approves campaigns within an approach the team agreed by consensus; a plan within it needs no consensus of its own.
- The team's own material is checked against advertising and marketing-consent rules in a new Go-to-Market capability, Marketing material compliance check, using Business Support's marketing compliance guidance.

## Rules it depends on

- [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support policy).
- Product Team domain map, authority table: the team decides "the marketing approach … within limits" and allocates "its profit participation to marketing". No catalog entry states either.
- Product Team domain map, Decisions from review: the team places its own orders "within its limits, with Business Support's advice". No catalog entry states it.

## Used by

- `bss:journey/marketing-method-lifecycle`, Marketing method from identified need to retirement: stage 6, "Use of the method by teams for their own marketing".
- Also, in the graphs, not taken through phase 5 here: `pt:journey/marketing-campaign` (stages 2 and 5), `pt:journey/product-launch` (stage 5), `pt:journey/sales-channel-review` (stage 4), `pt:journey/profit-funded-marketing-and-r-d` (stage 1).

## Specification

[`../specifications/campaign-management.feature`](../specifications/campaign-management.feature)

## Contract

[`../contracts/campaign-management.md`](../contracts/campaign-management.md) (draft)

## Open questions

1. Settled (Go-to-Market 13): the "agreed budget" is the committed marketing fund, or the agreed operating budget until a profit share exists. Still open: no context-map row carries the operating budget to Marketing; the gap at stage 1 of `pt:journey/marketing-campaign` is to be updated. Needs agreement from `pt-finance`.
2. Settled (steward survey, Marketing & Analytics Enablement 8): the accountable role's approval within the marketing approach the team agreed by consensus.
3. Which advertising and marketing-consent rules govern contacting prospects by each channel (US federal and state first, then Canada; the states are not listed). Who checks the material is settled (Marketing material compliance check; Marketing & Analytics Enablement 8); the RAG holds no source, and the marketing campaign journey records the missing check at stage 3.
4. How the team asks Purchasing & outside services to engage an agency or channel: no context-map row runs from Marketing to Purchasing & outside services.
5. Whether a campaign's results and spend are reported to Team budget & P&L, and by what route: no context-map row runs from Marketing to Finance.
6. Settled (Marketing & Analytics Enablement 9): a campaign passes no disclosure gate; the decision records that it needs agreement from `mgmt-strategy-governance`. Settled (open-register pt-110, Go-to-Market 12): the corporate brand's usage rules do not bind a product brand; **Proposal** (stays a Proposal): for material naming both brands, the corporate brand's rules apply to its own name and marks.
7. What prospect data a campaign may hold and use, and under which privacy requirements (Business Support's Privacy & data protection); the Product Team context map has no row carrying privacy requirements to Marketing.
