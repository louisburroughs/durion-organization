---
id: mgmt:catalog/capability/product-sale-and-spin-off
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/product-sale-and-spin-off]
sources:
  - ontologies/management/domain-models/domain-map.md (Product portfolio management; Governance; Decisions from review, who owns restructuring, mergers, acquisitions and exit)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
---

# Product sale and spin-off

Decides and leads the sale or spin-off of a product from the portfolio.

## Where it sits

Product portfolio management subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) A company-level restructuring, merger, acquisition or exit sits in Strategy instead; see [Corporate restructuring and transactions](corporate-restructuring-and-transactions.md).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Portfolio steward (`mgmt:role/portfolio-steward`).
- Contributing: Chief executive officer (leadership of negotiations and signature for the corporation); Corporate secretary (board submission and corporate records of the transaction); Board member (linked to the capability in the graph).
- In the candidate journey `mgmt:journey/product-sale-or-spin-off`: Business Support's IP recorder and Contract counsel, the Product Team's Continuity steward, the Employment and separation officer, the Treasurer and the Brand communications steward take part in later stages.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: selling or spinning off a product needs accountable people negotiating in confidence with outside advisers; AI supports valuation and documents.

## Starts when

A buyer approaches, or strategy or the portfolio review proposes selling or spinning off a product (trigger of the candidate journey `mgmt:journey/product-sale-or-spin-off`).

## Ends when

The product, its intellectual property and its contracts have passed to the buyer or the spin-off, and the proceeds are with Capital planning (outcome of the candidate journey). What ends the capability when a sale is not completed is not recorded.

## Exceptions

Settled by a recorded decision:

- The move concerns the company as a whole, not one product: it is not handled here but in Strategy ([policy](../policies/product-level-and-company-level-moves.md)).
- The product's intellectual property is to pass and no assignment is approved: it does not pass ([IP assignment policy](../policies/ip-assignment-reserved-to-the-management-team.md)).
- A termination is asked of the sale itself: the sale ends nobody's employment ([invariant](../invariants/only-management-ends-employment.md)).

Not settled; each is an open question:

- The buyer withdraws, or the negotiation fails.
- Whether the board must approve, or shareholders vote on, the sale or spin-off of a product (journey gap).
- Whether members of the product's team may transfer to the buyer or the spin-off, and on what terms (journey gap).
- Nobody is named who may sign the transaction for the corporation.

## Rules it depends on

- [Product-level moves sit in Product portfolio management, company-level ones in Strategy](../policies/product-level-and-company-level-moves.md) (Management Team, draft).
- [Assigning intellectual property is reserved to the Management Team](../policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft).
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [Advance notice of a collective separation (US federal; Canada federal)](../policies/advance-notice-of-a-collective-separation.md) (Management Team, draft): applied in Collective separation measures, not here.
- "Never for named people ... no personal data flows back" (Management context map, section 2, Strategy & Governance to Human Resources). Recorded there; no catalog entry.

## Used by

- `mgmt:journey/collective-separation`, stage 1, "Signal of the change that causes the departures".
- `mgmt:journey/product-sale-or-spin-off`, stage 1 (and its later stages as the lead).
- `mgmt:journey/product-financial-wind-down`, stage 1.
- Per the Business Support graph: `bss:journey/product-end-economics` (stage 2) and `bss:journey/contract-ending-on-product-retirement-or-sale`.

## Specification

[`../specifications/product-sale-and-spin-off.feature`](../specifications/product-sale-and-spin-off.feature)

## Contract

[`../contracts/product-sale-and-spin-off.md`](../contracts/product-sale-and-spin-off.md) (draft)

## Open questions

1. How the decision to sell or spin off is reached: the Management Team's consensus, a decision of the CEO or the CTO, or with the board's approval or a shareholder vote. The journey records the gap; Delaware (US) law and the corporate documents are not in the RAG.
2. Who may sign the transaction for the corporation. Governance keeps the list of who may bind the company; no entry is recorded.
3. Whether team members may transfer to the buyer or the spin-off and on what terms; what law applies to their employment on a sale (US federal and the states involved, which are not listed; Canada) has no source in the RAG.
4. No context-map row carries the signal of a sale to Employment & separation, the proceeds or the envelope adjustment to Capital planning, or the transfer of the product to the Product Team's Product succession & continuity.
5. What a spin-off is in law (a new entity, and who owns it) is not recorded; the Management glossary says only that a venture is treated as a product of Durion Software Solutions.
6. What happens to the product's customers' contracts and data on a sale is the Product Team's and Business Support's side (`bss:journey/contract-ending-on-product-retirement-or-sale`); nothing is stated here.
7. What the sale is judged on (price, fit with the corporate themes and goals) is not recorded.
8. Whether and when a sale in negotiation may be made known inside the company: the graph says negotiation is in confidence; the disclosure policy (Governance) is not recorded.
