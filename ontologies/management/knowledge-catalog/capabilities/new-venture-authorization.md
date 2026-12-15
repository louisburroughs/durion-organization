---
id: mgmt:catalog/capability/new-venture-authorization
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/new-venture-authorization]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 12)
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Product portfolio management; Team Management, Consensus decisions & escalation; Decisions from review, "How do the executives fit a Management Team that decides by consensus?" and "How are the Management Team's own deadlocks resolved?"; open question 6)
  - ontologies/management/domain-models/context-map.md (section 1, Strategy to Product portfolio management, Product portfolio management to Talent acquisition; section 3, Product Teams and Product portfolio management)
  - ontologies/management/domain-models/journey-map.md (Authorizing and establishing a new venture)
  - ontologies/product-team/domain-models/domain-map.md (New product & ontology proposals)
  - ontologies/product-team/domain-models/context-map.md (design rule 4; section 4, Management Team)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:rag/organizational-operating-model
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
  - mgmt:catalog/capability/consensus-decision-making
  - mgmt:catalog/capability/investment-case-management
  - mgmt:catalog/capability/strategic-theme-setting
---

# New venture authorization

Decides whether a proposed new product or ontology becomes a funded venture with its own Product Team.

## Where it sits

Product portfolio management subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map lists "authorizing new ventures" among what the subdomain holds.

## Roles

- Accountable: Portfolio steward (`mgmt:role/portfolio-steward`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`), "Strategic fit of the proposed venture"; Chief technology officer (`mgmt:role/chief-technology-officer`), "Technical feasibility of the proposed product or ontology".
- On the other side: Venture proposer (`pt:role/venture-proposer`, Product Team), which submits the proposal and receives the decision.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "Committing capital and people to a new venture is an accountable decision; AI evaluates the proposal and its assumptions."

**Whose decision it is.** The operating model and the Product Team domain map say "the Management Team decides whether to authorize a new venture". In the Management Team "consensus stays the rule", and Governance's list of decisions that belong to the CEO or the CTO has one entry, which is not this one (Management domain map, Decisions from review). The candidate journey pairs this capability with Consensus decision-making at its stage 3. This entry therefore treats the venture decision as the Management Team's own decision by consensus, which this capability prepares, takes to the team, records and returns. That reading is put to the steward (open question 1).

## Starts when

A proposal for a new product or ontology is submitted to Product portfolio management (context map: "Proposals for new products or ontologies", from Product Teams). The candidate journey's trigger also names the Technical Team and the Management Team as proposers; no context-map row carries a proposal from either (open question 4).

## Ends when

The proposal is either authorized as a venture or declined with reasons (journey outcome, candidate), the decision is recorded, and it has been returned to the proposing team (context map: "decisions on new ventures", back to Product Teams).

## Exceptions

Settled by the maps or by recorded decisions:

- A proposing team does not authorize its own venture, and does not replace its product mandate with a new product ([policy](../policies/venture-authorization-reserved-to-the-management-team.md)).
- An evaluation prepared with AI decides nothing: the proposal is authorized or declined only by the Management Team's decision (graph, mode reason).
- While the Management Team has not reached consensus, the proposal is neither authorized nor declined ([Consensus decision-making (common)](common-consensus-decision-making.md), guarantee 3: a matter without consensus stays undecided). The Management Team's own deadlocks go first to Business Support's coaching and then to the CEO or the CTO (Management domain map, Decisions from review).
- **Two envelopes, in two steps** (The Board, C-08, 11 December 2026, replacing "authorizing a venture sets no funding envelope"): Capital planning sets the funding envelope for the whole portfolio, the capital available for ventures and any conditions on its use ([Capital allocation](capital-allocation.md)). Product portfolio management sets each venture's envelope (amount, time box and milestones) within it at the investment decision (P-56). A venture envelope that would go beyond the portfolio envelope or its conditions goes back to Capital planning first. The venture envelope then travels from Product portfolio management as the precondition of first-member choice and the first budget.
- **No company-wide figures** (The Board, P-36, 11 December 2026): the envelope, time box and milestones are set per venture when it is authorized. Unless the authorization says otherwise, a review (never automatic closure) opens when losses exceed the envelope for two consecutive quarters, or a milestone is missed by more than one quarter. The figures are Proposals, not checked against any Durion number.
- A member of the Management Team with a personal stake in the proposal declares it and stands aside under Governance's conflict-of-interest rule ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 4 to 8; P-40 on what standing aside covers).

Not settled; each is an open question:

- What a proposal is judged on.
- A proposal that does not follow the corporate themes and goals.
- A proposal authorized in part, with conditions, or sent back for more work.
- A decision that is later revisited, or an authorized venture that is never funded.

## Rules it depends on

- [Authorizing a new venture is reserved to the Management Team](../policies/venture-authorization-reserved-to-the-management-team.md) (draft).
- [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team catalog), as the common consensus slot applies it to every team.
- The corporate themes and goals the strategic fit is judged against: [Strategic theme setting](strategic-theme-setting.md) (draft).
- Governance's conflict-of-interest rule, which every team applies ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 4 to 8: the member with the stake declares it and stands aside; P-40 on what standing aside covers); its text is not yet published.

## Used by

- `mgmt:journey/new-venture-to-running-team`, stage 3, "Authorization decision", with Consensus decision-making.
- Also, in the graphs, not taken through phase 5: `mgmt:journey/venture-financial-setup` (stage 1), `pt:journey/new-product-proposal` (stage 7), `pt:journey/new-product-initial-budget` (stage 1) and `tech:journey/new-product-ontology-start` (stage 1).

## Specification

[`../specifications/new-venture-authorization.feature`](../specifications/new-venture-authorization.feature)

## Contract

[`../contracts/new-venture-authorization.md`](../contracts/new-venture-authorization.md) (draft). The decision returns to the proposing team under [`product-portfolio-management-to-new-product-ontology-proposals-venture-decisions`](../contracts/product-portfolio-management-to-new-product-ontology-proposals-venture-decisions.md) (draft).

## Open questions

1. Settled (Strategy & Governance 1, 12): the authorization is the Management Team's consensus decision.
2. **What a proposal is judged on.** No criteria for judging a proposal are recorded. The incubation shape is set as draft policy content (The Board, P-56, 10 December 2026): Product portfolio management sets an envelope, a time box and milestones for the new product, with figures decided later; and each approved product gets its own funding envelope and period from its costed business model, set by the Management Team at the investment decision and released in phases, reviewed at each (P-01; no figure proposed). The Product Team graph's gap "Incubation criteria for new products are open" can be narrowed to the figures (listed for the graph). The CEO contributes strategic fit and the CTO technical feasibility (graph); how either weighs is not recorded.
3. Settled (Strategy & Governance 12): venture authorization requires an approved investment case; a funding envelope requires the authorization, and the authorization lapses without one.
4. Settled (Strategy & Governance 12): a proposal from any team carries all three parts, a proposed ontology included. No context-map row carries a proposal from the Technical or Management Team.
5. **Team capacity needs.** The graph relates this capability to Talent acquisition as "destination of team capacity needs", and the context map has a row "Team capacity needs" from Product portfolio management to Talent acquisition. The journey first uses Human Resources capabilities at stage 5, with Venture establishment. Whether the authorization itself sends capacity needs, or only the establishment does, is not recorded; no such output is written here.
6. **Conditions, partial authorization and return for rework.** Only "authorized" and "declined with reasons" are recorded.
7. **What happens after a decline.** A declined proposal ends "declined" (Strategy & Governance 12). Whether it may be submitted again, and whether the proposing team can contest the decision, is not recorded. The decision must not become a routine gate on a team's own product: it concerns a new venture only.
8. **What "venture" and "venture proposal" mean** and what a proposal must contain. Neither term is in a glossary.
9. Role question, parked: who holds the Portfolio steward role (Management domain map, open question 7).
