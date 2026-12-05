---
id: mgmt:domain-model/review/role-and-pay-framework-publication
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Defining and publishing roles and base pay

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/role-and-pay-framework-publication` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-human-resources-1`, `mgmt-strategy-governance-1`, `tech-talent-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-human-resources-1` | When a changed published rate is loaded for a role employees already hold, does their pay move with the load, or only on a pay and reward decision from Talent retention? | A specification outcome of mgmt:capability/hr-payroll-system-configuration (no scenario is written for it) and the order of stages 4 and 5 of mgmt:journey/yearly-pay-rate-adjustment. |
| `mgmt-human-resources-1` | Must a change to the HR/payroll system be tested before it takes effect, and is that a capability of its own (the journey map records the gap)? | A stage of mgmt:journey/hr-payroll-system-change (stage 4) and possibly stage 7 of mgmt:journey/role-and-pay-framework-publication; the approve operation's preconditions. |
| `mgmt-strategy-governance-1` | In stage 6, is the announcement part of the publication of the role and pay frameworks (not published until announced), a step after it, or made alongside it; and does the Brand and communications steward's approval hold back Talent acquisition's publication? | The journey's stage 6 (one stage or two) and the specification's outcome (scenario 'All teams are told that the role and pay frameworks are published'; the requires edge to Role and pay frameworks). |
| `mgmt-strategy-governance-1` | Must every announcement of a decision rest on a recorded decision, and may an announcement name a person (a C-level role change, a collective separation)? | The specification's outcome: scenario 'An announcement of a decision says what the recorded decision says' and whether a scenario forbids personal data in announcements. |
| `tech-talent-development-1` | Must the Management Team agree the technical skills framework, or only be informed, and which prevails where the framework and the role competencies differ? The Technical graph says the role frameworks are what the skills framework must fit; the Management contract takes the skills framework as an input to the competencies. | A specification's outcome: whether a revision stands on the Technical Team's approval alone (scenario 'Revised skills and levels stand once they are approved'), and the edge between this capability and mgmt:capability/role-competency-definition (parallel_with now; requires in one direction once decided). |
| `tech-talent-development-1` | Does a revision of the framework stand on the Capability assessor's approval, or only after the Technical Team's consensus (upkeep journey stage 4, a candidate)? | A specification's outcome: the approval scenario, and whether tech.undecided.skills-framework-agreement-not-defined becomes a not-ready code. |
| `tech-talent-development-1` | In stage 2 of 'Defining and publishing roles and base pay', is the framework only read, or is it revised together with the competencies? | The journey's stage 2 (a read by the Management Team's role, or the Technical Team's own revision and approval inside a Management journey) and the specification (no scenario covers a revision started there). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | mgmt:subdomain/talent-acquisition | mgmt:subdomain/brand-corporate-communications | That the role and pay frameworks are published on the company intranet, to be announced (journey stage 6). Crosses from Human Resources to Strategy & Governance. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/consensus-decisions-escalation | mgmt:subdomain/brand-corporate-communications | The recorded decision of the Management Team that an announcement is drafted from (Team Management to Strategy & Governance). |
| `mgmt-strategy-governance-1` | mgmt:subdomain/brand-corporate-communications | bss:team, tech:team, pt:team (no subdomain named) | The internal corporate announcement, out to the Business Support, Technical and Product Teams. The only row from Brand & corporate communications to a team is the approved outside messages in a declared emergency. |
| `tech-talent-development-1` | tech:subdomain/onboarding-capability-assessment | mgmt:subdomain/talent-acquisition | The approved technical skills framework, read when the competencies of a technical role are defined (mgmt:journey/role-and-pay-framework-publication stage 2). Also reported by mgmt-human-resources in ontologies/management/domain-models/reviews/new-role-request.md. |
| `tech-talent-development-1` | mgmt:subdomain/talent-acquisition | tech:subdomain/onboarding-capability-assessment | The role frameworks and role competencies the skills framework is revised against (tech:journey/technical-skills-framework-upkeep stages 1 and 5). |
| `tech-talent-development-1` | tech:subdomain/packaging-dissemination | tech:subdomain/onboarding-capability-assessment | New practices from experiments that the skills and levels should reflect (tech:journey/technical-skills-framework-upkeep stage 2). The context map has only a domain-level partnership between Talent Development and Experimentation & Innovation and a row to Mentoring & skill growth. |
| `tech-talent-development-1` | tech:subdomain/technical-standards | tech:subdomain/onboarding-capability-assessment | Published standards and guidance that the skills and levels should reflect (tech:journey/technical-skills-framework-upkeep stage 2). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | Whether an employer must give an employee notice before a rate of pay changes, and in what form | US states where people work (not listed); Canada, provincial and federal | State labour department or statute; Government of Canada or provincial employment-standards source |
| `mgmt-human-resources-1` | What privacy and data-protection law requires of an employer's HR/payroll system configuration and data (access, safeguards, location of records) | US federal and the states where people work (not listed); Canada federal and provincial | Regulator guidance or statute |
| `mgmt-human-resources-1` | Whether pay-transparency or equal-pay rules bear on the rates held in the system for a role (for example more than one rate per role by place) | US federal and states (not listed); Canada | Regulator guidance (US Department of Labor, EEOC, state agencies; Government of Canada) |
| `mgmt-strategy-governance-1` | Whether employment or pay law requires that employees be told of pay rates, or of changes to them, in a set way or within a set time, which would shape the announcement of published or adjusted rates. | US federal and the states where people work (not listed); then Canada (federal and the provinces involved) | Regulator guidance or statute text (labor departments and employment standards authorities) |
| `tech-talent-development-1` | Whether equal-employment or anti-discrimination rules bear on skill and level descriptions used to assess, advance and put forward employees (selection and promotion criteria). | US federal and the states where people work (not listed); then Canada federal and provincial | Regulator guidance on employee selection and promotion criteria |
| `tech-talent-development-1` | Whether skill levels that feed advancement, and through it pay and reward, are touched by pay-equity or pay-transparency rules. | US federal and the states where people work (not listed); then Canada federal and provincial | Regulator guidance on equal pay and pay transparency |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-talent-development-1` | Direction of fit between the technical skills framework and the role competencies: ontologies/technical/knowledge-graph/graph.yaml relates the framework to Talent acquisition as 'the role frameworks the skills framework must fit', while ontologies/management/knowledge-catalog/contracts/role-competency-definition.md takes the framework as an input to the competencies and leaves open which prevails (mgmt.undecided.competencies-and-technical-skills-framework, reused here). Would change a specification's outcome; put to the steward above. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-human-resources-1` | Who may approve a configuration change, and whether the approver may be the role holder the change was prepared for: the graph names one accountable role, which prepares, approves and declines. | ontologies/management/domain-models/domain-map.md (open question 7, roles) |
| `mgmt-human-resources-1` | The context-map row Workplace technology & support to Payroll & benefits has no cross-domain contract; it belongs to Workplace technology & support (mgmt-shared-operations), which owns what is exposed. How a need for platform work reaches it is not recorded (the row runs one way). | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The form of a published rate (figure or range; yearly or hourly) decides what is loaded; already open in the role and pay frameworks and payroll processing entries. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether a load of rates needs the privacy and security check that mgmt:journey/hr-payroll-system-change stage 3 places in Business Support; the rates are not personal data. Needs agreement from bss-data-management-security. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The entry, specification, contract and tool design cover only the loading of published rates; the capability's uses in six other journeys (plans, tax and leave set-up, eligibility, a new system) touch personal data and are not written. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Where the line runs between the employment record (Employment & separation) and the HR/payroll system's data (Payroll & benefits); already open in the employee record keeping entry. | ontologies/management/domain-models/domain-map.md (open question 8) |
| `mgmt-human-resources-1` | The role and pay frameworks entry lists the Payroll and benefits administrator as contributing 'loading of the published rates'; the journey places the loading in this capability. Consistent, but the same act is described in two entries. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether 'corporate communications' in the domain map covers communication inside the company; the capability is a graph proposal no domain map names. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Who approves an announcement besides the Brand and communications steward (the CEO supplies content; the role whose matter is announced has no relation to the capability in the graph). A role question. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | How all teams are reached and what counts as told; where the company intranet sits (no map places it). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | How a communicated announcement is corrected or withdrawn. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether the disclosure policy reaches a communication that stays inside the company; its content is not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The tool design's operations flag personal data as true conservatively (it depends on the matter; none in this journey); Data Management & Security has not reviewed the flags. | ontologies/business-support/domain-models/domain-map.md |
| `tech-talent-development-1` | The Management journey's stage 2 names the Talent pathway steward for the Technical Team, while the graph makes the Capability assessor accountable for the framework. A role question; roles are candidates. | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | What the framework holds (which skills, how many levels, how a level is described) is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether the framework covers only people placed in the Technical Team or also technical roles in Product Teams and Business Support. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What happens to assessments, development plans and advancement criteria resting on an earlier version when the framework is revised, and whether earlier versions are kept. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Where the framework is published and who may read it (members, Product Teams, Business Support). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | The capability is a proposal in the graph; the Technical domain map names no skills framework, and no policy or invariant could be written for it. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | The propose operation lists no contract precondition (preconditions is an empty list), because no source records what must be true before a revision is drafted; if the tools validator requires at least one, the contract needs a sourced precondition first. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
