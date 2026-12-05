---
id: bss:domain-model/review/applicant-record-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Keeping and disposing of applicant records

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/applicant-record-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Is the applicant record kept in a restricted repository provided in Records management & retention, and if so, does Candidate screening support stay its holder or does Records management & retention become the holder? | The journey's stage 1 (whether restricted repository management belongs in it at all), the specification's outcome (no scenario can name the applicant record today), and which capability disposes at stage 6 (Records disposal if Records management & retention holds it, Non-hire record disposal if Candidate screening support does) |
| `bss-data-management-security-1` | Which records count as sensitive enough for a restricted repository, and is an applicant record a company record? | The specification's outcome for restricted repository management (which deposits are accepted by rule) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/candidate-screening-support | bss:subdomain/records-management-retention | An applicant record to be kept in a restricted repository (People Enablement to Data Management & Security; no row in section 1 of the Business Support context map) |
| `bss-data-management-security-1` | bss:subdomain/records-management-retention | bss:subdomain/candidate-screening-support | Whether a restricted repository is provided for applicant records, and the record of a deposit |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law requires applicant records, or parts of them, to be kept with restricted access or apart from other records, beyond the one point the RAG holds (ADA: medical examination results after an offer kept confidential in separate medical files) | US federal and the US states involved (not listed) | Regulator guidance or statute text; state sources are not on the allow-list and would be candidates |
| `bss-data-management-security-1` | Safeguarding duties for personal information about job applicants held by a private employer | Canada federal (PIPEDA, which the RAG says applies to employee information only in federal works) and the provinces involved (not listed) | Office of the Privacy Commissioner of Canada guidance (www.priv.gc.ca); provincial regulators are not on the allow-list |
| `bss-data-management-security-1` | Recognised practice for restricting and logging access to sensitive records (access control and audit) | US (standards bodies, not law) | NIST publications on csrc.nist.gov; CIS Controls on www.cisecurity.org |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | Inside Business Support, between bss-data-management-security and bss-people-enablement: bss:journey/applicant-record-lifecycle stage 1 uses Restricted repository management (Records management & retention) for the applicant record, while the Business Support glossary ('Applicant record') and ontologies/business-support/knowledge-catalog/contracts/applicant-record-keeping.md (guarantee 2) say the record is held in Candidate screening support. Its answer would change the journey's stage 1 and which capability disposes at stage 6, so it is also listed under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | The repository rules are not written; what the Records manager may decide for a case the rules do not cover is not recorded | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Which system provides a restricted repository (the journey's stage 1 gap names it for applicant records) | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Who asks for access to a restricted repository and whether the Records manager has a say; the access policy has no content | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What the record of a deposit records about a person and who may read it; no privacy requirement is published | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Existing code bss.undecided.access-policy-not-defined is reused; its raised_by should gain bss:catalog/contract/restricted-repository-management | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The Candidate screener is a Business Support role in another domain (People Enablement); the access capability for it is marked cross-team-caller for want of a 'cross-domain caller' basis | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
