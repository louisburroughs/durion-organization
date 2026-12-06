---
id: mgmt:domain-model/review/outside-audit-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Arranging the outside audit

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/outside-audit-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Does the board itself appoint the outside auditor, or does the Corporate secretary (with the CEO as the Management Team side) select and engage it? The journey records it as not decided. | The specification's outcome (an auditor would stand as arranged only on the board's appointment) and stage 1 of mgmt:journey/outside-audit-cycle (a board decision before the engagement). |
| `mgmt-strategy-governance-1` | Is the audit firm chosen and ordered through Procurement (vendor sourcing and selection, then corporate purchasing), or chosen in Governance with Procurement only placing the order? Needs agreement from mgmt-shared-operations. | A capability's owner for the choice of the auditor (Corporate buyer's approval or Corporate secretary's selection), the order of stage 1 and whether outside-auditor-arrangement requires vendor-sourcing-and-selection. |
| `mgmt-strategy-governance-1` | Which capability passes the shortfalls an audit finds to Compliance: outside auditor arrangement, board reporting, or the auditor directly through the Compliance row? Needs agreement from mgmt-risk-compliance. | Stage 4 of mgmt:journey/outside-audit-cycle (its input) and whether record-auditor-report guarantees a hand-over to Compliance. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/accounting-financial-reporting | That an outside auditor has been arranged (financial statement preparation contract, precondition 2) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/compliance | That an outside auditor has been arranged (control testing contract, precondition 4) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/compliance | The shortfalls an outside audit found, for control remediation follow-up (outcome of mgmt:journey/outside-audit-cycle; the context map sends audit findings to Governance only) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/procurement | The need for an audit firm as a corporate vendor, and the chosen supplier back (graph edge 'support for the engagement of the audit firm as a corporate vendor'; journey stage 1) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/existing-investor-relations | mgmt:subdomain/governance | Investors' call for an audit (journey trigger), and the audited statements to investors the journey leads to |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | Whether an audit of the corporation's financial statements is required at all for a privately held corporation, and who must appoint the auditor (the board, a committee of it or the shareholders) | US: Delaware (entity) and federal; then Canada (federal and the province of any Canadian entity) | Statute and regulator guidance; Durion's certificate of incorporation, bylaws and investor agreements (not in the RAG) |
| `mgmt-strategy-governance-1` | What makes an auditor independent of the company it audits, and which professional standards an audit of a private company's statements follows | US federal and the state boards of accountancy of the states involved (not listed); then Canada | Regulator or standard-setter publications (auditing and independence standards); candidate hosts are not on the research allow-list |
| `mgmt-strategy-governance-1` | What the auditor must communicate to the board or those charged with governance, and what the board must record of it | US (Delaware and the applicable auditing standards); then Canada | Auditing standards and corporate-law sources |
| `mgmt-strategy-governance-1` | Whether records that show persons (an employee's expense, a supplier who is an individual) may be given to the auditor and under which safeguard | US federal and the states involved (not listed); then Canada (federal and provincial privacy law) | Privacy regulator guidance |
| `mgmt-strategy-governance-1` | Whether investors or lenders may require audited statements or a named class of auditor | US (contract and securities law); then Canada | Durion's investor and credit agreements (not in the RAG); securities regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-strategy-governance-1` | Journey outcome versus context map: mgmt:journey/outside-audit-cycle says the shortfalls an audit finds are with Compliance for follow-up, while ontologies/management/domain-models/context-map.md sends 'Audit findings, management letters' to Governance and only 'Control testing' to Compliance; no row carries findings from Governance to Compliance (already raised by mgmt-risk-compliance as mgmt.undecided.audit-shortfall-link-not-agreed). Answer would change the journey's stage 4 input, not a capability's owner. |
| `mgmt-strategy-governance-1` | Governance versus Procurement (mgmt-shared-operations): the graph and journey stage 1 put vendor sourcing and corporate purchasing beside the Corporate secretary's selection of the auditor, and mgmt:catalog/policy/corporate-buying-sits-in-procurement leaves open whether the outside auditor is bought through Procurement, where the Corporate buyer approves the choice of supplier. Two candidate roles could each hold the choice of the auditor. Answer would change a capability's owner for the choice; put to the steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | The context map has two rows between External auditors and Governance ('Audit findings, management letters' and 'The audit engagement Governance arranges; findings reported to the board'); whether they are one link or two is not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | No context-map row carries 'an outside auditor is arranged' from Governance to Accounting & financial reporting or Compliance, though both contracts depend on it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What makes an auditor independent, what a selection is measured against, what the audit covers and how often it is due are not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Who signs the audit engagement, and whether its cost needs a budget confirmation or the board's approval; the delegated limits are not defined. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What follows when the selected auditor does not take the engagement, reports late or is to be replaced. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The journey mgmt:journey/annual-financial-statements-and-audit names the Governance rules steward at the stage that uses this capability; the graph makes the Corporate secretary accountable. A role question. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | bss:journey/records-production uses this capability at stage 1; the entry lists it under Used by but no scenario covers records production, and no context-map row links Governance's audit arrangement to Business Support's records management. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether what is given to the outside auditor passes the disclosure gate, and whether a contact at the audit firm or a finding that names a person is personal data held in Governance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The error mgmt.undecided.purchase-contract-and-signature and mgmt.undecided.outside-provider-choice-owner and mgmt.undecided.audit-shortfall-link-not-agreed and mgmt.not-ready.outside-auditor-not-arranged are reused; mgmt:catalog/contract/outside-auditor-arrangement should be added to their 'raised by' column in errors.md. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | A new policy entry was written, mgmt:catalog/policy/outside-audit-arranged-in-governance, from the Decisions from review rows on the independent audit and the outside auditor role; financial statement preparation, control testing and board reporting cite the same decision as having no catalog entry and could link to it. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
