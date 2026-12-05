---
id: tech:catalog/contract/development-planning
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/development-planning
graph_nodes: [tech:capability/development-planning]
sources:
  - tech:catalog/capability/development-planning
  - tech:catalog/specification/development-planning
  - tech:catalog/contract/capability-assessment
  - tech:catalog/contract/technical-skills-framework
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
---

# Development planning: capability contract

Promises a person placed in the Technical Team, and the mentoring that works from the result, that the person's development plan is drawn from the person's assessment and the approved technical skills framework, stands only once it is agreed, passes to Mentoring & skill growth, and changes nothing about the person's employment, role or base pay. The capability is a proposal in the graph.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The assessment | What the person can already do and where the person needs to grow | Onboarding & capability assessment (Capability assessment; the Capability assessor role); held there | yes | always |
| The technical skills framework | The technical skills and levels, as approved | Onboarding & capability assessment (Technical skills framework) | no | always |
| The fit of the plan with available experiments and mentoring | What a person holding the Mentor role finds on reviewing the draft | Mentor (role); Mentoring & skill growth | no | when the draft is reviewed |
| The Mentor's agreement to the plan | That a person holding the Mentor role agrees the draft. Open: which Mentor, when none is matched yet (entry, open question 1) | Mentor (role) | yes | to approve |
| The person's agreement to the plan | That the person the plan is for agrees the draft | The person in development (no role in a graph; entry, open question 7) | yes | to approve |
| Whose plan is asked for | Which person in development the plan is read for | Whoever reads the plan; held in Onboarding & capability assessment | yes | when the plan is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted plan, awaiting agreement | A draft of the person's development plan | Capability assessor (role); held in Onboarding & capability assessment | yes |
| The development plan | The person's agreed development plan | Mentoring & skill growth (context-map row "development plans"; Mentor matching and the Mentor role); held in Onboarding & capability assessment and Mentoring & skill growth. Open: what may be held and who else may read it (entry, open question 5) | yes |

## Preconditions

1. An assessment of the person has been recorded (`tech:capability/capability-assessment`, its contract's guarantee 4; specification, "No plan is drafted without an assessment").
2. A technical skills framework has been approved (`tech:capability/technical-skills-framework`, its contract's precondition 1; "A development plan is drafted from the person's assessment").
3. To approve: a plan has been drafted for the person, and the person and a person holding the Mentor role have agreed it ("An agreed plan passes to mentoring"). Rests on the candidate mode reason. Open: which Mentor (entry, open question 1).

## Guarantees

1. A drafted plan is drawn from the person's assessment and the approved technical skills framework ("A development plan is drafted from the person's assessment").
2. A draft is the person's development plan only once the person and the Mentor have agreed it and it is approved; until then nothing is given as the plan and mentoring does not work from the draft ("A drafted plan does not stand until it is agreed"). Rests on the capability's candidate mode.
3. An agreed and approved plan passes to Mentoring & skill growth, where mentoring works from it ("An agreed plan passes to mentoring"; context-map row "development plans"; graph description).
4. No plan is drafted for a person who has no recorded assessment ("No plan is drafted without an assessment").
5. A development plan never makes, changes or ends the person's employment or placement, and sets no published role and no base pay ("A development plan leaves employment, role and base pay as the Management Team set them").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A plan is asked for a person with no recorded assessment | `tech.not-ready.assessment-not-recorded` | No plan is drafted (guarantee 4) | Has the person assessed (`tech:capability/capability-assessment`) |
| No technical skills framework has been approved | `tech.not-found.technical-skills-framework-not-approved-yet` | No plan is drafted against a draft framework | Asks for the framework to be drafted and approved |
| A plan is to be approved and none has been drafted | `tech.not-ready.development-plan-not-drafted` | Nothing is approved | Drafts the plan first |
| A draft is to be read or used as the plan, or approved, and the person or the Mentor has not agreed it | `tech.not-ready.development-plan-not-agreed` | The draft does not stand; mentoring does not work from it (guarantee 2) | Puts the draft to the person and the Mentor |
| The drafted plan is declined at approval | `tech.declined.development-plan-not-accepted` | The draft does not stand | Changes the draft and proposes it again |
| A plan is to be agreed and no rule says which person holding the Mentor role agrees it when no mentor is matched yet, or whether the Capability assessor's approval is also needed | `tech.undecided.development-plan-agreement-not-defined` | Open | Stops and raises the open question (entry, open questions 1 and 2) |
| The person leaves, or the placement ends, while the plan is being drafted or agreed | `tech.withdrawn.person-left-during-development` | Open; guarantee 5 still holds | Open (entry, Exceptions; `tech:journey/departure-during-development`) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- `mgmt:catalog/policy/published-roles-and-base-pay`: point 1 (guarantee 5).
- No policy or invariant on development plans exists (entry, Rules it depends on). Guarantee 2 and precondition 3 rest on the candidate mode only.

## Related capabilities

Edges to other capabilities of `tech:journey/new-hire-onboarding-and-assessment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Development planning | requires | Capability assessment (`tech:capability/capability-assessment`) | Precondition 1 holds only because an assessment was recorded and passed on (its guarantee 4; stages 4 and 5) |
| Development planning | requires | Technical skills framework (`tech:capability/technical-skills-framework`) | Precondition 2 holds only because the framework has been approved there; its contract names development planning among its readers |
| Mentor matching (`tech:capability/mentor-matching`) | requires | Development planning | Its precondition 1 holds only because an agreed plan passed to Mentoring & skill growth (guarantee 3; stages 5 and 6). Reported from the other side as well |

No edge is reported to Responsibility allocation, TMLU negotiation or TMLU commitment negotiation support (stage 7): how the plan and the first TMLU relate is not decided (Open questions, 3), and no context-map row links the two domains.

## Links

- Capability entry: [`../capabilities/development-planning.md`](../capabilities/development-planning.md)
- Specification: [`../specifications/development-planning.feature`](../specifications/development-planning.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: none names development planning. The Technical context map carries "development plans" from Onboarding & capability assessment to Mentoring & skill growth.
- Cross-domain contracts it relies on: none, and none is needed for the context-map row "development plans": both subdomains are in Talent Development, whose subdomains may share a model.

## Open questions

1. Who agrees the first plan when no mentor is matched yet, and whether the journey's stages 5 and 6 should change (entry, open question 1). Precondition 3 and `tech.undecided.development-plan-agreement-not-defined` stand in for the answer.
2. Whether the Capability assessor also approves (entry, open question 2).
3. How the plan and the first TMLU relate (entry, open question 3). No output to Responsibilities & TMLUs is promised.
4. What a plan holds, and when it is revised or closed (entry, open question 4). The contract covers the first plan after an initial assessment; revision and closure have no operation.
5. What may be held about the person, who may read the plan and for how long (entry, open question 5).
6. What happens when the person and the Mentor do not agree (entry, open question 6). The draft simply does not stand.
7. Whether any law bears on development plans or their records (entry, open question 9). No source is in the RAG, so no check is in this contract.
