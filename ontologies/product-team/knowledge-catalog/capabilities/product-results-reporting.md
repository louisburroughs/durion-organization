---
id: pt:catalog/capability/product-results-reporting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/product-results-reporting]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/operating-budget-planning
  - mgmt:catalog/capability/capital-allocation
  - mgmt:catalog/contract/investment-case-management
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
---

# Product results reporting

Reporting product results to the Management Team and taking in its portfolio decisions, funding and capacity. It was first drafted for the journey "Revising the budget for an unplanned need", stage 4, "Request for additional funding from the Management Team"; it is decided that extra funding is asked for by a separate funding request to Product portfolio management, which decides with Capital planning, so this capability leaves that stage (decisions from the steward survey, Finance 9).

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product roadmap & improvement**, in the Product Team's **Product Evolution** domain (`pt:subdomain/product-roadmap-improvement`).

The graph relates the capability to one other subdomain:

- **Product portfolio management** (Management Team, Strategy & Governance; `mgmt:subdomain/product-portfolio-management`): "destination of results; source of portfolio decisions". Product Team context map, Management Team: "Product roadmap & improvement | product results ⇄ portfolio decisions, funding, capacity | Two-way". Management context map, Product Teams: "Product Teams (Positivity, Product B, Product C) | Product portfolio management | Portfolio decisions, funding, capacity; product results back | Two-way".

The graph does not relate the capability to **Team budget & P&L**, and no context-map row runs between Product roadmap & improvement and Team budget & P&L, although both journeys that bring funding in use this capability beside a Team budget & P&L capability (open question 3). It is decided that the team's P&L reaches Product roadmap & improvement as an agreed message from Team budget & P&L, its one landing point (decisions from the steward survey, Product Evolution 19); the row is still to be added. It does not relate it to **Capital planning** either: the Management context map carries funding to Product Teams only through Product portfolio management (`mgmt:catalog/capability/capital-allocation`, open question 3).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Roadmap steward (`pt:role/roadmap-steward`).
- **Contributing:** Business analyst (`pt:role/business-analyst`): "Product usage and results analysis for the report".
- **Named in journey stages, with no graph edge to the capability:**
  - Team governance liaison (`pt:role/team-governance-liaison`): "Submission to the Management Team" (`pt:journey/product-results-and-portfolio-exchange`, stage 3). The graph describes the role as "carrying out what the team has decided".
  - Team finance steward (`pt:role/team-finance-steward`): beside the Roadmap steward at stage 4 of "Revising the budget for an unplanned need" and at "Receipt of portfolio decisions, funding and capacity".
  - Portfolio steward (`mgmt:role/portfolio-steward`, Management Team): the other side of the link at stage 4.

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved; secondary mode deterministic.
- **Provider:** in-house.
- **Reason given in the graph:** "Figures can be compiled by rule and the report drafted by AI; a role holder answers for what goes to the Management Team."

*Proposed* (shape only): the work is described in two parts. Outward, a **product results report** is drafted, approved by the Roadmap steward and only then handed to Product portfolio management. Inward, the **portfolio decisions, funding and capacity received** are recorded as they came and held in Product roadmap & improvement.

## Starts when

Drawn from the triggers and stages of the journeys that use the capability (candidates):

- A reporting period ends or the Management Team reviews the portfolio (`pt:journey/product-results-and-portfolio-exchange`).
- Not when the team seeks extra funding for an unplanned need (`pt:journey/budget-revision`, stage 4): that is a separate funding request to Product portfolio management, not product results (Finance 9).
- A reserved change, a risk or the completion of a retirement is to be reported to the Management Team (the other journeys under "Used by"; not examined for this draft).
- Portfolio decisions, funding or capacity arrive from Product portfolio management.

## Ends when

- Outward: Product portfolio management holds the product results report the Roadmap steward approved.
- Inward: the team holds the portfolio decisions, funding and capacity as they were received (outcome of `pt:journey/product-results-and-portfolio-exchange`: "the team holds the portfolio decisions, funding and capacity that shape its roadmap").

## Exceptions

- **The Roadmap steward does not approve the draft.** Nothing goes to the Management Team; a report sent earlier stands as it was sent.
- **Funding is received.** It does not by itself revise the team's operating budget: a revised budget is the team's consensus decision (`pt:catalog/contract/operating-budget-planning`, output "A revised agreed budget"; [Consensus, never voting](../invariants/consensus-not-voting.md)).
- **A decision on the portfolio is put forward that did not come from Product portfolio management.** It is not recorded as a portfolio decision: those decisions sit with the Management Team (Management domain map, Product portfolio management).

Not settled; each is an open question:

- The product is not yet profitable (Product Team domain map, open question 4).
- The team disagrees with a portfolio decision, or with the investment case written from its results (`mgmt.undecided.investment-case-contested-by-team` in the Management Team's catalog).
- No results exist yet for a new product.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): funding received changes the operating budget only through the team's consensus on a revised budget.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- "The Management Team sets direction, limits and standards, keeps the books, and holds reserved decisions. It is not a line manager." (Product Team context map, Management Team).
- "Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates" (`CLAUDE.md`, context-map design rules).
- The investment case is the one published message by which Product portfolio management asks Capital planning for funding for a product and team (Management context map, section 2; `mgmt:catalog/capability/capital-allocation`, Exceptions: "Funding is asked for a product by any route other than the investment case: nothing is allocated on it").

No rule is recorded for which results are reported, how often, in what period, or whether the team must agree a report before it is sent (open questions 2 and 4).

## Used by

Product Team journeys (from the graph):

| Journey | Stage |
| --- | --- |
| `pt:journey/budget-revision`, Revising the budget for an unplanned need | 4, Request for additional funding from the Management Team (to be removed from this stage in the graph: Finance 9) |
| `pt:journey/product-results-and-portfolio-exchange`, Reporting product results and receiving portfolio decisions | 2, Assembly of product results; 3, Submission to the Management Team; 6, Receipt of portfolio decisions, funding and capacity |
| `pt:journey/product-scope-change`, Changing the product's scope | 4, Referral of a reserved change to the Management Team |
| `pt:journey/product-health-and-continuity-review` | 1, Collection of results and health signals; 6, Report of risk to the Management Team |
| `pt:journey/product-retirement` | 9, Report of completion to the Management Team |

Other teams' journeys (from their graphs; not examined for this draft): `mgmt:journey/portfolio-review-cycle` (stage 1), `mgmt:journey/failing-team-response` (stage 1), `mgmt:journey/business-model-revision` (stage 1) and `bss:journey/reporting-standard-lifecycle` (stage 6).

This draft was written for the first row. The others were read for triggers and inputs only.

## Specification

[`../specifications/product-results-reporting.feature`](../specifications/product-results-reporting.feature)

## Contract

[`../contracts/product-results-reporting.md`](../contracts/product-results-reporting.md) (draft). Cross-domain: [`../contracts/product-roadmap-improvement-to-product-portfolio-management-product-results.md`](../contracts/product-roadmap-improvement-to-product-portfolio-management-product-results.md) (draft).

## Open questions

1. **How a team asks for funding beyond its budget, and which Management capability decides it.** *Settled (Finance 9):* extra funding is a separate funding request to Product portfolio management, which decides with Capital planning; it does not travel as product results, and this capability leaves stage 4 of the budget revision journey. Which Product Team capability sends the request is not named (Finance's notes). Earlier text: the journey map records the gap on stage 4: "the context map shows only 'funding' flowing into Product roadmap & improvement. Whether mgmt:capability/team-spending-decisions applies to Product Teams is unconfirmed." The Management Team's capital allocation entry records that funding asked for by any route other than the investment case is not allocated, and leaves open how an envelope changes between planning rounds. Whether the team's statement of the need and its cost travels with the product results, as its own message, or not over this link at all is not recorded. Needs agreement from `mgmt-strategy-governance`, `mgmt-finance-investor-relations` and `pt-finance`. For the steward.
2. **Which results are reported, how often and for which period.** The Management glossary says of "Product results": "Which results, and how often, is not recorded."
3. **How funding and capacity received reach Team budget & P&L and the roadmap.** The product P&L coming in is settled (Product Evolution 19: an agreed message from Team budget & P&L). No context-map row runs from Product roadmap & improvement to Team budget & P&L; whether a portfolio decision binds the roadmap's order is open in the roadmap prioritization contract (its open question 5).
4. **Whether the team must agree a report by consensus before it is sent.** The graph has one role holder answer for what goes to the Management Team; the Team governance liaison, who submits it, carries out "what the team has decided". Not recorded.
5. **"Product results": one meaning or two.** The Business Support glossary defines it as a product's actual figures (the product-level P&L view); the Management glossary as what a Product Team sends back to Product portfolio management. The Product Team glossary does not define it. Already raised in Business Support's cross-domain contract for advice (its open question 5).
6. **Funding of a product that is not yet profitable** (Product Team domain map, open question 4), and what is reported when a new product has no results.
7. **What "capacity" means on this link** (people, roles, timing) and whether it can name a person. The Management context map says an investment case asks for capacity by roles, skills and timing, "never for named people"; nothing says the same of the capacity that comes back. This entry assumes it names no person (*Proposed*), which Data Management & Security has not reviewed.
8. **Whether the capability also carries referrals, risk reports and completion reports** that other journeys send through it, or whether those are their own messages on other rows.
9. **The Team governance liaison and the Team finance steward have no graph edge to the capability**, although journey stages name them. Role questions are parked in the Management domain map's open questions.
