---
id: bss:catalog/capability/member-departure-handover
status: accepted
steward: bss:role/bss-tmlu-record-keeper
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/member-departure-handover]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Team Management; Decisions from review, "Where is a team member's resignation handled?", "Where does a team member's long absence sit?", "Who holds the company-wide view of key-person dependency?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/invariant/only-management-ends-employment
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/contract/access-revocation
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 9; Team Management 9; Conflict 2)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Member departure handover

Reallocating a departing or long-absent member's responsibilities and commitments among the remaining members, planning cover for a long absence and handing over the work in progress. In the journey *Granting, changing and removing a person's access* it is the Business Support Team's own side of the last stage, when one of its members leaves.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Business Support Team's **Team Management** domain ("Also reallocating responsibilities and planning cover in a member's long absence", domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Membership & hiring (same domain): "receipt of the resignation that starts a departure handover".
- Project management (same domain): "replanning of the team's work around the change".
- Identity & access management (Data Management & Security): "revocation or transfer of the member's access".
- Employment & separation (Management Team): "handling of the employment side of the departure".
- Payroll & benefits (Management Team): "administration of the leave in a member's long absence".

The context map carries the handover done to Identity & access management, the fact of a long absence from Payroll & benefits, and the notice that a termination case has started from Employment & separation.

## Roles

- **Accountable:** Business Support TMLU record keeper (`bss:role/bss-tmlu-record-keeper`).
- **Contributing:** Business Support membership coordinator (`bss:role/bss-membership-coordinator`): "Receipt of the resignation that starts the handover". Business Support work coordinator (`bss:role/bss-work-coordinator`): "Replanning of the team's work around the departure or absence".
- **In `bss:journey/person-access-lifecycle`, stage 5:** the journey names the Access administrator, the Employment and separation officer, the Workplace technology administrator, the Management responsibilities steward and the Business Support TMLU record keeper.

The departing or absent member and the remaining members are Business Support Team members; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can list open work and commitments; remaining members must agree who takes each and do the handover."

## Starts when

One of, from the journeys that use it:

- A Business Support Team member's resignation has been received in the team (`bss:journey/member-resignation`, stage 3; `mgmt:journey/voluntary-separation`, stage 3).
- The team learns that a member is leaving for another reason: a termination, a transfer out or another separation (`bss:journey/member-departure-other-separation`, stage 2), or a death (`mgmt:journey/death-in-service`, stage 4). How the team learns of a departure it did not start is a gap in those journeys (open question 2).
- A member starts a long absence (`bss:journey/long-absence-cover`, stage 2).
- In `bss:journey/person-access-lifecycle`, stage 5, "Leaver signal, handover and revocation": when a member of the team leaves and the member's identity is to be retired.

## Ends when

The departing or absent member's responsibilities and commitments are carried by remaining members who agreed to take them, the work in progress has been handed over and, for a long absence, cover is planned for the absence ("The departing member's responsibilities, commitments and work are carried by remaining members", outcome of `bss:journey/member-departure-other-separation`; "The absent member's responsibilities are covered for the absence", outcome of `bss:journey/long-absence-cover`).

Closing the member's TMLU record, replanning the team's work, removing access and deciding whether to refill the place are separate stages with their own capabilities (`bss:journey/member-resignation`, stages 4 to 6). None is done here.

## Exceptions

Settled by the sources:

- **The handover does not end or settle the employment.** The employment side of a departure sits in Employment & separation, Management Team (domain map, Decisions from review, "Where is a team member's resignation handled?"; [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).
- **The handover does not administer the leave.** "Administering the leave sits in Payroll & benefits. Reallocating the absent member's responsibilities and planning cover sit in the member's own team, in Responsibilities & TMLUs" (domain map, Decisions from review).
- **The handover does not remove, grant or move access.** Identity & access management "grants, reviews and revokes access under the access policy" (domain map, Decisions from review, 4 December 2026; [Access follows the access policy](../policies/access-follows-access-policy.md)). The graph's relation says only that access is revoked or transferred there.
- **A person agrees to take each responsibility.** AI may list the open work and commitments; it reallocates nothing (graph mode and mode reason, candidates).
- **The cover is the team's own to arrange.** "Each team manages its own" key-person dependency, "including the Management, Business Support and Technical Teams" (domain map, Decisions from review).
- **The handover is planned to finish before access revocation, and revocation does not wait for it.** For a member who leaves or moves, the team plans its handover first, then revocation follows in Identity & access management; access is revoked when the departure takes effect, and a handover not finished by then continues from preserved records and break-glass custody (steward survey, Data Management & Security 8, 7 December 2026; conflict 2, The Board, 9 December 2026).
- **The team keeps its responsibilities and its membership.** A departing member's responsibilities are reallocated by the team's consensus, and the membership change is recorded in Membership & hiring (same decision).
- **Shared secrets and sole-held access are named, and a second holder is found.** The team names sole-held access and shared secrets in its handover and finds a second holder before removal; Identity & access management changes the shared secrets at revocation (steward survey, Data Management & Security 9).
- **A handover without the member continues from records.** A handover the member cannot take part in (an immediate departure, a death), or one unfinished when the departure takes effect, continues from preserved records and break-glass custody (steward survey, Conflict 2). For a long absence already begun, cover is planned from the team's own records.
- **A responsibility nobody takes leads to the team's choice.** When no present member can cover a responsibility, the team decides by consensus between a staffing need passed to Membership & hiring and outside help within its limits, after its own budget check (steward survey, Team Management 9).

Not settled; each is an open question:

- What a shared secret is, as a defined term (no glossary entry).
- What the team is told of a departure it did not start, or of a long absence, and by whom.
- The return of responsibilities to a member who comes back from a long absence.

## Rules it depends on

No new rule is written for this capability. It depends on:

- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- [Access follows the access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft): the member's access is changed in Identity & access management, under the policy, not here.
- The decisions "Where is a team member's resignation handled?", "Where does a team member's long absence sit?" and "Who holds the company-wide view of key-person dependency?" (Business Support domain map, Decisions from review). No catalog entry states them for the Business Support Team; the Product Team's entry for the third is [The team manages its own key-person dependency](../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md) (draft), linked for comparison (parked).
- "Who keeps TMLU records?": "Each team keeps its own" (same table). The departing member's commitments are read from, and stay in, the team's own TMLU records.

## Used by

- `bss:journey/person-access-lifecycle`, "Granting, changing and removing a person's access", stage 5, Leaver signal, handover and revocation.
- Not taken through phase 5 yet: `bss:journey/member-resignation` (stage 3), `bss:journey/member-departure-other-separation` (stage 2), `bss:journey/long-absence-cover` (stage 2); Management Team: `mgmt:journey/voluntary-separation` (stage 3), `mgmt:journey/death-in-service` (stage 4).

## Specification

[`../specifications/member-departure-handover.feature`](../specifications/member-departure-handover.feature)

## Contract

[`../contracts/member-departure-handover.md`](../contracts/member-departure-handover.md) (draft)

## Personal data

That a member is leaving or is on long absence, which responsibilities and commitments the member carried and who takes each are personal data, held in Responsibilities & TMLUs in the team's own records. The reason for a departure or an absence is never an input here: the employment record is held in Human Resources and the leave in Payroll & benefits (Management Team). The content of a TMLU stays in the team's own TMLU records. None of these is stored in this repository.

## Open questions

1. **Which crossings still have no context-map row.** Settled in part: the context map carries the handover done to Identity & access management, the fact of a long absence from Payroll & benefits, and the notice that a termination case has started from Employment & separation. Still open: which crossings still carry nothing, for example a resignation or other departure from Employment & separation into Responsibilities & TMLUs.
2. **How the team learns of a departure it did not start, or of a long absence, and what it is told.** Gaps in `bss:journey/member-departure-other-separation` (stage 1), `bss:journey/long-absence-cover` (stage 1) and `mgmt:journey/death-in-service` (stage 1).
3. Settled in part: the team names sole-held access and shared secrets in its handover and finds a second holder before removal, and Identity & access management changes the shared secrets at revocation (steward survey, Data Management & Security 9; contract guarantee 12). Still open: what a shared secret is, as a defined term.
4. Settled; no longer open: the handover is planned first, and access is revoked when the departure takes effect even if the handover is unfinished (steward survey, Data Management & Security 8, 7 December 2026; conflict 2).
5. **Where this capability ends and Responsibility allocation and Responsibility cover planning begin.** The three are used together in one stage of three journeys; the graph gives no line between "reallocating" here and "deciding which member carries which of the team's responsibilities" there.
6. **How a reallocated commitment reaches the taking member's TMLU.** `bss:journey/responsibility-reallocation` renegotiates affected TMLUs; the departure journeys have no such stage.
7. Settled for a member who leaves or moves: the team reallocates the responsibilities by consensus (steward survey, Data Management & Security 8, 7 December 2026). Still open: whether cover for a long absence is a consensus decision, or an agreement between the members concerned.
8. Settled; no longer open: when no remaining member takes a responsibility, the team decides by consensus between a staffing need and outside help, after its own budget check (steward survey, Team Management 9; contract guarantee 11).
9. Settled; no longer open: a handover the member cannot take part in continues from preserved records and break-glass custody (steward survey, Conflict 2; contract guarantee 13).
10. **The return from a long absence** (`bss:journey/long-absence-cover`, stage 4, gap), and what length makes an absence long.
11. **Law on leave, job protection during an absence and what a team may be told of either:** none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
12. **Role question, parked:** who holds the Business Support TMLU record keeper role is a role question for the Management domain map's open questions.
