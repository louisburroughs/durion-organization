---
id: bss:catalog/capability/new-member-onboarding
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/new-member-onboarding]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Team Management; Decisions from review, "Who keeps TMLU records?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 16)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
---

# New member onboarding

Bringing a new member into the team's ways of working and first responsibilities. In the journey *Employing a person a team has selected* it is where the Business Support Team receives, as an employee, the person it selected for itself.

## Where it sits

Subdomain **Membership & hiring**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to Responsibilities & TMLUs in the same domain ("negotiation of the first TMLU"). It records no relation to another domain or team.

## Roles

- **Accountable:** Business Support membership coordinator (`bss:role/bss-membership-coordinator`).
- **Contributing:** Business Support TMLU record keeper (`bss:role/bss-tmlu-record-keeper`): "Recording of the new member's first TMLU".
- **In `bss:journey/new-member-onboarding`, stage 2, from other domains of the team:** People-practice trainer and Self-management coach.
- **In `mgmt:journey/new-hire-employment`, stage 9:** the People and pay framework steward (Management Team) hands the employee back.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can supply materials and answer questions, but joining a team's ways of working depends on contact with its members."

## Starts when

A new member joins the Business Support Team (`bss:journey/new-member-onboarding`, trigger). In `mgmt:journey/new-hire-employment` (stage 9) that is when New-hire intake hands the new employee back to the team (`mgmt:catalog/contract/new-hire-intake`, guarantee 6) and [Hiring under corporate procedures](hiring-under-corporate-procedures.md) places the person in the team. A member may also arrive by transfer from the Technical Team (`tech:journey/transfer-to-business-support`, stage 6).

## Ends when

The new member has been introduced to the team's ways of working (`bss:journey/new-member-onboarding`, stage 2) and has been passed to Responsibilities & TMLUs for the allocation of first responsibilities and the negotiation of the first TMLU (stages 4 and 5, after the identification of the needs the member's TMLU must cover at stage 3; open register 2, bss2-001). There, in this order, the team allocates the first responsibilities by consensus, then negotiates and agrees the first TMLU by consensus, then records it; the same holds for a member who arrives by transfer (steward survey, Team Management 5, 7 December 2026).

The onboarding journey as a whole ends when "the member holds agreed first responsibilities under a recorded first TMLU and has the access and equipment to work". Access and equipment are set up in the Management Team and in Identity & access management; responsibilities are allocated and the TMLU negotiated and recorded in Responsibilities & TMLUs. None of that is done here. Who judges that onboarding has ended is open.

## Exceptions

Settled by the sources:

- **Onboarding does not allocate responsibilities and does not negotiate or record the TMLU.** Those sit in Responsibilities & TMLUs ("Allocating responsibilities and negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records", domain map). Onboarding handles the first TMLU only as a fact about it (that its negotiation is due), never its content.
- **Onboarding does not employ, pay or equip the person.** The employee record, payroll, benefits and devices sit in the Management Team and access in Identity & access management (`mgmt:journey/new-hire-employment`, stages 6 to 8).
- **Coaching on request only.** Team coaching is not built into every new member's introduction; it is offered when the member or the team asks. Business Support may coach its own team, and facilitate its TMLUs, by a Coaching & Advice member not party to the matter (steward survey, Team Management 16, 7 December 2026).

Not settled; each is an open question:

- The new member is handed to the team before devices, accounts and access are ready.
- The person leaves, or the employment does not hold, after onboarding has started.
- What is handed to the team with a member who arrives by transfer.

## Rules it depends on

No new rule is written for this capability. It depends on:

- The decision "Who keeps TMLU records?": "Each team keeps its own. The Management Team holds the original copy for cases that lead to termination" (Business Support domain map, Decisions from review), and "The same TMLU framework applies to every team" (domain map, Team Management). The Product Team's catalog entry for its side is [the team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (draft), linked for comparison; no entry states the rule for the Business Support Team yet (parked).
- [Hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md) (Management Team, draft): what was tested before the hand-back is the Management Team's; onboarding tests nothing.
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): the team cannot end the employment of the member it onboards.
- [People-practice materials follow Management frameworks](../policies/people-practice-materials-follow-management-frameworks.md) (Business Support Team, draft): for the onboarding materials the team may use.
- The TMLU procedures sit in Governance (Management Team); no catalog entry exists for them yet.

## Used by

- `mgmt:journey/new-hire-employment`, "Employing a person a team has selected", stage 9, Handover to the team for onboarding.
- `bss:journey/new-member-onboarding`, "Onboarding a new Business Support Team member", stage 2, Introduction to the team's ways of working.
- Not taken through phase 5 yet: `bss:journey/new-member-method-introduction` (stage 1), `tech:journey/transfer-to-business-support` (stage 6).

## Specification

[`../specifications/new-member-onboarding.feature`](../specifications/new-member-onboarding.feature)

## Contract

[`../contracts/new-member-onboarding.md`](../contracts/new-member-onboarding.md) (draft)

## Personal data

Who the new member is and what they have been introduced to are the team's own records, held in Membership & hiring. The employee record is held in Human Resources (Management Team). The content of a member's TMLU is held in Responsibilities & TMLUs, in the team's own records. None of these is stored in this repository.

## Open questions

1. **What the team receives at the hand-back.** The intake contract names only "that the person is employed by Durion and is a member of the team".
2. **When a person counts as a member of the team** (signature, start date, first day, hand-back) is open in the New-hire intake entry (open question 7). This entry treats the hand-back as the start, as the employment journey orders it.
3. **What onboarding must cover and who judges that it has ended.** No source defines "the team's ways of working" for this purpose or sets a time limit.
4. **Devices, accounts and access.** How the team learns that they are ready, and what onboarding does when they are not, is not recorded; no context-map row joins Membership & hiring to Workplace technology & support or to Identity & access management.
5. **Onboarding materials and team coaching for the team's own members.** `bss:journey/new-member-onboarding` (stage 2) uses Onboarding and feedback training and materials and Team coaching. The team's own training request has its row (Membership & hiring to People-practice training & materials; open register 3, bss3-028). Settled for coaching: the Business Support Team may use its own coaching, on request, from a member not party to the matter, and coaching is not built into every introduction (steward survey, Team Management 16, 7 December 2026). Still open: the context-map row inside Business Support for team coaching of its own members.
6. **A member arriving by transfer.** `tech:journey/transfer-to-business-support` uses this capability; what the Technical Team hands over, and through which link, is not recorded here.
7. **Introduction to the shared marketing and analytics methods.** `bss:journey/new-member-method-introduction` notes the gap: how a team's onboarding asks for that introduction is not set out.
8. **Role question, parked:** who holds the Business Support membership coordinator role is a role question for the Management domain map's open questions.
