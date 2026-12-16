---
id: tech:catalog/contract/development-planning
status: accepted
steward: tech:role/capability-assessor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/development-planning
graph_nodes: [tech:capability/development-planning]
sources:
  - tech:catalog/capability/development-planning
  - tech:catalog/specification/development-planning
  - tech:catalog/contract/capability-assessment
  - tech:catalog/contract/mentor-matching
  - tech:catalog/contract/technical-skills-framework
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - tech:catalog/contract/tmlu-review
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-061)
---

# Development planning: capability contract

Promises a person placed in the Technical Team, and the mentoring that works from the result, that the person's development plan is drawn from the person's assessment and the approved technical skills framework, is agreed by the person and the matched mentor (no other approval), passes to Mentoring & skill growth and, for a new member, to the negotiation of the first TMLU in Responsibilities & TMLUs, stays in the Technical Team's own record, and changes nothing about the person's employment, role or base pay. The same holds for each revision.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The assessment | What the person can already do and where the person needs to grow | Onboarding & capability assessment (Capability assessment; the Capability assessor role); held there | yes | always |
| The technical skills framework | The technical skills and levels, as approved | Onboarding & capability assessment (Technical skills framework) | no | always |
| The pairing | That the person has a matched mentor, and which Mentor (Talent Development 8) | Mentoring & skill growth (`tech:capability/mentor-matching`, guarantee 3) | yes | always |
| The fit of the plan with available experiments and mentoring | What the matched Mentor finds on reviewing the draft | Mentor (role); Mentoring & skill growth | no | when the draft is reviewed |
| The Mentor's agreement to the plan | That the matched Mentor agrees the draft or revision | Mentor (role) | yes | to approve |
| The person's agreement to the plan | That the person the plan is for agrees the draft or revision | The person in development (no role in a graph; entry, open question 7) | yes | to approve |
| The TMLU review's result | What the member's TMLU review found, where a new plan follows a review (Team Management 6) | Responsibilities & TMLUs (`tech:capability/tmlu-review`). No context-map row carries it yet | yes | when a new plan follows a TMLU review |
| Whose plan is asked for | Which person in development the plan is read for | Whoever reads the plan; held in Onboarding & capability assessment | yes | when the plan is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted plan, awaiting agreement | A draft of the person's development plan, or of a revision | The matched Mentor (role); held in Onboarding & capability assessment | yes |
| The development plan | The person's agreed development plan | Mentoring & skill growth (context-map row "development plans"; the Mentor role); Responsibilities & TMLUs, where the member and affected colleagues weigh its goals in negotiating the first TMLU (Talent Development 9; context-map row "development plan and mentor match for the first TMLU"). Held in the Technical Team's own record (Talent Development 5) | yes |

## Preconditions

1. An assessment of the person has been recorded (`tech:capability/capability-assessment`, its contract's guarantee 4; specification, "No plan is drafted without an assessment").
2. A technical skills framework has been approved (`tech:capability/technical-skills-framework`, its contract's precondition 1; "A development plan is drafted from the person's assessment").
3. The person has a matched mentor whose pairing stands (`tech:capability/mentor-matching`, guarantee 3; specification, "No plan is drafted before a mentor is matched"; Talent Development 8).
4. To approve: a plan or revision has been drafted for the person, and the person and the matched Mentor have agreed it ("An agreed plan passes to mentoring and to the first TMLU"; Talent Development 8).
5. Where a new plan follows a TMLU review, the review's result has been recorded in Responsibilities & TMLUs (`tech:capability/tmlu-review`; Team Management 6). No scenario or error code covers it yet.

## Guarantees

1. A drafted plan is drawn from the person's assessment and the approved technical skills framework ("A development plan is drafted from the person's assessment").
2. A draft or revision is the person's development plan only once the person and the matched Mentor have agreed it; no other role approves it; until then nothing is given as the plan and mentoring does not work from the draft ("A drafted plan does not stand until it is agreed"; Talent Development 8).
3. An agreed plan passes to Mentoring & skill growth, where mentoring works from it, and, for a new member, to Responsibilities & TMLUs as an input to the first TMLU, whose goals the member and affected colleagues weigh; the plan sets no commitment itself ("An agreed plan passes to mentoring and to the first TMLU"; Talent Development 9).
4. No plan is drafted for a person who has no recorded assessment, or before a mentor is matched ("No plan is drafted without an assessment"; "No plan is drafted before a mentor is matched").
5. A development plan never makes, changes or ends the person's employment or placement, and sets no published role and no base pay ("A development plan leaves employment, role and base pay as the Management Team set them").
6. The plan is kept in the Technical Team's own record and is not reported to the Management Team (Talent Development 5).
7. A member's joining of an experiment is a revision of the plan: it stands only once the member and the matched Mentor have agreed it in this capability; the Technology researcher's agreement to host is separate and is Experiment-based learning's precondition ("Joining an experiment is a revision of the plan, agreed by the member and the Mentor"; tech-061).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A plan is asked for a person with no recorded assessment | `tech.not-ready.assessment-not-recorded` | No plan is drafted (guarantee 4) | Has the person assessed (`tech:capability/capability-assessment`) |
| A plan is asked for a person with no matched mentor | `tech.not-ready.member-has-no-mentor` | No plan is drafted (guarantee 4) | Has a mentor matched (`tech:capability/mentor-matching`) |
| No technical skills framework has been approved | `tech.not-found.technical-skills-framework-not-approved-yet` | No plan is drafted against a draft framework | Asks for the framework to be drafted and approved |
| A plan is to be approved and none has been drafted | `tech.not-ready.development-plan-not-drafted` | Nothing is approved | Drafts the plan first |
| A draft is to be read or used as the plan, or approved, and the person or the matched Mentor has not agreed it | `tech.not-ready.development-plan-not-agreed` | The draft does not stand; mentoring does not work from it (guarantee 2) | Puts the draft to the person and the Mentor |
| *Proposed.* The person or the matched Mentor declines the draft | `tech.declined.development-plan-not-accepted` | The draft does not stand | Changes the draft and proposes it again |
| *Proposed.* The person leaves, or the placement ends, while the plan is being drafted or agreed | `tech.withdrawn.person-left-during-development` | Open; guarantee 5 still holds | Open (entry, Exceptions; `tech:journey/departure-during-development`) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- `mgmt:catalog/policy/published-roles-and-base-pay`: point 1 (guarantee 5).
- Technical steward survey decisions of 7 December 2026: Talent Development 8 (precondition 3, guarantee 2), Talent Development 9 (guarantee 3), Talent Development 5 (guarantee 6), Team Management 6 (precondition 5). No policy or invariant was written.

## Related capabilities

Edges to other capabilities of `tech:journey/new-hire-onboarding-and-assessment`, and the edge from the TMLU review decided in Team Management 6. All five edges are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Development planning | requires | Capability assessment (`tech:capability/capability-assessment`) | Precondition 1 holds only because an assessment was recorded and passed on (its guarantee 4) |
| Development planning | requires | Technical skills framework (`tech:capability/technical-skills-framework`) | Precondition 2 holds only because the framework has been approved there |
| Development planning | requires | Mentor matching (`tech:capability/mentor-matching`) | Precondition 3 (Talent Development 8). Replaces "Mentor matching requires Development planning"; the journey's stages 5 and 6 change places |
| TMLU negotiation (`tech:capability/tmlu-negotiation`) | requires | Development planning | The first TMLU stage requires the plan (guarantee 3; Talent Development 9) |
| Development planning | requires | TMLU review (`tech:capability/tmlu-review`) | Precondition 5: a new development plan requires the TMLU review's result (Team Management 6). Replaces the `precedes` edge from stage order; mirrors `tech:catalog/contract/tmlu-review` |

## Links

- Capability entry: [`../capabilities/development-planning.md`](../capabilities/development-planning.md)
- Specification: [`../specifications/development-planning.feature`](../specifications/development-planning.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Technical steward survey, 7 December 2026, Talent Development 5, 8 and 9 (`ontologies/technical/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: none within Talent Development. The plan's passage to Responsibilities & TMLUs crosses domains and has a context-map row ("development plan and mentor match for the first TMLU") and no cross-domain contract yet (open question 3).

## Open questions

1. *Closed (Talent Development 8):* the mentor is matched first, and the person and the matched mentor agree each plan and revision.
2. *Closed (Talent Development 8):* the Capability assessor does not also approve.
3. *Closed (Talent Development 9):* the plan is an input to the first TMLU, weighed by the member and affected colleagues in Responsibilities & TMLUs; the mentor may advise. The context-map row "development plan and mentor match for the first TMLU" carries it. Still open: the cross-domain contract that carries it. Needs agreement from `tech-team-management`.
4. What a plan holds, and when it is revised or closed (entry, open question 4). Revision is agreed the same way (Talent Development 8); closure has no operation.
5. Who other than the person, the Mentor and the Capability assessor may read the plan, and for how long it is kept. Decided that it stays in the Technical Team's own record (Talent Development 5).
6. What happens when the person and the Mentor do not agree (entry, open question 6). The draft simply does not stand.
7. Whether any law bears on development plans or their records (entry, open question 9). No source is in the RAG, so no check is in this contract.
