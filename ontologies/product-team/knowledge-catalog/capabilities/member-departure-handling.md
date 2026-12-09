---
id: pt:catalog/capability/member-departure-handling
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/member-departure-handling]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/offboarding
  - bss:catalog/contract/access-revocation
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-074)
---

# Member departure handling

Receiving a member's resignation and passing it to Employment & separation, and handling the team's side of the departure.

It is the team's side only. The employment side of a resignation (the ending of the employment, final pay and benefits), and the removal of the member's access and the recovery of devices, are handled outside Membership & hiring.

## Where it sits

Subdomain **Membership & hiring**, in the Product Team's **Management** domain ("Also the team's side of a member's resignation, before it passes to Employment & separation", Product Team domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Employment & separation, Management Team: "destination of the resignation from the team; handling of the employment side".
- Responsibilities & TMLUs, Product Team, Management domain: "reallocation of the departing member's responsibilities".
- Product succession & continuity, Product Team, Product Evolution domain: "destination of the effect on the product's continuity".

The context maps carry the first: "Membership & hiring | A team member's resignation, passed on for the employment side | Out to the Management Team" (Product Team context map, section 4; mirrored in the Management context map as "Product Teams | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team"). The second is inside one domain, whose subdomains share a model (Product Team context map, section 2, Management: "Member, responsibility, commitment, work item, decision"); the one row between the two subdomains carries "new members" only. No row links Membership & hiring with Product succession & continuity (Open questions 1).

## Roles

All candidates from the graph; none is agreed.

- **Accountable:** Membership coordinator (`pt:role/membership-coordinator`), whose description includes "the team's side of a resignation".
- **Contributing:** TMLU steward (`pt:role/tmlu-steward`): "Reallocation of the departing member's responsibilities". Continuity steward (`pt:role/continuity-steward`): "Assessment of the departure's effect on product continuity".
- **On the other side of the resignation:** Employment and separation officer (`mgmt:role/employment-and-separation-officer`; `pt:journey/member-resignation`, stage 2).

The member who resigns is a Product Team member; no role in the graph stands for "a member", so none is named.

## How it is done

Candidate, from the graph: mode **AI-assisted**, with a **deterministic** secondary mode; provider **in-house**. Reason given there: "Passing the resignation on is a fixed step; the conversation, handover and reallocation need members, with AI helping capture knowledge."

So a person holding the Membership coordinator role receives the resignation and passes it on; AI may help prepare what is passed on and help capture the departing member's knowledge, and does neither with no person present. Which rule the "fixed step" follows is not recorded (Open questions 4).

## Starts when

From the journeys that use it:

- A Product Team member resigns (`pt:journey/member-resignation`, trigger; `mgmt:journey/voluntary-separation`, stage 1, "Receipt of the resignation in the team").
- A member leaves in another way and the team's side has to be handled: `mgmt:journey/death-in-service` uses it at stage 4, "Reallocation of responsibilities", and `bss:journey/person-access-lifecycle` at stage 5, "Leaver signal and revocation", next to Termination execution. Every departure is covered: a departure that is not a resignation is learned from Employment & separation, and in a termination the team is told when the member is told, never before (steward survey, Management 15, 7 December 2026).
- The departure of a member who holds ontology knowledge (`pt:journey/ontology-handover-readiness`, trigger and stage 1, "Identification of knowledge held by few").

## Ends when

- The resignation is with Employment & separation (`pt:journey/member-resignation`, outcome), and
- the TMLU steward and the Continuity steward have been told that the member is leaving, so that the member's responsibilities can be reallocated and the effect on the product's continuity assessed (graph edges of the two roles).

The rest of the journey's outcome ("the departing member's responsibilities are reallocated and their knowledge is handed over") is reached in other capabilities: Responsibility allocation, Key dependency tracking and Commitment and capacity matching (`pt:journey/member-resignation`, stage 3). The decision on replacing the member is a consensus decision of the team (stage 5), and a replacement starts from Membership need identification.

## Exceptions

Settled by a source:

- **The employment side of a resignation.** Not this capability: a resignation "starts in the member's own team, in Membership & hiring, and passes to Employment & separation for the employment side" (Product Team and Management domain maps, Decisions from review, "Where is a team member's resignation handled?"). The team ends nobody's employment ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).
- **A team's removal of a member.** Not a resignation and not passed on as one: "team removal does not terminate employment", and "a resignation is the member's own act" (the same invariant). Removal is another capability (`pt:capability/member-removal-from-team`), and Offboarding starts on no team's removal alone (`mgmt:catalog/contract/offboarding`, guarantee 4).
- **The member's access and devices.** Not removed or recovered here. Access is revoked in Identity & access management, Business Support Team (Business Support domain map, as cited in `bss:catalog/contract/access-revocation`); the recovery of devices and the closing of accounts are asked of Workplace technology & support by Offboarding (`mgmt:catalog/contract/offboarding`, guarantee 3; `pt:journey/member-resignation`, stage 4, uses Joiner and leaver setup of the Management Team).
- **The member's TMLU.** Not changed or closed here: the team keeps its own TMLU records in Responsibilities & TMLUs ([The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md)).

Not settled; each is an open question:

- A member withdraws a resignation after it has passed to Employment & separation.
- Whether the team gives any signal of its own that a member is leaving, for access to be removed (`bss:journey/person-access-lifecycle`, stage 5; no context-map row).
- What the team is told back by Employment & separation, for instance when the employment ends.
- A departure that leaves the team too few members to run its product.

## Rules it depends on

- [`mgmt:catalog/invariant/only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md): the team passes a resignation on and ends no employment; a team removal is not a resignation.
- [`pt:catalog/policy/team-keeps-its-own-tmlu-records`](../policies/team-keeps-its-own-tmlu-records.md): the departing member's TMLU stays in the team's own records; nothing of it is passed on with the resignation.
- [`pt:catalog/policy/team-manages-its-own-key-person-dependency`](../policies/team-manages-its-own-key-person-dependency.md): the effect of a departure on the product's continuity is the team's own to assess.

Recorded decision with no catalog entry, cited directly: "Where is a team member's resignation handled?" (Product Team, Management, Business Support and Technical domain maps, Decisions from review). Whether it becomes a policy, and in which team's catalog, is parked (Open questions 9).

## Used by

- `bss:journey/person-access-lifecycle`, "Granting, changing and removing a person's access", stage 5, Leaver signal and revocation. The stage carries a gap: "Revocation for a termination may need to happen before the person is told; the order is not described." What this capability gives the stage is not recorded (Open questions 2).
- `pt:journey/member-resignation`, stages 1 and 2; `mgmt:journey/voluntary-separation`, stages 1 and 3; `mgmt:journey/death-in-service`, stage 4; `pt:journey/ontology-handover-readiness`, stage 1 (none of these taken through phase 5 yet; this entry covers the resignation as far as the recorded decisions settle it).

## Specification

[`../specifications/member-departure-handling.feature`](../specifications/member-departure-handling.feature)

## Contract

[`../contracts/member-departure-handling.md`](../contracts/member-departure-handling.md) (draft). The resignation's crossing to the Management Team: [`../contracts/membership-hiring-to-employment-separation-team-members-resignation.md`](../contracts/membership-hiring-to-employment-separation-team-members-resignation.md) (draft).

## Personal data

That a member has resigned or is leaving is a fact about the member. It is held in Membership & hiring (the team's own records) and, once the resignation is passed on, in Employment & separation; nothing of it is stored in this repository. What a resignation passed on must hold is not recorded; no source names the member's reason as something the team takes in or passes on (Open questions 3).

## Open questions

1. **No context-map row carries the effect of a departure from Membership & hiring to Product succession & continuity.** The two are in different domains (Management; Product Evolution), between which only agreed messages cross; the hand-over rests on the graph only.
2. **What this capability does at stage 5 of `bss:journey/person-access-lifecycle`.** Settled in part: the team sends no leaver signal (steward survey, Management 15); the leaver signal comes from Employment & separation. Settled (open register, pt-074): stage 5 of `bss:journey/person-access-lifecycle` no longer uses this capability; it uses `mgmt:capability/joiner-and-leaver-setup` and `bss:capability/access-revocation`, and `bss-data-management-security` alone adds the edge `pt:capability/member-departure-handling` precedes `bss:capability/access-revocation`.
3. **What a resignation passed on holds**, and whether the member's reason is ever taken in. Not recorded.
4. **Which rule the "fixed step" follows** (the graph's deterministic secondary mode), including any time within which a resignation is passed on. None is recorded.
5. **A departure other than by resignation.** Settled: the team learns of it from Employment & separation, in a termination when the member is told (steward survey, Management 15). Still open: no context-map row carries the notice, and on the Management side `mgmt:catalog/contract/offboarding` leaves "What the person's team is told" open (`mgmt.undecided.team-notification-of-departure`), and `mgmt:journey/death-in-service`, stage 1, carries the gap "Who tells the team and how is not decided."
6. **A withdrawn resignation.** The handling is not recorded.
7. **What Employment & separation tells the team afterwards** (for instance when the employment ends). No row carries anything back.
8. **Where the team's membership is recorded**, and whether this capability records that the person is no longer a member. The graph description does not say so (the Technical Team's matching capability does, for its own team). A tool design elsewhere proposes a team register Durion builds; not decided.
9. **Whether the resignation decision becomes a catalog policy**, and in which team's catalog (it is recorded for every team).
10. **The product's own production and provider access held by the departing member.** `pt:journey/production-access` leads to this capability; which Product Team capability asks for that access to be removed is not recorded.
11. **Law on resignation:** none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source on notice of resignation or final pay.
12. **Role question, parked:** who holds the Membership coordinator role, and who in a team takes a resignation (`mgmt:journey/voluntary-separation`, stage 1, gap), are role questions for the Management domain map's open questions.
