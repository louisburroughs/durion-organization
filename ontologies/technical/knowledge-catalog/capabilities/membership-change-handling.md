---
id: tech:catalog/capability/membership-change-handling
status: accepted
steward: tech:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/membership-change-handling]
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/contract/technical-team-member-selection
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 4)
---

# Membership change handling

Receiving a member's resignation and passing it to Employment & separation, and adjusting the Technical Team's membership when a member leaves or is selected by another team.

It is the team's side only. The employment side of a resignation, and the role, pay, profit-share eligibility, employment record and access of a member who moves to another team, are handled outside the Technical Team.

## Where it sits

Subdomain **Membership & hiring**, in the Technical Team's **Team Management** domain ("Also the team's side of a member's resignation, before it passes to Employment & separation", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Advancement & transfer pathways, Technical Team, Talent Development: "source of transfer outcomes".
- Employment & separation, Management Team: "destination of the resignation from the team; handling of the employment side".

The context maps carry one of the two: "Membership & hiring | A team member's resignation, passed on for the employment side | Out to the team" (Technical context map, Management Team; mirrored in the Management context map as "Technical Team | Employment & separation | ... | Into the Management Team"). No row links Membership & hiring with Advancement & transfer pathways: the Technical context map says the five Team Management subdomains have no recorded links inside the team (Open questions 1).

## Roles

- **Accountable:** Membership coordinator (`tech:role/membership-coordinator`).
- **Contributing:** TMLU steward (`tech:role/tmlu-steward`): "Reallocation of a departing member's responsibilities". Talent pathway steward (`tech:role/talent-pathway-steward`): "Transfer outcomes from the advancement and transfer pathways".
- **In `mgmt:journey/employee-transfer-between-teams`, stage 1:** Talent pathway steward, the Product Team's Membership coordinator (`pt:role/membership-coordinator`) and the Technical Team's Membership coordinator.
- **On the other side of the resignation:** Employment and separation officer (`mgmt:role/employment-and-separation-officer`; `tech:journey/member-resignation`, stage 2).

The member who resigns or moves is a Technical Team member; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with a **deterministic** secondary mode; provider **in-house**. Reason given there: "Receiving a resignation is a conversation between people; the hand-off to Employment & separation and membership updates can follow rules."

So a person holding the Membership coordinator role receives the resignation; AI may help prepare what is passed on and the membership update, and does neither with no person present. Which rules the hand-off and the update "can follow" is not recorded (Open questions 4).

## Starts when

One of, from the journeys that use it:

- A Technical Team member resigns (`tech:journey/member-resignation`, trigger; `mgmt:journey/voluntary-separation`, stage 1, "Receipt of the resignation in the team").
- A Product Team or the Business Support Team selects a Technical Team member who was made available for transfer (`tech:journey/membership-adjustment-after-transfer`, trigger), and two teams so agree that the member moves (`mgmt:journey/employee-transfer-between-teams`, trigger and stage 1, "Receipt of the agreed move").
- A member in development resigns or their employment ends (`tech:journey/departure-during-development`, stage 1, "Notice of the departure").

## Ends when

- For a resignation: it has passed to Employment & separation, and the team's membership is updated (`tech:journey/member-resignation`, outcome).
- For a member selected by another team: the member has left the Technical Team's membership (`tech:journey/membership-adjustment-after-transfer`, outcome).

Reallocating the member's responsibilities, closing the member's TMLU record, replanning the team's work and staffing, the hand-over to the receiving team and the report of the transfer outcome are other capabilities (Responsibility allocation, Responsibility cover planning, TMLU record keeping, Team work planning, Staffing needs planning, Member transfer handover, Advancement and transfer reporting). For a transfer, the membership is adjusted only once the hand-over has been made: membership adjustment requires the hand-over, and a hand-over that stopped leaves the member a member (Technical decisions from the steward survey, Team Management 6).

## Exceptions

Settled by a source:

- **The employment side of a resignation.** Not this capability: a resignation "starts in the member's own team, in Membership & hiring, and passes to Employment & separation for the employment side" (Technical and Management domain maps, Decisions from review, "Where is a team member's resignation handled?"). The team ends nobody's employment ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).
- **A member made available and not selected.** The membership does not change: being ready or available is not a transfer and decides none ([A transfer needs selection by the receiving team](../policies/transfer-needs-selection-by-the-receiving-team.md)).
- **Role, pay, profit-share eligibility, the employment record and access of a member who moves.** Not this capability: they are stages 2 to 5 of `mgmt:journey/employee-transfer-between-teams`, in the Management Team and Business Support.
- **The transfer outcome to the Management Team.** It goes from Advancement & transfer pathways to Talent retention (Technical context map, "advancement & transfer outcomes"), not from here. Advancement outcome intake receives every agreed move, with the member's agreement and any withdrawal (Management decisions from the steward survey, Human Resources 10).
- **The member's agreement and a withdrawal.** The member must agree to a move, and a move may be withdrawn before it takes effect; the membership is adjusted only for an agreed move that has not been withdrawn (Human Resources 10).
- **The TMLU on transfer out.** It ends and its record stays closed in the team; closing it sits in TMLU record keeping (Talent Development 4).

Not settled; each is an open question:

- A member withdraws a resignation after it has passed to Employment & separation.
- A member leaves the team other than by resignation or selection (termination, retirement, death, the end of a placement): the description says "when a member leaves", and no source says how the team learns of it.
- How the move date is agreed, and whether the Technical Team can delay a selected member's move (`tech:journey/membership-adjustment-after-transfer`, stage 2, "Agreement of the move date and handover").
- A person coming into the Technical Team from another team (a member exchange, or a move back): the description covers leaving only.

## Rules it depends on

- [`mgmt:catalog/invariant/only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md): the team passes a resignation on and ends no employment.
- [`tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`](../policies/transfer-needs-selection-by-the-receiving-team.md): membership is adjusted for a transfer only on a receiving team's selection.

Recorded decision with no catalog entry, cited directly: "Where is a team member's resignation handled?" (Technical, Management, Business Support and Product Team domain maps, Decisions from review). Whether it becomes a policy, and in which team's catalog, is parked (Open questions 9).

## Used by

- `mgmt:journey/employee-transfer-between-teams`, "Moving an employee between teams", stage 1, Receipt of the agreed move. The stage carries a gap: "No HR capability receives a transfer explicitly; it falls between New-hire intake and Advancement outcome intake."
- `mgmt:journey/voluntary-separation`, stage 1; `tech:journey/member-resignation`, stages 1 and 2; `tech:journey/membership-adjustment-after-transfer`, stage 2; `tech:journey/transfer-to-product-team` and `tech:journey/transfer-to-business-support`, stage 4; `tech:journey/departure-during-development`, stage 1 (none of these taken through phase 5 yet; this entry was written for the first journey and covers the resignation side as far as the recorded decisions settle it).

## Specification

[`../specifications/membership-change-handling.feature`](../specifications/membership-change-handling.feature)

## Contract

[`../contracts/membership-change-handling.md`](../contracts/membership-change-handling.md) (draft). The resignation's crossing to the Management Team: [`../contracts/membership-hiring-to-employment-separation-team-members-resignation.md`](../contracts/membership-hiring-to-employment-separation-team-members-resignation.md) (draft).

## Personal data

That a member has resigned, that a member has been selected by another team, and who the team's members are, are facts about members. They are held in Membership & hiring (the team's own records) and, once a resignation is passed on, in Employment & separation; none is stored in this repository. What a resignation passed on must hold is not recorded; the reason for a resignation is not named by any source as something the team takes in or passes on (Open questions 5).

## Open questions

1. **No context-map row carries what crosses between Team Management and Talent Development.** Notice of a receiving team's selection reaches Membership & hiring through Advancement & transfer pathways (graph relation "source of transfer outcomes"; `tech:capability/member-transfer-handover` relation "adjustment of the Technical Team's membership after the move"), and the adjusted membership goes back for reporting (`tech:journey/membership-adjustment-after-transfer`, "Hands to"). Both rest on the graph and the journeys only.
2. **What this capability does in stage 1 of `mgmt:journey/employee-transfer-between-teams`.** Settled in part (Human Resources 10): Advancement outcome intake receives every agreed move, and for the Technical Team that report comes from Advancement and transfer reporting, so this capability only adjusts the team's own membership. Whether the journey's stage 1 should keep this capability is for the graph.
3. **How the move date is agreed, by whom, and whether the Technical Team can delay or decline the move of a selected member.** The policy says the receiving team's selection decides a transfer; nothing says when it takes effect in the membership.
4. **Which rules the hand-off and the membership update follow** (the graph's deterministic secondary mode): none is recorded, including any time within which a resignation is passed on.
5. **What a resignation passed on holds**, and whether the member's reason is ever taken in. Not recorded.
6. **A withdrawn resignation**, and a departure other than by resignation or selection: the handling and the route of the notice to the team are not recorded.
7. **A person coming into the team** from another team, including the other half of a member exchange (`pt:capability/member-exchange`, same stage of the journey): whether this capability adjusts the membership for an arrival is not recorded.
8. **Where the team's membership is recorded.** "Adjusting the team's membership" supposes a record of who the members are; no source names it. A tool design elsewhere proposes a team register Durion builds, not decided.
9. **Whether the resignation decision becomes a catalog policy**, and in which team's catalog (it is recorded for every team).
10. **Whether releasing a member to another team, or the move date, is a consensus decision of the Technical Team.** Not recorded. `mgmt:journey/technical-team-placement` carries the matching gap for people placed.
11. **Law on resignation and internal transfer:** none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source on notice of resignation, final pay, or what an employer records when an employee changes team.
12. **Role question, parked:** who holds the Membership coordinator role, and who in a team takes a resignation (`mgmt:journey/voluntary-separation`, stage 1, gap), are role questions for the Management domain map's open questions.
