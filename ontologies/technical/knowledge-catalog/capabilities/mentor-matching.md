---
id: tech:catalog/capability/mentor-matching
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/mentor-matching]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development)
  - ontologies/technical/domain-models/context-map.md (Onboarding & capability assessment to Mentoring & skill growth, "development plans"; Business Support Team, "coaching")
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - tech:catalog/capability/development-planning
  - tech:catalog/capability/mentor-capacity-monitoring
  - tech:catalog/contract/mentor-capacity-monitoring
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-060)
---

# Mentor matching

Pairs each developing member with an experienced mentor suited to their development plan.

Decided 7 December 2026 (Technical steward survey, Talent Development 8): the mentor is matched first, from the person's assessment, and the person and the matched mentor then agree the development plan and each revision in Development planning. A pairing stands on the acceptance of the Mentor and the person; no other role approves it.

The capability is a proposal in the graph (`basis: proposal`). The Technical domain map names mentoring ("Mentoring and learning, much of it through real experiments") and the safeguard "enough experienced mentors"; it does not name a matching capability.

## Where it sits

Mentoring & skill growth subdomain, Talent Development domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The assessment the match is made from comes from Onboarding & capability assessment in the same domain ([Capability assessment](capability-assessment.md)); the development plan is agreed after the match with the matched mentor ([Development planning](development-planning.md); context-map row "development plans"). Whether the team has enough experienced mentors sits in the same subdomain, in [Mentor capacity monitoring](mentor-capacity-monitoring.md). A member's commitment to mentor comes from that member's TMLU, which sits in Responsibilities & TMLUs (Team Management), not here.

## Roles

- Accountable: Talent pathway steward (`tech:role/talent-pathway-steward`). Decided that the accountable role does not also approve each pairing (Talent Development 8: an extra approver would gate).
- Contributing: Capability assessor (`tech:role/capability-assessor`; "development plan as the basis for the match"; with the match now made before the plan, the assessment is the basis); Mentor (`tech:role/mentor`; "acceptance of the pairing and availability").
- The person in development must accept the pairing (graph mode reason; Talent Development 8). No role for the person in development is in any graph: see Open questions, 8.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can propose pairings from plans, skills and capacity; mentor and member must accept each pairing for it to work. The human approval is the two acceptances (Talent Development 8).

## Starts when

- A person's assessment is recorded and passes on from Capability assessment (`tech:catalog/contract/capability-assessment`, guarantee 4). Decided that matching comes before the development plan (Talent Development 8); the match is stage 5 of `tech:journey/new-hire-onboarding-and-assessment`.
- A Product Team asks for a Technical Team mentor for a member it hired directly: a service on that team's request, not a stage of the Product Team's journey (Talent Development 10).
- In other candidate journeys: a developing employee placed in the team gets a plan and a mentor, a member newly prepared to mentor enters matching, and a pairing is released when a person leaves (see Used by). Only the first match of a person placed in the Technical Team is specified here.

## Ends when

The person in development is paired with an experienced mentor, the Mentor and the person have accepted the pairing, and the pair go on to agree the development plan in Development planning, which mentoring then works from (graph description and mode reason; journey outcome "a matched mentor"; Talent Development 8).

## Exceptions

Settled by a recorded decision (Technical steward survey, 7 December 2026):

- **The mentor is matched first.** A pairing is proposed from the person's assessment, before any development plan; the plan is then agreed by the person and the matched mentor (Talent Development 8).
- **The two acceptances are the approval.** A proposed pairing not accepted by the Mentor or by the person does not stand, and the person is not shown as having a mentor; no other role approves it (Talent Development 8).
- **A member a Product Team hired directly** is matched with a Technical Team mentor only on that Product Team's request, as a service; matching is not a stage of the Product Team's journey (Talent Development 10). Needs agreement from `pt-management`.
- **What that match is made from** (tech-060, Option A). The team's request carries the member's role and the responsibilities held in the team, what the team asks mentoring for, the team's availability and the member's own agreement. It carries no TMLU content and no Technical Team assessment, and the match is made from that request only. The member's own stated goals may be given, if the member agrees. A Capability assessment is run only with the member's agreement.

Settled by the catalog:

- A pairing changes nothing about either member's employment or placement ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).

Not settled; each is an open question:

- No experienced mentor with availability suits the person. Mentor capacity monitoring raises a mentor shortfall to Membership & hiring; what the person does meanwhile is not recorded.
- A pairing stops working, or the Mentor's availability changes, and the person needs another mentor.
- The person leaves or transfers and the mentor is released (`tech:journey/departure-during-development`, stage 2).

## Rules it depends on

- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): a pairing decides nothing about employment.
- The safeguard "enough experienced mentors, and clear advancement and transfer criteria, so the Technical Team is neither a second-class team nor a permanent holding area" (Technical domain map, Talent Development; called a proposed safeguard in the operating model, `mgmt:rag/organizational-operating-model`, which is evidence and not policy). It has no catalog entry and no measure (`tech:catalog/capability/mentor-capacity-monitoring`, open questions 1 and 2).
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded, with no catalog entry; a pairing and a Mentor's availability are facts about identifiable members, and the rule's reach over them is unclear.
- The order of matching and planning, the two acceptances and the service for Product Teams are recorded decisions (Technical steward survey, Talent Development 8 and 10). No policy or invariant was written.

## Used by

- `tech:journey/new-hire-onboarding-and-assessment`, stage 5, "Matching of a mentor".
- `tech:journey/developing-employee-placement`, stage 4, "Development plan and mentor".
- `tech:journey/mentor-capacity`, stage 1, "Comparison of mentor capacity with people in development".
- `tech:journey/mentor-development`, stage 3, "Entry into mentor matching".
- `tech:journey/departure-during-development`, stage 2, "Closure of the development plan and mentor release".
- `mgmt:journey/technical-team-placement`, stage 4, "Onboarding and capability assessment in the Technical Team".

Only the first has been taken through phases 5 to 8.

## Specification

[`../specifications/mentor-matching.feature`](../specifications/mentor-matching.feature)

## Contract

[`../contracts/mentor-matching.md`](../contracts/mentor-matching.md) (draft)

## Personal data

Who is paired with whom, a Mentor's availability and the assessment a match is made from are facts about identifiable members. They are held where the work sits, in Mentoring & skill growth, and never in this repository.

## Open questions

1. What makes a mentor "experienced" and "suited" to a person. An experienced mentor is a member who holds the Mentor role by the team's consensus and is not a person in development (P-31, draft). No source says how suitability is judged.
2. What the person in development does when no experienced mentor is available, and whether the match waits for a shortfall to be closed. The measure of "enough" is set by P-81 (a mentor within 4 weeks for every developing member; no mentor guides more than 3; draft).
3. *Closed (Talent Development 8):* the acceptance of the Mentor and the person is all that is needed; the Talent pathway steward does not approve each pairing.
4. *Closed (Talent Development 10):* on the Product Team's request only, as a service. No context-map row carries the request or the service yet. *Closed (tech-060):* what the match is made from is the team's request only (see Exceptions). Needs agreement from `pt-management`.
5. Whether a pairing changes the Mentor's TMLU. A member's commitment to mentor comes from the member's TMLU (`tech:journey/mentor-development`, stage 1); whether each pairing is recorded there is not stated, and Team Management has no recorded links inside the team.
6. When a pairing ends or changes, and who releases a mentor. The other journeys that do so are candidates.
7. *Closed (Talent Development 8):* the mentor is matched first.
8. Role question, parked: no role exists in any graph for the person in development, so the person's acceptance cannot be tied to a role.
9. How Business Support's coaching, which comes into Mentoring & skill growth (context-map row "coaching"), relates to a Mentor's work. Not part of matching; noted because the row lands in this subdomain.
10. No outside evidence has been gathered. Whether any law bears on pairing employees for mentoring or the records of it (US federal law and the states involved, which are not listed; then Canada, federal and provincial) is not in the RAG.
