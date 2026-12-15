---
id: pt:catalog/capability/member-removal-from-team
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/member-removal-from-team]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Management, "Membership & hiring"; "What the team decides, and what is reserved")
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md (Removing a member from the team)
  - ontologies/management/domain-models/journey-map.md (Terminating employment, stage 1)
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/contract/termination-decision
  - mgmt:catalog/contract/offboarding
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/contract/member-departure-handling
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-099)
---

# Member removal from team

Removing a member from the team by the team's decision, which does not end their employment.

The team decides who its members are; it never decides whether a person's employment continues. A removal changes membership only: the person is no longer a member of the team and remains an employee of Durion Software Solutions.

## Where it sits

Subdomain **Membership & hiring**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team): "removing a member from the team (which does not end their employment)" (domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Consensus decisions & escalation (same domain): "the removal decision".
- Employment & separation (Management Team, Human Resources): "the reserved decision on ending employment". No context-map row carries a removal, or an employment question that follows one, from Membership & hiring to the Management Team (open question 1).

## Roles

- **Accountable:** Membership coordinator (`pt:role/membership-coordinator`).
- **Contributing:** Consensus facilitator (`pt:role/consensus-facilitator`; "Facilitation and record of the removal decision"); TMLU steward (`pt:role/tmlu-steward`; "Reallocation of the removed member's responsibilities").
- **In `mgmt:journey/termination`, stage 1, from the Management Team:** Employee relations investigator, Portfolio steward. In `pt:journey/member-removal`, stage 6: Employment and separation officer.

The people who decide are the team's members. The graph has no role for "a member of the team" or for the member concerned (open question 8).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**; provider **in-house**. Reason given there: "Removing a colleague needs the members' own judgement, accountability and confidentiality; AI should have no part in the decision."

## Starts when

Members raise that a member should leave the team (`pt:journey/member-removal`, trigger). The removal is raised and recorded first; the recorded removal is then the occasion of a TMLU review (or a direct renegotiation), which is a condition before the team decides the removal. A member with no TMLU skips the review with a recorded reason, and a review already open closes as overtaken (steward survey, Management 10 and 12, 7 December 2026).

## Ends when

The team has decided by consensus that the member leaves the team, and the person is no longer a member; the member's responsibilities are passed on to be reallocated; any employment question sits with Employment & separation (`pt:journey/member-removal`, outcome). Or the team has not reached consensus, and the person remains a member.

## Exceptions

Settled by a source:

- **A removal does not end employment.** "Team removal does not terminate employment"; the decision to terminate is reserved to the Management Team ([only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); domain map, reserved column).
- **A removal is not a termination decision and starts no offboarding.** The Management Team's termination decision never treats a removal as one (`mgmt:catalog/contract/termination-decision`, guarantee 2), and offboarding starts on no team's removal alone (`mgmt:catalog/contract/offboarding`, guarantee 4).
- **A removal is not a resignation.** It is not the member's own act and is not passed on as one (`pt:catalog/contract/member-departure-handling`; code `pt.not-permitted.team-removal-not-a-resignation`).
- **The decision is the team's, by consensus, never by voting** ([consensus, never voting](../invariants/consensus-not-voting.md)). Without consensus nobody is removed.
- **No AI agent takes part** (graph mode, a candidate), and no AI agent prepares the comparison of the member's commitments for the review (steward survey, Management 12).
- **Resolution comes first.** A TMLU review or direct renegotiation is a condition before a removal is decided; Business Support's coaching stays offered and is never a condition (steward survey, Management 10).
- **A personal stake.** A member with a personal stake in the removal declares it and stands aside (steward survey, Management other 18).
- **A removal the team cannot agree on.** Settled: facilitation first, then the Management Team decides; a removal belongs to the team, so the decision binds it (K-03).

Not settled; each is an open question:

- Whether a removal leads to termination or to redeployment, and what the team passes to Employment & separation.
- What becomes of the removed member's TMLU record.

## Rules it depends on

- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft).
- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft): nothing of the member's TMLU passes on with a removal.
- The conflict-of-interest rule, set in Governance (Management domain map, Decisions from review); not in a catalog. See Conflict of interest handling.
- No policy states the delegation "remove a member from the team (not the company)" in one entry; the domain map's delegated column and the invariant carry it (open question 7).

## Used by

- `mgmt:journey/termination`, "Terminating employment", stage 1, Referral of the case.
- Not taken through phase 5 yet: `pt:journey/member-removal`, "Removing a member from the team", stages 1, 3 and 6.

## Specification

[`../specifications/member-removal-from-team.feature`](../specifications/member-removal-from-team.feature)

## Contract

[`../contracts/member-removal-from-team.md`](../contracts/member-removal-from-team.md) (draft)

## Personal data

That members have raised that a named member should leave, the team's decision, and anything said about why are personal data about the member concerned. *Proposed:* they are held in the team's own records, in Membership & hiring; no source says where. None is stored in this repository.

## Open questions

1. **No context-map row** carries a removal, or the employment question that follows one, from Membership & hiring to Employment & separation. The graph relation, `pt:journey/member-removal` (stage 6) and `mgmt:journey/termination` (stage 1) show a hand-over; the only rows from Membership & hiring to the Management Team are "hiring procedures & conditions ⇄ hires" and the resignation.
2. Settled; no longer open: **resolution before a removal.** A TMLU review or direct renegotiation is a condition; the removal is raised and recorded first, then reviewed (steward survey, Management 10 and 12). `pt:journey/member-removal` gains a raising stage (listed for the graph).
3. **Whether the member concerned takes part in the consensus** (journey gap, stage 2). Settled: the conflict-of-interest rule requires a member with a personal stake to declare it and stand aside (steward survey, Management other 18). Settled (open register, pt-099): the member whose removal is decided is such a member: they declare the stake, stand aside and are heard first.
4. **What a removal leads to.** "Whether a team removing a member from the team leads to termination or to redeployment is not decided" (`mgmt:journey/termination`, stage 1, gap); how a removed member finds another team is not defined (`pt:journey/member-removal`, stage 6, gap); the invariant's first open question is the same point.
5. **A removal the team cannot agree on.** Settled: facilitation first, then the Management Team decides; a removal belongs to the team, so the decision binds it (K-03).
6. **The removed member's TMLU record.** Settled for the original: the team keeps it, and it goes to Governance only when a termination case starts, from the member's team (open register, confirmation 2, 9 December 2026); the hand-over is an operation of TMLU record keeping (`pt:catalog/contract/tmlu-record-keeping`, guarantee 9). Still open: what becomes of the record otherwise when a member is removed.
7. **No policy entry states the delegation.** Whether a Product Team policy "the team may remove a member from the team" should be written, as for selection and exchanges.
8. **Role question, parked:** who holds the Membership coordinator role, who coordinates when that role holder is the member concerned, and whether "member" needs a role of its own.
9. **Law.** Whether any law bears on a team's removal of a member (for example anti-discrimination or anti-retaliation law applying to a change of assignment short of termination) is not stated here: the RAG holds no source. US federal law first, then the states involved, which are not listed; Canada differs by province.
