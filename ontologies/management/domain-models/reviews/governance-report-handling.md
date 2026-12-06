---
id: mgmt:domain-model/review/governance-report-handling
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handling a report about Governance

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/governance-report-handling` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-human-resources-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-human-resources-1` | How does a report about Governance that concerns a C-level executive reach the board without passing through Governance, which keeps the board link (stage 2 gap)? Options: a new context-map row from Employment & separation to the board; through Governance's board reporting with Governance seeing only that a matter exists; or another route. | The capabilities and roles at stage 2 of mgmt:journey/governance-report-handling (whether board-reporting and the Corporate secretary stay in it), and the outcome of the scenario 'A report about a C-level executive is left to the board'. |
| `mgmt-human-resources-1` | Is a complaint about a Management Team member whose responsibilities are in Governance received in Governance (as a complaint about a Management Team member) or in Human Resources (as a report about Governance)? Already asked in ontologies/management/domain-models/reviews/management-member-complaint.md. | Which intake capability stage 1 uses (management-member-complaint-intake or governance-report-handling), and the outcome of the receipt scenario. |
| `mgmt-human-resources-1` | Who decides the outcome of a report about Governance that is not about one Management Team member below C-level (about Governance's rules, or a decision it took)? | The roles at stage 5 and the outcome of the scenario 'The findings go to whoever decides'. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | mgmt:subdomain/employment-separation | external party: board of directors & advisors | A report about Governance that concerns a C-level executive, for the external investigator the board manages (journey stage 2; the board connects only to Governance and Team budget & profit-share allocation on the context map). |
| `mgmt-human-resources-1` | mgmt:subdomain/employment-separation | mgmt:role/chief-executive-officer and mgmt:role/chief-technology-officer (Executive decision list, Governance) | The findings on a report about a Management Team member below C-level, for the decision on the outcome (journey stage 5). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | Any protection against retaliation for a person who reports a concern about the people who run a company (whistleblower protection), and whether it depends on what the concern is about. | US federal and the states involved (not listed); then Canada (federal and provincial) | Regulator or statute pages (for example www.dol.gov whistleblower pages, www.eeoc.gov on retaliation, www.nlrb.gov on concerted activity; www.canada.ca) |
| `mgmt-human-resources-1` | Any rule on how a workplace report or complaint must be received, kept and investigated, and what the person reporting and the person concerned must be told. | US federal and the states involved (not listed); then Canada | Regulator guidance (www.eeoc.gov; www.canada.ca) |
| `mgmt-human-resources-1` | Whether Delaware corporate law, the certificate of incorporation or the bylaws give the board a role in complaints about officers, and how a report may reach the board directly. | US, Delaware (entity) | Durion's corporate documents (not in the RAG) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-human-resources-1` | Whether this capability or complaint investigation carries the investigation of a report about Governance (both at stage 4, both described as investigating); this draft proposes complaint investigation records it. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | Whether a requires edge from governance-report-handling to complaint-investigation (findings for stage 5) should be added beside the triggers edge in the other direction. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | What applies when a report questions the code of conduct or the conflict-of-interest rule themselves, which Governance sets and investigations measure conduct against. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | Who receives the report inside Employment & separation and how it passes to investigation (role question). | ontologies/management/domain-models/domain-map.md (open question 7) |
| `mgmt-human-resources-1` | What a report holds, a withdrawn report, and what the person reporting and the person concerned are told. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | Existing error codes reused here (mgmt.not-permitted.c-level-complaint-investigated-in-house, mgmt.not-permitted.investigator-is-subject-of-complaint, mgmt.undecided.substitute-investigator, mgmt.not-found.investigation-findings-not-recorded, mgmt.undecided.findings-handover-to-executives-not-agreed, mgmt.not-permitted.investigation-findings-requested-outside-human-resources, mgmt.undecided.investigation-notice-to-people-concerned) should list mgmt:catalog/contract/governance-report-handling among their raisers in errors.md. | ontologies/management/knowledge-catalog/contracts/errors.md (main session) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
