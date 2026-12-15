---
id: mgmt:catalog/capability/capital-allocation
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/capital-allocation]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning; Decisions from review, the corporation's own capital spending)
  - ontologies/management/domain-models/context-map.md (section 1, links of Capital planning; section 2, Strategy & Governance to Finance & Investor Relations)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C39; C-08, P-36, P-37)
---

# Capital allocation

Allocates capital across the product portfolio and sets the funding envelope for the whole portfolio: the capital available for ventures and any conditions on its use. Each venture's own envelope (amount, time box and milestones) is set within it by Product portfolio management at the investment decision (The Board, fourth open register, C-08, 11 December 2026, draft; P-56). The corporation's own capital spending is left to the Management Team's own budget.

## Where it sits

Capital planning subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The corporation's own capital spending is planned in Team budget & profit-share allocation; see [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md).

## Roles

- Accountable: Treasurer (`mgmt:role/treasurer`).
- Contributing: Portfolio steward (investment cases from the product portfolio as input to the funding envelopes); Management Team budget steward (liaison on retained funds and the corporation's own capital spending plan); Financial controller (actuals and spend against envelopes from the books).
- In the journey *Setting the people strategy and workforce plan*, the People and pay framework steward takes in the funding envelopes at stage 1 (journey map). No context-map row carries them to Human Resources; see Open questions.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: deciding where capital goes is a judgement a role holder is accountable for; AI supplies the scenarios and figures.

Decided 7 December 2026 (Finance & Investor Relations 2): the capital allocation is agreed by the Management Team's consensus and then approved by the board through Board reporting (Governance). The Treasurer prepares and records it; neither the Treasurer nor the scenarios decide it.

## Starts when

A capital planning round opens, or the strategy, the cash position or the portfolio changes materially (trigger of `mgmt:journey/portfolio-capital-allocation`, candidate). What counts as "materially" is not defined.

## Ends when

The board has approved the allocation, the portfolio has its funding envelope (with any conditions on its use) and it has passed to Product portfolio management, which sets each venture's envelope within it (C-08) ("The portfolio is shaped within the money available", Management context map). The envelope travels to teams and Financial Advisory through Product portfolio management, and it is a precondition of a venture's first-member choice and of a new product's first budget (Finance & Investor Relations 1). Recording the envelopes in the books and telling the teams follow in other capabilities (`mgmt:journey/portfolio-capital-allocation`, stage 6).

## Exceptions

Settled by a recorded decision or a map:

- The corporation's own capital spending is put forward for allocation: it is not allocated here. It is planned in Team budget & profit-share allocation (Management domain map, Decisions from review, "Who plans the corporation's own capital spending?").
- Funding is asked for a product by any route other than the investment case: nothing is allocated on it. The one published investment case is the only message from Product portfolio management (Management context map, section 2).
- The Management Team does not reach consensus, or the board does not approve: no funding envelope is set and nothing passes to Product portfolio management (Finance & Investor Relations 2).
- A venture envelope that Product portfolio management would set beyond the portfolio envelope or its conditions: it comes back to Capital planning first, and nothing beyond the portfolio envelope is set until it has (C-08; FINAL-SET, C39). Capital planning (Treasurer) widens the portfolio envelope or returns the case with the room left, and records which; it never resizes a venture envelope itself. A widening outside the board-approved budget, or above P-39's line, goes to the board first (P-39) (fifth open register, mgmt5-002, draft). Who signs a widening is not settled.
- A Product Team asks for extra funding beyond its agreed budget: the request goes to Product portfolio management, which answers with Capital planning; Capital planning gives its part (whether, and how much, the envelopes allow) to Product portfolio management only, and the decision goes back to the requesting team's Team budget & P&L (Product Team Finance 9; Confirmation 9, 10 December 2026, `ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md`).

Not settled; each is an open question:

- The capital available does not cover the investment cases received.
- An envelope has to change between planning rounds (several journeys use this capability to adjust, release or transfer an envelope).
- A product is not yet profitable (gap in the Product Team journey map): answered in principle by P-01 (Open questions 7); the release in phases is not yet in the contract.

## Rules it depends on

- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft).
- "Only disclosed figures leave the domain" (Management context map, section 2, Finance & Investor Relations). Recorded on the map; no catalog entry was written, because the disclosure policy it rests on sits in Governance and is not in the catalog. See Open questions.
- The investment case as the one published message between Product portfolio management and Capital planning, translated in Finance (Management context map, section 2). Recorded on the map; the investment case has no catalog entry yet (context map, "Define each published message").
- "Signing authority and the bank mandate" (Governance to Capital planning): bears on moving money, which sits in cash flow and treasury management, not on the allocation itself.

## Used by

- `mgmt:journey/people-strategy-and-workforce-planning`, stage 1, "Intake of corporate themes, portfolio plans and funding envelopes".
- `mgmt:journey/portfolio-capital-allocation`, stage 4, "Drafting of the capital allocation and envelopes" (its home journey).
- Also, in the graphs, not taken through phase 5: `mgmt:journey/capital-raise` (stage 1), `mgmt:journey/venture-financial-setup` (stage 2), `mgmt:journey/product-financial-wind-down` (stage 6), `mgmt:journey/corporate-strategy-cycle` (stage 8), `mgmt:journey/company-restructuring-or-transaction` (stage 2), `mgmt:journey/delegated-limit-setting` (stage 2), `mgmt:journey/portfolio-review-cycle` (stage 4), `mgmt:journey/new-venture-to-running-team` (stage 4), `mgmt:journey/product-succession-or-retirement` (stage 6), `mgmt:journey/product-sale-or-spin-off` (stage 6), `mgmt:journey/mgmt-corporate-capital-spending` (stage 2, a check against funding and cash, not an allocation); and in the Product Team graph `pt:journey/new-product-initial-budget` (stage 2), `pt:journey/budget-revision` (stage 4, removed by conflict 16: the stage is dropped and a request for extra funding is handed to Product portfolio management, decided with Capital planning; the graph edge is still to be removed), `pt:journey/product-results-and-portfolio-exchange` (stage 5) and `pt:journey/authorized-venture-handover` (stage 1).

## Specification

[`../specifications/capital-allocation.feature`](../specifications/capital-allocation.feature)

## Contract

[`../contracts/capital-allocation.md`](../contracts/capital-allocation.md) (draft). Cross-domain: [`../contracts/capital-planning-to-product-portfolio-management-funding-envelopes.md`](../contracts/capital-planning-to-product-portfolio-management-funding-envelopes.md) (draft).

## Personal data

None. An investment case asks for capacity (roles, skills, timing), never for named people (Management context map, section 2), and a funding envelope is set for a product and team, never for a person.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. Points still needed are in Open questions 9.

## Open questions

1. **Where approval of the allocation sits: settled.** Management Team consensus, then the board's approval through Board reporting (Finance & Investor Relations 2). The journey `mgmt:journey/portfolio-capital-allocation`, stage 5, still needs its consensus and board stages; what follows a board refusal is not recorded.
2. **How a funding envelope reaches Human Resources.** The people strategy journey takes in funding envelopes at stage 1 and names "Capital planning: funding envelopes" as where it comes from, but no context-map row runs from Capital planning to Talent acquisition. The only row out of Capital planning to another domain's planning is to Product portfolio management, which in turn sends "Team capacity needs" to Talent acquisition. Whether Human Resources reads the envelopes directly or through the portfolio is not recorded.
3. **How a funding envelope reaches a team: settled.** Through Product portfolio management (Finance & Investor Relations 1), as the context maps already have it ("Portfolio decisions, funding, capacity"). No row runs from Capital planning to a team or to Financial Advisory, and none is needed.
4. **What a funding envelope contains: answered in part** (C-08 and P-36, fourth open register, 11 December 2026, draft). The portfolio envelope set here is the capital available for ventures and any conditions on its use; each venture's envelope (amount, time box and milestones) is set within it by Product portfolio management, with P-36's standing default (a review, never automatic closure, when losses exceed the envelope for two consecutive quarters or a milestone is missed by more than one quarter; figures are Proposals, not checked). No company-wide figures. Settled since: no envelope is set for the Business Support, Technical and Management Teams, which work from their operating budgets; only Product Team ventures have one (fifth open register, mgmt5-004 (b), draft). The graph description still says "each product and team"; see the notes for the graph change.
5. What happens when the capital available does not cover the investment cases, and how cases are ranked. The context map says only that capital follows the strategic priorities.
6. How and when an envelope is changed, released or transferred between planning rounds, and whether that is this capability or one of its own.
7. **Funding of products not yet profitable: answered** (The Board, P-01, third open register item bss3-049, 10 December 2026, draft): each approved product gets its own funding envelope, an amount and a period from its costed business model, set by the Management Team at the investment decision, released in phases and reviewed at each one. No figure is set; the amount depends on capital not yet raised. How the phases are set and what a review tests (P-56: time box and milestones set in Product portfolio management) are not yet written into this capability's contract. The funding is a loss carried forward, repaid from later profit before any participation is paid (fourth open register, P-37).
8. "Only disclosed figures leave the domain": which figures of the allocation may leave Finance & Investor Relations, and to whom, depends on Governance's disclosure policy, which is not in the catalog.
9. Outside evidence is missing (US first, Delaware for the entity; then Canada): whether the corporation's governing documents or Delaware corporate law reserve approval of capital allocation to the board; whether investor agreements restrict the use of capital raised; whether credit facility covenants limit the allocation. None of these documents is in the RAG.
10. The financial exposure that Capital planning reports to Enterprise risk ("Funding gaps and commitments are risk") may arise from an allocation; the graph does not tie this capability to that link.
