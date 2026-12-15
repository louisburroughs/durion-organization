---
id: pt:catalog/capability/product-p-l-review
status: accepted
steward: pt:role/team-finance-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-095)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-29, P-33)
---

# Product P&L review

Reading and interpreting the product's profit and loss from the books the Management Team keeps, so the team can act on it.

It is written for `pt:journey/product-results-and-portfolio-exchange`, stage 1 ("Preparation of the product P&L"); the capability's other journeys were read for triggers and outcomes only.

## Where it sits

Subdomain **Team budget & P&L**, in the Product Team's **Finance** domain (`pt:subdomain/team-budget-pl`). The domain map gives the subdomain "The team's operating budget and its product P&L, with Business Support's advice. The Management Team keeps the books."

The graph relates the capability to two subdomains of other teams:

- **Accounting & financial reporting** (Management Team, Finance & Investor Relations): "the books the P&L is drawn from". Actuals from the books reach Team budget & P&L on the row "Actuals from the books, including issued credits and refunds as costs" (Finance 8); no row gives a Product Team the books themselves; the Management Team's bookkeeping entry records the same gap (`mgmt:catalog/capability/team-and-consolidated-bookkeeping`, open question 5).
- **Product economics & profit participation** (Business Support Team, Financial Advisory): "explanation of the team P&L and product economics". It was decided (Business Support survey decisions, Financial Advisory 3) that Financial Advisory's explanations reach a Product Team as one message, "team P&L explained", landing in **Team budget & P&L**; Profit participation allocation and Pricing & subscriptions read it there.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Team finance steward (`pt:role/team-finance-steward`): keeps the product P&L current and understood so the team can decide on it by consensus, without authority over members' decisions.
- **Contributing:** Pricing steward (`pt:role/pricing-steward`): "Interpretation of subscription revenue lines in the P&L".
- **Named at stage 1 of this journey:** the Team finance steward, with the Product economics analyst (Business Support Team, `bss:role/product-economics-analyst`) through Product P&L reporting and Product results explanation.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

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
- In this journey, the product results are assembled next (stage 2, Product results reporting, in Product roadmap & improvement). The reading reaches it as the agreed message "The team's P&L" from Team budget & P&L, its one landing point (Product Evolution 19). See open question 3.

## Exceptions

- **The period is not closed, or Business Support has not yet reported and explained the product P&L for it.** No reading is made for that period.
- **The team wants to read its books directly.** Actuals from the books reach Team budget & P&L on the row "Actuals from the books, including issued credits and refunds as costs" (Finance 8); no row gives a Product Team the books themselves from Accounting & financial reporting, and the Management Team's contract gives nothing on an unrecorded link (`mgmt.undecided.team-books-readers`). The reading rests on what Business Support reports and explains.
- **The team disagrees with a figure.** Not an error of this capability (open register 2, Q-095, second confirmation cycle, 10 December 2026). The figure stays as reported; the team raises the dispute with Product economics & profit participation, which takes up a dispute of any figure of an explained P&L first (Financial Advisory 9, wide reading); a dispute about the rules goes on to Accounting & financial reporting, where a wrong figure in the books is corrected.
- **The team asks how a shared cost reached its product.** Until a cost allocation method is agreed, the P&L view is built on an interim method it states and is labelled provisional (Financial Advisory 2); the reading carries the method and the label and never presents a provisional figure as final. The method chosen is direct costs only, with corporate costs not allocated to products (P-29 option A; open question 7).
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

1. *Settled* (Financial Advisory 3): the explained P&L arrives in Team budget & P&L as one message, "team P&L explained"; Profit participation allocation and Pricing & subscriptions read it there. The context-map row now ends in Team budget & P&L (bss2-021; Q-089).
2. **Whether the team reads its own books**, or only the P&L Business Support reports and explains. The graph says the P&L is read "from the books the Management Team keeps"; actuals from the books reach Team budget & P&L (row "Actuals from the books, including issued credits and refunds as costs", Finance 8), and it is open whether the team reads more than the actuals. Needs agreement from `mgmt-finance-investor-relations`.
3. Settled (Product Evolution 19; confirmed in open register 2, confirmation 16): the reading reaches Product results reporting as the agreed message "The team's P&L", on the row Team budget & P&L to Product roadmap & improvement.
4. **What a reading must contain, and for which period.** No report definitions or reporting standards are recorded (Business Support's open questions on the P&L view), and the budget period is not recorded.
5. **What follows when the review after the reading finds it wrong.** The mode lets AI make the reading unprompted, reviewed afterwards; nothing says what happens to a wrong reading the team may already have used.
6. **Whether the P&L ever shows one person's pay** (payroll costs are recorded in each team's books). If so, the reading would hold personal data. Needs agreement from `mgmt-finance-investor-relations` and `bss-data-management-security`.
7. **Cost allocation and profit definitions** (Product Team domain map, open question 4). Meanwhile the view is built on a stated interim method, labelled provisional (Financial Advisory 2). Method chosen (fifth open register, P-29 option A, The Board, 11 December 2026; draft): direct costs only. A product is charged its direct costs (what the team buys, its members' full cost, services it orders and is charged for by usage); corporate costs are not allocated to products. Accounting & financial reporting sets the method out as an accounting policy, applied the same way to every team (X6). In the answer's own words, the interim method and its "provisional" label stay until the method is adopted. The other teams' profit shares are not charged to the product's P&L (P-33 option A).
8. The roles are candidates; who holds them is a role question, parked in the Management domain map's open questions.
