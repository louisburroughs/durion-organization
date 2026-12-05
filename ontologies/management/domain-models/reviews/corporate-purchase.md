---
id: mgmt:domain-model/review/corporate-purchase
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Buying for the corporation

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/corporate-purchase` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Is an invoice for a Product Team's own purchase received and matched in supplier invoice processing, or in team purchase payment? (The journey 'Paying a supplier invoice' uses supplier invoice processing for both kinds of purchase; the team purchase payment contract has its own code for an invoice that differs from a team's purchase.) | The stages of mgmt:journey/supplier-invoice-to-payment and the specification's outcome for a team's invoice (no scenario is written). |
| `mgmt-finance-investor-relations-1` | Is receipt of what was bought confirmed before an invoice is approved for payment, and by whom? (Recorded as a gap in 'Paying a supplier invoice', stage 3; already raised from the procurement-to-payables and supplier payment contracts.) | A specification outcome (a matched invoice may or may not be payable without confirmed receipt) and possibly a stage or capability. |
| `mgmt-team-management-1` | Where does the line between routine and larger items of the corporation's own capital spending run (an amount or another measure)? | The outcome of the specification's second and third scenarios for any given item, and whether stage 4 of mgmt:journey/mgmt-corporate-capital-spending is reached. |
| `mgmt-team-management-1` | At stage 1 of mgmt:journey/corporate-purchase, what makes an item capital spending (this capability) rather than operating spending (Team spending decisions), and is this capability's decision or the board's approval the 'confirmation of need and budget' that Corporate purchasing waits for? | Which capability stage 1 uses for an item, and whether Corporate purchasing requires this capability (an edge and a precondition there). |
| `mgmt-team-management-1` | Does a larger item go to the board directly from Team budget & profit-share allocation (context map) or through Board reporting in Governance (journey map)? | Whether Board reporting is a stage of the capital spending route and who owns the anti-corruption layer to the board. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | mgmt:subdomain/team-budget | mgmt:subdomain/procurement | What the capital spending plan provides for, to be bought for the corporation (graph relates_to edge; no context-map row) |
| `mgmt-team-management-1` | mgmt:subdomain/capital-planning | mgmt:subdomain/team-budget | The check of a planned capital item against funding and cash (mgmt:journey/mgmt-corporate-capital-spending stage 2; graph relates_to edge; no context-map row) |
| `mgmt-team-management-1` | mgmt:subdomain/team-budget | mgmt:subdomain/governance | A larger capital item put to the board through Board reporting, and the board's decision brought back (journey map stage 4); the context map links the board to Team budget & profit-share allocation directly, as an external party |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | What a payer must collect from a supplier, and report about payments to it, before or when paying (for example taxpayer identification and information returns for payments to individuals and unincorporated suppliers) | US federal; then Canada federal | Internal Revenue Service; Canada Revenue Agency |
| `mgmt-finance-investor-relations-1` | How long supplier invoices and the records of their matching must be kept | US federal and the states involved (not listed); Canada federal | Internal Revenue Service; state revenue departments; Canada Revenue Agency |
| `mgmt-team-management-1` | Whether corporate law or the corporation's own documents require the board to approve some of the corporation's spending, and at what level. | United States: Delaware (entity); Canada would differ | Delaware General Corporation Law and the corporate documents (bylaws, board resolutions on delegated authority), not yet in the RAG |
| `mgmt-team-management-1` | What makes spending capital rather than operating for the books. | United States (accounting standards and federal tax); Canada would differ | Accounting standard-setter and tax authority guidance; a question for Accounting & financial reporting and Tax & statutory filings |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:catalog/contract/team-purchase-payment carries mgmt.undecided.invoice-differs-from-team-purchase, which treats matching a team's invoice as part of team purchase payment, while the Management journey map (Paying a supplier invoice, stage 2) puts receipt and matching of every supplier invoice in supplier invoice processing. Both are inside mgmt-finance-investor-relations; reported, not resolved. Its answer would change the stages of mgmt:journey/supplier-invoice-to-payment. |
| `mgmt-team-management-1` | The Management context map links the board to Team budget & profit-share allocation directly for larger capital items, while mgmt:journey/mgmt-corporate-capital-spending stage 4 and mgmt:catalog/contract/board-reporting take matters to the board through Governance. Files: ontologies/management/domain-models/context-map.md and ontologies/management/domain-models/journey-map.md. Inside one team; would change a capability's owner for the hand-over to the board. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | What counts as a match and the tolerances within which AI may match an invoice with no person present; and what a person may do with a mismatch. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Which capability supplies the matched invoice as a payment due (supplier payment contract, open question 2). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The procurement-to-payables contract's open question 1 asks this domain's agreement on whether Payables translates the purchase through an anti-corruption layer; the context map's section 2 names no pattern for Shared Operations and Finance & Investor Relations. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The existing codes mgmt.not-found.purchase-not-passed-for-payment, mgmt.not-found.team-purchase-not-passed-for-payment and mgmt.undecided.receipt-confirmation-before-payment are reused; their raised_by lists should gain mgmt:catalog/contract/supplier-invoice-processing. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | What follows when a capital item does not fit the budget or the cash forecast, or the board does not approve it; and whether capital spending is part of the operating budget or a plan beside it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether the outside-buying limit Governance sets binds the corporation's own purchases. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | How often the capital spending plan is made and how items are added between rounds. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | No cross-domain contract was written for the board row: the board is an external party, not a domain. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
