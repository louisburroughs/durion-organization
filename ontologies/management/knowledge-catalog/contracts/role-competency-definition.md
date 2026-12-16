---
id: mgmt:catalog/contract/role-competency-definition
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/role-competency-definition
graph_nodes: [mgmt:capability/role-competency-definition]
sources:
  - mgmt:catalog/capability/role-competency-definition
  - mgmt:catalog/specification/role-competency-definition
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/capability/role-and-pay-frameworks
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 12)
---

# Role competency definition: capability contract

Promises every team that the competencies shown for a published role are the ones the accountable role has approved, that they describe the role and no person, and that defining them sets no pay and selects nobody. The capability was accepted in approval round 3; competencies are published with each role (steward survey Human Resources 12).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The role to define | A role the company needs, as workforce planning has identified it, or a published role to be revised | Talent acquisition (workforce planning; role and pay frameworks) | no | always, to define |
| The technical skills framework | The technical skills and levels the Technical Team maintains; read here, and it must fit the competencies (steward survey Human Resources 12) | Technical Team (context-map row "The skills framework, read to check its fit"). Open: which Technical subdomain sends it | no | when the role is a technical one |
| Reward and advancement signals | What reward and advancement outcomes say about the role | Talent retention | no | when available |
| A team's described need | What the team needs of a role it does not find in the published role framework; a team may request a role and the Management Team decides (steward survey Human Resources 12) | The team's Membership & hiring (context-map rows "Request for an unpublished role") | no | when a team requests a role |
| The role asked about | Which published role the competencies are read for | Whoever reads the role frameworks | no | when competencies are read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The competencies of the role | What the role requires, as approved | Talent acquisition (role and pay frameworks), as part of the role frameworks teams hire within | no |
| *Proposed.* The same competencies, to read | What the role requires, as approved | Every team that hires for the role; Candidate screening support (Business Support); Onboarding & capability assessment and Advancement & transfer pathways (Technical Team). Open: no context-map row carries them (entry, open question 9) | no |
| *Proposed.* The result of matching a described need | Which published role fits, or that none fits | Open (entry, open questions 1 and 2) | no |

No output is about a person: the competencies belong to the role.

## Preconditions

1. To define: the role is one workforce planning has identified as needed, or one already published (entry, Starts when; `mgmt:journey/role-and-pay-framework-publication`, stage 1). Open for a role a team asks for (entry, open question 1).
2. To read: the role is published and its competencies have been approved (specification, "A team can read what a published role requires"; guarantee 1 makes it true).

## Guarantees

1. Competencies are the role's only once the accountable role has approved them; *Proposed:* a draft is never shown as the competencies of the role ("The competencies a role requires stand once they are approved"; "Drafted competencies do not stand until they are approved"). Rests on the capability's candidate mode.
2. Approved competencies are part of the role frameworks teams hire within, and a team that reads the frameworks to hire for a published role can see them ("The competencies a role requires stand once they are approved"; "A team can read what a published role requires").
3. The competencies state what the role requires. They name no person and select, reject and assess nobody ("Competencies describe the role and never a person").
4. Defining competencies sets no base pay rate and publishes no role: both are done in Role and pay frameworks (entry, Where it sits and Ends when).
5. *Proposed.* Open: a described need matched against the published roles yields the role that fits, or that none fits (`mgmt:journey/new-role-request`, stage 2 and outcome; a candidate journey). How "fits" is judged is open (entry, open question 2).
6. A role is published with its competencies, never without them ("Competencies are published with the role"; steward survey Human Resources 12).
7. The Technical Team's skills framework is read when competencies are defined, and it must fit them ("The skills framework must fit the competencies"; steward survey Human Resources 12).
8. A team's request for a role that is not published is put to the Management Team, which decides ("A team's request for a role is decided by the Management Team"; steward survey Human Resources 12).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Competencies are asked for a role that is not in the published frameworks | `mgmt.not-found.role-not-published` | Nothing is returned as competencies of that role | Stops; see the Role and pay frameworks contract |
| The role is published and no competencies have been approved for it | `mgmt.not-found.role-competencies-not-defined` | None is assumed and no draft is returned in their place | Asks for them to be defined. A role is not published without them (guarantee 6), so this occurs only for a role published before competencies were defined |
| *Proposed.* Drafted competencies are to be read or used as the role's and are not approved | `mgmt.not-ready.role-competencies-not-approved` | The draft does not stand (guarantee 1) | Takes the draft to approval |
| *Proposed.* The drafted competencies are declined at approval | `mgmt.declined.role-competencies-not-accepted` | The draft does not stand; any earlier approved competencies stay as they were | Changes the draft and proposes it again |
| Competencies are to be defined for a role that is neither published nor identified as needed | `mgmt.not-ready.role-not-identified` | Nothing is drafted | Has the role identified in workforce planning; for a team's request see the next row |
| *Proposed.* A team's request is to be answered and how fast, or how "fits" is judged, is asked | `mgmt.undecided.new-role-request` | No role is defined on the request alone; the Management Team decides (guarantee 8) | Raises the open question (entry, open questions 1 and 2) |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay`: points 1 and 2, the Management Team determines the roles and the frameworks are kept in Talent acquisition (precondition 1, guarantee 2). The policy does not mention competencies (Open questions, 1).
- `pt:catalog/policy/team-selects-its-own-members`: guarantee 3 (the Product Team's rule, cited; whether it reads for every team is open).
- `bss:catalog/policy/screening-is-advisory`: guarantee 3, competencies used in screening criteria decide nothing about a candidate.

## Related capabilities

Edges to capabilities of `mgmt:journey/new-role-request`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | requires | Role competency definition | Competencies are published with each role, so a role is published only with its competencies (Management steward survey, Human Resources 12); replaces the earlier `precedes` row |

No edge is reported to the stage 1 capabilities (`bss:capability/vacancy-definition`, `mgmt:capability/membership-needs-assessment`, `pt:capability/member-selection-and-hiring`, `tech:capability/staffing-needs-planning`): the order holds only in this journey, which rests on an undecided question, and elsewhere a vacancy is defined for a role already published. No edge is reported to `bss:capability/role-and-pay-framework-alignment`: its contract requires the published frameworks, not the competencies as such.

## Links

- Capability entry: [`../capabilities/role-competency-definition.md`](../capabilities/role-competency-definition.md)
- Specification: [`../specifications/role-competency-definition.feature`](../specifications/role-competency-definition.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md); [`../../../business-support/knowledge-catalog/policies/screening-is-advisory.md`](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md)
- Decisions: Management domain map, Decisions from review, "How are roles and base pay set?" (names roles and base pay; not competencies). Steward survey Human Resources 12 (competencies published with each role; requests for a role; the skills framework must fit).
- Cross-domain contracts it relies on: none. [`talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks`](talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks.md) exposes the published roles and their base pay rates and does not name the competencies (Open questions, 3).

## Open questions

1. Settled (guarantee 6; steward survey Human Resources 12): competencies are part of the frameworks. The policy `published-roles-and-base-pay` and the cross-domain contract to People-practice training & materials do not yet name them.
2. `mgmt.undecided.competencies-and-technical-skills-framework` is retired with no replacement (Talent Development 5, Human Resources 9 and 12; Q-043, second confirmation cycle, 10 December 2026), and no Management code is added for a skills framework that does not fit the competencies. Whether the Management Team must agree the Technical Team's skills framework stays open on the Technical side (`tech.undecided.skills-framework-agreement-not-defined`; Technical `technical-skills-framework` open question 1).
3. Context-map rows now carry the skills framework in, a team's request for a role in, and the frameworks out to Business Support and the Technical Team; only the rows to Onboarding & capability assessment, Advancement & transfer pathways and Candidate screening support specifically are missing (entry, open question 9). No cross-domain contract was written and no event is defined.
4. How fast a team's request is answered, and how its need is matched (entry, open questions 1 and 2).
5. Settled for a newly published role (guarantee 6). `mgmt.not-found.role-competencies-not-defined` can still occur for a role published before competencies were defined.
6. Whether approval by the accountable role is enough or the Management Team agrees the competencies by consensus (entry, open question 8).
7. What the law allows an employer to require of a person in a role (US federal and the states involved, which are not listed; then Canada). No source is in the RAG, so no check is in this contract.
