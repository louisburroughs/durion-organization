---
id: pt:catalog/capability/new-member-onboarding
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/new-member-onboarding]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 10)
---

# New member onboarding

Bringing a new or successor member into the team and preparing them to build, operate and support its product. In the journey *Employing a person a team has selected* it is where the team receives back, as an employee, the person it selected.

## Where it sits

Subdomain **Membership & hiring**, in the Product Team's **Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to four other subdomains: Responsibilities & TMLUs (Product Team; negotiation of the new member's first commitments), Product succession & continuity (Product Team; reliance on successors being brought up to speed), People-practice training & materials (Business Support Team; source of onboarding materials and training) and Workplace technology & support (Management Team; set-up of the joiner's devices and accounts).

## Roles

- **Accountable:** Membership coordinator (`pt:role/membership-coordinator`).
- **Contributing:** TMLU steward (scheduling of the new member's first TMLU negotiation); Continuity steward (bringing of successor members up to speed on single-holder responsibilities).
- **In the employment journey, stage 9:** the People and pay framework steward (Management Team) hands the employee back; the Membership coordinator receives the employee for the team.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with secondary mode **AI-autonomous**; provider **in-house**. Reason given there: "AI can deliver product and process learning on demand, but joining a team and earning its trust takes members' time."

## Starts when

A person joins the team (`pt:journey/new-member-integration`, trigger). In `mgmt:journey/new-hire-employment` (stage 9) it starts when New-hire intake hands the new employee back to the team that selected them (`mgmt:catalog/contract/new-hire-intake`, guarantee 6).

## Ends when

The new member has been introduced to the team, its product and its ways of working (`pt:journey/new-member-integration`, stage 2) and has been passed to Responsibilities & TMLUs to negotiate their first commitments (context map, "new members": "New members negotiate their commitments").

The integration journey as a whole ends when "the member has working access, agreed first commitments and enough knowledge of the product to carry them". Working access is set up in the Management Team and Business Support; first commitments are agreed in TMLU negotiation; neither is done here. What "enough knowledge" means, and who judges it, is open.

## Exceptions

None of these is settled by a recorded decision; each is an open question.

- The new member is handed back before devices and accounts are set up (employment journey, stage 8; integration journey, stage 1).
- The person leaves, or the employment does not hold (for example eligibility cannot be verified after the agreement; employment journey, stage 5 gap), after onboarding has started.
- A member who arrives by transfer from the Technical Team, by exchange or through a team rebuild: the capability is used there too (journey maps), but what is handed to the team in each case is not recorded.

Settled by the sources:

- **Onboarding does not set, negotiate or record the member's commitments.** The first commitments are negotiated in TMLU negotiation and the allocation is agreed in Responsibility allocation (both in Responsibilities & TMLUs); the TMLU is kept in the team's own records ([the team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md)).
- **Onboarding does not employ the person and does not test them.** Employment, and the approval against published conditions of employment, sit with the Management Team; the team receives an employee ([the team selects its own members](../policies/team-selects-its-own-members.md), point 5).

## Rules it depends on

- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft).
- [The team selects its own members](../policies/team-selects-its-own-members.md) (Product Team, draft): the person onboarded is the one the team selected.
- [Hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md) (Management Team, draft): what was tested before the hand-back, and that the team is not told the findings of a check.
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): the team cannot end the employment of the member it onboards.
- [People-practice materials follow Management frameworks](../../../business-support/knowledge-catalog/policies/people-practice-materials-follow-management-frameworks.md) (Business Support Team, draft): for the onboarding materials the team may use.

## Used by

- `mgmt:journey/new-hire-employment`, "Employing a person a team has selected", stage 9, Handover to the team for onboarding.
- `pt:journey/new-member-integration`, "Integrating a new or successor member", stage 2, Introduction to the team, its product and its ways of working.
- Other journeys in the graph, not taken through phase 5 yet: `pt:journey/member-exchange` (stage 3), `pt:journey/team-rebuild` (2), `mgmt:journey/product-team-rebuild` (4), `tech:journey/transfer-to-product-team` (6), `bss:journey/person-access-lifecycle` (2), `bss:journey/new-member-method-introduction` (1), `bss:journey/onboarding-feedback-training` (5).

## Specification

[`../specifications/new-member-onboarding.feature`](../specifications/new-member-onboarding.feature)

## Contract

[`../contracts/new-member-onboarding.md`](../contracts/new-member-onboarding.md) (draft)

## Personal data

Who the new member is, what they have been introduced to and when they joined are the team's own records, held in Membership & hiring. The employee record is held in Human Resources (Management Team). The content of any member's TMLU is held in Responsibilities & TMLUs. None of these is stored in this repository.

## Open questions

1. **What the team receives at the hand-back.** The intake contract names only "that the person is employed by Durion and is a member of the team". Whether the team is also told the start date, the published role, the work location or that devices and accounts are ready is not recorded.
2. **When a person counts as a member of the team** (signature, start date, first day, hand-back): open in the intake entry (open question 7). This entry treats the hand-back as the start, as the employment journey orders it.
3. **What "enough knowledge of the product" means and who judges that onboarding has ended.** No source says; no time limit is recorded.
4. **Devices and accounts.** The graph relates onboarding to Workplace technology & support, but no context-map row joins Membership & hiring to it; how the team learns that the member's working access is ready, and what onboarding does when it is not, is not recorded.
5. **Onboarding training and materials.** The context-map row "people-practice training" carries them, and the Business Support cross-domain contract covers hiring and interviewing only for now. Whether onboarding training is on request, as hiring training is, is not yet written there.
6. **Successor members.** The Continuity steward contributes, but no context-map row joins Membership & hiring to Product succession & continuity, and how a single-holder responsibility reaches onboarding is not recorded.
7. Settled: **mentoring.** Technical Team mentor matching serves a member the Product Team hired directly only on the team's request, as a service, not as a stage of the integration journey (Technical steward survey, Talent Development 10, agreed by `pt-management` in the survey knock-on pass, 7 December 2026). The journey's stage 3 and the context-map row are for the graph steward and the cartographer.
8. **AI-autonomous learning.** The secondary mode would have AI deliver product and process learning on demand. What it may read, and whether it keeps any record about the member, is undecided.
9. **Role question, parked:** who holds the Membership coordinator role is a role question for the Management domain map's open questions.
