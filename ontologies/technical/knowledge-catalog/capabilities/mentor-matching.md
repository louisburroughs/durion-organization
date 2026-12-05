---
id: tech:catalog/capability/mentor-matching
status: draft
steward: TBD
version: 0.1.0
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
---

# Mentor matching

Pairs each developing member with an experienced mentor suited to their development plan.

The capability is a proposal in the graph (`basis: proposal`). The Technical domain map names mentoring ("Mentoring and learning, much of it through real experiments") and the safeguard "enough experienced mentors"; it does not name a matching capability.

## Where it sits

Mentoring & skill growth subdomain, Talent Development domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The development plan the match is made from comes from Onboarding & capability assessment in the same domain (context-map row "development plans"; [Development planning](development-planning.md)). Whether the team has enough experienced mentors sits in the same subdomain, in [Mentor capacity monitoring](mentor-capacity-monitoring.md). A member's commitment to mentor comes from that member's TMLU, which sits in Responsibilities & TMLUs (Team Management), not here.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Talent pathway steward (`tech:role/talent-pathway-steward`).
- Contributing: Capability assessor (`tech:role/capability-assessor`; "development plan as the basis for the match"); Mentor (`tech:role/mentor`; "acceptance of the pairing and availability").
- The person in development must, by the graph's mode reason, accept the pairing. No role for the person in development is in any graph: see Open questions, 8.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can propose pairings from plans, skills and capacity; mentor and member must accept each pairing for it to work.

## Starts when

- A person's agreed development plan passes to Mentoring & skill growth (`tech:catalog/contract/development-planning`, guarantee 3; `tech:journey/new-hire-onboarding-and-assessment`, stage 6, "Matching of a mentor").
- In other candidate journeys: a developing employee placed in the team gets a plan and a mentor, a member newly prepared to mentor enters matching, and a pairing is released when a person leaves (see Used by). Only the first match after a first plan is specified here.

## Ends when

The person in development is paired with an experienced mentor suited to the person's development plan, the Mentor and the person have accepted the pairing, and mentoring works from the plan (graph description and mode reason; journey outcome "a matched mentor").

## Exceptions

Settled only by the graph's candidate mode (no recorded decision settles them):

- A proposed pairing is not accepted by the Mentor or by the person, or is not approved: it does not stand, and the person is not shown as having a mentor.

Settled by the catalog:

- A pairing changes nothing about either member's employment or placement ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).

Not settled; each is an open question:

- No experienced mentor with availability suits the plan. Mentor capacity monitoring raises a mentor shortfall to Membership & hiring; what the person does meanwhile is not recorded.
- A pairing stops working, or the Mentor's availability changes, and the person needs another mentor.
- A member a Product Team hired directly is to be matched with a Technical Team mentor (gap in `pt:journey/new-member-integration`, stage 3: "Whether Technical Team mentoring applies to members hired directly by a Product Team is not stated").
- The person leaves or transfers and the mentor is released (`tech:journey/departure-during-development`, stage 2).

## Rules it depends on

- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): a pairing decides nothing about employment.
- The safeguard "enough experienced mentors, and clear advancement and transfer criteria, so the Technical Team is neither a second-class team nor a permanent holding area" (Technical domain map, Talent Development; called a proposed safeguard in the operating model, `mgmt:rag/organizational-operating-model`, which is evidence and not policy). It has no catalog entry and no measure (`tech:catalog/capability/mentor-capacity-monitoring`, open questions 1 and 2).
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded, with no catalog entry; a pairing and a Mentor's availability are facts about identifiable members, and the rule's reach over them is unclear.
- No rule on mentor matching is stated in a domain map, a "Decisions from review" row or the operating model, so no policy or invariant was written. That both must accept a pairing rests on the candidate mode only.

## Used by

- `tech:journey/new-hire-onboarding-and-assessment`, stage 6, "Matching of a mentor".
- `tech:journey/developing-employee-placement`, stage 4, "Development plan and mentor".
- `tech:journey/mentor-capacity`, stage 1, "Comparison of mentor capacity with people in development".
- `tech:journey/mentor-development`, stage 3, "Entry into mentor matching".
- `tech:journey/departure-during-development`, stage 2, "Closure of the development plan and mentor release".
- `mgmt:journey/technical-team-placement`, stage 4, "Onboarding and capability assessment in the Technical Team".
- `pt:journey/new-member-integration`, stage 3, "Matching with a mentor" (with the gap named under Exceptions).

Only the first has been taken through phases 5 to 8.

## Specification

[`../specifications/mentor-matching.feature`](../specifications/mentor-matching.feature)

## Contract

[`../contracts/mentor-matching.md`](../contracts/mentor-matching.md) (draft)

## Personal data

Who is paired with whom, a Mentor's availability and the development plan a match is made from are facts about identifiable members. They are held where the work sits, in Mentoring & skill growth, and never in this repository.

## Open questions

1. What makes a mentor "experienced" and "suited" to a plan. The glossary records that what makes a mentor experienced is not defined; no source says how suitability is judged.
2. What the person in development does when no experienced mentor is available, and whether the match waits for a shortfall to be closed. `tech:catalog/capability/mentor-capacity-monitoring` leaves the measure of "enough" open.
3. Whether the Talent pathway steward approves each pairing, or the acceptance of the Mentor and the person is all that is needed. The tool design names the steward as the approving role because it is the accountable one; the mode reason names only the Mentor and the member.
4. Whether Technical Team mentoring applies to a member a Product Team hired directly (`pt:journey/new-member-integration`, stage 3 gap). No context-map row carries a request for a mentor from a Product Team; the rows to Product Teams carry "members available for selection", not mentoring.
5. Whether a pairing changes the Mentor's TMLU. A member's commitment to mentor comes from the member's TMLU (`tech:journey/mentor-development`, stage 1); whether each pairing is recorded there is not stated, and Team Management has no recorded links inside the team.
6. When a pairing ends or changes, and who releases a mentor. The other journeys that do so are candidates.
7. Whether the journey's order (plan at stage 5, mentor at stage 6) holds, given that the plan must be agreed by the Mentor role (`tech:catalog/capability/development-planning`, open question 1).
8. Role question, parked: no role exists in any graph for the person in development, so the person's acceptance cannot be tied to a role.
9. How Business Support's coaching, which comes into Mentoring & skill growth (context-map row "coaching"), relates to a Mentor's work. Not part of matching; noted because the row lands in this subdomain.
10. No outside evidence has been gathered. Whether any law bears on pairing employees for mentoring or the records of it (US federal law and the states involved, which are not listed; then Canada, federal and provincial) is not in the RAG.
