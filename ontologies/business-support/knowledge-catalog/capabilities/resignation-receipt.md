---
id: bss:catalog/capability/resignation-receipt
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/resignation-receipt]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/offboarding
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 8)
---

# Resignation receipt

Receiving a member's resignation on behalf of the team and passing it to Employment & separation.

It is the Business Support Team's side only. The employment side of a resignation (the ending of the employment, final pay, benefits, equipment and access) is handled outside the team.

## Where it sits

Subdomain **Membership & hiring**, in the Business Support Team's **Team Management** domain ("Also the team's side of a member's resignation, before it passes to Employment & separation", Business Support domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Employment & separation, Management Team: "destination of the resignation from the team; handling of the employment side".
- Responsibilities & TMLUs, Business Support Team, same domain: "reallocation of the departing member's responsibilities".

The context maps carry the first: "Membership & hiring | A team member's resignation, passed on for the employment side | Out to the team" (Business Support context map, Management Team; mirrored in the Management context map as "Business Support Team | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team"). The second stays inside the Team Management domain, whose subdomains may share a model; the Business Support context map records no link for it (Open questions 6).

## Roles

- **Accountable:** Business Support membership coordinator (`bss:role/bss-membership-coordinator`).
- **Contributing:** Business Support TMLU record keeper (`bss:role/bss-tmlu-record-keeper`): "Tracking of the reallocation of the departing member's responsibilities".
- **On the other side of the resignation:** Employment and separation officer (`mgmt:role/employment-and-separation-officer`; `bss:journey/member-resignation`, stage 2; `mgmt:journey/voluntary-separation`, stage 2).

The member who resigns is a Business Support Team member; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, with a **deterministic** secondary mode; provider **in-house**. Reason given there: "A member receives a colleague's resignation in confidence; passing it on to Employment & separation is a fixed step."

So a person holding the Business Support membership coordinator role receives the resignation, and no AI agent takes part. Passing it on is a fixed step, but no rule for it (what is passed, within what time) is recorded (Open questions 2 and 3). What "in confidence" covers is not recorded either (Open questions 4).

## Starts when

A Business Support Team member tells the team that the member is resigning (`bss:journey/member-resignation`, trigger; `mgmt:journey/voluntary-separation`, trigger and stage 1, "Receipt of the resignation in the team").

## Ends when

The resignation has passed to Employment & separation (`bss:journey/member-resignation`, outcome, first part; stage 2, "Passing of the resignation to Employment & separation").

Reallocating the member's responsibilities and handing over work in progress, closing the member's TMLU record, closing access and returning equipment, and deciding whether to refill the place are other capabilities (Member departure handover, Responsibility allocation, Team work planning, TMLU record keeping, Access revocation, Joiner and leaver setup in the Management Team, Staffing needs identification; `bss:journey/member-resignation`, stages 3 to 6).

## Exceptions

Settled by a source:

- **The employment side of a resignation.** Not this capability: a resignation "starts in the member's own team, in Membership & hiring, and passes to Employment & separation for the employment side" (Business Support and Management domain maps, Decisions from review, "Where is a team member's resignation handled?"). The team ends nobody's employment ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).
- **A person who is not a member of the Business Support Team.** Not received here: a resignation starts in the member's own team (same decision).
- **A departure that is not the member's own resignation** (termination, transfer, another separation). Not this capability: the team's side is `bss:journey/member-departure-other-separation`, which does not use it.
- **The team keeps its membership; access waits for the handover.** The team records a member's membership change in Membership & hiring, and reallocates the member's responsibilities by consensus (Member departure handover); access revocation, which joiner and leaver setup in the Management Team triggers, comes after the team's handover (steward survey, Data Management & Security 8, 7 December 2026). Which capability of Membership & hiring records the membership change is not named in the graph.

Not settled; each is an open question:

- A member withdraws a resignation after it has passed to Employment & separation.
- A member retires: `mgmt:journey/voluntary-separation` is triggered by "resigning or retiring", and the capability's description names a resignation only.
- The member who resigns holds the Business Support membership coordinator role, or nobody holds it.

## Rules it depends on

- [`mgmt:catalog/invariant/only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): the team passes a resignation on and ends no employment.

Recorded decision with no catalog entry, cited directly: "Where is a team member's resignation handled?" (Business Support, Management, Technical and Product Team domain maps, Decisions from review). Whether it becomes a policy, and in which team's catalog, is parked (Open questions 8).

## Used by

- `mgmt:journey/voluntary-separation`, "Closing out a resignation or retirement", stage 1, Receipt of the resignation in the team. The stage carries a gap: "Who in a team takes a resignation is a parked role question (open question 7)."
- `bss:journey/member-resignation`, "Handling a member's resignation", stages 1 (Receipt of the resignation) and 2 (Passing of the resignation to Employment & separation); not taken through phase 5 yet.

## Specification

[`../specifications/resignation-receipt.feature`](../specifications/resignation-receipt.feature)

## Contract

[`../contracts/resignation-receipt.md`](../contracts/resignation-receipt.md) (draft). The resignation's crossing to the Management Team: [`../contracts/membership-hiring-to-employment-separation-team-members-resignation.md`](../contracts/membership-hiring-to-employment-separation-team-members-resignation.md) (draft).

## Personal data

That a member has resigned is a fact about a member. It is held in Membership & hiring (the team's own records) and, once passed on, in Employment & separation; it is never stored in this repository. What a resignation passed on must hold is not recorded; no source names the member's reason as something the team takes in or passes on (Open questions 2).

## Open questions

1. **Who in the team takes a resignation.** A role question, parked in the Management domain map's open questions (`mgmt:journey/voluntary-separation`, stage 1, gap). It includes the case where the member who resigns holds the Business Support membership coordinator role.
2. **What a resignation passed on holds** (for instance the intended last day), and whether the member's reason is ever taken in. Not recorded.
3. **Which rule the "fixed step" of passing on follows**, including any time within which a resignation is passed on. None is recorded.
4. **What "in confidence" covers:** who in the team may know of the resignation, when the rest of the team is told, and by whom. The graph has the TMLU record keeper track the reallocation; no source says at what moment that role is told.
5. **A withdrawn resignation:** the handling, on the team's side and on the employment side, is not recorded.
6. **No recorded link inside Team Management** from Membership & hiring to Responsibilities & TMLUs for the notice that a member is leaving. It rests on the graph only (the capability's relation and `bss:capability/member-departure-handover`'s relation "receipt of the resignation that starts a departure handover").
7. **Retirement.** Whether a member's retirement is received and passed on by this capability is not recorded.
8. **Whether the resignation decision becomes a catalog policy**, and in which team's catalog (it is recorded for every team).
9. **What Employment & separation tells the team afterwards** (for instance when the employment ends). No context-map row carries anything back; the offboarding contract leaves "What the person's team is told" open.
10. **Which Management capability takes the resignation in.** `bss:journey/member-resignation` names Offboarding at stage 2; the offboarding contract lists the resignation as an input. For the Management Team's side to confirm.
11. **Law on resignation:** none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source on notice of resignation or on what an employer must record when an employee resigns.
