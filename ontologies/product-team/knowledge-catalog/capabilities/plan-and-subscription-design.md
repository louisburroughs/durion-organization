---
id: pt:catalog/capability/plan-and-subscription-design
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/plan-and-subscription-design]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; Decisions from review, record of promised service levels)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/customer-contract-register
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-052)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-032)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-035)
---

# Plan and subscription design

Defines the product's plans and subscription tiers and what each includes, including the service levels and guarantees each plan offers. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Pricing & subscriptions subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) Sales & customer contracts sells the plans and keeps the record of the service levels promised to each customer, which plan design reads (graph; context map, section 1: "Sales & customer contracts | Pricing & subscriptions | Service levels promised to each customer"). Financial Advisory's explanations and analyses reach the team as one message, "team P&L explained", landing in Team budget & P&L; Pricing & subscriptions reads it there and has no message of its own from Financial Advisory (steward survey, Financial Advisory 3).

## Roles

- Accountable: Pricing steward (`pt:role/pricing-steward`).
- Contributing: Account executive (`pt:role/account-executive`): "Service levels promised to customers, from the contract register"; Business analyst (`pt:role/business-analyst`): "Usage and customer analysis behind the plan tiers".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: plans commit the team to service levels and guarantees it must be able to keep; AI models tiers and drafts definitions.

## Starts when

A new product, a market or cost change, analysis findings or a launch calls for new or revised plans (trigger of *Introducing or changing prices and plans*; stage 2, "Design of the plans and their service levels").

## Ends when

It has been confirmed in SRE that the service levels each plan offers can be kept, the team has agreed the plans by consensus (stage 5, "Team agreement of prices and plans"), and they stand as the product's plans, each stating what it includes and the service levels and guarantees it offers; or the draft is dropped. Agreed plans are priced ([Price setting](price-setting.md)), handed over for configuration in the billing service ([Agreed price and plan handover](billing-service-configuration.md); they are configured in Revenue collection & billing operations, steward survey, Go-to-Market 5) and sold through Sales & customer contracts.

## Exceptions

Settled by a recorded rule or decision:

- Plan design keeps no record of its own of what was promised to a customer: it reads the promised service levels from the contract register ([policy](../policies/team-keeps-its-customer-contract-register.md), point 3; the second half of that point is *Proposed* there).
- Plans are the team's own to set, within the team pricing limit ([policy](../policies/prices-and-plans-within-the-team-pricing-limit.md)).
- Every new plan and every plan change is agreed by the team's consensus, and it is confirmed in SRE that a plan's service levels can be kept before the team agrees it (steward survey, Go-to-Market 6).
- A plan changed or withdrawn while customers subscribe to it does not move them at once: they keep their terms until renewal, and they are told and moved then from Customer success & accounts (steward survey, Go-to-Market 14).

- SRE's confirmation (`pt:capability/plan-service-level-confirmation`, open register pt-052) records the drafted plan it refers to and, for each service level the plan offers, the level, whether SRE confirms it can be met, its basis (measured reliability with the period measured, or "the team's recorded target" where nothing is measured), approved or declined by the Site reliability engineer, and the date. Pricing & subscriptions reads the same fields through the `requires` edge, with no new row (open register 2 pt2-032).

Not settled; each is an open question:

- The team cannot reach consensus on the plans: the general route applies ([Consensus decision-making](consensus-decision-making.md)).

## Rules it depends on

- [The team sets its own prices and plans, within the team pricing limit](../policies/prices-and-plans-within-the-team-pricing-limit.md) (Product Team, draft).
- [The team keeps its own customer contract register, with the service levels promised to each customer](../policies/team-keeps-its-customer-contract-register.md) (Product Team, draft).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): the journey has the team agree prices and plans (stage 5).

## Used by

- `pt:journey/price-and-plan-change` (*Introducing or changing prices and plans*), stage 2, "Design of the plans and their service levels".
- Product Team journey map: self-service sign-up (stage 1, "Offer of published plans and standard terms"); the launch journey (stage 3, "Preparation of plans and prices for the release"); the billing integration journey (stage 1, "Receipt of the plan or price change").
- Business Support journey map: the pricing advice journey, stage 5. Management journey map: the plan and price journey, stage 1, "Design of the plan and price".

## Specification

[`../specifications/plan-and-subscription-design.feature`](../specifications/plan-and-subscription-design.feature)

## Contract

[`../contracts/plan-and-subscription-design.md`](../contracts/plan-and-subscription-design.md) (draft)

## Open questions

1. What a plan definition must hold, and what a "service level" or "guarantee" in a plan consists of. Neither is defined (the same gap as the register's "promised service level").
2. Settled (steward survey, Go-to-Market 6; open register pt-052): it is confirmed in SRE that a plan's service levels can be kept before the team agrees it, through the new candidate `pt:capability/plan-service-level-confirmation`; this capability `requires` it and no SRE to Pricing & subscriptions row is drawn.
3. Settled (steward survey, Go-to-Market 6): every plan is agreed by the team's consensus.
4. Settled (steward survey, Go-to-Market 14): customers on a changed or withdrawn plan keep their terms until renewal; they are told and moved then from Customer success & accounts, and Subscription order handling makes the change.
5. Whether a service level may be promised to one customer beyond what its plan offers (Customer terms negotiation, open question 7).
6. Whether the team pricing limit bounds anything about a plan other than its price.
7. What law requires a plan's terms to state to a customer, for example on renewal and cancellation (US federal and the customers' states, which are not listed; then Canada). Not in the RAG; no rule is stated.
