---
id: mgmt:domain-model/review/supplier-or-third-party-claim
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Pursuing a claim against a supplier or other party

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/supplier-or-third-party-claim` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-risk-compliance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Does a fraud finding that a supplier or another party owes the corporation go straight to Disputes & claims as a claim (a context-map row Accounting & financial reporting to Disputes & claims), or does it pass through Procurement or another subdomain first? | The stages of mgmt:journey/supplier-or-third-party-claim (whether stage 1 to 2 is a direct hand-over) and the outcome of the hand-over scenario in the specification |
| `mgmt-finance-investor-relations-1` | Who investigates suspected fraud that concerns the Financial controller or someone working on the investigation (another role, Compliance, an outside investigator, the board)? | The owner of the capability for such cases and the outcome of a scenario not yet written |
| `mgmt-risk-compliance-1` | Who decides whether a claim of the corporation is worth pursuing, and how hard (journey gap, stage 3)? | The roles at stage 3 of mgmt:journey/supplier-or-third-party-claim and the outcome of the scenario 'A claim is pursued only on a person's decision' |
| `mgmt-risk-compliance-1` | When is outside counsel needed for a pursuit ('with counsel where needed', stage 4): always, or on what test? | Whether Claim pursuit requires Outside counsel instruction, and the outcome of the counsel scenario |
| `mgmt-risk-compliance-1` | Is a claim on a supplier a Product Team bought from pursued by the team or in Disputes & claims? The Management decision says Disputes & claims covers every claim by or against the company; bss:journey/vendor-failure-advice stage 5 records it as a gap. | The stages of bss:journey/vendor-failure-advice (5) and pt:journey/team-vendor-dispute (5) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/disputes-claims | Fraud findings that a supplier or another party failed to meet what it owes the corporation, with the loss (journey stage 1 to 2; graph edge 'destination of cases that lead to a claim') |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/compliance | Fraud findings under the fraud-prevention strategy (graph edge; mgmt:journey/fraud-prevention-strategy-cycle stage 4) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/employment-separation | Findings on the conduct of an employee involved (graph edge; mgmt:journey/suspected-financial-fraud stage 5) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/enterprise-risk | The fraud loss for risk reporting and insurance (graph edge; mgmt:journey/insurance-claim stage 1) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | bss:subdomain/records-management-retention | Preservation of records for a fraud investigation (gap in mgmt:journey/suspected-financial-fraud stage 3) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/procurement | mgmt:subdomain/disputes-claims | A report of a supplier failure and the vendor relationship and performance record a claim rests on |
| `mgmt-risk-compliance-1` | pt:subdomain/purchasing-outside-services | mgmt:subdomain/disputes-claims | A Product Team's report of a failure by a supplier the team bought from |
| `mgmt-risk-compliance-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/disputes-claims | A fraud finding that caused a loss a party owes the corporation for |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | bss:subdomain/regulatory-compliance-advisory | What a claim being pursued needs from the Legal domain (the row is one-way, into the Management Team) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | mgmt:subdomain/procurement | The outcome of a pursuit, for the update of supplier risk (journey stage 6) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Whether and when suspected financial fraud must or may be reported to law enforcement or a regulator, and by whom | US federal and the states involved (not listed); Canada federal and provincial | Statute and regulator guidance (for example SEC, IRS, Canadian federal sources on the allow-list) |
| `mgmt-finance-investor-relations-1` | What limits apply when an employer investigates an employee's financial conduct (records it may examine, the employee's rights, interviews) | US federal and the states where the employee works (not listed); Canada federal and provincial | Statute and labour or privacy regulator guidance |
| `mgmt-finance-investor-relations-1` | Whether a fraud loss creates a duty to preserve records before any claim is filed | US federal and Delaware; Canada | Court rules or legal guidance on preservation duties |
| `mgmt-finance-investor-relations-1` | How a fraud loss is recognised and disclosed in the financial statements | US (FASB); IFRS if adopted | Accounting standards (FASB, IFRS Foundation) |
| `mgmt-risk-compliance-1` | Limitation periods for contract and other claims the corporation may bring against a supplier or another party | US: Delaware and each other state whose law governs the contract or the claim (not listed); Canada: provincial | state and provincial statutes, or a regulator or court summary |
| `mgmt-risk-compliance-1` | Whether a written demand or notice must precede a claim, and what it must contain | US: state law and the contract's governing law (not listed); Canada: provincial | statute or court rules; the supplier contracts themselves (not in the RAG) |
| `mgmt-risk-compliance-1` | How legal privilege and work product are kept when AI assists in assessing a claim and when other subdomains supply material | US: federal rules of evidence and civil procedure, and state law; Canada: federal and provincial law on solicitor-client privilege | court rules and bar or regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | The journey gap for mgmt:journey/suspected-financial-fraud stage 3 says Accounting & financial reporting would request a legal hold through Compliance or Disputes & claims; bss:catalog/policy/who-may-request-a-legal-hold names those two and Business Support's Legal only. Not a contradiction, but the route is recorded nowhere; reported, not resolved. |
| `mgmt-risk-compliance-1` | bss:journey/vendor-failure-advice stage 5 (ontologies/business-support/domain-models/journey-map.md) says it is not stated whether a claim on a team's own vendor is pursued by the team or the Management Team; the Management domain map's decision ('Disputes & claims covers every claim by or against the company, whoever the other party is') and mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims point 3 appear to settle it for the Management Team. Not resolved here. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | How a fraud investigation involving an employee joins HR's complaint investigation, and what facts cross | ontologies/management/domain-models/domain-map.md (open questions; Finance & Investor Relations and Human Resources) |
| `mgmt-finance-investor-relations-1` | Whether payroll is covered by fraud investigation and fraud controls | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Reporting suspected fraud to an authority, and whether Compliance does it as single point of contact | ontologies/management/domain-models/domain-map.md (Risk & Compliance) |
| `mgmt-finance-investor-relations-1` | Use of an outside investigator, especially where a C-level executive is concerned | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What the AI may read and analyse in an investigation, and which security, privacy and retention rules bind the investigation record | ontologies/business-support/domain-models/domain-map.md (Data Management & Security) |
| `mgmt-finance-investor-relations-1` | Who besides the Financial controller may read fraud findings | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What a report of suspected fraud must hold and who may make one | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The slug 'supplier-claim-pursuit' is narrower than the label 'Claim pursuit' and the decision covering every party; ids are stable, only the label may change. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Who may read a pursuit record, and how privilege is kept with AI assistance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether a claim against a third party interacts with an insurance recovery (insurer's rights after paying a loss); nothing recorded. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
