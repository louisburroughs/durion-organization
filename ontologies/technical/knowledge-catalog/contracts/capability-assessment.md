---
id: tech:catalog/contract/capability-assessment
status: accepted
steward: tech:role/capability-assessor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/capability-assessment
graph_nodes: [tech:capability/capability-assessment]
sources:
  - tech:catalog/capability/capability-assessment
  - tech:catalog/specification/capability-assessment
  - tech:catalog/contract/new-hire-onboarding
  - tech:catalog/contract/technical-skills-framework
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-061)
---

# Capability assessment: capability contract

Promises a person placed in the Technical Team, and development planning that works from the result, that the person's assessment states what the person can already do and where the person needs to grow, is measured against the approved technical skills framework, is the judgement of a person holding the Capability assessor role, and changes nothing about the person's employment, role or base pay.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The onboarded person | That the person has been welcomed, works in the lab environment and has passed on to capability assessment | Onboarding & capability assessment (New-hire onboarding; the Onboarding guide role); held there | yes | always, for an initial assessment |
| The technical skills framework | The technical skills and levels, as approved | Onboarding & capability assessment (Technical skills framework) | no | always |
| Evidence of the person's work | What the person did in exercises and in work in the lab environment. *Proposed:* Open: what counts as evidence (entry, open question 1) | The person assessed; Capability assessor (role); held in Onboarding & capability assessment | yes | always |
| *Proposed.* Observations of the person's work | What a Mentor has observed of the person's work | Mentor (role); Mentoring & skill growth | yes | when the assessment is a periodic one. Open: when one is due (entry, open question 6) |
| The person's consent | That the person assessed has consented, recorded by the Technical Team, which does the assessment (Data Management & Security 18) | The person assessed; recorded in Onboarding & capability assessment | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The assessment | What the person can already do and where the person needs to grow, against the approved framework | Mentoring & skill growth (Mentor matching, which matches the mentor from it first; Talent Development 8); Onboarding & capability assessment (Development planning; the Capability assessor role). Kept in the Technical Team's own record, in Onboarding & capability assessment, and not reported to the Management Team (Talent Development 5). *Proposed:* Open: who else may read it and for how long (entry, open question 2) | yes |
| *Proposed.* Prepared evidence, awaiting the assessor's judgement | Exercises prepared and evidence summarised for the Capability assessor | Capability assessor (role) | yes |

## Preconditions

1. For an initial assessment: the person is placed in the Technical Team, has been onboarded and has passed on to capability assessment (`tech:capability/new-hire-onboarding`, its contract's guarantee 5; specification, "An onboarded person is assessed against the approved technical skills framework"). *Proposed:* Open: what holds in its place for a reassessment or a periodic assessment (entry, Starts when).
2. A technical skills framework has been approved (`tech:capability/technical-skills-framework`, its contract's precondition 1 and guarantee 1; specification, "No assessment is measured against a framework that is not approved").
3. The person's consent to the assessment has been recorded by the Technical Team ("Consent is recorded and the assessment is kept in the team's restricted store"; Data Management & Security 18).

## Guarantees

1. The assessment states what the person can already do and where the person needs to grow ("An onboarded person is assessed against the approved technical skills framework"; graph description).
2. The assessment is measured against the approved technical skills framework, never against a draft of it (same scenario; "No assessment is measured against a framework that is not approved"; `tech:catalog/contract/technical-skills-framework`, guarantees 1 and 2).
3. *Proposed.* An assessment is the judgement of a person holding the Capability assessor role. Exercises an AI agent prepares and evidence it summarises are not given as the assessment ("Prepared evidence is not an assessment until the Capability assessor has judged it"). Rests on the capability's candidate mode.
4. A recorded assessment passes on to mentor matching, which matches a mentor from it, and to development planning, where the person and the matched mentor agree the plan ("An assessment passes on to mentor matching and development planning"; Talent Development 8).
5. An assessment never makes, changes or ends the person's employment or placement, and sets no published role and no base pay ("An assessment leaves employment, role and base pay as the Management Team set them").
6. An assessment is kept in the Technical Team's own record and is not reported to the Management Team; only named advancement and transfer outcomes are, from Advancement and transfer reporting ("An assessment stays in the Technical Team's own record"; Talent Development 5).
7. The personal data of an assessment is kept in the Technical Team's own restricted store under the retention schedule, with its sensitivity set by Business Support's data classification; a privacy referral to Privacy & data protection runs alongside the assessment and does not stop it ("Consent is recorded and the assessment is kept in the team's restricted store"; "A privacy referral does not stop the assessment"; Data Management & Security 18).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An initial assessment is asked for a person who has not been onboarded and passed on | `tech.not-ready.person-not-onboarded` | No assessment is recorded | Waits for onboarding to pass the person on (`tech:catalog/contract/new-hire-onboarding`, guarantee 5) |
| No technical skills framework has been approved | `tech.not-found.technical-skills-framework-not-approved-yet` | No assessment is recorded and no draft is used in the framework's place (guarantee 2) | Asks for the framework to be drafted and approved |
| *Proposed.* Prepared evidence is to stand as the assessment and the Capability assessor has made no judgement | `tech.not-ready.assessment-not-judged-by-assessor` | Nothing is given as the assessment (guarantee 3) | Puts the prepared evidence to the Capability assessor |
| An assessment is to be recorded and the person's consent has not been recorded | `tech.not-ready.assessment-consent-not-recorded` | No assessment is recorded (precondition 3) | Records the person's consent first |
| *Proposed.* The person disagrees with the assessment | `tech.undecided.assessment-disputed-by-person` | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The person leaves, or the placement ends, before the assessment is made | `tech.withdrawn.person-left-during-development` | Open; guarantee 5 still holds | Open (entry, Exceptions) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- `mgmt:catalog/policy/published-roles-and-base-pay`: point 1 (guarantee 5).
- No policy or invariant on assessment itself exists (entry, Rules it depends on). Guarantee 3 rests on the candidate mode only.
- Technical steward survey decisions of 7 December 2026: Talent Development 8 (guarantee 4), Talent Development 5 (guarantee 6).
- Business Support steward survey decision of 7 December 2026: Data Management & Security 18 (precondition 3, guarantee 7). Where the restricted store sits is decided (bss-061, Option C for the Technical Team): assessments in Onboarding & capability assessment, development plans in Mentoring & skill growth, readiness findings in Advancement & transfer pathways, with one context-map row for the privacy referral from Onboarding & capability assessment; every restricted store has a named holder under the retention schedule.

## Related capabilities

Edges to other capabilities of `tech:journey/new-hire-onboarding-and-assessment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Capability assessment | requires | New-hire onboarding (`tech:capability/new-hire-onboarding`) | Precondition 1 holds only because onboarding passes the person on (its guarantee 5; stages 3 and 4) |
| Capability assessment | requires | Technical skills framework (`tech:capability/technical-skills-framework`) | Precondition 2 holds only because the framework has been approved there (its guarantees 1 and 2; both in stage 4) |
| Development planning (`tech:capability/development-planning`) | requires | Capability assessment | Its precondition 1 holds only because an assessment was recorded (guarantee 4). Reported from the other side as well |
| Mentor matching (`tech:capability/mentor-matching`) | requires | Capability assessment | Its precondition 1 holds only because an assessment was recorded (guarantee 4; Talent Development 8). Now in the graph (Talent Development 8) |

No edge is reported to the capabilities of stages 1 and 2: they reach this capability only through New-hire onboarding.

## Links

- Capability entry: [`../capabilities/capability-assessment.md`](../capabilities/capability-assessment.md)
- Specification: [`../specifications/capability-assessment.feature`](../specifications/capability-assessment.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Technical steward survey, 7 December 2026, Talent Development 5 and 8. The Technical domain map gives the subdomain's responsibility ("assessing their capabilities").
- Cross-domain contracts it relies on: none. The passes from onboarding and to development planning stay inside one subdomain; the Mentor's observations stay inside Talent Development, whose subdomains may share a model.

## Open questions

1. What an assessment consists of (entry, open question 1). The contract names kinds of fact only.
2. Partly settled (Talent Development 5): the assessment stays in the Technical Team's own record and goes to the Management Team only as part of a named advancement or transfer outcome. Who else may read it, and for how long, stays open (entry, open question 2).
3. A disputed assessment (entry, open question 3): `tech.undecided.assessment-disputed-by-person` stands in for the answer.
4. Precondition 1 is written for the initial assessment only; a reassessment and a periodic assessment have no recorded precondition (entry, open question 6).
5. *Partly closed (Talent Development 5):* nothing from the assessment is reported to the Management Team. Whether Team Management reads the assessment before the first responsibilities and TMLU stays open (entry, open question 7); the first TMLU takes the development plan and the mentor match (Talent Development 9).
6. Whether any law bears on the assessment or its record (entry, open question 9). No source is in the RAG, so no check is in this contract. Consent, the restricted store and the privacy referral are decided (Data Management & Security 18); what the retention schedule sets for an assessment is not.
