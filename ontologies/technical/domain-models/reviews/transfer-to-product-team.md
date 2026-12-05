---
id: tech:domain-model/review/transfer-to-product-team
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Transferring a member to a Product Team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/transfer-to-product-team` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-talent-development-1`, `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-talent-development-1` | Are advancement and transfer criteria published, and by whose agreement (the Technical Team's consensus alone, or with Management Team approval)? Readiness review cannot give any finding until they are, so stage 1 of 'Transferring a member to a Product Team' cannot complete. | A specification's outcome: every scenario of Readiness review holds only with published criteria; and the stages of tech:journey/advancement-criteria-setting (stage 4). |
| `tech-talent-development-1` | Who judges readiness: the Capability assessor alone, or with the Mentor, the Talent pathway steward or the team by consensus? The graph names one accountable role and speaks of 'accountable people'. | A specification's outcome (who makes the finding in each scenario) and possibly the capability's owner role. |
| `tech-talent-development-1` | Does a readiness finding lapse or get renewed while a ready member stays unselected, and is the review in 'Responding to a ready member who stays unselected' (stages 2 and 3) a new readiness review? | The stages of tech:journey/unselected-ready-member and when a listing for selection ends (tech:capability/transfer-candidate-availability). |
| `tech-team-management-1` | When a member transfers to a Product Team (or to Business Support), does the member's Technical Team TMLU record move with the member, or stay closed in the Technical Team? | The specification's outcome (no scenario covers closing a record) and stage 5 of tech:journey/transfer-to-product-team and stage 4 of tech:journey/membership-adjustment-after-transfer (a hand-over to the receiving team would be added or ruled out). |
| `tech-team-management-1` | Who in the team may see the content of another member's TMLU: every member ('accessible to the team'), or only the member, the affected colleagues and the TMLU steward? | The specification's outcome (an access scenario) and which roles call read-tmlu-record. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-talent-development-1` | tech:subdomain/advancement-transfer-pathways (Readiness review) | mgmt:subdomain/talent-retention | A readiness finding, if mgmt:journey/pay-change-after-advancement stage 1 means one crosses. The row to Talent retention carries 'advancement & transfer outcomes', not findings; nothing is written for it. |
| `tech-talent-development-1` | tech:subdomain/advancement-transfer-pathways (Readiness review) | tech:subdomain/onboarding-capability-assessment (Development planning) | A finding of not ready going back into a revised development plan (tech:journey/candidate-request-from-receiving-team, stage 5). Inside one domain, so no contract is needed; no row says it flows in that direction. |
| `tech-team-management-1` | bss:subdomain/records-management-retention | tech:subdomain/responsibilities-tmlus | The retention schedule and legal-hold notices for the TMLU records the team keeps, and the team's confirmation back that a hold or disposal was carried out |
| `tech-team-management-1` | mgmt:subdomain/governance | tech:subdomain/responsibilities-tmlus | The TMLU procedures a record follows |
| `tech-team-management-1` | tech:subdomain/responsibilities-tmlus | mgmt:subdomain/governance | The original TMLU for a case that leads to termination |
| `tech-team-management-1` | tech:subdomain/membership-hiring | tech:subdomain/responsibilities-tmlus | That a member is no longer, or will no longer be, a member of the Technical Team (so the TMLU record is closed) |
| `tech-team-management-1` | tech:subdomain/consensus-decisions-escalation | tech:subdomain/responsibilities-tmlus | That the team has agreed a member's TMLU |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-talent-development-1` | Whether any rule bears on how an employer documents a judgement of an employee's readiness to advance (criteria applied consistently, records kept, the employee's access to the record) | US federal and the states involved (not listed); Canada federal and provincial | Regulator sources on anti-discrimination in promotion and on personnel-record access; the Management RAG's selection-and-applicant-records note covers hiring only. |
| `tech-talent-development-1` | Practitioner evidence on how readiness or promotion reviews are run (who judges, how often, how a disputed result is handled) | not legal; any | Association for Talent Development (www.td.org) is on this agent's allow-list; nothing from it is in the Technical RAG. |
| `tech-team-management-1` | Whether a TMLU is an employment or personnel record that must be kept for a set time, and for how long after it is superseded or the member leaves | US federal first, then the states involved (not listed); Canada federal and by province | Regulator guidance on employment record keeping (for example the US Equal Employment Opportunity Commission and the US Department of Labor; the Canadian federal labour programme and provincial employment standards offices) |
| `tech-team-management-1` | Whether a member has a right to see or copy the member's own TMLU record as a personnel record | US states involved (not listed); Canada federal and by province | State and provincial statutes or regulator guidance on employee access to personnel files; privacy regulators for Canada |
| `tech-team-management-1` | What duty to preserve records arises when a claim is reasonably expected, which a legal hold on team-kept records carries out | US federal and the states involved (not listed); Canada by province | Court rules or regulator guidance on preservation of records; none is in the RAG |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-talent-development-1` | Readiness review in a Management journey: ontologies/management/domain-models/journey-map.md (mgmt:journey/pay-change-after-advancement, stage 1) uses tech:capability/readiness-review, while ontologies/technical/domain-models/context-map.md and ontologies/management/domain-models/context-map.md carry only 'advancement & transfer outcomes' to Talent retention, and ontologies/management/knowledge-catalog/contracts/advancement-outcome-intake.md receives an outcome, not a finding. Would change that journey's stages (drop the capability from stage 1, or add a row); nothing else. |
| `tech-team-management-1` | The graph description of tech:capability/tmlu-record-keeping says the records are 'accessible to the team'; the operating model (evidence only) says 'confidential personnel records' and the Product Team policy pt:catalog/policy/team-keeps-its-own-tmlu-records keeps content inside TMLU negotiation, review and record keeping. Who in the team may see content is undecided; it would change a specification's outcome (put to the steward). |
| `tech-team-management-1` | bss:catalog/contract/tmlu-commitment-negotiation-support raises bss.undecided.tmlu-facilitation-for-team-without-link for the Technical Team, and likewise no row links Records management & retention to the Technical Team's Responsibilities & TMLUs although the decision on legal holds reaches team-kept records. Changes no stage or owner; park in the Business Support context map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-talent-development-1` | Whether transfer has criteria of its own, or criteria per receiving team; the criteria capability's description speaks only of how 'a member advances'. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Who may ask for a readiness review, when, and what part the member concerned takes. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What follows when a member disputes a finding (the same is open for an assessment). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What mgmt:journey/pay-change-after-advancement stage 1 asks of Readiness review; the Management Team receives outcomes, not findings. | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | tech.withdrawn.person-left-during-development is reused; its 'Raised by' should gain tech:catalog/contract/readiness-review and its wording names the assessment, the plan and the pairing only. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | The glossary's 'Ready member' and 'Availability profile' rows can now point to the Readiness review entry; 'readiness evidence' was used there undefined. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Advancement and transfer reporting (stage 7 of this journey) was written in the mentor-capacity run (batch b4/3): its files, errors, glossary terms, cross-domain contract and for_steward questions are in that run's notes; only its edges for this journey are listed here. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether a member's own Mentor may also hold the Capability assessor role for that member's review (role question). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | How long a TMLU record is kept, from when the period runs and whether earlier versions follow it; the retention schedule has no catalog entry. | ontologies/business-support/domain-models/domain-map.md |
| `tech-team-management-1` | When and how custody of an original TMLU passes from the team to Governance in a termination case, and what stays with the team. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | What the TMLU procedures require of a record (what it holds, how agreement is shown, versions). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | How the team confirms a hold or a disposal to Records management & retention, and how it learns a hold is lifted. | ontologies/business-support/domain-models/domain-map.md |
| `tech-team-management-1` | Whether 'the team keeps its own TMLU records' gets a Technical Team catalog entry or one entry for every team in the Management catalog; this run linked the Product Team's policy and wrote none. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Whether an AI agent may read TMLU records for gap and dependency analysis (operating model, proposed); every content-bearing operation is closed to AI agents until decided. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The mode is deterministic but no rule that would drive it is recorded, so every command is called by the TMLU steward role; whether disposal and holds run unattended once the rules exist is not decided. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The existing code tech.not-ready.person-not-a-team-member is reused by tech:catalog/contract/tmlu-record-keeping; add this contract to its 'Raised by' column. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | How a temporary revision of a TMLU during a long absence is kept apart from the standing TMLU. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Role question: who holds the TMLU steward role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
