---
id: mgmt:domain-model/review/regulatory-filing
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Making a routine compliance filing

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/regulatory-filing` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-risk-compliance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | May the incident facts Organizational well-being reports back to Compliance identify a person? The row says 'reporting back' and the graph makes Compliance their destination; section 2 of the same context map says 'HR sends aggregates only'. | The outcome of the content scenario in health-and-safety-obligation-tracking.feature and of workplace-health-and-safety.feature, and what crosses on the cross-domain contract |
| `mgmt-risk-compliance-1` | Is a health and safety report to an authority made from Health and safety obligation tracking or submitted through Regulatory filings and inspections? | The stages of mgmt:journey/health-and-safety-reporting (stage 3) and the outcome of the approval scenario |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | mgmt:subdomain/employment-separation | mgmt:subdomain/compliance | Where people work (the places whose health and safety rules apply), named at stage 2 of mgmt:journey/regulatory-filing and mgmt:journey/health-and-safety-reporting |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | Which workplace injury and illness recordkeeping and reporting rules apply to a remote, office-type workforce, and whether any exemption applies to a company of Durion's size and industry | US federal (Occupational Safety and Health Act and its recordkeeping regulations) and each state with its own plan (states not listed) | OSHA regulations and guidance (osha.gov or the CFR on law.cornell.edu) |
| `mgmt-risk-compliance-1` | Whether reports to an authority must identify the injured or ill person, and how that sits with HR's aggregates-only rule | US federal and state; Canada federal (Canada Labour Code Part II for federally regulated work) and provincial | regulator rules and guidance |
| `mgmt-risk-compliance-1` | Workplace health and safety duties toward people who work from home | US federal and state; Canada federal and provincial | regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-risk-compliance-1` | Within the Management Team, between domains: the context-map row 'Compliance → Organizational well-being: Health and safety obligations; reporting back' and the graph (Compliance as destination of incident facts) against section 2 of the same context map ('HR sends aggregates only'). mgmt:catalog/capability/workplace-health-and-safety open question 1 (mgmt-human-resources) raises the same point; not resolved here. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | What the graph's deterministic secondary mode covers in this capability. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether a health and safety report made directly to an authority passes the disclosure gate, as a routine filing does at stage 3. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether every incident is reported back to Compliance or only what an obligation requires. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | How a new version of the health and safety obligations is made known to Organizational well-being. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
