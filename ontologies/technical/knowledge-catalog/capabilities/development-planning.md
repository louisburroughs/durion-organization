---
id: tech:catalog/capability/development-planning
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/development-planning]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development)
  - ontologies/technical/domain-models/context-map.md (Onboarding & capability assessment to Mentoring & skill growth, "development plans"; domain coupling, Talent Development)
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Human Resources; Decisions from review, "How are roles and base pay set?")
  - ontologies/management/domain-models/journey-map.md
  - tech:catalog/capability/capability-assessment
  - tech:catalog/contract/technical-skills-framework
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/invariant/only-management-ends-employment
  - tech:catalog/capability/mentor-matching
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 9)
---

# Development planning

Turns an assessment into a development plan that mentoring then works from.

Decided 7 December 2026 (Technical steward survey): the mentor is matched first, and the person and the matched mentor agree each plan and each revision here; no other role approves it (Talent Development 8). The plan is an input to the first TMLU: the member and affected colleagues weigh its goals when they negotiate the first commitments in Responsibilities & TMLUs, the mentor may advise, and the TMLU stage requires the plan and the mentor match (Talent Development 9). Plans stay in the Technical Team's own record (Talent Development 5).

The capability is a proposal in the graph (`basis: proposal`). The Technical context map names the development plan ("Assessment sets each person's development plan") and lists it in Talent Development's shared model; no domain map names a planning capability.

## Where it sits

Onboarding & capability assessment subdomain, Talent Development domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The assessment the plan is drawn from sits in the same subdomain ([Capability assessment](capability-assessment.md)), as do the skills and levels it is measured against ([Technical skills framework](technical-skills-framework.md)). Mentoring that works from the plan sits in Mentoring & skill growth, in the same domain; the context map carries the plan there ("development plans"). A member's responsibilities and TMLU sit in Responsibilities & TMLUs (Team Management), not here.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Capability assessor (`tech:role/capability-assessor`).
- Contributing: Mentor (`tech:role/mentor`; "review of the plan's fit with available experiments and mentoring").
- The person the plan is for takes part and, by the graph's mode reason, must agree the plan. No role for the person in development is in any graph: see Open questions, 7.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft a plan from the assessment and skills framework; the mentor role and the member must agree each plan.

## Starts when

- A person's assessment is recorded and passes on from Capability assessment (`tech:catalog/contract/capability-assessment`, guarantee 4; `tech:journey/new-hire-onboarding-and-assessment`, stage 5, "Drafting of the development plan with the new hire").
- In other candidate journeys, a plan is drafted anew or revised: after a reassessment, after a check of progress, for the next level after an advancement, for a member close to ready (see Used by). Only the first plan after an initial assessment is specified here.

## Ends when

The person has a development plan, drawn from the assessment and the approved technical skills framework and agreed, and the plan passes to Mentoring & skill growth, where mentoring works from it (graph description; context-map row "development plans"; journey outcome "a development plan").

## Exceptions

Settled only by the graph's candidate mode (no recorded decision settles them):

- A drafted plan is not agreed: it does not stand as the person's development plan, and mentoring does not work from it.

Settled by the catalog:

- A plan changes nothing about the person's employment, placement, published role or base pay ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), point 1).

Not settled; each is an open question:

- No mentor is matched yet when the plan is to be agreed: in the journey the plan is stage 5 and the mentor is matched at stage 6.
- The person and the person holding the Mentor role do not agree on the plan.
- How the plan and the person's first TMLU relate (gap in the journey, stage 7).
- The plan needs a skill that mentoring and experiments do not cover (`tech:journey/external-training-and-certification`, stage 1).
- The person leaves or transfers while a plan is open (`tech:journey/departure-during-development`, stage 2, with a recorded gap on how long development records are kept).

## Rules it depends on

- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): a plan decides nothing about employment.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): point 1; a plan sets no role and no base pay.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded, with no catalog entry; a development plan is a fact about an identifiable employee, and the rule's reach over it is unclear. See Open questions, 5.
- No rule on development plans is stated in a domain map, a "Decisions from review" row or the operating model, so no policy or invariant was written. That a plan must be agreed rests on the candidate mode only.

## Used by

- `tech:journey/new-hire-onboarding-and-assessment`, stage 5, "Drafting of the development plan with the new hire".
- `tech:journey/developing-employee-placement`, stage 4, "Development plan and mentor".
- `tech:journey/mentoring-and-skill-growth`, stage 5, "Revision of the development plan".
- `tech:journey/external-training-and-certification`, stage 1, "Identification of the uncovered skill".
- `tech:journey/member-advancement`, stage 6, "New development plan for the next level".
- `tech:journey/candidate-request-from-receiving-team`, stage 5, "Plans for members who were close but not ready".
- `tech:journey/unselected-ready-member`, stage 2, "Review with the member and mentor".
- `tech:journey/departure-during-development`, stage 2, "Closure of the development plan and mentor release".
- `mgmt:journey/technical-team-placement`, stage 4, "Onboarding and capability assessment in the Technical Team".

Only the first has been taken through phases 5 to 8.

## Specification

[`../specifications/development-planning.feature`](../specifications/development-planning.feature)

## Contract

[`../contracts/development-planning.md`](../contracts/development-planning.md) (draft)

## Personal data

A development plan, drafted or agreed, is a fact about an identifiable employee. It is held where the work sits (drafting in Onboarding & capability assessment; the agreed plan also in Mentoring & skill growth) and never in this repository.

## Open questions

1. Who agrees a plan, and in what order. The mode reason says "the mentor role and the member must agree each plan"; the journey drafts the plan at stage 5 and matches a mentor at stage 6, so the person has no mentor of their own when the first plan is agreed. Whether any person holding the Mentor role may agree the first plan, whether the plan is agreed only after the match, or whether the stages should change is not recorded.
2. Whether the Capability assessor, accountable for the capability, also approves the plan, or only the Mentor role and the person agree it. The tool design names the Capability assessor as the approving role because it is the accountable one; nothing else supports it.
3. How the development plan and the first TMLU relate (journey stage 7 gap): whether the plan is part of the TMLU, an input to it or separate. Responsibilities & TMLUs (Team Management) owns the TMLU; no context-map row links the two domains.
4. What a plan holds (goals, skills and levels aimed at, experiments, a period), and when it is revised or closed. Nothing is recorded; the other journeys that revise or close a plan are candidates.
5. How far "Personal data stays inside this domain" (Human Resources) reaches over a plan: where it is held, who may read it, and for how long (`tech:journey/departure-during-development` records the retention gap).
6. What happens when the person and the Mentor role do not agree. No source says.
7. Role question, parked: no role exists in any graph for the person in development, so the person's agreement cannot be tied to a role.
8. Whether a plan may call for training from a training provider, and where that is decided (`tech:capability/external-training-and-certification`; spending sits with the team's budget).
9. No outside evidence has been gathered. Whether any law bears on development plans for employees or their records (US federal law and the states involved, which are not listed; then Canada, federal and provincial) is not in the RAG.
