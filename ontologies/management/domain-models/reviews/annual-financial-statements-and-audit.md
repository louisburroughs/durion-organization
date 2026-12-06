---
id: mgmt:domain-model/review/annual-financial-statements-and-audit
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Producing the annual financial statements and their audit

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/annual-financial-statements-and-audit` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Does a tax return or statutory financial filing that draws on the year's results wait for the outside auditor's report and the board's approval of the statements (stage 4 of the annual statements journey, whose own gap says board approval is not recorded)? | The outcome of both specifications (a scenario that holds the filing until the board stage) and whether board-reporting 'precedes' or is 'required by' both capabilities. |
| `mgmt-finance-investor-relations-1` | Is an outside tax firm used to prepare tax returns? The graph records provider third-party; mgmt:journey/tax-and-statutory-filing-cycle stage 4 records that the use of an outside tax preparer is not decided. | Both capabilities' provider and so their tool designs (provider hand-over or in-house preparation) and the stages' roles. |
| `mgmt-finance-investor-relations-1` | Do year-end payroll returns sit in Statutory financial filing (Tax & statutory filings) or in Payroll & benefits (gap in mgmt:journey/year-end-payroll-reporting stage 3)? | The capability used in stage 3 of the year-end payroll journey, and the scope of Statutory financial filing. |
| `mgmt-finance-investor-relations-1` | Is registering with a tax authority in a new place part of Statutory financial filing, or a capability of its own (gap in mgmt:journey/tax-obligation-in-new-jurisdiction stage 3)? | The capability used in stage 3 of that journey. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/tax-statutory-filings | external party: outside tax firm | The instruction to prepare a tax return and the prepared return handed back; the graph records provider third-party but the context map has no external-party row for an outside tax firm or preparer. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/tax-statutory-filings | external party: outside filing service | The instruction to prepare a statutory financial filing and the prepared filing handed back; no context-map row. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/tax-statutory-filings | external party: authorities other than tax authorities | A statutory financial filing due to an authority that is not a tax authority (for example the place of incorporation); the context map links only Tax authorities to Tax & statutory filings. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/tax-statutory-filings | mgmt:subdomain/capital-planning | Tax due or a refund claimed on a filed return, for the payment run (mgmt:journey/tax-and-statutory-filing-cycle stage 5); same domain, so no cross-domain contract is needed, but no context-map row names it either. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/governance | mgmt:subdomain/tax-statutory-filings | Who may sign a return or filing for the corporation (signing authority register); the context map has Governance to Capital planning for signing authority, not to Tax & statutory filings. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Which corporate income and other tax returns a Delaware corporation with remote employees and customers across US states must file, with which authorities and by when | US federal; Delaware; the US states involved (not listed) | IRS guidance (www.irs.gov); Delaware Division of Revenue and Division of Corporations; state revenue departments (candidates for the allow-list) |
| `mgmt-finance-investor-relations-1` | Which statutory financial filings (other than tax returns) the corporation must make, for example annual reports or franchise tax filings with the place of incorporation | Delaware; the US states where Durion is registered to do business (not listed) | Delaware Division of Corporations (candidate for the allow-list); state business registries |
| `mgmt-finance-investor-relations-1` | Who must sign a corporate tax return or statutory filing for the corporation, and the duties of a paid preparer | US federal; Delaware; the states involved | IRS form instructions and preparer rules (www.irs.gov) |
| `mgmt-finance-investor-relations-1` | Penalties and remedies for late, rejected or incorrect returns and filings, and how a filed return is amended | US federal; the states involved | IRS guidance (www.irs.gov); state revenue departments |
| `mgmt-finance-investor-relations-1` | Where Canada differs if Durion has customers or revenue there: federal corporate filing and GST/HST registration and return obligations for a non-resident corporation | Canada federal (provinces not listed) | Canada Revenue Agency guidance (www.canada.ca) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | Graph vs journey: mgmt:capability/tax-return-preparation and mgmt:capability/statutory-financial-filing carry provider third-party, while mgmt:journey/tax-and-statutory-filing-cycle stage 4 says whether an outside tax preparer is used is not decided (both in the Management graph; within this domain, not cross-team). |
| `mgmt-finance-investor-relations-1` | No cross-team conflict met in the Management maps and catalog read for this run; the other teams' agent files were not read in full. Payroll tax withholding stays in Payroll & benefits (mgmt:capability/payroll-tax-withholding). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Who signs a return or filing for the corporation, and whether anyone beyond the Financial controller approves (the CEO is named at the filing cycle's sign-off stage). Role question. | ontologies/management/domain-models/domain-map.md (open question 7, roles) |
| `mgmt-finance-investor-relations-1` | Whether the disclosure gate reaches tax returns and statutory filings sent to authorities. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether a return or filing names persons, and which safeguards then apply; personal-data flags set as a precaution, not reviewed by Data Management & Security. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether the outside filing service and the outside tax firm are the same firm, and how either is bought (Procurement) and engaged. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What follows a late, rejected, questioned or wrong return or filing, and where a routine question on a filing ends and an enquiry Compliance leads begins. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether sales tax handled by the billing provider appears in any return prepared in Tax & statutory filings. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether a fee or amount due with a statutory filing is paid through Capital planning's payment run. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The codes mgmt.not-ready.period-not-closed, mgmt.undecided.filing-signatory-not-named and mgmt.not-ready.communication-not-cleared-at-disclosure-gate are reused; their raised_by lists should gain mgmt:catalog/contract/statutory-financial-filing and mgmt:catalog/contract/tax-return-preparation. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Edges outside this journey, from the filing cycle: sales-tax-oversight precedes tax-return-preparation (stage 2 before 3); tax-return-preparation precedes payment-run-planning (stage 4 before 5). Not reported as edges of this run. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
