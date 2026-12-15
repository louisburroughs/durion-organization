---
id: mgmt:catalog/capability/member-resignation-intake
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/member-resignation-intake]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management, Membership & hiring; Decisions from review, "Where is a team member's resignation handled?" and "Who owns employment termination?"; Open question 7)
  - ontologies/management/domain-models/context-map.md (Membership & hiring to Employment & separation, "A Management Team member's resignation")
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/capability/offboarding
  - mgmt:catalog/contract/offboarding
  - mgmt:catalog/specification/offboarding
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 1)
---

# Member resignation intake

Receiving a Management Team member's resignation and passing it to Employment & separation, where the employment side is handled.

The capability rests on the domain map (graph `basis: map`): the Membership & hiring row reads "Also the team's side of a member's resignation, before it passes to Employment & separation."

## Where it sits

Membership & hiring subdomain, Team Management domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Employment & separation in Human Resources ("destination of the resignation from the team; handling of the employment side") and to Responsibilities & TMLUs in the same domain ("reallocation of the resigning member's responsibilities"). The first crosses a domain boundary and has a context-map row: "Membership & hiring | Employment & separation | A Management Team member's resignation | A resignation starts in the team and the employment side sits in Employment & separation".

## Roles

- Accountable: Management Team membership steward (`mgmt:role/management-membership-steward`).
- Contributing: Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`), "Reallocation of the resigning member's responsibilities".
- On the receiving side: Employment and separation officer (`mgmt:role/employment-and-separation-officer`), in Offboarding (`mgmt:journey/voluntary-separation`, stage 2).
- "Who in a team takes a member's resignation" is a parked role question (Management domain map, open question 7; `mgmt:journey/voluntary-separation`, stage 1, gap).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: human-only, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: "A resignation is a confidential conversation between people; only the hand-off to Employment & separation is routine."

## Starts when

A Management Team member tells the team that the member is resigning (`mgmt:journey/voluntary-separation`, trigger: "A member tells their team they are resigning or retiring"; `mgmt:journey/mgmt-member-departure-handover`, stage 1). A retirement follows the resignation route and is received here in the same way (steward survey decision, Human Resources 2).

## Ends when

The resignation has been passed to Employment & separation for the employment side, and the team's side stays with the team (Decisions from review, "Where is a team member's resignation handled?"): the reallocation of the member's responsibilities goes on in Responsibilities & TMLUs ([Member departure handover](member-departure-handover.md)).

Outside this capability: everything of the employment side (the close-out, final pay and benefits, the recovery of devices and the removal of access, exit feedback, the employment record), which is handled from [Offboarding](offboarding.md) on; the handover of the member's responsibilities; deciding whether the gap needs a new member (Membership needs assessment).

## Exceptions

Settled by the sources:

- **A resignation is the member's own act** ([only the Management Team ends employment](../invariants/only-management-ends-employment.md)). A team's removal of a member is not a resignation and does not end employment; nothing is passed on as a resignation on a removal.
- **The intake ends nothing.** The employment side sits in Employment & separation; the intake ends, settles and changes nothing of the member's employment.
- **A departure other than a resignation does not start here.** The team learns of it from Employment & separation, "and that notice has no capability in this domain" (`mgmt:journey/mgmt-member-departure-handover`, stage 1, gap). A retirement is not such a departure: it follows the resignation route (steward survey decision, Human Resources 2).
- **A C-suite member's resignation starts here too.** Every resignation, a C-suite member's included, starts in the member's own team in Membership & hiring (cover and reallocation) and passes to Employment & separation. For the CEO and CTO founder roles, Governance also takes it to the board, which sets the C-level roles (steward survey decision, Human Resources 2, as amended in review). Taking it to the board is Governance's, not this capability's. A founder is not hired: the board then chooses and appoints the successor (Governance), and the Management Team's hiring journey assists (Board answer 1, open register mgmt2-011; second open register, Confirmation 1, 10 December 2026: the team states the need, describes the role, and screens and proposes candidates, giving its view by consensus).

Not settled; each is an open question:

- The member withdraws the resignation, before or after it has been passed on.
- The resigning member holds the role that takes resignations.
- How a founder-role resignation reaches Governance (from the team or from Employment & separation) is not stated in the decision.
- The member says they will resign and gives no date, or asks that the team is not yet told.

## Rules it depends on

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, invariant, draft): "A resignation is the member's own act: it starts in the member's team and passes to Employment & separation for the employment side."
- Management domain map, Decisions from review: "Where is a team member's resignation handled? It starts in the member's own team, in Membership & hiring, and passes to Employment & separation for the employment side." No catalog policy states this decision on its own; see open question 9.
- "Personal data stays inside this domain" (Management domain map, Human Resources): recorded for Human Resources, with no catalog entry. A resignation is personal data that starts outside that domain, in the team; how far the statement reaches is open (new-hire intake entry, open question 5).

## Used by

- `mgmt:journey/voluntary-separation`, "Closing out a resignation or retirement", stage 1, Receipt of the resignation in the team.
- `mgmt:journey/mgmt-member-departure-handover`, "Handing over a departing Management Team member's responsibilities", stage 1, Receipt of the resignation, and stage 2, Passing of the employment side to Employment & separation.

## Specification

[`../specifications/member-resignation-intake.feature`](../specifications/member-resignation-intake.feature)

## Contract

[`../contracts/member-resignation-intake.md`](../contracts/member-resignation-intake.md) (draft). The hand-over to Employment & separation is in the cross-domain contract [`membership-hiring-to-employment-separation-management-team-members-resignation`](../contracts/membership-hiring-to-employment-separation-management-team-members-resignation.md) (draft).

## Personal data

That a member has resigned, and anything the member says with it, are personal data. The resignation is held in Membership & hiring in the team's own records and, once passed on, in Employment & separation. None is stored in this repository. What goes to Responsibilities & TMLUs is only that the member is leaving and that the member's responsibilities need reallocating.

## Open questions

1. **What a resignation holds** when it is passed on: beyond the fact that the member has resigned, whether an intended last day or the member's reasons are taken in or passed on is not recorded (the offboarding contract has the same gap: "Open: which further facts").
2. *Settled (steward survey decision, Human Resources 2):* a retirement follows the resignation route and is received here. The graph description still names a resignation only.
3. **A withdrawn resignation**, before or after it has been passed on. The Technical Team's contract records the same gap.
4. **Any time within which a resignation is passed on.** None is recorded.
5. **Who takes the resignation** (parked role question, Management domain map, open question 7), and who takes it when the resigning member holds that role.
6. *Settled (steward survey decision, Human Resources 2, as amended in review):* a C-suite member's resignation is received in the team in the same way and passes to Employment & separation; for the CEO and CTO founder roles, Governance also takes it to the board. Open: how it reaches Governance.
7. **What Employment & separation tells the team afterwards** (for instance when the employment ends). No row carries anything back.
8. **When the rest of the team is told**, and by whom: the member, or the role that took the resignation. Not recorded.
9. **Whether the resignation decision should be a catalog policy of its own.** Four teams' capabilities rest on the same Decisions from review row; no policy states it. Not written here: where one rule for four teams would be stated is for the steward.
10. **The secondary mode.** The graph gives deterministic as a secondary mode for the hand-off; no rule for an automatic hand-off is recorded.
11. **Law.** Nothing on notice of resignation, on a withdrawn resignation or on what an employer may ask a resigning employee is in the RAG: US federal law and the states involved first, which are not listed; then Canada, federally and by province. No legal point is stated here.
