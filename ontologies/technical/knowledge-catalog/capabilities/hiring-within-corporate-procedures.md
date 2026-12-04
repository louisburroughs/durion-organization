---
id: tech:catalog/capability/hiring-within-corporate-procedures
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/hiring-within-corporate-procedures]
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/new-hire-intake
---

# Hiring within corporate procedures

Hiring selected members in line with corporate personnel and budget procedures. The Technical Team has already chosen the person (a separate capability, Member selection); this capability carries the hire through on the team's side: the confirmation of budget for the hire, and the hand-over of the selected hire to the Management Team, which employs the person.

It is the Technical Team's own-team counterpart of the Product Team's [Member selection and hiring](../../../product-team/knowledge-catalog/capabilities/member-selection-and-hiring.md). Unlike there, the graph splits the Technical Team's side in two: choosing the person is `tech:capability/member-selection`; this capability does not choose.

## Where it sits

Subdomain **Membership & hiring**, in the Technical Team's **Team Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to: Talent acquisition in the Management Team ("the corporate hiring procedures"), Recruiting partner sourcing in the Business Support Team ("sourcing of recruiting partners"), and the Technical Team's own Team budget & profit-share allocation ("confirmation of budget for the hire").

The Technical Team context map has **no row** that carries hiring procedures in, or a selected hire out, between Membership & hiring and Talent acquisition; its only Membership & hiring row is a member's resignation. See Open questions 1.

## Roles

All candidates from the graph; none is agreed.

- **Accountable:** Membership coordinator (`tech:role/membership-coordinator`).
- **Contributing:** Team budget steward (`tech:role/team-budget-steward`): confirmation of budget for the hire.
- **In `mgmt:journey/new-hire-employment`, stage 1, from the Management Team:** People and pay framework steward, accountable for New-hire intake, which receives the selected hire.

The coordinator is accountable for the hire being carried through within the procedures. The choice of person is the team's.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, with a **deterministic** secondary mode; provider **in-house**. Reason given there: "Procedure and budget checks are largely rule-following paperwork AI can prepare; a role holder approves each hire before it proceeds."

## Starts when

The Technical Team has identified a staffing need and the budget for the hire is to be confirmed (`tech:journey/member-hiring`, stage 2).

It is used a second time when the team has selected its new member (the same journey, stage 7, "Offer and employment within corporate procedures"; `mgmt:journey/new-hire-employment`, stage 1, "Receipt of the selected hire from the team").

## Ends when

The selected hire has been handed over to the Management Team for employment and received at New-hire intake, or the hire has not proceeded.

The outcome of `tech:journey/member-hiring`, "the selected person is employed by Durion and placed in the Technical Team as a member", is reached after this capability ends and depends on Management Team capabilities.

## Exceptions

Settled by a source:

- **Nobody has been selected.** Nothing is handed over: the Management Team takes on only a person a team has selected ([hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), point 5).
- **The offer of employment.** Not this capability: the Management Team makes the offer, in Talent acquisition, on the team's selection (Management domain map, Decisions from review, 4 December 2026; Technical Team journey map, stage 7).
- **A published condition of employment is not met.** The Management Team declines the hire at intake on that condition and on no other ground ([hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md)). What the Technical Team then does is open.
- **A graduate or developing employee placed in the Technical Team by the Management Team.** Received in Onboarding & capability assessment (context map, "new hires placed"), not here. `tech:journey/graduate-intake`, stage 1, does use this capability and records as a gap whether graduate hiring is driven by the team's own selection or by placement.

Not settled; each is an open question:

- The budget does not cover the hire.
- The hire does not fit corporate personnel and budget procedures, which are not yet defined.
- The selected person withdraws, or declines the offer.

## Rules it depends on

Linked, not copied. No Technical Team rule was written for this capability.

- Management Team: [hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) ("Every team selects and hires its own members within corporate personnel and budget procedures").
- Management Team: [hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md) (worded for "each hire a team has selected"; point 7, who makes the offer).
- Management Team: [published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md).
- Management Team: [only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (the limit of what the team's side of hiring covers).

The Product Team's [the team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) and [consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) are worded for Product Teams. The Technical Team domain map states the same for this team ("Selecting and hiring the team's own members"; "Making the team's own collective decisions by consensus"), but no Technical Team catalog entry states it yet; it belongs with Member selection and Consensus decision-making. See Open questions 8.

## Used by

- `mgmt:journey/new-hire-employment`, "Employing a person a team has selected", stage 1, Receipt of the selected hire from the team.
- `tech:journey/member-hiring`, "Hiring a Technical Team member", stage 2, Confirmation of budget for the hire, and stage 7, Offer and employment within corporate procedures.
- `tech:journey/mentor-capacity`, stage 4, Hiring of experienced mentors (not taken through phase 5 yet).
- `tech:journey/graduate-intake`, stage 1, Hiring of the graduates within corporate procedures (not taken through phase 5 yet).

## Specification

[`../specifications/hiring-within-corporate-procedures.feature`](../specifications/hiring-within-corporate-procedures.feature)

## Contract

[`../contracts/hiring-within-corporate-procedures.md`](../contracts/hiring-within-corporate-procedures.md) (draft)

## Open questions

1. **No context-map row carries the hand-over.** Neither the Technical Team's nor the Management Team's context map has a row between the Technical Team's Membership & hiring and Talent acquisition for hiring procedures and conditions in, or the selected hire out and the employee back. The Management row "New hires and developing employees placed in the Technical Team" lands in Onboarding & capability assessment. The existing cross-domain contract (`mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires`) covers Product Teams only. The journey maps and the graph show the hand-over; the link itself is not on a map.
2. **Corporate personnel and budget procedures are not defined** (operating model, "To define"; Management policy, open questions). No scenario covers a hire that does not fit them, or who says that it does not.
3. **The budget does not cover the hire.** No source says whether the hire stops, is deferred or goes to a funding request, or who decides.
4. **Whether the budget confirmation is a condition of the hand-over.** The journey puts it at stage 2, before the position is opened. No source says the hire cannot proceed without it; the contract treats it as a precondition of the hand-over, *Proposed:*.
5. **What the coordinator's approval covers.** The graph's mode reason says "a role holder approves each hire before it proceeds". No source says what is approved. *Proposed:* that the hand-over reflects the team's selection, the published role and the confirmed budget, and never the choice of person.
6. **Whether the conditions of employment and the checks apply to the Technical Team's own hires** in the same way as to a Product Team's. The decision is worded for "a team"; the Management domain map parks the question (open question 8, fifth item).
7. **What the team hands over** beyond the selected person's identity and the published role, what it is told about the offer and its answer, and what it does when a hire is declined at intake or the selected person withdraws: none is recorded (New-hire intake entry, open question 4; intake contract, error behaviour).
8. **The Technical Team's own selection and consensus rules** have no catalog entry yet (see Rules it depends on).
9. **Sourcing.** The graph relates this capability to Business Support's Recruiting partner sourcing, and the journey records as a gap whether the Technical Team posts and sources candidates itself (`tech:journey/member-hiring`, stage 4). No context-map row links Membership & hiring to Business Support's Recruiting partner sourcing or Candidate screening support. Not specified here.
10. **Lawful hiring.** The employment rules the procedures must carry are supplied by Compliance to Talent acquisition (Management context map). No law is stated here: US federal law first, then the states involved, which are not listed; Canada differs by province. What AI may prepare in a hire under those rules has no source in the RAG.
11. **Role question, parked:** who holds the Membership coordinator and Team budget steward roles is a role question for the Management domain map's open questions.
