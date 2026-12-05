---
id: tech:domain-model/review/mentor-capacity
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Keeping enough experienced mentors

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/mentor-capacity` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-talent-development-1`, `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-talent-development-1` | In 'Keeping enough experienced mentors' (tech:journey/mentor-capacity), stage 5, is a persistent mentor shortfall reported to the Management Team through Advancement and transfer reporting, through Escalation to management, or both? The reporting capability's description and its context-map row carry advancement and transfer outcomes only. | The journey's stages (which capability stage 5 uses) and a specification's outcome: a scenario 'a persistent shortfall is reported' is written for neither until decided. Needs agreement from tech-team-management. |
| `tech-talent-development-1` | Does an advancement or transfer outcome cross to the Management Team about a named member, in aggregate, or both for different uses? The graph's mode reason says the report 'concerns individuals'; the reporting journey prepares an 'aggregate report'; pay decisions need the employee. | The specification's outcome on both sides (what 'reported' means; mgmt:capability/advancement-outcome-intake stops on the same point) and the personal-data flags of the tool design. |
| `tech-talent-development-1` | Who decides an advancement within the Technical Team: the team by consensus, or the Management Team? | A capability's owner (no capability holds the advancement decision today) and the stages of tech:journey/member-advancement; here, when an advancement outcome exists to be reported. |
| `tech-team-management-1` | Is a persistent mentor shortfall escalated through Escalation to Management when the team has not failed to reach consensus (tech:journey/mentor-capacity stage 5), or is stage 5 a report only (Advancement and transfer reporting)? | The journey's stage 5 (whether it uses this capability) and the specification's outcome (precondition 1: a failed consensus). |
| `tech-team-management-1` | For a matter that is not a hiring decision, is the Management Team's resolution binding on the Technical Team, or direction that returns the matter to the team as decided for hiring decisions on 5 December 2026? | The specification's outcome (a scenario for the returned outcome of other matters) and stage 4 of tech:journey/unresolved-issue-escalation. |
| `tech-team-management-1` | Must consensus facilitation (or conflict coaching) be tried before any matter is escalated, or only before a hiring decision? | The specification's outcome (the facilitation-first scenario would cover every matter) and the stages of tech:journey/unresolved-issue-escalation. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-talent-development-1` | tech:subdomain/mentoring-skill-growth (Mentor capacity monitoring) | mgmt (Management Team; subdomain not named) | A persistent mentor shortfall reported to the Management Team (tech:journey/mentor-capacity, stage 5). The only rows to the Management Team from Talent Development carry 'advancement & transfer outcomes' and 'new hires placed'. |
| `tech-talent-development-1` | tech:subdomain/advancement-transfer-pathways | mgmt:subdomain/organizational-well-being | The aggregate report for people-risk work (tech:journey/advancement-and-transfer-reporting, stage 3 names the Well-being and safety coordinator); the row names Talent retention only. |
| `tech-talent-development-1` | tech:subdomain/mentoring-skill-growth (Mentor capacity monitoring) | tech:subdomain/advancement-transfer-pathways (Advancement and transfer reporting) | A persistent mentor shortfall as an input to reporting. Inside one domain (subdomains may share a model), so no contract is needed, but no row or description says it flows. |
| `tech-team-management-1` | tech:subdomain/consensus-decisions-escalation | mgmt:subdomain/governance | An escalated issue that is not a hiring decision (the context-map row carries hiring decisions only; the domain map says 'Unresolved issues go to the Management Team') |
| `tech-team-management-1` | mgmt:subdomain/governance | tech:subdomain/consensus-decisions-escalation | The Management Team's outcome on an escalated issue (direction, for a hiring decision); the hiring row runs one way, out to the Management Team |
| `tech-team-management-1` | tech:subdomain/mentoring-skill-growth | tech:subdomain/consensus-decisions-escalation | A persistent mentor shortfall to be reported to the Management Team (tech:journey/mentor-capacity stage 5); the Team Management subdomains have no recorded links inside the team |
| `tech-team-management-1` | bss:subdomain/consensus-facilitation-escalation-support | tech:subdomain/consensus-decisions-escalation | Support for an escalation of a matter that is not a hiring decision (escalation readiness guidance); the row covers a failed hiring consensus only |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-talent-development-1` | Whether any rule bears on one team of an employer passing a named employee's advancement, readiness or 'ready and unselected' status to another part of the same employer, and on the employee's access to such a report | US federal and the states involved (not listed); Canada federal and provincial privacy law | Regulator guidance on employee personal information; none is in the RAG. |
| `tech-talent-development-1` | Whether reporting outcomes that lead to pay decisions raises pay-equity or anti-discrimination record-keeping points (how advancement decisions and their outcomes are documented) | US federal and the states involved (not listed); Canada federal and provincial | Regulator sources; the Management RAG's selection-and-applicant-records note covers hiring only, not advancement. |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-talent-development-1` | Individual or aggregate: the graph's mode reason for tech:capability/advancement-and-transfer-reporting ('a role approves the report because it concerns individuals') against tech:journey/advancement-and-transfer-reporting stage 2 ('aggregate report', so that individual personnel data stays out of shared records), and against the Management side, where pay and reward decisions need an outcome about one employee (ontologies/management/knowledge-catalog/contracts/advancement-outcome-intake.md, open question 3) and 'Personal data stays inside this domain' (ontologies/management/domain-models/domain-map.md, Human Resources). Would change a specification's outcome on both sides. |
| `tech-talent-development-1` | Mentor shortfall to the Management Team: ontologies/technical/domain-models/journey-map.md (tech:journey/mentor-capacity stage 5) reports a persistent shortfall to the Management Team through this capability and Escalation to management; neither ontologies/technical/domain-models/context-map.md nor ontologies/management/domain-models/context-map.md has a row that carries it (the Consensus decisions & escalation rows carry emergency referrals and escalated hiring decisions only). Would change the journey's stages. |
| `tech-team-management-1` | tech:journey/unresolved-issue-escalation (Technical journey map) says the Management Team resolves the issue and the team carries out the resolution; the Management domain map's decision of 5 December 2026 says an escalation's outcome only returns the matter to the team, for hiring decisions. Whether the two disagree for other matters is not decided; it would change a specification's outcome. |
| `tech-team-management-1` | The Technical context map's hiring-escalation row is 'Out to the team' (one way) while the decision of 5 December 2026 has direction come back; the Management context map also shows it one way ('Into the Management Team'). No change to stages or owners; park in the Technical and Management context maps' open points. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-talent-development-1` | What counts as 'a long time' unselected, and who sets it (the journey's gap: 'not defined, and should not be set here'). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | When reporting happens: on each outcome, at an agreed reporting point, or both; and whether an empty report is given. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What the Management Team may do about a ready member who stays unselected; no team can be required to select a member. | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether the report is the notice of an agreed move that Member transfer handover leaves undecided (tech.undecided.move-notice-to-management-not-defined), and what a transfer outcome says about role and pay. | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | The member's say in being reported as ready and unselected, and whether the member sees the report. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | The two context maps word the row 'advancement & transfer outcomes' and 'Advancement and transfer outcomes'; the difference is typographic only and the cross-domain contract quotes both. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | mgmt:catalog/contract/advancement-outcome-intake says no cross-domain contract exists for the row; it now does and that contract's Links line can point to it. The event id on the two sides is to be aligned. | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | No capability in the graph has a contributing role for Advancement and transfer reporting; the Consensus facilitator appears only in the mentor-capacity stage. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | The capability's edges for tech:journey/transfer-to-product-team (stage 7) are reported in that journey's notes (batch b4/5), not here. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Who holds the Talent pathway steward role (role question). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | The escalation procedure and the criteria for persistent deadlock are still to define. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Which Management role receives and resolves a Technical Team escalation is not agreed. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | What an escalation holds, and how a matter resting on a member's TMLU or on candidates is put to Governance without content that stays in the team. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | How the members' judgement that consensus has failed is reached, and whether one member may escalate. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Where the receipt of the Management Team's outcome sits: Escalation to Management (proposed in the entry) or Team decision record keeping. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether the three teams' escalated-hiring-decision rows (Product Team, Business Support, Technical) should be one cross-domain contract written once; the other two have none. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | The existing code mgmt.undecided.persistent-deadlock-criteria is reused by tech:catalog/contract/escalation-to-management; its 'Raised by' column in the Management errors.md does not list this contract. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Whether the team itself tells the Management Team the steps taken (graph mode reason) when the recorded decision has Management learn the process history from Business Support. | ontologies/business-support/domain-models/domain-map.md |
| `tech-team-management-1` | The event tech:event/escalation-to-management/hiring-decision-escalated is flagged as personal data until what an escalated hiring decision holds is decided. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Role question: who holds the Consensus facilitator role and whether it rotates. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
