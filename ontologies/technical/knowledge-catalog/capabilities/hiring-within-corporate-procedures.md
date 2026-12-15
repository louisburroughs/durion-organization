---
id: tech:catalog/capability/hiring-within-corporate-procedures
status: accepted
steward: tech:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/hiring-within-corporate-procedures]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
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

Hiring selected members in line with corporate personnel and budget procedures. The Technical Team has already chosen the person (a separate capability, Member selection); this capability carries the hire through on the team's side: the hand-over of the selected hire to the Management Team, which employs the person.

It fills the slot [Hiring within corporate procedures (common)](../../../management/knowledge-catalog/capabilities/common-hiring-within-corporate-procedures.md) of the common shape *Hiring a team member*. There is no budget confirmation in it (decision of 5 December 2026, Management domain map, Decisions from review): the budget check is the team's own check at stage 2 of the journey, a check and not an approval, and it sits in Operating budget planning, not here.

It is the Technical Team's own-team counterpart of the Product Team's [Member selection and hiring](../../../product-team/knowledge-catalog/capabilities/member-selection-and-hiring.md). Unlike there, the graph splits the Technical Team's side in two: choosing the person is `tech:capability/member-selection`; this capability does not choose.

## Where it sits

Subdomain **Membership & hiring**, in the Technical Team's **Team Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to: Talent acquisition in the Management Team ("the corporate hiring procedures"), Recruiting partner sourcing in the Business Support Team ("sourcing of recruiting partners").

The Technical Team context map has **no row** that carries hiring procedures in, or a selected hire out, between Membership & hiring and Talent acquisition; its only Membership & hiring row is a member's resignation. See Open questions 1.

## Roles

- **Accountable:** Membership coordinator (`tech:role/membership-coordinator`).
- **Contributing:** none. The Team budget steward (`tech:role/team-budget-steward`) does not contribute to the hand-over: there is no budget confirmation (decision of 5 December 2026).
- **In `mgmt:journey/new-hire-employment`, stage 1, from the Management Team:** People and pay framework steward, accountable for New-hire intake, which receives the selected hire.

The coordinator is accountable for the hire being carried through within the procedures. The choice of person is the team's.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with a **deterministic** secondary mode; provider **in-house**. Reason given there: "Procedure and budget checks are largely rule-following paperwork AI can prepare; a role holder approves each hire before it proceeds." The "budget checks" in that reason are not a budget confirmation or approval (decision of 5 December 2026); the approval is of the hand-over only (Open questions 5).

## Starts when

The Technical Team has selected its new member by consensus and the selected hire is to be handed over for employment (`tech:journey/member-hiring`, stage 7, "Offer and employment within corporate procedures"; `mgmt:journey/new-hire-employment`, stage 1, "Receipt of the selected hire from the team").

It no longer starts at stage 2 of the journey: the confirmation of budget it carried there was removed by the decision of 5 December 2026.

## Ends when

The selected hire has been handed over to the Management Team for employment and received at New-hire intake, or the hire has not proceeded.

The outcome of `tech:journey/member-hiring`, "the selected person is employed by Durion and placed in the Technical Team as a member", is reached after this capability ends and depends on Management Team capabilities.

## Exceptions

Settled by a source:

- **Nobody has been selected.** Nothing is handed over: the Management Team takes on only a person a team has selected ([hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), point 5).
- **The team cannot reach consensus on a candidate.** The selection goes to Business Support's consensus facilitation first, then to escalation to the Management Team (Governance). The outcome only returns the matter to the team, which must then reach consensus itself; nobody is handed over on the outcome of an escalation alone (Management domain map, Decisions from review, 5 December 2026). On a hiring decision the Management Team gives input and the matter goes back to the team (The Board's escalation answers E-2 and K-03, 10 December 2026, `open-register-3/REVISIT.md`). The team never sends the matter to the board of directors itself (E-0); this supersedes open register tech-066. Settled (The Board, K-04, 10 December 2026): with no consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.
- **The budget does not cover the hire.** Not this capability: the team checks the planned hire against its own budget at stage 2, and the vacancy cannot be opened until the hire fits the existing budget, so no such hire reaches the hand-over (Management domain map, Decisions from review, 5 December 2026).
- **The offer of employment.** Not this capability: the Management Team makes the offer, in Talent acquisition, on the team's selection (Management domain map, Decisions from review, 4 December 2026; Technical Team journey map, stage 7).
- **A published condition of employment is not met.** The Management Team declines the hire at intake on that condition and on no other ground ([hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md)). What the Technical Team then does is open.
- **A graduate or developing employee placed in the Technical Team by the Management Team.** Received in Onboarding & capability assessment (context map, "new hires placed"), not here. `tech:journey/graduate-intake`, stage 1, does use this capability and records as a gap whether graduate hiring is driven by the team's own selection or by placement.

Not settled; each is an open question:

- The hire does not fit corporate personnel and budget procedures, which are not yet defined.
- The selected person withdraws, or declines the offer.

## Rules it depends on

Linked, not copied. No Technical Team rule was written for this capability.

- Management Team: [hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) ("Every team selects and hires its own members within corporate personnel and budget procedures").
- Management Team: [hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md) (worded for "each hire a team has selected"; point 7, who makes the offer).
- Management Team: [published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md).
- Management Team: [only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (the limit of what the team's side of hiring covers).

The Product Team's [the team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) and [consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) are worded for Product Teams. The Technical Team domain map states the same for this team ("Selecting and hiring the team's own members"; "Making the team's own collective decisions by consensus"), but no Technical Team catalog entry states it yet; it belongs with Member selection and Consensus decision-making, whose common versions are in the Management catalog ([Member selection (common)](../../../management/knowledge-catalog/capabilities/common-member-selection.md), [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md)). See Open questions 8.

## Used by

- `mgmt:journey/new-hire-employment`, "Employing a person a team has selected", stage 1, Receipt of the selected hire from the team.
- `tech:journey/member-hiring`, "Hiring a Technical Team member", stage 7, Offer and employment within corporate procedures. It is no longer used at stage 2 (decision of 5 December 2026: there is no budget confirmation; the journey map lists Operating budget planning and Budget planning advice there).
- `tech:journey/mentor-capacity`, stage 4, Hiring of experienced mentors (not taken through phase 5 yet).
- `tech:journey/graduate-intake`, stage 1, Hiring of the graduates within corporate procedures (not taken through phase 5 yet).

## Specification

[`../specifications/hiring-within-corporate-procedures.feature`](../specifications/hiring-within-corporate-procedures.feature)

## Contract

[`../contracts/hiring-within-corporate-procedures.md`](../contracts/hiring-within-corporate-procedures.md) (draft)

## Open questions

1. **No context-map row carries the hand-over.** Neither the Technical Team's nor the Management Team's context map has a row between the Technical Team's Membership & hiring and Talent acquisition for hiring procedures and conditions in, or the selected hire out and the employee back. The Management row "New hires and developing employees placed in the Technical Team" lands in Onboarding & capability assessment. The existing cross-domain contract (`mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires`) covers Product Teams only. The journey maps and the graph show the hand-over; the link itself is not on a map.
2. **Corporate personnel and budget procedures are not defined** (operating model, "To define"; Management policy, open questions). No scenario covers a hire that does not fit them, or who says that it does not.
3. Settled; no longer open: **the budget does not cover the hire.** The vacancy cannot be opened until the hire fits the existing budget; opening anyway, and changing the budget first so that the hire fits, were not chosen (Management domain map, Decisions from review, 5 December 2026). The check is the team's own, at stage 2, and is not part of this capability. What the team does after a result of "does not fit" is still open, with the budget check and not here.
4. Settled; no longer open: **whether the budget confirmation is a condition of the hand-over.** There is no budget confirmation, and nothing of the kind is a condition of opening the vacancy or of the hand-over (Management domain map, Decisions from review, 5 December 2026).
5. **What the coordinator's approval covers.** The graph's mode reason says "a role holder approves each hire before it proceeds". No source says what is approved. *Proposed:* that the hand-over reflects the team's selection and the published role, and never the choice of person. It does not cover the budget: no role confirms or approves the budget for a hire (decision of 5 December 2026). Whether the approval stays at all is not decided: the common version leaves it out as a Technical Team difference (common entry, difference 3).
6. **Whether the conditions of employment and the checks apply to the Technical Team's own hires** in the same way as to a Product Team's. The decision is worded for "a team"; the Management domain map parks the question (open question 8, fifth item).
7. **What the team hands over** beyond the selected person's identity and the published role, what it is told about the offer and its answer, and what it does when a hire is declined at intake or the selected person withdraws: none is recorded (New-hire intake entry, open question 4; intake contract, error behaviour).
8. **The Technical Team's own selection and consensus rules** have no catalog entry yet (see Rules it depends on). Settled; no longer open, as far as hiring goes: where a hiring decision the team cannot reach by consensus goes, and that the outcome only returns the matter to the team (decisions of 5 December 2026; see Exceptions). *Settled (The Board's escalation answers E-0, E-2 and K-04, 10 December 2026):* the Management Team's input on a hiring decision goes back to the team, and a team never sends a matter to the board of directors, so open register tech-066's answer (the matter goes to the board of directors with each member's position) no longer applies. Settled (The Board, K-04, 10 December 2026): with no consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need. The same holds for opening a vacancy: when the team cannot agree to open one and facilitation fails, the Management Team's decision is input, and the team must still agree before a vacancy is opened; L-29a (it binds) is the Management Team's own case only. In the Technical Team no role approves a drafted membership need (Team Management 15, narrowed to the Management, Business Support and Technical Teams; The Board, round 5b, 15 December 2026, G1 and G2).
9. **Sourcing.** The graph relates this capability to Business Support's Recruiting partner sourcing, and the journey records as a gap whether the Technical Team posts and sources candidates itself (`tech:journey/member-hiring`, stage 4). No context-map row links Membership & hiring to Business Support's Recruiting partner sourcing or Candidate screening support. Not specified here.
10. **Lawful hiring.** The employment rules the procedures must carry are supplied by Compliance to Talent acquisition (Management context map). No law is stated here: US federal law first, then the states involved, which are not listed; Canada differs by province. What AI may prepare in a hire under those rules has no source in the RAG.
11. **Role question, parked:** who holds the Membership coordinator role is a role question for the Management domain map's open questions.
