---
id: pt:catalog/contract/product-business-model-outline
status: accepted
steward: pt:role/venture-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/product-business-model-outline
graph_nodes: [pt:capability/product-business-model-outline]
sources:
  - pt:catalog/capability/product-business-model-outline
  - pt:catalog/specification/product-business-model-outline
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/financial-advice-is-advisory
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-051; P-36; C-08)
---

# Product business model outline: capability contract

Promises whoever prepares a venture proposal, and Product portfolio management which weighs it, that a business model outline in a proposal has been approved by the accountable role on assumptions that role has stated, and that it sets out how the proposed product would earn and what it would need before it pays for itself. It sits in **New product & ontology proposals** (Product Team, Product Evolution). `mgmt:journey/new-venture-to-running-team` uses it at stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The proposed product | The new product idea the proposal is for | New product & ontology proposals | no | always |
| The assumptions | What the earnings and funding needs are modelled from | Venture proposer (candidate role), who must own them (graph, mode reason) | no | always |
| Commercial analysis from the existing product | Analysis drawn from the existing product | Business analyst (candidate role) | no | *Proposed:* Open |
| Experience of plans, prices and subscriptions | What the existing product has shown | Pricing & subscriptions (graph edge). *Proposed:* Open: no context-map row carries it | no | *Proposed:* Open |
| Explanation of product economics | How product economics work, for the outline | Product economics & profit participation (Business Support Team; graph edge). *Proposed:* Open: no context-map row carries it into this subdomain | no | *Proposed:* Open |
| Pricing advice for the proposed product | Pricing options and the effect of each, as advice, given on the team's request | Pricing, budgeting & expense advisory (Business Support Team), on the two-way row "pricing advice for a proposed product, on request, from New product & ontology proposals, and the advice back" (open register 2, Q-089 (a), second confirmation cycle, 10 December 2026). Event `bss:event/pricing-advice/proposed-product-pricing-options-given` on `bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice` (third open register bss3-032) | no | when the team has asked for it; never a precondition of the outline or of the venture proposal (`bss:catalog/policy/financial-advice-is-advisory`) |
| The approval of the outline | That the accountable role approves the drafted outline, *Proposed:* or declines it | Venture proposer (candidate role) | no | always, before the outline is part of a proposal |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The business model outline | How the proposed product would earn, what it would need before it pays for itself, and the assumptions behind both | New product & ontology proposals (`pt:capability/new-venture-proposal`); with the proposal, Product portfolio management (Management Team) | no |
| A request for pricing advice | That the team asks for pricing advice for the proposed product, with the pricing question; the team's choice, never a gate. Event `pt:event/product-business-model-outline/proposed-product-pricing-advice-requested`, emitted by `propose-business-model-outline` (id adopted by the fourth open register pt4-051; no separate request operation) | Pricing, budgeting & expense advisory, Business Support Team (same two-way row and contract; open register 2, Q-089 (a)) | no |

`pt:journey/new-product-initial-budget` also has the outline received in Team budget & P&L of the new or receiving team; no context-map row carries it there (open question 4).

## Preconditions

1. A venture proposal is being prepared for a new product idea (scenario "An approved outline becomes part of the venture proposal", Given).
2. *Proposed.* The accountable role has stated the assumptions the outline rests on (same scenario; "An outline without owned assumptions is not approved"; graph, mode reason).
3. *Proposed.* Before the outline is part of a proposal: the accountable role has approved it ("An outline that is not approved is not part of a proposal"; rests on the candidate mode).

## Guarantees

1. An approved outline states how the proposed product would earn and what it would need before it pays for itself, with its assumptions ("An approved outline becomes part of the venture proposal"; graph description).
2. *Proposed.* An outline is never approved on assumptions the accountable role has not stated ("An outline without owned assumptions is not approved").
3. *Proposed.* An outline that is not approved is never part of a venture proposal ("An outline that is not approved is not part of a proposal").
4. The outline requests no funding and is not an investment case: it reaches Product portfolio management only as part of the proposal and nothing is sent to Capital planning ("The outline asks for no funding"; Management context map, section 2).
5. *Proposed.* The outline names no person and holds no personal data (Inputs and Outputs; no scenario).
6. What the outline says the product would need before it pays for itself is the costed business model from which the Management Team, at the investment decision, sets the product's own funding envelope and period, released in phases and reviewed at each one (third open register P-01, bss3-049, 10 December 2026; draft). The outline sets no envelope (scenario "The outline gives the costed model and sets no envelope").
7. The outline is read against incubation criteria set per venture: the envelope, time box and milestones are set in Product portfolio management when the venture is authorized, within the portfolio envelope set in Capital planning; there are no company-wide figures. Unless the authorization says otherwise, a review (never automatic closure) opens when losses exceed the envelope for two consecutive quarters, or a milestone is missed by more than one quarter (fourth open register P-36, pt4-077, and C-08, The Board, 11 December 2026; draft; the agents' note stands: figures are Proposals, none checked against a Durion number; the default kept by fifth open register P-25, pt5-070, The Board, 11 December 2026, and rechecked after the first venture's results). The outline sets none of these (same scenario).

It promises nothing about whether the product will be funded, or whether its pricing fits any limit (open question 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Approval is asked for and the assumptions have not been stated | `pt.not-ready.business-model-assumptions-not-stated` | The outline is not approved (guarantee 2) | Have the accountable role state the assumptions |
| *Proposed.* The outline is asked for as part of a proposal and has not been approved | `pt.not-ready.business-model-outline-not-approved` | It is not part of the proposal (guarantee 3) | Take the draft to approval |
| *Proposed.* The drafted outline is declined at approval | `pt.declined.business-model-outline-not-accepted` | The draft does not stand | Change the draft and propose it again |
| *Proposed.* An outline is looked for and none exists for the proposed product | `pt.not-found.business-model-outline-not-found` | Nothing is returned as an outline | Have one prepared |

## Rules enforced

`mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team`: guarantee 4. `bss:catalog/policy/financial-advice-is-advisory`: the pricing advice input is never a precondition. It also upholds a statement with no catalog entry: the investment case is the one published message to Capital planning (Management context map, section 2; guarantee 4).

## Related capabilities

Edges to capabilities of `mgmt:journey/new-venture-to-running-team` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New venture proposal (`pt:capability/new-venture-proposal`) | requires | Product business model outline | The outline is set out "as part of a new product proposal" (graph description); the proposal's precondition 1 |
| Product business model outline | precedes | Investment case management (`mgmt:capability/investment-case-management`) | Stage 1 before stage 2. Mere order: no source says the case is drawn from the outline (open question 3) |

Not reported: an edge from Opportunity assessment (reported in that contract as `precedes`).

## Links

- Capability entry: [`../capabilities/product-business-model-outline.md`](../capabilities/product-business-model-outline.md)
- Specification: [`../specifications/product-business-model-outline.feature`](../specifications/product-business-model-outline.feature)
- Rules: [`venture-authorization-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/venture-authorization-reserved-to-the-management-team.md); [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions: third open register P-01 (bss3-049), P-56 (pt3-061) and bss3-032; fourth open register pt4-051, P-36 and C-08; fifth open register P-25 (pt5-070); open register 2, Q-089 (a).
- Cross-domain contracts it relies on: [`new-product-ontology-proposals-to-product-portfolio-management-proposals`](new-product-ontology-proposals-to-product-portfolio-management-proposals.md) carries the outline as part of the proposal; [`bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice`](../../../business-support/knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md) carries the pricing advice request and the advice back (bss3-032).

## Open questions

1. What an outline must contain. *Settled in part (third open register P-56, pt3-061):* incubation criteria take the form of a funding envelope, a time box and milestones set by Product portfolio management at authorization, with a review (never automatic) after missed milestones, losses beyond the envelope over a set number of periods, or a team that cannot keep the product supported. *Settled (fourth open register P-36 and C-08, 11 December 2026):* the figures are set per venture at authorization, with the standing default review of guarantee 7; `pt.undecided.incubation-criteria-undefined` is no longer raised here.
2. *Settled (third open register P-01, bss3-049, 10 December 2026; draft):* a product that is not yet profitable has its own funding envelope and period, set by the Management Team at the investment decision from its costed business model, released in phases and reviewed at each one (guarantee 6). No figure is proposed. `pt.undecided.funding-of-unprofitable-product` retires.
3. How the outline relates to the investment case prepared at stage 2.
4. No context-map row carries Pricing & subscriptions' experience or Business Support's explanation of product economics into this subdomain, or the outline to Team budget & P&L of the new or receiving team. Pricing advice for the proposed product is settled (open register 2, Q-089 (a)): it comes and goes on its own two-way row with Pricing, budgeting & expense advisory, as a conditional input only.
5. Whether pricing assumptions must fit the team pricing limit of the existing product.
