---
id: mgmt:domain-model/review/mgmt-member-hiring
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Hiring a Management Team member

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/mgmt-member-hiring` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-team-management-1`, `mgmt-team-management-2`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-team-management-1` | What does Governance's conflict-of-interest rule require when a Management Team member has a personal stake in a candidate: does the member stay out of the discussion, out of the consensus, or only declare the stake? The rule is not in a catalog or the RAG. | The outcome of the specification for mgmt:capability/decision-conflict-handling (no scenario can state the handling), and who counts in the consensus at stage 6 of mgmt:journey/mgmt-member-hiring (common consensus and member selection specifications, error mgmt.undecided.personal-stake-in-decision). |
| `mgmt-team-management-1` | Who handles a personal stake when the holder of the Management Team consensus facilitator role is the member with the stake, and who settles a disputed stake? | The accountable role of mgmt:capability/decision-conflict-handling in that case. |
| `mgmt-team-management-1` | When a C-level role is being filled, does the Management Team state the need and select by consensus at all, or does the board? | Stages 1, 3 and 6 of mgmt:journey/mgmt-member-hiring for a C-level hire (existing gap at stage 3). |
| `mgmt-team-management-2` | Who confirms a coverage finding: the responsibilities steward, the member concerned, or the team? The graph says 'members confirm the findings'; the decision of 5 December 2026 names only one consensus before selection (to open the vacancy). | The specification's outcome for responsibility-coverage-review (scenario 'A finding stands only when it is confirmed') and the approver_role of its two commands; if the team confirms by consensus it would add a consensus to stage 1 of mgmt:journey/mgmt-member-hiring, which the decision appears to rule out. |
| `mgmt-team-management-2` | Does every confirmed gap go to Membership & hiring, or only a gap that reallocation by consensus has not closed? The coverage cycle tries reallocation first (stage 2) and refers at stage 5; the hiring journey has the review and the needs assessment in one stage. | The specification's outcome for responsibility-coverage-review (scenario 'A confirmed gap goes to Membership & hiring and decides nothing') and whether stage 1 of mgmt:journey/mgmt-member-hiring needs Responsibility allocation before the need is stated. |
| `mgmt-team-management-2` | For a C-level role, which the board sets, does the Management Team define the vacancy and check the hire against its own operating budget at all, or does the board? | Stages 2 and 3 of mgmt:journey/mgmt-member-hiring for a C-level hire, and the owner of vacancy definition in that case (journey map, stage 3 gap; mgmt.undecided.own-hire-c-level-role). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | mgmt:subdomain/governance | mgmt:subdomain/consensus-decisions-escalation | The code of conduct and conflict-of-interest rule the Management Team applies in its own decisions (rows exist for the Product Teams, the Business Support Team and the Technical Team only) |
| `mgmt-team-management-1` | mgmt:subdomain/governance | mgmt:subdomain/consensus-decisions-escalation | The list of decisions that belong to the CEO or the CTO (graph relates_to of mgmt:capability/consensus-decision-making) |
| `mgmt-team-management-1` | bss:subdomain/consensus-facilitation-escalation-support | mgmt:subdomain/consensus-decisions-escalation | Facilitation of a Management Team decision on request, other than coaching through a deadlock (the one row is 'Coaching through the Management Team's own deadlocks') |
| `mgmt-team-management-1` | bss:subdomain/candidate-screening-support | mgmt:subdomain/membership-hiring | Preliminary candidate screening for the Management Team's own vacancy (graph relates_to of mgmt:capability/member-selection) |
| `mgmt-team-management-1` | mgmt:subdomain/talent-acquisition | mgmt:subdomain/membership-hiring | The corporation's workforce plan as it bears on the Management Team's own membership need (journey hands_from) |
| `mgmt-team-management-2` | mgmt:subdomain/talent-acquisition | mgmt:subdomain/membership-hiring | The published role and base pay and the hiring procedures the Management Team's own vacancy follows (vacancy-definition binding entry); the cross-domain contract talent-acquisition-to-membership-hiring-procedures-and-hires covers Product Teams only. Already reported for the other non-Product teams. |
| `mgmt-team-management-2` | mgmt:subdomain/membership-hiring | bss:subdomain/candidate-screening-support | The role's requirements for screening, for a Management Team vacancy (slot contract output; no row for the Management Team's own hire). |
| `mgmt-team-management-2` | bss:subdomain/pricing-budgeting-expense-advisory | mgmt:subdomain/team-budget | Budget advice for the Management Team's own operating budget, which the shape lists as optional at stage 2; not in this journey's stage 2 and no row carries it. The Business Support subdomain named is the one bss:capability/budget-planning-advice is part_of in the Business Support graph; needs agreement from bss-financial-advisory. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | Whether corporate or employment law bears on how a member of the management body with a personal stake in a decision (a hire included) must be treated | United States: Delaware for the entity, federal law and the states involved (not listed); then Canada (federal and provincial) | Statute or regulator guidance; outside counsel's note |
| `mgmt-team-management-1` | The graph's mode reason for mgmt:capability/member-selection says automated selection 'may also be restricted by law (jurisdiction to check)'; no RAG source covers law on automated or AI-assisted selection of candidates at state, provincial or local level | United States: federal and the states and localities involved (not listed); Canada: federal and provincial | Regulator guidance (for example www.eeoc.gov for US federal) and state or provincial statutes |
| `mgmt-team-management-1` | The content of Governance's code of conduct and conflict-of-interest rule: an internal source, not yet in the RAG or a catalog | Internal (Durion Support Services) | Governance's own rule, once written |
| `mgmt-team-management-2` | Whether any law bears on an employer recording a finding about one employee's workload or commitments (for the overcommitment finding), and on who may see it | US federal and the states involved (not listed); then Canada, federal and by province | Regulator guidance on employee records and workplace privacy; no legal point is stated in the files |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-team-management-1` | The Technical Team's stage 6 adds 'Conduct and conflict-of-interest application' where the Management Team's adds 'Decision conflict handling' (Management journey map, comparison of the four hiring journeys); the Management Team has a separate 'Code of conduct application'. Two teams split the same Governance rule differently. Changes none of a journey's stages, a capability's owner or a specification's outcome; park in ontologies/management/domain-models/domain-map.md. |
| `mgmt-team-management-1` | The Business Support Team's contracts raise bss.undecided.own-personal-stake-in-decision inside consensus decision-making and member selection and have no capability for applying the rule (gap in its journey map); the Management Team has a capability of its own for it. Not a contradiction of rules; park in ontologies/business-support/domain-models/domain-map.md. |
| `mgmt-team-management-2` | None met as a contradiction between teams' maps. One tension inside the Management Team's own material, reported not resolved: the slot entry common-operating-budget-planning says what 'escalation' means for the Management Team's own budget is not recorded, while the Management domain map records the route for the Management Team's own deadlocks in general (Business Support's coaching, then the CEO or the CTO); the binding entry cites the domain map and leaves the slot file untouched. Changes no journey stage, capability owner or specification outcome; park in the Management domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-team-management-1` | mgmt.undecided.personal-stake-in-decision is reused by mgmt:catalog/contract/decision-conflict-handling and mgmt:tools/operations/decision-conflict-handling; its 'Raised by' column in the Management errors.md should add the contract. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | The graph's mode reason for mgmt:capability/membership-needs-assessment says members judge what the team 'can afford'; by the decision of 5 December 2026 the budget check is stage 2 (Operating budget planning). The reason should be corrected in the graph. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | The slot names the team's membership role as contributing to consensus decision-making at stages 3 and 6; the Management graph has no relates_to edge from mgmt:role/management-membership-steward to mgmt:capability/consensus-decision-making (it names the work coordinator). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | No graph role stands for 'a member of the Management Team', so a member's own declaration of a stake has no caller role in the tool design. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Mode human-only closes the list-personal-stakes query to AI agents, while the graph's secondary mode (AI-assisted) has AI flag declared interests against agenda items. Which holds per step is a mode question. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Boundary between Decision conflict handling, Code of conduct application and the own-hire conflict of interest at intake (mgmt.undecided.own-hire-conflict-of-interest) is not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | How Membership needs assessment and Responsibility coverage review meet inside stage 1 (no typed edge); for run mgmt-team-management-2's contract to settle or leave open. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether the CEO or the CTO gives direction on a deadlocked hiring decision ('the domain the matter belongs to and how weighty it is') is not set for a hire. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Who may read the confidential record of a member's stake besides the consensus facilitator (Governance, an investigation in Employment & separation), and how long it is kept. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-2` | What 'overcommitted' means (measure, threshold, period) and how often the coverage review is made; no scenario or operation output rests on either. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-2` | Whether coverage is checked per subdomain, per role or per responsibility, given that a subdomain is not a role and no role is agreed; and whether a subdomain with no deputy is a finding. | ontologies/management/domain-models/domain-map.md (open question 7) |
| `mgmt-team-management-2` | Members' commitments have no source while a TMLU for Management Team members is not ratified; mgmt.undecided.management-tmlu-not-ratified is reused by the coverage review contract and its meaning in errors.md (worded for onboarding) and its 'Raised by' column would need widening. | ontologies/management/domain-models/domain-map.md (open question 2) |
| `mgmt-team-management-2` | Operating budget planning's mode (AI-led and human-approved) must not be read onto the check of a planned hire: a human approval of the check would be the budget confirmation ruled out on 5 December 2026. Matters when a tool design is written for the filler or the slot. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-2` | The graph description of mgmt:capability/operating-budget-planning ('Setting the Management Team's own operating budget') does not name the check of a planned cost, which the slot does; the graph has no contributing edge from the membership steward to it although the journey's stage 2 lists that role. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-2` | The Management Team checks its own hire against its own budget while also holding the reserved authority over the (undefined) corporate personnel and budget procedures; whether any safeguard is wanted is not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-2` | Stage 3 of mgmt:journey/mgmt-member-hiring is named 'opening of the search'; the shape says 'opening of the vacancy'. Whether 'search' means something else is not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-2` | Who approves the role description of a Management Team vacancy (one role, or the team and so a second consensus in stage 3); same question as the slot's Differences, 3. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-2` | The Management glossary row 'Budget confirmation (of a hire)' still says the stage name of mgmt:journey/mgmt-member-hiring stage 2 is to be corrected in the graph; the graph now names it 'Check of the hire against the team budget'. The row is stale on that point (glossary not edited by this run). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-2` | The two binding entries have no specification of their own by design (the slot's governs); validate_catalog.py's rule that a capability entry has its specification may need to accept a binding entry. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-2` | Whether responsibility coverage review is wanted as a capability of its own: it rests on a proposal, not on the domain map's Responsibilities & TMLUs row. Its other two journeys (coverage cycle, key-person dependency) are not taken through phases 5 to 8. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
