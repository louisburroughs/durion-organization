---
id: tech:catalog/capability/capability-assessment
status: accepted
steward: tech:role/capability-assessor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/capability-assessment]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development; purpose)
  - ontologies/technical/domain-models/context-map.md (Onboarding & capability assessment to Mentoring & skill growth; Management Team, "new hires placed")
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Human Resources; Decisions from review, "How are roles and base pay set?")
  - ontologies/management/domain-models/journey-map.md
  - tech:catalog/contract/new-hire-onboarding
  - tech:catalog/contract/technical-skills-framework
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-061)
---

# Capability assessment

Assesses what a new hire or developing employee can already do and where they need to grow.

## Where it sits

Onboarding & capability assessment subdomain, Talent Development domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The skills and levels the assessment is measured against sit in the same subdomain, in [Technical skills framework](technical-skills-framework.md). Turning the assessment into a development plan sits in Development planning (`tech:capability/development-planning`), also in this subdomain. The person's employment, placement, published role and base pay sit with the Management Team (Human Resources).

## Roles

- Accountable: Capability assessor (`tech:role/capability-assessor`).
- Contributing: Mentor (`tech:role/mentor`; "observations of the member's work for periodic assessments").
- The person assessed takes part. No role for the person in development is in any graph: see Open questions, 8.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: judging what a person can do needs an experienced person's judgement and the member's trust; AI can prepare exercises and summarise evidence.

## Starts when

- Initial assessment: an onboarded person passes on from New-hire onboarding (`tech:catalog/contract/new-hire-onboarding`, guarantee 5; `tech:journey/new-hire-onboarding-and-assessment`, stage 4, "Initial capability assessment").
- Reassessment of a developing employee placed in the team (`tech:journey/developing-employee-placement`, stage 3), and a check of progress against the plan in the mentoring cycle (`tech:journey/mentoring-and-skill-growth`, stage 4). Both are candidate journeys not yet taken through this run; the specification covers the initial assessment.

## Ends when

The person has an assessment, measured against the approved technical skills framework, of what the person can already do and where the person needs to grow (graph description; journey outcome "an assessed capability profile"), and it passes on to Mentor matching, which matches a mentor from it, and to Development planning, where the person and the matched mentor agree the plan (Talent Development 8). The assessment is kept in the Technical Team's own record (Talent Development 5).

## Exceptions

Settled by a recorded decision (Technical steward survey, 7 December 2026):

- The assessment stays in the Technical Team's own record; nothing from it is reported to the Management Team except as part of a named advancement or transfer outcome, from Advancement and transfer reporting (Talent Development 5). Needs agreement from `mgmt-human-resources` and `bss-data-management-security`.
- The person assessed has already been admitted to the Technical Team by consensus before onboarding (Talent Development 7).

Settled by a recorded decision (Business Support steward survey, 7 December 2026, Data Management & Security 18):

- The Technical Team records the person's consent before the assessment is recorded, and keeps the assessment's personal data in its own restricted store under the retention schedule, with sensitivity set by Business Support's data classification. A privacy referral to Privacy & data protection runs alongside the assessment and does not stop it. Where the restricted store sits is decided (bss-061, Board choice, Option C for the Technical Team): assessments are held in Onboarding & capability assessment, development plans in Mentoring & skill growth and readiness findings in Advancement & transfer pathways; one context-map row for the privacy referral runs from Onboarding & capability assessment. Condition for all: every restricted store has a named holder under the retention schedule (the holder is not named here).

Settled by the catalog:

- No technical skills framework has been approved: nothing is given as the framework and no draft stands in its place (`tech:catalog/contract/technical-skills-framework`, guarantee 1 and `tech.not-found.technical-skills-framework-not-approved-yet`), so no assessment is measured.
- The assessment changes nothing about the person's employment, placement, published role or base pay ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), point 1).

Settled only by the graph's candidate mode:

- Evidence an AI agent has prepared or summarised is not an assessment until a person holding the Capability assessor role has made the judgement.

Not settled; each is an open question:

- The person disagrees with the assessment.
- The framework is revised while an assessment rests on the earlier version (`tech:catalog/contract/technical-skills-framework`, open question 5).
- The person leaves, or the placement ends, before the assessment is made.
- The assessment finds the person does not fit the Technical Team at all.

## Rules it depends on

- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): an assessment ends, changes or decides nothing about employment.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): point 1; an assessment sets no role and no base pay.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded, with no catalog entry. An assessment is a fact about an identifiable employee; how far the rule reaches over what the Technical Team may hold is unclear. See Open questions, 2.
- No rule on capability assessment itself is stated in a domain map, a "Decisions from review" row or the operating model beyond the subdomain's responsibility ("assessing their capabilities"), so no policy or invariant was written.

## Used by

- `tech:journey/new-hire-onboarding-and-assessment`, stage 4, "Initial capability assessment".
- `tech:journey/developing-employee-placement`, stage 3, "Reassessment of capabilities".
- `tech:journey/mentoring-and-skill-growth`, stage 4, "Check of progress against the plan".
- `mgmt:journey/technical-team-placement`, stage 4, "Onboarding and capability assessment in the Technical Team".

Only the first has been taken through phases 5 to 8.

## Specification

[`../specifications/capability-assessment.feature`](../specifications/capability-assessment.feature)

## Contract

[`../contracts/capability-assessment.md`](../contracts/capability-assessment.md) (draft)

## Personal data

An assessment, the evidence behind it and a Mentor's observations are facts about an identifiable employee. They are held where the work sits, in Onboarding & capability assessment, in the Technical Team's own restricted store under the retention schedule, with the person's consent recorded (Data Management & Security 18), and never in this repository.

## Open questions

1. What an assessment consists of: what is assessed, by which exercises or evidence, in what form the result is stated, and how long it takes. Nothing is recorded; the journey map's outcome calls it "an assessed capability profile".
2. Partly settled (Talent Development 5): the Technical Team keeps the assessment in its own record and does not report it to the Management Team. Who else may read it (the person, the Mentor, a receiving team), and for how long, stays open. The retention schedule reaches the records each team keeps itself (Technical domain map, Decisions from review); what it sets here is not recorded.
3. What happens when the person disagrees with the assessment. No source says.
4. *Closed (Talent Development 5):* nothing from the assessment is reported to the Management Team; only named advancement and transfer outcomes go there, from Advancement and transfer reporting.
5. What follows when an assessment finds that the person does not fit the Technical Team. Partly narrowed (Talent Development 7): the team has already admitted the person by consensus before onboarding; what follows a poor fit afterwards is not recorded.
6. When a periodic assessment is due, and how a Mentor's observations enter it. The graph gives the Mentor that contribution; no interval or trigger is recorded.
7. The initial assessment comes before the first responsibilities and TMLU (journey stage 7): that stage requires the development plan (Talent Development 9), which requires the assessment. Still open: whether Team Management reads it. No context-map row links the two domains.
8. Role question, parked: no role exists in any graph for the person in development, so the person's part cannot be named as a role.
9. No outside evidence has been gathered. Whether any law bears on assessing an employee's capabilities and keeping the result (US federal law and the states involved, which are not listed; then Canada, federal and provincial) is not in the RAG. See the run notes, `evidence_needed`.
