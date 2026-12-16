---
id: pt:catalog/contract/product-p-l-review
status: accepted
steward: pt:role/team-finance-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/product-p-l-review
graph_nodes: [pt:capability/product-p-l-review]
sources:
  - pt:catalog/capability/product-p-l-review
  - pt:catalog/specification/product-p-l-review
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/contract/product-results-explanation
  - bss:catalog/contract/product-p-l-reporting
  - bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation
  - bss:catalog/policy/financial-advice-is-advisory
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - pt:catalog/contract/product-results-reporting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-095)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-10)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-055)
  - ontologies/management/domain-models/reviews/open-register-4/ROUND-2-OUTCOME.md (C31)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-29, P-33)
---

# Product P&L review: capability contract

Promises a Product Team a reading of its product P&L for a closed period, made from what Business Support has reported and explained, that changes no figure and decides nothing for the team. Written for `pt:journey/product-results-and-portfolio-exchange`, stage 1 ("Preparation of the product P&L"); the capability's other journeys were read for triggers and outcomes only. The capability sits in **Team budget & P&L** (`pt:subdomain/team-budget-pl`). It is a draft of a candidate capability; all roles named are candidates, and the name "reading of the product P&L" is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Team P&L explained | What drove the period's results and how the team's profit participation was derived (Business Support glossary, "Team P&L explained") | Product economics & profit participation (Business Support Team; `bss:capability/product-results-explanation`), as one message landing in Team budget & P&L, where Profit participation allocation and Pricing & subscriptions read it (Financial Advisory 3; open question 1) | no. *Proposed:* Open whether it can ever name a member (open question 6) | always (spec scenario 1) |
| The product-level P&L view | The team's product results for the period, built from the team books and actuals (Business Support glossary) | Product economics & profit participation (`bss:capability/product-p-l-reporting`). Who may read the view is decided (third open register, R-10, draft): the owning team, the Financial controller, and the Portfolio steward only for a portfolio decision on that product; Business Support raises `bss.not-permitted.p-l-view-reader-not-named` for anyone else (`bss.undecided.p-l-view-readers` retired; fourth open register, pt4-055 and C31) | no (as above) | always, for the owning team |
| That the period is closed | The period's books are closed and final (Management glossary, "Closed period") | Accounting & financial reporting (Management Team), through Business Support's reporting; no row carries it to the team directly | no | always (spec scenario 2) |
| *Proposed.* Interpretation of subscription revenue lines | What the Pricing steward contributes (graph, contributing role) | Pricing & subscriptions; Pricing steward (Go-to-Market). Open: no context-map row carries it into Team budget & P&L | no | Open |

The team books themselves are not an input: no context-map row carries them from Accounting & financial reporting to a Product Team (open question 2).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The reading of the product P&L | The team's understanding of its product's results for the period and what drove them | Team budget & P&L (kept there); the Product Team, for its decisions on what to do (`pt:journey/product-p-l-review`, stage 4) | *Proposed:* no (subject to open question 6) |
| The reading, for the product results | The same fact, for the assembly of product results at stage 2 | Product roadmap & improvement (`pt:capability/product-results-reporting`), as the agreed message "The team's P&L" on the row Team budget & P&L to Product roadmap & improvement, its one landing point (Product Evolution 19) | no |

## Preconditions

1. The period is closed and Business Support has reported and explained the team's product P&L for it (spec scenarios "The team's product P&L for a closed period is read and interpreted" and "No reading is made before the product P&L for the period is available"; made true by `bss:capability/product-results-explanation`, its guarantee 1, which rests on `bss:capability/product-p-l-reporting`; `pt:journey/product-p-l-review`, trigger).

## Guarantees

1. The team has a reading of its product's results for the closed period and what drove them, held in Team budget & P&L (scenario "The team's product P&L for a closed period is read and interpreted").
2. *Proposed.* The Team finance steward can review the reading after it is made. This follows the capability's candidate mode in the graph, not a rule (same scenario; open question 5).
3. No reading is made for a period that is not closed, or whose P&L Business Support has not explained (scenario "No reading is made before the product P&L for the period is available").
4. The reading changes no figure: the figures stay as Business Support reported them and the team books as the Management Team keeps them (scenario "Reading the P&L changes none of its figures"; Product Team domain map, "The Management Team keeps the books"; `bss:catalog/contract/product-results-explanation`, guarantee 3).
5. The reading decides nothing for the team: what the team does about its results is agreed only by its consensus, never by a vote, a tie-breaker or the reading itself (scenario "The reading decides nothing for the team"; `pt:catalog/invariant/consensus-not-voting`; `bss:catalog/policy/financial-advice-is-advisory`, honoured from the team's side).

6. The reading carries the cost allocation method the P&L view states and, while that method is the interim one, the view's "provisional" label; it never presents a provisional figure as final or as comparable like with like with another product (Financial Advisory 2).
7. The reading reaches Product roadmap & improvement only as the agreed message "The team's P&L", from Team budget & P&L (Product Evolution 19).

It promises nothing about what a reading contains or about the content of the agreed cost allocation method (open questions 4 and 7).

A dispute of a figure is not an error of this capability (open register 2, Q-095, the wide reading of Financial Advisory 9, confirmed by The Board on 10 December 2026). The figure stays as reported (guarantee 4); the team raises the dispute, through Service request intake, with Product economics & profit participation, which takes up a dispute of any figure of an explained P&L first (`bss:catalog/contract/product-results-explanation`, guarantee 9); a dispute about the rules goes on to Accounting & financial reporting, and where the books are wrong the figure is corrected there. It travels on the row "Team budget & P&L | Dispute of a figure in an explained P&L" (Business Support table; widened from "a figure that feeds pay" under Q-095, to be drawn by the cartographer).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A reading is asked for a period that is not closed, or whose P&L Business Support has not explained (precondition 1) | `pt.not-ready.product-p-l-not-available` (*new*) | No reading is made for that period (guarantee 3) | Wait for the period close and Business Support's explanation |
| A reading is looked for and none has been made for the period | `pt.not-found.p-l-reading-not-found` (*new*) | Nothing is returned as a reading | Have the P&L reviewed once it is available |
| *Proposed.* The team's books are to be read directly from Accounting & financial reporting | `mgmt.undecided.team-books-readers` (existing, Management Team) | Nothing is given on an unrecorded link; the reading rests on what Business Support explained | Stop and raise the open question (open question 2) |
| *Proposed.* The review afterwards finds a reading that was wrong | `pt.undecided.p-l-reading-found-wrong-at-review` (*new*) | Open: the figures are unchanged (guarantee 4) | Stop and raise the open question (open question 5) |

No longer raised here (open register 2, confirmation 16, 10 December 2026): `pt.undecided.p-l-reading-handover-not-agreed`, settled by Product Evolution 19 (guarantee 7; retired in the Product Team `errors.md`; fourth open register, pt4-055), and `bss.undecided.cost-allocation-method-not-defined`, settled for this reading by Financial Advisory 2 (guarantee 6; the code is replaced by `bss.not-ready.cost-allocation-method-not-in-force`, raised only by Business Support's `profit-participation-calculation`; open register 2, Q-091). Also no longer raised here (second confirmation cycle, 10 December 2026, Q-095): `bss.undecided.disputed-figure-route`, retired; a disputed figure takes the route stated under Guarantees.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 5.
- `bss:catalog/policy/financial-advice-is-advisory` (Business Support's rule; honoured from the team's side): guarantee 5, as to the explanation the reading rests on.
- Guarantee 4 rests on the Product Team domain map ("The Management Team keeps the books") and the Business Support domain map's decision "Who handles finance transactions?", not on a rule entry. Guarantee 2 rests on the graph's candidate mode.

## Related capabilities

Edges within `pt:journey/product-results-and-portfolio-exchange` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-p-l-review` | requires | `bss:capability/product-results-explanation` | Precondition 1 holds only because the explanation was given (its guarantee 1); both in stage 1 |
| `bss:capability/product-p-l-reporting` | precedes | `pt:capability/product-p-l-review` | Both in stage 1; in `pt:journey/product-p-l-review` the reporting is stage 2 and the review stage 3. Not `requires`: the review rests on the explanation (precondition 1). The owning team may always read the view (third open register, R-10; fourth open register, C31), but the reading does not depend on it |
| `pt:capability/product-p-l-review` | precedes | `pt:capability/product-results-reporting` | Stage 1 before stage 2. The reading reaches it as "The team's P&L" (Product Evolution 19). Not `requires`: that contract names the product's figures as Open |
| `pt:capability/product-p-l-review` | precedes | `pt:capability/commercial-results-reporting` | Stage 1 before stage 2 in this journey. Mere order; in `pt:journey/commercial-results-reporting` the order is the other way round (stage 3, then this capability at stage 4) |

## Links

- Capability entry: [`../capabilities/product-p-l-review.md`](../capabilities/product-p-l-review.md)
- Specification: [`../specifications/product-p-l-review.feature`](../specifications/product-p-l-review.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Financial Advisory 2, 3 and 9; Product Evolution 19; open register 2, confirmation 16 and Q-095; R-10; P-29; P-33. Business Support domain map, Decisions from review, "Who handles finance transactions?".
- Cross-domain contracts it relies on: [`product-economics-profit-participation-to-profit-participation-allocation-profit-participation`](../../../business-support/knowledge-catalog/contracts/product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md) (Business Support's; its "Team P&L explained" row is still Open there). None is written here: this capability hands nothing over a context-map row that Team budget & P&L owns.

## Open questions

Question 2 is for the steward; question 3 is settled; the rest are parked.

1. *Settled* (Business Support survey decisions, Financial Advisory 3): "team P&L explained" lands in Team budget & P&L; Profit participation allocation and Pricing & subscriptions read it there. The context-map row now ends in Team budget & P&L (bss2-021; Q-089).
2. **For the steward. Whether the team reads its own books**, or only the P&L Business Support reports and explains. The graph says the P&L is read "from the books the Management Team keeps", and `pt:journey/product-p-l-review` stage 1 uses the Management Team's bookkeeping; no row carries the books to a Product Team. The answer would change that journey's stage 1 and this contract's inputs. Needs agreement from `mgmt-finance-investor-relations`.
3. Settled (Product Evolution 19, as amended in review; confirmed for this contract in open register 2, confirmation 16): the team's P&L reaches Product roadmap & improvement as an agreed message from Team budget & P&L, its one landing point; the Product Team context map has the row "Team budget & P&L | Product roadmap & improvement | The team's P&L". No event or cross-domain contract carries it yet (inside one team, between two domains).
4. **What a reading must contain, and for which period.** No report definitions, reporting standards or budget period are recorded.
5. **What follows a reading found wrong at review**, when the team may already have used it.
6. **Whether the P&L ever shows one person's pay.** Payroll costs are recorded in each team's books (Management context map). If the P&L shows them per person, the reading holds personal data. Needs agreement from `mgmt-finance-investor-relations` and `bss-data-management-security`.
7. **Cost allocation and profit definitions** (Product Team domain map, open question 4). Settled for the reading (Financial Advisory 2): until a method is agreed the view is built on an interim method it states and is labelled provisional, and the reading carries both (guarantee 6). Method chosen (fifth open register, P-29 option A, The Board, 11 December 2026; draft): direct costs only. A product is charged its direct costs (what the team buys, its members' full cost, services it orders and is charged for by usage); corporate costs are not allocated to products. Accounting & financial reporting sets the method out as an accounting policy, applied the same way to every team (X6). In the answer's own words, the interim method and its "provisional" label stay until the method is adopted. The other teams' profit shares are not charged to the product's P&L (P-33 option A). Still open: when the method counts as adopted, so that the label is dropped.
8. **No context-map row carries the Pricing steward's interpretation** of subscription revenue lines from Pricing & subscriptions into Team budget & P&L (the row between them carries "revenue expectations").
