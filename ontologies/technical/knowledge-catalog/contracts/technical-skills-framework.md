---
id: tech:catalog/contract/technical-skills-framework
status: accepted
steward: tech:role/capability-assessor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/technical-skills-framework
graph_nodes: [tech:capability/technical-skills-framework]
sources:
  - tech:catalog/capability/technical-skills-framework
  - tech:catalog/specification/technical-skills-framework
  - mgmt:catalog/contract/role-competency-definition
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 12)
---

# Technical skills framework: capability contract

Promises everyone who measures against the technical skills framework (capability assessment, development planning, advancement criteria, and the definition of competencies for technical roles) that the skills and levels given are the ones the accountable role has approved, that they describe skills and no person, and that they set no role and no base pay. No domain map names it.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The role frameworks and role competencies | The published roles and what they require, as the Management Team has approved them | Talent acquisition (Management Team). Open: no context-map row carries them (entry, open question 6) | no | when a revision is drafted and approved: the framework must fit the competencies published with each role (Human Resources 12) |
| *Proposed.* New technical practices | Practices from experiments and standards that the skills and levels should reflect | Packaging & dissemination; Technical standards (Technical Team). Open: no context-map row carries them to this subdomain (entry, open question 6) | no | when available |
| Practitioner input on skills and levels | What a Mentor finds the skills and levels should say | Mentor (role); Mentoring & skill growth | no | when available |
| Alignment with the advancement and transfer criteria | How the skill levels and the criteria bear on each other | Talent pathway steward (role); Advancement & transfer pathways | no | when available |
| What is asked about | Which skills or levels of the framework are to be read | Whoever reads the framework | no | when the framework is read |

No input is about a person.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The technical skills framework | The technical skills and levels, as approved | Onboarding & capability assessment (capability assessment and development planning; the Capability assessor and Mentor roles) | no |
| The same framework, for advancement and transfer | The technical skills and levels, as approved | Advancement & transfer pathways (advancement criteria; matching of ready members; the Talent pathway steward role) | no |
| The same framework, for role competencies | The technical skills and levels, as approved | Talent acquisition (Management Team; Role competency definition, the People and pay framework steward role). On the row "The technical skills framework, read to check its fit" | no |
| *Proposed.* A drafted revision, awaiting approval | Drafted skill and level descriptions | Capability assessor (role) | no |

No output is about a person: the framework describes skills and levels.

## Preconditions

1. To read: a technical skills framework has been approved (specification, "The approved framework can be read when role competencies are defined"; guarantee 1 makes it true).
2. *Proposed.* To approve: a revision has been drafted (specification, "Revised skills and levels stand once they are approved").
3. To approve: the drafted revision fits the role competencies the Management Team has published with each role in Talent acquisition (specification, "A revision that does not fit the published role competencies is not approved"; Human Resources 12).

No precondition is recorded for drafting a revision: the upkeep journey's trigger names no precondition, and whether stage 2 of *Defining and publishing roles and base pay* starts a revision is open (entry, open question 2).

## Guarantees

1. *Proposed.* Skill and level descriptions are the framework only once the accountable role has approved them; a draft is never given as the framework, and until a revision is approved the framework stays as it was last approved ("Revised skills and levels stand once they are approved"; "A drafted revision does not stand until it is approved"). Rests on the capability's candidate mode. Open: whether the team's consensus or the Management Team's agreement is also needed (entry, open questions 1 and 3).
2. The approved framework is what capability assessments, development plans and advancement criteria are measured against ("Revised skills and levels stand once they are approved"; graph description).
3. The approved framework can be read when the competencies of a technical role are defined, and reading it changes nothing in it ("The approved framework can be read when role competencies are defined"; `mgmt:journey/role-and-pay-framework-publication`, stage 2).
4. The framework states technical skills and levels. It names no person and assesses, advances and selects nobody ("The framework describes skills and levels and never a person").
5. The framework determines no role a person is hired into, no competency of a published role and no base pay rate: the Management Team determines the roles and their base pay ("The framework sets no role and no base pay"; `mgmt:catalog/policy/published-roles-and-base-pay`, point 1; for competencies, `mgmt:catalog/contract/role-competency-definition`, guarantee 1).
6. The approved framework fits the published role competencies. Where the two differ, the competencies stand and the framework is the one revised ("A revision that does not fit the published role competencies is not approved"; Human Resources 12).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The framework is asked for and none has been approved | `tech.not-found.technical-skills-framework-not-approved-yet` | Nothing is given as the framework and no draft is given in its place | Asks for the framework to be drafted and approved |
| *Proposed.* A drafted revision is to be read or used as the framework and is not approved | `tech.not-ready.skills-framework-revision-not-approved` | The draft does not stand; the framework stays as last approved (guarantee 1) | Takes the draft to approval |
| *Proposed.* A revision is to be approved and none has been drafted | `tech.not-ready.skills-framework-revision-not-drafted` | Nothing is approved; the framework stays as last approved | Drafts the revision first |
| *Proposed.* The drafted revision is declined at approval | `tech.declined.skills-framework-revision-not-accepted` | The draft does not stand; the framework stays as last approved | Changes the draft and proposes it again |
| *Proposed.* A revision is to stand and no rule says whether the accountable role's approval is enough or the team's consensus is needed first | `tech.undecided.skills-framework-agreement-not-defined` | Open | Stops and raises the open question (entry, open question 3) |
| A revision is to be approved and it does not fit the published role competencies | `tech.not-ready.skills-framework-does-not-fit-competencies` | Nothing is approved; the framework stays as last approved and the competencies are unchanged (guarantee 6) | Revises the draft to fit the published competencies and proposes it again |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay`: point 1, the Management Team determines the roles and their base pay (guarantee 5).
- No policy or invariant on the framework itself exists: no domain map, decision or the operating model states one (entry, Rules it depends on). Guarantee 1 rests on the candidate mode only.
- Management steward survey decision of 7 December 2026: Human Resources 12 (precondition 3, guarantee 6). Technical steward survey decision of 7 December 2026: Talent Development 2 (the two frameworks are drafted in parallel and neither waits).

## Related capabilities

Edges to other capabilities of `mgmt:journey/role-and-pay-framework-publication` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Technical skills framework | parallel_with | Role competency definition (`mgmt:capability/role-competency-definition`) | Both are used in stage 2, "Definition of role competencies". Not `requires` in either direction: the Management contract takes the framework as an input only "when the role is a technical one" and none of its preconditions names it, and the Technical upkeep journey takes the competencies in turn; the two are drafted in parallel and neither waits (Talent Development 2); the approved framework must fit the published competencies (Human Resources 12) |

No edge is reported to Workforce planning (stage 1) or Role and pay frameworks (stages 3 and 6): nothing in either contract names the technical skills framework, and the order alone says nothing about it.

Outside this journey, and so not reported as edges: Capability assessment (`tech:capability/capability-assessment`), Development planning (`tech:capability/development-planning`), Advancement criteria definition (`tech:capability/advancement-criteria-definition`) and Transfer candidate availability (`tech:capability/transfer-candidate-availability`) read the approved framework (precondition 1).

## Links

- Capability entry: [`../capabilities/technical-skills-framework.md`](../capabilities/technical-skills-framework.md)
- Specification: [`../specifications/technical-skills-framework.feature`](../specifications/technical-skills-framework.feature)
- Rules: [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review, "How are roles and base pay set?". No decision names a technical skills framework.
- Cross-domain contracts it relies on: none exists. The framework goes out to Talent acquisition on the row "The technical skills framework, read to check its fit"; no row carries the competencies back (Open questions, 2). The capability contract on the other side is [`role-competency-definition`](../../../management/knowledge-catalog/contracts/role-competency-definition.md).

## Open questions

1. *Partly closed (Human Resources 12):* the framework must fit the published role competencies, so the competencies prevail where they differ (precondition 3, guarantee 6); `mgmt.undecided.competencies-and-technical-skills-framework` is no longer used here and is retired with no replacement (Q-043, second confirmation cycle, 10 December 2026). Still open: whether the Management Team must agree the framework or only be informed (entry, open question 1).
2. The framework goes out to Talent acquisition on the row "The technical skills framework, read to check its fit". Still without a row: the role competencies and the lab's new practices coming in (entry, open question 6). No cross-domain contract was written and no event is defined. The hand-overs to Advancement & transfer pathways and Mentoring & skill growth stay inside Talent Development, whose subdomains may share a model.
3. Whether the accountable role's approval is enough or the team's consensus is needed first (entry, open question 3). Guarantee 1 and `tech.undecided.skills-framework-agreement-not-defined` stand in for the answer.
4. Whether stage 2 of *Defining and publishing roles and base pay* only reads the framework or starts a revision (entry, open question 2). Guarantee 3 covers reading only.
5. What happens to what rests on an earlier version when a revision is approved (entry, open question 7). The contract promises nothing about earlier versions.
6. Whether any law bears on skill and level descriptions used to assess and advance employees (US federal and the states involved, which are not listed; then Canada). No source is in the RAG, so no check is in this contract.
