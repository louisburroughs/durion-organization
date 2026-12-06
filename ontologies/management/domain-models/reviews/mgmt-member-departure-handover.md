---
id: mgmt:domain-model/review/mgmt-member-departure-handover
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handing over a departing Management Team member's responsibilities

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/mgmt-member-departure-handover` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-team-management-1` | In a departure, does Responsibility allocation (with the team's consensus) decide who takes each of the departing member's responsibilities, with Member departure handover only listing them and carrying the decision out; or does the handover decide? (Already raised by the handover contract; the allocation contract takes the first reading in its scenarios, but records nothing on either capability's word until it is answered.) | a specification's outcome (responsibility-allocation and member-departure-handover) and possibly the stages of mgmt:journey/mgmt-member-departure-handover |
| `mgmt-team-management-1` | Who approves a commitment match: is the member's confirmation the approval, or does the Management Team work coordinator also approve (the tool design proposes both)? | a specification's outcome (commitment-matching, scenario 'Planned work is matched to a member who confirms it') |
| `mgmt-team-management-1` | What follows for planned work no member's commitments cover: replanning, Responsibility allocation, the team's consensus, or a membership need? | a specification's outcome (commitment-matching) and possibly the journeys' stages (whether a stage after matching refers unmatched work on) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | mgmt:subdomain/payroll-benefits | mgmt:subdomain/project-management | Notice to the Management Team's work coordination that a member will be on leave, for planning (mgmt:journey/leave-request, stage 3, Commitment matching); already listed in mgmt:catalog/contract/leave-administration open question 4. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | Whether any law limits what a team may be told about a colleague's leave or absence when work is replanned around it (for example confidentiality of medical or protected-leave information). | US federal and the states involved (not listed); then Canada, federal and provincial | Regulator guidance (US Department of Labor on FMLA records; EEOC on medical information); Canadian federal and provincial employment standards and privacy regulators |
| `mgmt-team-management-1` | Whether any law bears on reallocating the responsibilities of a person on protected leave, or on handing them back on return (job restoration). | US federal and the states involved (not listed); then Canada, federal and provincial | US Department of Labor (FMLA job restoration); state leave laws; Canada Labour Code and provincial employment standards |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-team-management-1` | Business Support's Responsibility allocation (bss:capability/responsibility-allocation) is human-only with an AI-assisted secondary mode and leaves open whether an allocation needs the team's consensus; the Management Team's is AI-assisted and its journeys place reallocation 'by consensus'. The domain maps say the same TMLU framework applies to every team. Would change: none of a journey's stages, owners or outcomes in this journey; park in ontologies/management/domain-models/domain-map.md open questions (and Business Support's). |
| `mgmt-team-management-1` | The Technical Team's Commitment matching (tech:capability/commitment-matching) matches to 'commitments members have made in their TMLUs'; the Management Team's cannot read TMLUs while they are not ratified for Management Team members, so it matches against the allocation of responsibilities. Would change: none; park in ontologies/management/domain-models/domain-map.md open question 2. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-team-management-1` | Whether matching comes before or after the plan is approved (team-work-planning open question 5). | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-team-management-1` | Whether a responsibility is a subdomain, a role or something finer (shared with the coverage review). | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-team-management-1` | Whether the team's consensus on an allocation is also recorded in Team decision recording. | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-team-management-1` | Where a responsibility no member takes on goes from Responsibility allocation (directly to Membership & hiring, or only through the handover's gap and the coverage review). | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-team-management-1` | Allocation touching the CEO's or CTO's named authority; return from a long absence; responsibilities during an open complaint: each is an existing journey gap. | ontologies/management/domain-models/domain-map.md, Open questions (6 for named authority) |
| `mgmt-team-management-1` | No Decisions-from-review row on long absence is stated as a catalog policy; several Management contracts rely on it ('Where does a team member's long absence sit?'). A policy could be written once its owner domain is agreed (split between Payroll & benefits and each team). | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-team-management-1` | The existing codes mgmt.not-ready.allocation-of-responsibilities-missing and mgmt.undecided.management-tmlu-not-ratified are reused with a wider meaning than errors.md gives them; errors.md wording would need widening. | ontologies/management/knowledge-catalog/contracts/errors.md (main session) |
| `mgmt-team-management-1` | Role questions: who holds the responsibilities steward and work coordinator roles; members have no graph role, so a member's acceptance and confirmation have no caller role. | ontologies/management/domain-models/domain-map.md, open question 7 |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
