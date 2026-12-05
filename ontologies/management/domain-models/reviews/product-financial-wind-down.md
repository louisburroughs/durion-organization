---
id: mgmt:domain-model/review/product-financial-wind-down
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Financial wind-down of a retired, sold or transferred product

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/product-financial-wind-down` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `pt-finance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | In a product's financial wind-down, who decides the final credits or refunds (and what is owed for unused prepayments)? Stage 2 uses refund and credit issuance without the Product Team's 'Service credit and refund decisions', and by decision issuance only issues what a Product Team's Customer success & accounts has decided; after a sale or retirement the team may not exist. | The journey's stage 2 (adding the Product Team's decision capability or a Management Team decision) and the specification's outcome for final credits and refunds. |
| `mgmt-finance-investor-relations-1` | How is profit participation settled for a product that ends mid-period, and what does 'closing of the team's accounts' mean for a retired, sold or spun-off product? (Recorded gap in stage 5; the rules sit in Accounting & financial reporting and are applied in Business Support.) | The outcome of the period close specification in a wind-down (no scenario is written) and possibly the journey's stage 5; needs agreement from bss-financial-advisory. |
| `mgmt-finance-investor-relations-1` | What assets and remaining obligations does a product have in the books, and are they treated the same when the product is retired, sold, spun off or transferred to another team? Stage 4 says 'disposal of assets' and 'provision for remaining obligations' for all four. | The specifications' outcomes for fixed-asset accounting and provision and liability accounting in a wind-down, and whether stage 4 splits by kind of ending. |
| `pt-finance-1` | Who approves a vendor exit plan and which risks to accept: the accountable role (Team purchasing coordinator, graph owned_by) or the team by consensus (graph mode reason 'the team approves'; bss:journey/vendor-dependency-preparation stage 5 uses Consensus decision-making)? | The specification's first two scenarios and contract precondition 3 (an approval or a consensus precondition). |
| `pt-finance-1` | At stage 3 of the financial wind-down nothing is replaced: is ending every team vendor at a product's end really Team vendor exit planning (described as preparing to replace a vendor), or Team vendor management or Product retirement execution, and what does it hand to Payables and Company card administration? | The journey's stage 3 (which capability it uses) and whether a wind-down scenario and a requires edge to Team purchase payment are added. |
| `pt-finance-1` | Who carries out a vendor exit (notice, ending the contract, return of data): the Product Team or the Management Team, and in which capability? | A capability's owner, or a new capability; the outcome 'vendors are ended' has no capability that does it. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/workplace-technology-support | mgmt:subdomain/accounting-financial-reporting | Reports of devices issued, recovered or disposed of, for the financial register of assets (graph edge of fixed-asset accounting) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/procurement | mgmt:subdomain/accounting-financial-reporting | The purchases that create assets (graph edge of fixed-asset accounting; the row Procurement to Payables carries purchases for payment only) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/team-budget | mgmt:subdomain/accounting-financial-reporting | The corporation's own capital spending plan behind the asset register |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/disputes-claims | mgmt:subdomain/accounting-financial-reporting | Claims by or against the company that give rise to provisions |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/compliance | mgmt:subdomain/accounting-financial-reporting | Regulatory penalties and obligations to be recorded |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/accounting-financial-reporting | Known financial exposures and insurance cover |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/product-portfolio-management | mgmt:subdomain/accounting-financial-reporting | The decision to retire, sell or spin off a product, as the start of the financial wind-down (assets, remaining obligations, closing of the team's accounts) |
| `mgmt-finance-investor-relations-1` | pt:subdomain/customer-success-accounts | mgmt:subdomain/accounting-financial-reporting | Customer commitments that remain when a product ends (the Product Team holds what Durion owes a customer after a contract is signed) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/customer-success-accounts | That a decided credit or refund was issued (the existing row runs into the Management Team only) |
| `pt-finance-1` | pt:subdomain/sre | pt:subdomain/purchasing-outside-services | Which vendor services the product's reliability depends on (graph relates_to edge) |
| `pt-finance-1` | pt:subdomain/purchasing-outside-services | mgmt:subdomain/enterprise-risk | Supplier risk the team reports (graph relates_to edge; pt:journey/team-vendor-exit stage 5) |
| `pt-finance-1` | pt:subdomain/purchasing-outside-services | mgmt:subdomain/procurement | Supplier risk and exit planning for vendors every product depends on, in either direction (the existing row carries the contracts only) |
| `pt-finance-1` | tech:subdomain/automation-agent-tooling | pt:subdomain/purchasing-outside-services | Notice that an AI model provider changes a model or ends its support (recorded decision; no row to this subdomain) |
| `pt-finance-1` | pt:subdomain/purchasing-outside-services | bss:subdomain/contract-support | The team vendor contracts to be ended at a product's end, for notices and terminations to be prepared (also open in bss:catalog/contract/contract-ending-and-transfer-support) |
| `pt-finance-1` | pt:subdomain/purchasing-outside-services | mgmt:subdomain/payables | At a product's wind-down (stage 3), which suppliers remain to be settled; the row 'purchases for payment' carries purchases, not a list of vendors being exited |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | What a seller owes a customer on cancelling a subscription or ending a service (refund of unused prepayments, notice), and the treatment of sales tax already collected on a refunded fee | US federal and the states where customers are located (not listed); Canada federal and provincial | Federal Trade Commission and state consumer-protection and revenue authorities; Canada Revenue Agency and provincial consumer-protection authorities |
| `mgmt-finance-investor-relations-1` | The accounting framework the books follow, and its requirements on property and equipment, capitalised software, depreciation and disposal | US (US GAAP) first; Canada (ASPE or IFRS) where it differs | Financial Accounting Standards Board; IFRS Foundation |
| `mgmt-finance-investor-relations-1` | Depreciation for tax purposes and the asset records to keep | US federal and the states involved (not listed); Canada federal | Internal Revenue Service; state revenue departments; Canada Revenue Agency |
| `mgmt-finance-investor-relations-1` | When a provision or loss contingency is recognised, how it is measured and when a contingent liability is only disclosed | US (US GAAP) first; Canada (ASPE or IFRS) where it differs | Financial Accounting Standards Board; IFRS Foundation |
| `mgmt-finance-investor-relations-1` | Whether fines and penalties recorded in the books are deductible for tax | US federal; Canada federal | Internal Revenue Service; Canada Revenue Agency |
| `mgmt-finance-investor-relations-1` | Requirements on keeping books and records and on the fiscal period of a corporation | Delaware (the entity) and US federal; Canada federal if Durion operates there | Delaware Division of Corporations and the Delaware General Corporation Law; Internal Revenue Service; Canada Revenue Agency |
| `pt-finance-1` | What a vendor must return or delete, and what Durion must do about data a vendor holds, when a vendor contract ends | US federal and the states involved (not listed); Canada federal and provinces | Regulator guidance on service-provider data return and deletion; the contracts' own terms |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | Management journey map (Financial wind-down, stage 2) has refund and credit issuance issue 'final credits or refunds' with no deciding capability, while the Management domain map (Decisions from review) and ontologies/product-team/domain-models/context-map.md put every credit or refund decision in the Product Team's Customer success & accounts. Related agent: the Product Team agent for Customer success & accounts. Not resolved; its answer would change the journey's stages (see for_steward). |
| `mgmt-finance-investor-relations-1` | bss:catalog/contract/profit-participation-calculation (open question 3) leaves open whether the calculation may rest on a period that is not closed, while the Management journey map (Profit participation determination, stage 1) starts from the 'Release of closed per-team and corporate results'. Related agent: bss-financial-advisory. Not resolved; its answer would change the edge between period close and profit participation calculation (requires instead of parallel_with), not a stage or an owner; park in ontologies/management/domain-models/domain-map.md if not taken to the steward. |
| `pt-finance-1` | Graph of pt:capability/team-vendor-exit-planning: mode_reason says 'the team approves which risks to accept', while owned_by names the Team purchasing coordinator; not resolved, approver written as the accountable role (candidate). |
| `pt-finance-1` | The capability's description (preparing how to replace a vendor) does not match its use at stage 3 of mgmt:journey/product-financial-wind-down and stage 5 of pt:journey/product-retirement (ending vendors with no replacement). Would change a journey's stages; for the steward. Needs agreement from mgmt-finance-investor-relations and pt-product-evolution. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | No accounting policy is recorded (capitalisation, depreciation, provisions), and no accounting framework is named for the books; accounting policy maintenance has no entry. Fixed-asset and provision entries stop on it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What a financial period is, by when it is closed, what must be complete before a close, who may approve it, and whether a closed period can be reopened. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The row 'Product Teams, Revenue collection & billing operations: Service credits and refunds the team has decided' has no cross-domain contract; the Product Team owns what is exposed, so it is the Product Team's to write (pt-customer-experience or the agent that owns Customer success & accounts). | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether issuance checks the team pricing limit, and what happens above it; the limit has no value. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Fixed-asset accounting and provision and liability accounting are graph proposals no domain-map line names; whether the Accounting & financial reporting description should name them. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether the financial register of assets and the workplace asset register must agree, and what happens when they differ. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The existing codes mgmt.undecided.entry-for-closed-period, mgmt.not-ready.period-not-closed, mgmt.undecided.billing-to-finance-system-interface-not-defined and mgmt.declined.no-separate-limit-for-credits-and-refunds are reused; their raised_by lists should gain the new contracts. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | What a vendor dependency assessment tests, and when a vendor counts as one the product depends on. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether an exit plan may be prepared before the provider is a team vendor (before signature and filing). | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether the assessment and the plan belong to the team vendor record and follow the retention schedule and legal holds. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Personal data in an exit plan (a vendor's contact; the kinds of data the vendor holds); not reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-finance-1` | The plan for a vendor whose contract is assigned, not ended, on a sale, spin-off or transfer (pt.undecided.product-handover-scope). | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | The Site reliability engineer is listed at the stage 'Assessment of dependency and cost' but has no relates_to edge to this capability in the graph; a role question. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | No Product Team policy entry states 'the team manages its own vendors; Payables pays' (domain map decision); both vendor capabilities cite the Management policy and the decision row instead. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
