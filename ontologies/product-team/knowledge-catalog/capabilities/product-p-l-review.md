---
id: pt:catalog/capability/product-p-l-review
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/product-p-l-review]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/capability/product-p-l-reporting
  - bss:catalog/contract/product-results-explanation
  - bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation
  - bss:catalog/policy/financial-advice-is-advisory
  - mgmt:catalog/capability/team-and-consolidated-bookkeeping
  - pt:catalog/contract/product-results-reporting
---

# Product P&L review

Reading and interpreting the product's profit and loss from the books the Management Team keeps, so the team can act on it.

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it. It is written for `pt:journey/product-results-and-portfolio-exchange`, stage 1 ("Preparation of the product P&L"); the capability's other journeys were read for triggers and outcomes only.

## Where it sits

Subdomain **Team budget & P&L**, in the Product Team's **Finance** domain (`pt:subdomain/team-budget-pl`). The domain map gives the subdomain "The team's operating budget and its product P&L, with Business Support's advice. The Management Team keeps the books."

The graph relates the capability to two subdomains of other teams:

- **Accounting & financial reporting** (Management Team, Finance & Investor Relations): "the books the P&L is drawn from". No context-map row carries the books from there to a Product Team; the Management Team's bookkeeping entry records the same gap (`mgmt:catalog/capability/team-and-consolidated-bookkeeping`, open question 5).
- **Product economics & profit participation** (Business Support Team, Financial Advisory): "explanation of the team P&L and product economics". The row that carries it is "team P&L explained, profit participation", which the Product Team context map ends in **Profit participation allocation**, not in Team budget & P&L. Both subdomains are in the Finance domain, whose subdomains share a kernel that includes the P&L (context map, "Inside each domain": "Budget, P&L, profit share, purchase"), so the explanation can be used here without a row of its own. The difference between the graph and the map is recorded as an open question in Business Support's entries and here (open question 1).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Team finance steward (`pt:role/team-finance-steward`): keeps the product P&L current and understood so the team can decide on it by consensus, without authority over members' decisions.
- **Contributing:** Pricing steward (`pt:role/pricing-steward`): "Interpretation of subscription revenue lines in the P&L".
- **Named at stage 1 of this journey:** the Team finance steward, with the Product economics analyst (Business Support Team, `bss:role/product-economics-analyst`) through Product P&L reporting and Product results explanation.

## How it is done

Candidate, from the graph:

- **Mode:** AI-autonomous, with AI-assisted as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "AI can read and explain the P&L each period unprompted; members only step in to decide what to do about it."

## Starts when

From the journeys that use the capability (candidates):

- The Management Team closes a period and the team's P&L is available (`pt:journey/product-p-l-review`, trigger). Business Support has reported and explained the product P&L (stage 2 of that journey).
- A reporting period ends or the Management Team reviews the portfolio, and the product P&L is prepared for the product results (`pt:journey/product-results-and-portfolio-exchange`, trigger and stage 1).
- The commercial results report is read alongside the product P&L (`pt:journey/commercial-results-reporting`, stage 4); financial risks are identified (`pt:journey/financial-risk-reporting`, stage 1); results and health signals are collected (`pt:journey/product-health-and-continuity-review`, stage 1).

## Ends when

- The team has a reading of its product P&L for the closed period: what the period's results are and what drove them, as the team understands them, held in Team budget & P&L. The Team finance steward can review the reading after it is made (candidate mode).
- In `pt:journey/product-p-l-review`, the reading goes to the team's agreement of follow-up actions (stage 4), which is a consensus decision of the team, not part of this capability.
- In this journey, the product results are assembled next (stage 2, Product results reporting, in Product roadmap & improvement). No context-map row carries the reading there; the Product results reporting contract records the same gap (`pt:catalog/contract/product-results-reporting`, open question 3). See open question 3.

## Exceptions

- **The period is not closed, or Business Support has not yet reported and explained the product P&L for it.** No reading is made for that period.
- **The team wants to read its books directly.** No context-map row carries the books from Accounting & financial reporting to a Product Team, and the Management Team's contract gives nothing on an unrecorded link (`mgmt.undecided.team-books-readers`). The reading rests on what Business Support reports and explains.
- **The team disagrees with a figure.** The figure stays as reported; where a disputed figure goes is undecided on Business Support's side (`bss.undecided.disputed-figure-route`).
- **The team asks how a shared cost reached its product.** The cost allocation method is not defined (Product Team domain map, open question 4; `bss.undecided.cost-allocation-method-not-defined`).
- **The review after the reading finds it wrong.** Not recorded what follows (open question 5).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): what the team does about its P&L is decided by consensus; the reading decides nothing.
- [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (`bss`, policy): the explanation the reading rests on informs and never approves.

Recorded statements this capability rests on, for which no catalog rule entry exists here and which this entry does not turn into rules:

- "The Management Team keeps the books" (Product Team domain map, Finance, Team budget & P&L). The reading changes no figure in the books.
- The Management Team handles finance transactions; Business Support keeps product economics "to explain each team's numbers" (Business Support domain map, Decisions from review, "Who handles finance transactions?").

## Used by

Product Team journeys (from the graph):

| Journey | Stage |
| --- | --- |
| `pt:journey/product-results-and-portfolio-exchange`, Reporting product results and receiving portfolio decisions | 1, Preparation of the product P&L |
| `pt:journey/product-p-l-review`, Reviewing the product P&L after a period closes | 3, Team review of the P&L |
| `pt:journey/commercial-results-reporting`, Reporting commercial results | 4, Reading alongside the product P&L |
| `pt:journey/financial-risk-reporting`, Identifying and reporting the product's financial risks | 1, Identification of financial risks |
| `pt:journey/product-health-and-continuity-review`, Reviewing product health and continuity | 1, Collection of results and health signals |

Other teams' journeys (from their graphs):

| Journey | Stage |
| --- | --- |
| `bss:journey/product-pl-explanation` | 5, Walk-through of the results with the team |
| `mgmt:journey/failing-team-response`, Determining and responding to a failing Product Team | 2, Hearing of the team (a proposed step) |
| `mgmt:journey/profit-participation-rule-change`, Changing the profit participation rules | 1, Intake of the change need |

## Specification

[`../specifications/product-p-l-review.feature`](../specifications/product-p-l-review.feature)

## Contract

[`../contracts/product-p-l-review.md`](../contracts/product-p-l-review.md) (draft)

## Open questions

1. **Where the explained P&L arrives in the team.** The graph relates this capability (and Business Support's explanation) to Team budget & P&L; the Product Team context map ends the row "team P&L explained, profit participation" in Profit participation allocation. Inside the Finance domain the two share a model, so nothing is blocked; whether the row should name Team budget & P&L is for the maps' owners. Needs agreement from `bss-financial-advisory`.
2. **Whether the team reads its own books**, or only the P&L Business Support reports and explains. The graph says the P&L is read "from the books the Management Team keeps"; no row carries the books to a Product Team. Needs agreement from `mgmt-finance-investor-relations`.
3. **How the reading reaches Product results reporting** (stage 2 of this journey). No context-map row runs between Team budget & P&L and Product roadmap & improvement. Needs agreement from `pt-product-evolution`.
4. **What a reading must contain, and for which period.** No report definitions or reporting standards are recorded (Business Support's open questions on the P&L view), and the budget period is not recorded.
5. **What follows when the review after the reading finds it wrong.** The mode lets AI make the reading unprompted, reviewed afterwards; nothing says what happens to a wrong reading the team may already have used.
6. **Whether the P&L ever shows one person's pay** (payroll costs are recorded in each team's books). If so, the reading would hold personal data. Needs agreement from `mgmt-finance-investor-relations` and `bss-data-management-security`.
7. **Cost allocation and profit definitions** are not defined (Product Team domain map, open question 4).
8. The roles are candidates; who holds them is a role question, parked in the Management domain map's open questions.
