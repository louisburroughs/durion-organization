---
id: bss:domain-model/review/new-member-onboarding
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Onboarding a new Business Support Team member

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/new-member-onboarding` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`, `bss-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Are a team's TMLU needs identified before or after responsibilities are allocated to a new member? bss:journey/new-member-onboarding allocates first responsibilities in stage 3 and identifies needs in stage 4; tech:journey/first-tmlu-agreement has both in stage 1; the operating model (evidence) puts 'Identify team needs' first and counts 'necessary responsibilities' among the needs. | The stages of bss:journey/new-member-onboarding (needs identification would move to stage 3 or before), an edge between responsibility allocation and needs identification, and a precondition of bss:capability/tmlu-needs-identification. |
| `bss-coaching-mediation-1` | May TMLU facilitation and team coaching serve the Business Support Team itself (the facilitator or coach being a member of the team served), as this journey assumes? For hiring disagreements the like point is parked. The graph relates team coaching to the team's own Team Management but relates TMLU needs identification to Product Teams only. | The specification outcome for the journey's own case: today tmlu-needs-identification raises bss.undecided.tmlu-facilitation-of-own-team for the very journey it was written for, and stage 4 of the journey would lose two capabilities if the answer is no. |
| `bss-coaching-mediation-1` | Is team coaching part of every new member's introduction, or only when the team asks? The journey lists it in stage 2; the context map makes coaching a requested service. The scenarios follow the context map. | Stage 2 of bss:journey/new-member-onboarding (the capability would be marked on request, or dropped from the stage) and the scenario 'A new member is introduced ... without coaching being a condition'. |
| `bss-team-management-1` | Does an allocation of responsibilities in the Business Support Team need the team's consensus, a new member's first responsibilities included? bss:journey/responsibility-reallocation has a stage 'Consensus on the new allocation'; bss:journey/new-member-onboarding has none. | The stages of bss:journey/new-member-onboarding (a consensus stage between 3 and 4, using bss:capability/consensus-decision-making) and the outcome of the responsibility-allocation specification's first scenario. |
| `bss-team-management-1` | Must the team agree a member's TMLU (by consensus) before TMLU record keeping records it? The Technical Team's journey has an agreement stage; the Business Support journeys put negotiation and recording in one stage. Asked before from the TMLU negotiation side. | The stages of bss:journey/new-member-onboarding (stage 4 would split) and the first scenario of the tmlu-record-keeping specification (its Given). |
| `bss-team-management-1` | What may Project management, and an AI agent working there, read of members' TMLU commitments for work-to-commitment matching? The graph makes the TMLU records the 'source of members' commitments' and gives the capability an AI-led mode; the decision 'Who keeps TMLU records?' and the proposed fact-only rule keep TMLU content in Responsibilities & TMLUs. | The specification's outcome for work-to-commitment matching (whether a match can be proposed by an AI agent at all), and possibly the capability's mode; needs agreement from bss-data-management-security on the personal-data side. |
| `bss-team-management-1` | How does 'the team approves' its work plan (graph mode reason): by consensus, or through the Business Support work coordinator? | The outcome of the first two scenarios of the team-work-planning specification, and whether bss:capability/consensus-decision-making is used in stage 5. |
| `bss-team-management-1` | In stage 5 of the onboarding journey, is work planned first and then matched to commitments (as in bss:journey/team-work-planning-cycle), or matched before the plan is approved? The contracts report 'matching requires planning'. | The order inside stage 5 (possibly two stages) and the typed edge between the two capabilities. |
| `bss-team-management-1` | Can the Business Support TMLU record keeper withhold approval of a legal hold placed by Records management & retention? The graph's mode reason asks for a role holder's approval; a hold the holder can refuse is not a hold. | The third scenario of the tmlu-record-keeping specification (its Given) and guarantee 6 of the contract; needs agreement from bss-data-management-security. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | bss:subdomain/membership-hiring | bss:subdomain/team-individual-coaching | The Business Support Team's own request for team coaching as a new member is introduced, and the coaching back. The context map routes coaching requests through Service catalog & service levels and has no row to the team's own Team Management. |
| `bss-coaching-mediation-1` | bss:subdomain/responsibilities-tmlus | bss:subdomain/tmlu-facilitation | The Business Support Team's own request for support in identifying TMLU needs, and the support back. The row 'TMLU negotiation & reviews' is with Product Teams only. |
| `bss-coaching-mediation-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/tmlu-facilitation | A routed request for TMLU facilitation. The row for routed requests names Team & individual coaching only. |
| `bss-team-management-1` | bss:subdomain/records-management-retention | bss:subdomain/responsibilities-tmlus | The retention schedule for TMLU records, a legal hold or its lifting, and the team's confirmation back that it applied a hold or disposed of a record. Crosses from Data Management & Security to Team Management inside Business Support; the context map records no link for Responsibilities & TMLUs. |
| `bss-team-management-1` | mgmt:subdomain/governance | bss:subdomain/responsibilities-tmlus | The TMLU procedures a record follows (the context map brings 'TMLU procedures' to TMLU facilitation only). |
| `bss-team-management-1` | bss:subdomain/responsibilities-tmlus | mgmt:subdomain/governance | The original TMLU in a case that leads to termination (mgmt:journey/termination-tmlu-custody, stage 2). |
| `bss-team-management-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/project-management | Work items and expected demand for the team's work plan (service request intake, usage and demand reporting; bss:journey/team-work-planning-cycle, stage 1). Crosses from Service Management to Team Management; which Service Management subdomain is the source is itself not recorded. |
| `bss-team-management-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/responsibilities-tmlus | The list of the team's responsibilities as the service catalog implies it (bss:journey/responsibility-reallocation, stage 1); no graph relation either. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether any law protects, or requires disclosure of, what is said in workplace coaching (a duty to report, disclosure in a dispute) | US federal and the states where people work (not listed); Canada federal and provincial | regulator or statute; for coaching practice, the International Coaching Federation code of ethics (coachingfederation.org) |
| `bss-coaching-mediation-1` | Whether a list of TMLU needs, a TMLU, or a facilitator's note is an employment record with retention or access duties | US federal and the states involved (not listed); Canada by province | regulator guidance or statute |
| `bss-coaching-mediation-1` | Any law on AI use in employment matters that would reach AI help in coaching preparation or TMLU needs identification | US federal and the states involved (not listed); Canada | regulator guidance or statute |
| `bss-team-management-1` | Whether a TMLU is an employment or personnel record an employer must keep for a minimum period, and for how long | US federal first, then the states where members work (not listed); Canada federal and by province | Regulator guidance on employment record keeping (for example the US EEOC and Department of Labor; the Canadian federal labour programme and provincial employment-standards regulators) |
| `bss-team-management-1` | Whether an employee has a right to see or copy a record such as a TMLU kept about them | US states where members work (not listed; personnel-file access is state law); Canada federal and by province (privacy law) | State labour department guidance; Canadian privacy regulators' guidance |
| `bss-team-management-1` | What a litigation or legal hold obliges the holder of a record to preserve, and from when | US federal and Delaware; Canada differs by province | Court rules or regulator guidance on preservation of records; the RAG has none specific to holds |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | bss:journey/new-member-onboarding (Business Support journey map) allocates responsibilities (stage 3) before TMLU needs identification (stage 4); tech:journey/first-tmlu-agreement (Technical journey map) has both in stage 1; the operating model puts needs first. Would change a journey's stages; put to the steward above. |
| `bss-coaching-mediation-1` | The Business Support graph has journeys of the Business Support, Technical and Management Teams using TMLU facilitation capabilities, while the Business Support context map carries TMLU facilitation to Product Teams only, and the Technical context map has no row for it (ontologies/technical/knowledge-catalog/contracts/tmlu-negotiation.md, open question 3, reports the same). Would change a specification's outcome (the undecided codes). |
| `bss-team-management-1` | bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records point 2 states the Management Team's side (originals for termination cases) as the Business Support domain map records it; needs agreement from mgmt-strategy-governance. Changes none of a journey's stages, a capability's owner or a specification's outcome; park in the Management domain map. |
| `bss-team-management-1` | The graph's relation of work-to-commitment-matching to the TMLU records ('source of members' commitments', AI-led mode) against the proposed fact-only rule for TMLU content (pt:catalog/policy/team-keeps-its-own-tmlu-records point 4, mirrored in the new Business Support policy). Not resolved; raised for the steward above because it would change a specification's outcome. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | The existing codes bss.undecided.tmlu-facilitation-of-own-team and bss.undecided.tmlu-facilitation-for-team-without-link are worded for a negotiation; tmlu-needs-identification reuses them, so their meaning and 'raised by' in errors.md should widen to all TMLU facilitation work. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The cross-domain contract tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews exposes commitment negotiation only; needs identification crosses the same row and should be added to its Exposed table (its open question 4). Not edited in this run, so the tool design has no event. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | No cross-domain contract was written for 'Team & individual coaching / coaching / Two-way' (Product Teams, Technical Team): this journey does not cross those rows. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | When a coaching engagement ends, who says so, and what engagement notes hold and for how long. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What an 'agreed outcome' that may cross the confidentiality wall is, and to whom it may cross. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What AI may be given of what is said in coaching or in needs identification. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What a TMLU 'need' is, how it relates to a responsibility and a TMLU commitment, and whether the list of needs is a TMLU record. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether individual coaching of the new member (bss:capability/individual-management-coaching) rather than team coaching is what stage 2 needs. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The new policy coaching-content-stays-behind-confidentiality-wall was written from the context map's design principle 3 and the decision 'What is shared on escalation?'; the tmlu-commitment-negotiation-support contract could cite it instead of its own narrower wall code. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Roles: who in a team asks for coaching or TMLU support is a role question; candidate roles are used and none is agreed. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Where responsibility-allocation ends and member-departure-handover starts when a member leaves or is on long absence (three journeys use both in one stage). | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Where the list of the Business Support Team's responsibilities comes from, and in what record the allocation is kept apart from the TMLU. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The retention period for TMLU records; who in a team may see another member's TMLU; what closing a record does; custody of the original in a termination case. | ontologies/management/domain-models/domain-map.md (TMLU procedures are Governance's) and ontologies/business-support/domain-models/domain-map.md (retention schedule) |
| `bss-team-management-1` | Whether one 'team keeps its own TMLU records' policy for all four teams, in the Management catalog, should replace the per-team entries (Product Team's and the Business Support one written in this run). The Technical Team's contracts cite the Product Team's entry. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Whether Records management & retention setting rules for records held by its own team's Team Management changes anything (same team, different domain). | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The planning period of the team's work plan; what the plan may hold about a member; what follows for unmatched work; what a member's refusal to confirm assigned work leads to. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The four Team Management subdomains without context-map links: whether the hand-overs between Membership & hiring, Responsibilities & TMLUs and Project management need agreed messages or share a model. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | No role in any graph stands for 'a team member', so a member's agreement or confirmation can only be an input fact, and the member's own access to the member's TMLU record is not designed. Role question. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Tool method: the human-only rule (no AI agent on any operation) leaves no room for the graph's secondary mode 'ai-assisted' on responsibility-allocation (AI showing spread and gaps). The withdraw-responsibility-allocation operation is proposed shape. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
