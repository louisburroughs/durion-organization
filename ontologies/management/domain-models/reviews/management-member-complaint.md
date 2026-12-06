---
id: mgmt:domain-model/review/management-member-complaint
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handling a complaint about a Management Team member

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/management-member-complaint` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`, `mgmt-human-resources-1`, `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Is a complaint about a Management Team member whose own responsibilities are in Governance received in Governance (as about a Management Team member) or in Human Resources (as a report about Governance)? | Which intake capability stage 1 of mgmt:journey/management-member-complaint uses (management-member-complaint-intake or governance-report-handling), and the outcome of the signposting scenario 'A concern about a Management Team member is pointed to Governance'. |
| `mgmt-human-resources-1` | When the person holding the Employee relations investigator role is the subject of a complaint, who investigates instead? | Who carries out stage 4 of mgmt:journey/management-member-complaint (and stage 2 of mgmt:journey/management-member-complaint-investigation); a specification scenario outcome of complaint investigation |
| `mgmt-human-resources-1` | How do findings about a Management Team member below C-level reach the C-level executives, and does the decision come back to Employment & separation to be applied? (needs a context-map row between Employment & separation and Governance or the executives) | The hand-over between stages 4 and 5 of mgmt:journey/management-member-complaint; the outcome of hand-over-findings-to-executives |
| `mgmt-human-resources-1` | How does the person who raised a complaint about a Management Team member reach Organizational well-being from Governance at stage 2? | Stage 2 of mgmt:journey/management-member-complaint (its input); precondition 2 of complainant protection and support |
| `mgmt-human-resources-1` | Who protects the complainant when the Well-being and safety coordinator is named in the complaint, or when the complaint is about a C-level executive handled by the board? | The owner of stage 2 in those cases; a specification outcome of complainant protection and support |
| `mgmt-strategy-governance-1` | Who receives a complaint about a Management Team member in Governance: the Corporate secretary (graph owner) or the Governance rules steward (named at receipt in mgmt:journey/management-member-complaint-investigation stage 1)? The two journeys name different roles at the same step. | The roles at stage 1 of mgmt:journey/management-member-complaint and stage 1 of mgmt:journey/management-member-complaint-investigation; possibly the capability's owner |
| `mgmt-strategy-governance-1` | When does protection of the complainant start, and does intake pass anything to Organizational well-being (no context-map row exists)? | Whether intake triggers complainant-protection-and-support (a typed edge) and the order of stages 1 and 2 of mgmt:journey/management-member-complaint; a specification outcome (no scenario written) |
| `mgmt-strategy-governance-1` | How is a complaint about several Management Team members, some at C-level and some below, routed: wholly to the board, or split? | A specification outcome (no scenario written) and stage 3 of mgmt:journey/management-member-complaint |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | mgmt:subdomain/governance | bss:subdomain/team-individual-coaching | The complaint routes (where conduct and wage complaints are received, including complaints about Management Team members), for coaches to state |
| `bss-coaching-mediation-1` | mgmt:subdomain/employment-separation | bss:subdomain/team-individual-coaching | The complaint routes for conduct and wage complaints (Human Resources side) |
| `mgmt-human-resources-1` | mgmt:subdomain/governance | mgmt:subdomain/organizational-well-being | The person who raised a complaint about a Management Team member, for protection and support (graph edge management-member-complaint-intake relates_to organizational-well-being; journey stage 2) |
| `mgmt-human-resources-1` | mgmt:subdomain/employment-separation | mgmt:role/chief-executive-officer and mgmt:role/chief-technology-officer (Strategy & Governance, executive decision list) | Investigation findings about a Management Team member below C-level, for the decision on the outcome (mgmt:journey/management-member-complaint stage 5; mgmt:journey/management-member-complaint-investigation stage 5) |
| `mgmt-human-resources-1` | mgmt:subdomain/compliance | mgmt:subdomain/employment-separation | The employment rules an investigation works under (graph edge complaint-investigation relates_to compliance) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/organizational-well-being | That a person who raised a complaint about a Management Team member needs protection and support (graph edge 'protection and support of the person who raised the complaint'; journey stage 2) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/consensus-decisions-escalation | mgmt:subdomain/governance | A Management Team member's conduct concern referred by the team as a complaint (mgmt:journey/mgmt-code-of-conduct-in-team stage 2) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether an employer is taken to know of a conduct (for example harassment) or wage concern once a coach it provides has heard it, and whether anything must be reported or acted on when the person chooses not to report | US federal and the states where people work (not listed); Canada federal and provincial | EEOC and Department of Labor guidance; state employment agencies; Canadian federal labour and human rights guidance |
| `bss-coaching-mediation-1` | Whether what is said in internal coaching is protected from disclosure, or must be disclosed, in a later dispute | US federal and the states involved; Canada federal and provincial | Regulator guidance or statute; coaching ethics codes (coachingfederation.org) for practice, not law |
| `mgmt-human-resources-1` | What the law requires to protect a person who raises a workplace complaint (anti-retaliation duties and protected activity) | US federal (Title VII, FLSA and related statutes, as enforced by EEOC and DOL) and the states where employees work (not listed); Canada federal and provincial | Regulator guidance: www.eeoc.gov, www.dol.gov, www.nlrb.gov; www.canada.ca |
| `mgmt-human-resources-1` | What a workplace complaint investigation must do or keep (prompt and impartial investigation, records kept, confidentiality limits) | US federal and states (not listed); Canada federal and provincial | Regulator guidance: www.eeoc.gov; www.canada.ca (Canada Labour Code, harassment and violence prevention) |
| `mgmt-human-resources-1` | Whether employees' rights to discuss complaints with each other limit confidentiality instructions in an investigation | US federal (National Labor Relations Act) | www.nlrb.gov |
| `mgmt-human-resources-1` | How a wage complaint relates to a complaint to a labour agency and protection of the complainant | US federal (FLSA) and states (not listed); Canada federal (Canada Labour Code) and provinces | www.dol.gov; www.canada.ca |
| `mgmt-strategy-governance-1` | Whether law protects a person who raises a complaint about a manager or executive (anti-retaliation), and what that requires of the place that receives the complaint | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance (for example the US EEOC and Department of Labor; Canadian federal labour and human rights bodies) |
| `mgmt-strategy-governance-1` | Whether any rule governs how long a complaint and its handling must or may be kept | US federal and the states involved (not listed); Canada federal and provincial | Regulator record-keeping rules |
| `mgmt-strategy-governance-1` | Whether Delaware law or the corporate documents give the board a role in complaints about officers that intake must observe | Delaware (US), for the entity | Delaware General Corporation Law; Durion's bylaws and board resolutions (not in the RAG) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | pt:journey/member-disagreement-resolution stage 3 ('Referral of conduct complaints to the formal route', roles bss:role/mediator and mgmt:role/employee-relations-investigator) reads as Business Support referring a complaint, while bss:capability/complaint-route-signposting and bss:journey/complaint-signposting say the coach only tells the person and nothing is passed on (Product Team graph vs Business Support graph). Changes none of a journey's stages, owner or outcome here; park in the Product Team domain map. |
| `mgmt-human-resources-1` | None found with other teams. Inside the Management Team: the graph's relates_to edge from management-member-complaint-intake to Organizational well-being and to Employment & separation has only one context-map row (Governance to Employment & separation, for investigation); protection at stage 2 has no row. Reported for mgmt-strategy-governance, which is writing management-member-complaint-intake in the same batch; not resolved. |
| `mgmt-human-resources-1` | The capability's graph description says complaints about C-level executives 'go to an external investigator managed by the board', but complaint-investigation's graph edge to Governance also carries 'the link to the board'; whether Employment & separation has any part in a board-managed investigation is not recorded. Reported, not resolved. |
| `mgmt-strategy-governance-1` | None found with another team. Within the Management Team, mgmt:journey/management-member-complaint names the Corporate secretary at intake while mgmt:journey/management-member-complaint-investigation names the Governance rules steward at receipt of the same complaint; reported under for_steward, not resolved. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | What law bears on a concern heard in coaching and what must happen when the person does not report (US federal and states; Canada). | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Where the complaint routes are published for coaches; no context-map row carries them from Governance or Human Resources into Team & individual coaching. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether a coach may pass a complaint on at the person's own wish. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether anything is kept of a signposting. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether complaint route signposting is kept as a capability or folded into coaching and the conflict coaching suitability check. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | pt:journey/member-disagreement-resolution stage 3 is named 'Referral of conduct complaints to the formal route', but this capability refers nothing; the person is told the route. | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Which protection and support measures exist, and when protection ends. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | Where a complainant's concern of adverse treatment for complaining goes. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | Whether witnesses and people supplying evidence are protected. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | What the people concerned and teams are told during and after an investigation. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | A wage complaint questioning the payroll administrator's own work (nobody investigates their own work). | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | Whether checking an investigator's personal stake is part of Governance's conflict-of-interest rule, its own capability, or this capability's check (already raised in reviews/operating-rule-revision.md). | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | How employment rules reach investigations from Compliance (no context-map row). | ontologies/management/domain-models/context-map.md |
| `mgmt-human-resources-1` | No state model for a complaint, its investigation or protection. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | What a complaint holds and in what form it is received. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What happens to a complaint the person who raised it withdraws. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Where a received complaint is kept in Governance and for how long, given that personal data stays in Human Resources. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether Employment & separation sends anything back to Governance on the complaints link (for example that an investigation has started). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The domain map says investigation sits in Employment & separation 'by default'; whether any complaint about a member below C-level is investigated elsewhere is not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | A new policy (mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance) restates the domain map's decisions on complaints; if mgmt-human-resources writes a policy on investigating them in the same batch, the two should be checked for overlap on 'nobody investigates a complaint about themselves'. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The external-party row to the board exists (context map section 3), but nothing defines what Governance hands the board for a complaint about a C-level executive or what its external investigator needs. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Business Support's complaint route signposting (stage 1) passes nothing to intake; no edge is reported from intake's side. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
