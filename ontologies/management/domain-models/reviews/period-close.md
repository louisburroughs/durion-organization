---
id: mgmt:domain-model/review/period-close
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Closing the books for a period

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/period-close` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | At the review and lock of a period, what must the fraud controls show: can a period be locked while fraud alerts for it are unreviewed? | The specification outcomes of financial fraud controls and of period close, and whether period close requires the controls (stage 5 of mgmt:journey/period-close) |
| `mgmt-finance-investor-relations-1` | May a fraud control block or hold a transaction by itself (including a Product Team's purchase or an employee's claim), and who releases it? | The specification outcome of financial fraud controls (a hold and a release would become scenarios and operations), and the outcomes of supplier payment, expense reimbursement and card administration |
| `mgmt-finance-investor-relations-1` | Is the cost allocation method an accounting policy set in Accounting & financial reporting, or a method Business Support owns? | A capability's owner (who agrees the method in bss:journey/cost-allocation-method-upkeep stage 4 and mgmt:journey/period-close stage 4) |
| `mgmt-finance-investor-relations-1` | Does anyone besides the accountable role holder agree an accounting policy (the board, the outside auditor, the Management Team by consensus)? | The specification outcome of accounting policy maintenance (when a policy is in force) and possibly a stage in the journeys that use it |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/compliance | mgmt:subdomain/accounting-financial-reporting | The financial reporting obligations the accounting policies must meet (graph edge only; the context-map row between the two carries the fraud-prevention strategy) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | bss:subdomain/product-economics-profit-participation | The published accounting policies, under which team numbers are prepared and explained (graph edge only) |
| `mgmt-finance-investor-relations-1` | bss:subdomain/product-economics-profit-participation | mgmt:subdomain/accounting-financial-reporting | The need for or change of the cost allocation method as an accounting policy (bss:journey/cost-allocation-method-upkeep, stage 1) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/compliance | The status of the fraud controls for control testing, and the correction of controls after an investigation (mgmt:journey/control-testing-cycle stage 2; mgmt:journey/suspected-financial-fraud stage 6) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/enterprise-risk | Fraud risk seen through the controls (enterprise risk register entry, open question 5) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Which accounting standards a privately held Delaware corporation's books may or must follow, and what investors, lenders or filings require of that choice | US federal and Delaware; then Canada | FASB (US GAAP) and SEC material; for Canada, the standard setter's material (not on the allow-list: candidate) |
| `mgmt-finance-investor-relations-1` | Revenue recognition for subscription fees paid by card or prepayment, including refunds, credits and sales tax collected | US (US GAAP); then Canada | FASB standard on revenue from contracts with customers |
| `mgmt-finance-investor-relations-1` | Whether any law or standard requires particular anti-fraud or internal controls of a private company of Durion's kind, and what an outside auditor expects of them | US federal and Delaware; states not listed; then Canada | SEC, AICPA auditing standards, a recognised internal-control framework (source not on the allow-list: candidate) |
| `mgmt-finance-investor-relations-1` | Privacy and retention rules for fraud alerts and transaction monitoring records that point at employees or customers | US federal and the states involved (not listed); then Canada | Regulator guidance; Business Support's Data Management & Security policy (not in a catalog) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | Cost allocation method: mgmt:journey/period-close stage 4 says Business Support applies the method and its owner is not recorded; bss:journey/cost-allocation-method-upkeep has Business Support draft it and leaves who agrees it open, noting it may belong with the Management Team's profit rules. Files: ontologies/management/domain-models/journey-map.md and ontologies/business-support/domain-models/journey-map.md. Would change a capability's owner; put to the steward above. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Which accounting standards the books follow, and the revenue recognition policy, are not chosen; outside evidence is needed first. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The context-map row Compliance to Accounting & financial reporting (Fraud-prevention strategy) has no cross-domain contract; it is Compliance's to write as owner of what is exposed. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Who reviews a fraud alert that concerns the accountable role holder or someone who applies the controls (a role question). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether payroll is an area the fraud controls cover; it sits in Human Resources and is not in the capability's description. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The validator's rule for ai-autonomous makes every command unattended, so no operation was designed for changing a control or for a person's recorded review of an alert; the review is carried only by the after-effect approval. For the Technical Team's method. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The finance system configuration contract covers only funding envelopes; it does not yet take an accounting policy change as its input. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Accounting policy maintenance has basis: proposal in the graph; the domain map does not name accounting policies in the Accounting & financial reporting row. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
