---
id: mgmt:catalog/contract/product-sale-and-spin-off
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/product-sale-and-spin-off
graph_nodes: [mgmt:capability/product-sale-and-spin-off]
sources:
  - mgmt:catalog/capability/product-sale-and-spin-off
  - mgmt:catalog/specification/product-sale-and-spin-off
  - mgmt:catalog/policy/product-level-and-company-level-moves
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/ip-ownership-and-assignment-approval
  - mgmt:catalog/contract/collective-separation-measures
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)
---

# Product sale and spin-off: capability contract

Promises the Management Team that the sale or spin-off of one product is decided and led in Product portfolio management, that the product's intellectual property passes only on an approved assignment, and that a company-level move is never handled as a product sale. Promises Human Resources that the sale ends nobody's employment and that the signal of it names no person. It states no law: the RAG holds no source on the approval of a sale or on employment when a business is sold.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ground for the move | A buyer's approach; or a proposal from strategy or the portfolio review | External party: a buyer (Open: no context-map row names one); Strategy; Product portfolio management | no | always (one of them) |
| The themes and goals the move must serve | Strategic themes and goals | Strategy (context-map row) | no | always |
| The decision to sell or spin off | The board's resolution, on the Management Team's consensus proposal, and any required vote, certified (Strategy & Governance 1, 9) | Governance (Board reporting; Shareholder vote administration) | no | always, before anything is recorded as decided |
| Counterparty diligence | The findings of diligence on the buyer | Due diligence support (`mgmt:capability/due-diligence-support`), led from Strategy (Strategy & Governance 9) | *Proposed:* Open | for a sale |
| That the IP assignment is approved | A fact about the assignment | IP ownership and assignment approval (Product portfolio management) | no | before the intellectual property passes |
| The signed transaction contracts | That the corporation is bound. Open: who may sign (entry, open question 2) | Governance | no | before closing |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The case for the move | Valuation and documents; a draft, never a decision | The Management Team's consensus; Governance, for submission to the board (Strategy & Governance 1) | no |
| The decision to sell or spin off a product | Which product; sale or spin-off | Product portfolio management (the portfolio's record); IP ownership and assignment approval, which prepares the assignments only after it (Strategy & Governance 13) | no |
| The signal of the change that causes departures | Which product and which decision; no named person | Employment & separation. Open: no context-map row | no |
| That the transaction is closed | That the product, its intellectual property and contracts have passed | Capital planning (proceeds and envelope adjustment), Product succession & continuity (Product Team; transfer of the product). Product succession & continuity by the cross-domain contract `product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms` (pt4-066). *Proposed:* Open: no context-map row for Capital planning | no |

## Preconditions

1. A ground for the move exists: a buyer's approach, or a proposal from strategy or the portfolio review (entry, Starts when; trigger of the accepted journey `mgmt:journey/product-sale-or-spin-off`).
2. The move concerns a product, not the company as a whole ("The sale of one product is handled in Product portfolio management").
3. For the decision to be recorded: the board has resolved on the sale and any required vote has been certified ("A product sale goes to the board before it is signed"; Strategy & Governance 1 and 9).
4. For the signal to be given or the closing recorded: the decision is recorded.
5. For the closing to be recorded: the IP assignment is approved (`mgmt:capability/ip-ownership-and-assignment-approval`; "The product's intellectual property passes only on an approved assignment") and the transaction contracts are signed by someone who may bind the company (Management domain map, Governance row).

## Guarantees

1. The sale or spin-off of one product is handled in Product portfolio management, as a product-level move ("The sale of one product is handled in Product portfolio management").
2. A move that concerns the company as a whole is not decided here; it goes to Strategy ("A company-level move is not handled as a product sale").
3. *Proposed.* A case, a valuation or a draft contract is never shown as the decision (rests on the capability's candidate mode; no scenario).
4. The product's intellectual property passes only on an approved assignment ("The product's intellectual property passes only on an approved assignment").
5. The sale itself ends nobody's employment ("The sale ends nobody's employment").
6. The signal to Employment & separation says which product and which decision and names no person ("The signal of the sale names no person").
7. The assignments of the product's intellectual property are put forward only after the decision to sell and with the draft IP clauses ("The IP assignments wait for the decision to sell and the draft IP clauses"; Strategy & Governance 13).
8. Nothing about the sale is announced before signature; notices are prepared during negotiation and sent after signing ("Nothing about the sale is announced before signature"; Strategy & Governance 9).
9. A failed vote or signature ends the sale as abandoned, with the reasons in the corporate records, and prepared items are withdrawn ("A failed vote ends the sale as abandoned"; Strategy & Governance 9).

## Error behaviour

`mgmt.undecided.product-sale-decision-authority` is no longer used (Strategy & Governance 1 and 9). `mgmt.not-ready.transaction-not-signed-before-announcement` is new with the decisions of 7 December 2026.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A sale is asked about and the portfolio's record holds none for the product | `mgmt.not-found.product-sale-not-found` | Nothing is returned | Checks whether a move was raised |
| The move concerns the company as a whole | `mgmt.not-permitted.company-level-move-in-portfolio` | Nothing is decided here (guarantee 2) | Takes it to Strategy ([Corporate restructuring and transactions](corporate-restructuring-and-transactions.md)) |
| A case is to be made and Strategy has set no themes and goals for the move to serve | `mgmt.not-found.themes-and-goals-not-set` | No draft is used in their place | Waits, or asks that themes and goals be set |
| The signal or the closing is asked for and no decision is recorded | `mgmt.not-ready.product-sale-not-decided` | Nothing is shown as decided (guarantee 3) | Takes the case to the decision |
| The closing is asked for and the IP assignment is not approved | `mgmt.not-ready.ip-assignment-not-approved` | The intellectual property does not pass (guarantee 4) | Takes the prepared assignment to approval |
| A termination is asked of the sale itself | `mgmt.not-permitted.termination-outside-termination-decision` | Nobody's employment is ended (guarantee 5) | Takes each case to the termination decision in Employment & separation |
| The vote or signature fails; or *Proposed:* the buyer withdraws or the negotiation fails | `mgmt.withdrawn.product-sale-abandoned` | Nothing is recorded as closed; the sale is recorded as abandoned with its reasons and prepared items are withdrawn (guarantee 9) | Nothing further here |
| The decision is to be recorded and the board has not resolved on the sale | `mgmt.not-ready.board-decision-not-given` | Nothing is recorded as decided (precondition 3) | Puts the case to the board through Board reporting |
| The decision is to be recorded and a required vote has not been certified | `mgmt.not-ready.vote-outcome-not-certified` | Nothing is recorded as decided (precondition 3) | Waits for the certified outcome |
| A notice about the sale is to be sent before signature | `mgmt.not-ready.transaction-not-signed-before-announcement` | Nothing is sent (guarantee 8) | Holds the prepared notice until signature |
| *Proposed.* Nobody is named who may sign the transaction for the corporation | `mgmt.undecided.transaction-signatory-not-named` | Nothing is recorded as signed | Stops and raises the open question with Governance (entry, open question 2) |
| *Proposed.* A transfer of team members to the buyer or the spin-off is asked for | `mgmt.undecided.redeployment-before-separation` | No person's employment or team is decided here | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The signal to Employment & separation is to be given and no agreed message carries it | `mgmt.undecided.departure-signal-not-agreed` | The signal names no person (guarantee 6) | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The proceeds or the envelope adjustment are to be passed to Capital planning and no agreed message carries them | `mgmt.undecided.sale-proceeds-handover-not-agreed` | Nothing is assumed | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/product-level-and-company-level-moves`: precondition 2, guarantees 1 and 2, and precondition 5 (who binds the corporation).
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: precondition 5 and guarantee 4.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- Management context map, section 2 (Strategy & Governance to Human Resources: never named people; no catalog rule): guarantee 6.
- No external constraint is enforced: no law on the approval of a sale or on employment when a business is sold is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/collective-separation`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Product sale and spin-off | triggers | Collective separation measures (`mgmt:capability/collective-separation-measures`) | A sale that means many people leave is one of the causes the measure is planned from (journey trigger and `hands_from`; that contract's precondition 1). Not `requires`: another cause can stand in its place |
| Internal corporate announcements (`mgmt:capability/internal-corporate-announcements`) | requires | Product sale and spin-off | The change is signalled in stage 1 and communicated to the company in stage 4; nothing is announced before signature (Strategy & Governance 9; the graph's edge). Retyped from "precedes" (contract-tables review, 13 December 2026) |

Outside this journey: IP ownership and assignment approval comes before the closing (precondition 5); that edge belongs to the run of `mgmt:journey/product-sale-or-spin-off`. In that journey:

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Product sale and spin-off | requires | Board reporting (`mgmt:capability/board-reporting`) | A product sale is signed only on the board's resolution (Strategy & Governance 9; the graph's edge) |

## Links

- Capability entry: [`../capabilities/product-sale-and-spin-off.md`](../capabilities/product-sale-and-spin-off.md)
- Specification: [`../specifications/product-sale-and-spin-off.feature`](../specifications/product-sale-and-spin-off.feature)
- Rules: [`../policies/product-level-and-company-level-moves.md`](../policies/product-level-and-company-level-moves.md), [`../policies/ip-assignment-reserved-to-the-management-team.md`](../policies/ip-assignment-reserved-to-the-management-team.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review: "Who owns restructuring, mergers, acquisitions and exit?", "Who keeps the corporation's own records and the list of who may bind it ...?", "Who owns employment termination?"
- Cross-domain contracts it relies on: [`product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms`](product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms.md) (fourth open register, pt4-066: the signed terms that bind the hand-over and the approved IP assignment, to the Product Team). No context-map row carries the signal to Employment & separation, the proceeds to Capital planning, or the support of Business Support's Contract support and Intellectual property support for a sale, so none could be written.

## Open questions

1. Settled on 7 December 2026 (Strategy & Governance 1 and 9): the board resolves; which votes the law or the corporate documents require is for outside counsel.
2. Three hand-overs cross a domain boundary with no context-map row (Links); the fourth, to the Product Team, is carried by pt4-066. Reported, not invented.
3. A buyer is an external party no context map names; external parties connect through an anti-corruption layer, and none is recorded for a buyer.
4. Guarantee 3 rests on the candidate mode only.
5. Settled on 7 December 2026 (Strategy & Governance 9): an abandoned sale is recorded with its reasons and prepared items are withdrawn (guarantee 9).
