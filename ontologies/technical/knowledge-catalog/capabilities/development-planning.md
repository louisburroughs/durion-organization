---
id: tech:catalog/capability/development-planning
status: accepted
steward: tech:role/capability-assessor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-061)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-061)
---

# Development planning

Turns an assessment into a development plan that mentoring then works from.

Decided 7 December 2026 (Technical steward survey): the mentor is matched first, and the person and the matched mentor agree each plan and each revision here; no other role approves it (Talent Development 8). The plan is an input to the first TMLU: the member and affected colleagues weigh its goals when they negotiate the first commitments in Responsibilities & TMLUs, the mentor may advise, and the TMLU stage requires the plan and the mentor match (Talent Development 9). Plans stay in the Technical Team's own record (Talent Development 5).

The capability is a proposal in the graph (`basis: proposal`). The Technical context map names the development plan ("Assessment sets each person's development plan") and lists it in Talent Development's shared model; no domain map names a planning capability.

## Where it sits

Onboarding & capability assessment subdomain, Talent Development domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The assessment the plan is drawn from sits in the same subdomain ([Capability assessment](capability-assessment.md)), as do the skills and levels it is measured against ([Technical skills framework](technical-skills-framework.md)). Mentoring that works from the plan sits in Mentoring & skill growth, in the same domain; the context map carries the plan there ("development plans"). A member's responsibilities and TMLU sit in Responsibilities & TMLUs (Team Management), not here.

## Roles

- Accountable: Capability assessor (`tech:role/capability-assessor`). Decided that the accountable role does not also approve the plan (Talent Development 8).
- Contributing: Mentor (`tech:role/mentor`; "review of the plan's fit with available experiments and mentoring"); the matched Mentor agrees the plan (Talent Development 8).
- The person the plan is for takes part and must agree the plan (Talent Development 8). No role for the person in development is in any graph: see Open questions, 7.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft a plan from the assessment and skills framework; the mentor role and the member must agree each plan.

## Starts when

- A person's assessment is recorded and passes on from Capability assessment (`tech:catalog/contract/capability-assessment`, guarantee 4), and a mentor has been matched ([Mentor matching](mentor-matching.md); Talent Development 8). In `tech:journey/new-hire-onboarding-and-assessment` the match is stage 5 and the plan stage 6.
- In other candidate journeys, a plan is drafted anew or revised: after a reassessment, after a check of progress, for the next level after an advancement, for a member close to ready (see Used by). Only the first plan after an initial assessment is specified here.

## Ends when

The person has a development plan, drawn from the assessment and the approved technical skills framework and agreed by the person and the matched mentor, and the plan passes to Mentoring & skill growth, where mentoring works from it, and, for a new member, to Responsibilities & TMLUs for the first TMLU (graph description; context-map row "development plans"; Talent Development 8 and 9).

## Exceptions

Settled by a recorded decision (Technical steward survey, 7 December 2026):

- A drafted plan or revision not agreed by the person and the matched mentor does not stand as the person's development plan, and mentoring does not work from it; no other role approves it (Talent Development 8).
- No plan is drafted before a mentor is matched (Talent Development 8).
- The plan sets no TMLU commitment itself; the member and affected colleagues weigh its goals in Responsibilities & TMLUs (Talent Development 9). Needs agreement from `tech-team-management`.
- The plan stays in the Technical Team's own record and is not reported to the Management Team (Talent Development 5). Its restricted store sits in Mentoring & skill growth, with a named holder under the retention schedule (bss-061, Option C).

Settled by the catalog:

- A plan changes nothing about the person's employment, placement, published role or base pay ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), point 1).

Not settled; each is an open question:

- The person and the matched Mentor do not agree on the plan.
- The plan needs a skill that mentoring and experiments do not cover (`tech:journey/external-training-and-certification`, stage 1).
- The person leaves or transfers while a plan is open (`tech:journey/departure-during-development`, stage 2, with a recorded gap on how long development records are kept).

## Rules it depends on

- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): a plan decides nothing about employment.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): point 1; a plan sets no role and no base pay.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded, with no catalog entry; a development plan is a fact about an identifiable employee, and the rule's reach over it is unclear. See Open questions, 5.
- Who agrees a plan, the order of matching and planning, the plan's relation to the first TMLU and where the plan is kept are recorded decisions (Technical steward survey, Talent Development 5, 8 and 9). No policy or invariant was written.

## Used by

- `tech:journey/new-hire-onboarding-and-assessment`, stage 6, "Drafting of the development plan with the new hire".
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

1. *Closed (Talent Development 8):* the mentor is matched first; the person and the matched mentor agree each plan and revision.
2. *Closed (Talent Development 8):* the Capability assessor does not also approve; the tool design now names the Mentor as approving role.
3. *Closed (Talent Development 9):* the plan is an input to the first TMLU, weighed by the member and affected colleagues in Responsibilities & TMLUs. Still open: the context-map row and cross-domain contract that carry it. Needs agreement from `tech-team-management`.
4. What a plan holds (goals, skills and levels aimed at, experiments, a period), and when it is closed. Revisions are agreed the same way (Talent Development 8); a member's joining of an experiment is such a revision, agreed by the member and the matched Mentor, and the researcher agrees to host separately (tech-061).
5. Partly settled (Talent Development 5): the plan stays in the Technical Team's own record. Who else may read it, and for how long, is open (`tech:journey/departure-during-development` records the retention gap).
6. What happens when the person and the Mentor role do not agree. No source says.
7. Role question, parked: no role exists in any graph for the person in development, so the person's agreement cannot be tied to a role.
8. Whether a plan may call for training from a training provider, and where that is decided (`tech:capability/external-training-and-certification`; spending sits with the team's budget).
9. No outside evidence has been gathered. Whether any law bears on development plans for employees or their records (US federal law and the states involved, which are not listed; then Canada, federal and provincial) is not in the RAG.
