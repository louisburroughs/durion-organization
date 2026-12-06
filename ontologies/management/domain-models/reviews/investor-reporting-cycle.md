---
id: mgmt:domain-model/review/investor-reporting-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reporting to investors and shareholders

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/investor-reporting-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Is any periodic disclosure to a securities regulator due from Durion Support Services (a privately held Delaware corporation from 1 January 2027), and if so which, to which regulator and when? Nothing in the repository or the RAG says; the journey says 'any periodic regulatory disclosure'. | The journey's stage 5 (whether the capability is used at all in the reporting cycle) and the specification's outcome: every scenario starts from 'a periodic disclosure is due'. |
| `mgmt-finance-investor-relations-1` | Who submits a periodic disclosure and answers the securities regulator: Existing investor relations (this capability), Compliance's regulatory filings and inspections, or the outside service on Durion's behalf? The same question is open for offering filings. | The capability's owner for the submission step and the specification's first scenario. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | external party: outside securities service (third-party expert service) | mgmt:subdomain/existing-investor-relations | The instruction to prepare a periodic disclosure, and the prepared disclosure back. External legal counsel is linked to Governance, Compliance and Disputes & claims only; no outside expert is linked to Existing investor relations. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/compliance | mgmt:subdomain/existing-investor-relations | The securities rules that say which periodic disclosures are due. The row 'Securities and offering rules' ends in New investor relations. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/existing-investor-relations | mgmt:subdomain/compliance | The prepared disclosure brought to the disclosure gate for the compliance check, and the outcome back (the same gap is recorded in the outbound disclosure compliance check contract). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Whether a privately held Delaware corporation that has raised capital owes any periodic disclosure or notice to securities regulators, which and when (for example after an exempt offering, or on reaching a size or holder threshold) | US federal | Securities and Exchange Commission rules and guidance (www.sec.gov, www.investor.gov) |
| `mgmt-finance-investor-relations-1` | Periodic or renewal notice filings owed to state securities regulators after an offering | US states where investors are located (not listed) | State securities regulator guidance |
| `mgmt-finance-investor-relations-1` | Who must sign or certify a periodic disclosure for the company | US federal; then the states involved | Securities and Exchange Commission rules |
| `mgmt-finance-investor-relations-1` | Continuous disclosure and exempt-distribution reporting duties if investors are in Canada | Canada (provincial securities regulators) | Provincial securities commission instruments and guidance (candidate for the research allow-list; none is on it) |
| `mgmt-finance-investor-relations-1` | What personal data about investors, directors and officers a disclosure must or may hold | US federal and states involved; Canada | Securities regulator form instructions; privacy regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | How the outside securities service is engaged, and whether it is the same outside legal service that prepares offering filings. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Who signs a periodic disclosure for the company and whether anyone beyond the Investor relations officer approves; Governance keeps who may sign. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether the financial content is the approved financial statements, and whether figures for a period that is not closed may be disclosed (the same point is open for investor reporting). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What follows a regulator's question about, or refusal of, a disclosure, and whether it then becomes a government inquiry led from Compliance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether an event between reporting dates can require a disclosure; the capability covers periodic ones only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The capability is 'basis: proposal' in the graph: no domain-map line names it, only the context-map external-party row. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The tool design has no query: the contract names no reader of a disclosure beyond the accountable role holder. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The personal-data flags on a disclosure are precautionary; Data Management & Security has not reviewed them. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
