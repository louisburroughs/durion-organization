---
id: pt:catalog/capability/tmlu-review
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/tmlu-review]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md (TMLU facilitation; Decisions from review, "Who keeps TMLU records?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the TMLU procedures?")
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/tmlu-record-keeping
  - pt:catalog/contract/tmlu-negotiation
  - pt:catalog/contract/member-removal-from-team
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-073)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-118)
---

# TMLU review

Reviewing each member's TMLU against what was committed and revising it when responsibilities change.

A TMLU (Team Member Letter of Understanding) is a member's commitment to the team, not a job description. This capability is the reviewing. It does not negotiate commitments (TMLU negotiation), keep the record (TMLU record keeping) or decide anything about membership (Member removal from team, by the team's consensus).

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two Business Support subdomains: TMLU facilitation (facilitation of reviews) and Team & individual coaching (coaching).

## Roles

- **Accountable:** TMLU steward (`pt:role/tmlu-steward`).
- **Contributing:** Consensus facilitator (`pt:role/consensus-facilitator`): "Facilitation of the team's review decisions". In the journeys, the Work coordinator (`pt:role/work-coordinator`) prepares the review with progress tracking.
- **From the Business Support Team, in the journeys:** TMLU facilitator (`bss:role/tmlu-facilitator`) and Self-management coach (`bss:role/self-management-coach`), where the team asks.

The people who review are the member and the team. No graph role stands for "the member whose TMLU it is" (Open questions, 9).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can compare commitments with delivered work, but reviewing a colleague's commitments is a confidential peer judgement."

The operating model (a working draft; evidence, not policy) proposes "quarterly reviews, amendments as needed, confidential personnel records, and restricted AI access for gap/dependency analysis. AI must not make consequential personnel decisions", and says "Peer evaluation should be evidence-based and allow a fair response." The Business Support domain map describes TMLU facilitation as supporting "the quarterly reviews". The TMLU procedures, which would set the interval, sit in Governance (Management Team) and are not in a catalog (Open questions, 2).

## Starts when

- A scheduled TMLU review falls due, or a member or the team asks for one (trigger of `pt:journey/tmlu-review`).
- A member's responsibilities change: a reallocation (`pt:journey/responsibility-reallocation`, stage 3), an exchange (`pt:journey/member-exchange`, stage 2), the hand-back after a long absence (`pt:journey/long-absence-cover`, stage 5).
- A removal of a member has been raised and recorded; the recorded removal is the occasion of the review, which must be held (or a direct renegotiation instead) before the team decides the removal. A member with no TMLU skips the review with a recorded reason, a review already open closes as overtaken, and no AI agent prepares the comparison on this occasion (steward survey, Management 10 and 12, 7 December 2026).
- The team considers escalating a commitment a member has not fulfilled: a review or a direct renegotiation must come first (steward survey, Management 10).

## Ends when

The people in the review have reached a result: the member's TMLU is confirmed, or a revision is needed (outcome of `pt:journey/tmlu-review`: "Each reviewed TMLU is confirmed or revised and recorded"). A revision is then negotiated, agreed by the team's consensus with the member as a decider, and recorded, as for a first TMLU (steward survey, Management 8); `pt:journey/tmlu-review` has those stages, the other journeys do not yet (Open questions, 3).

## Exceptions

Settled by the sources:

- **A review removes nobody and ends no employment.** A member leaves the team only by the team's consensus decision (`pt:catalog/contract/member-removal-from-team`, guarantee 1), and only the Management Team ends employment ([invariant](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).
- **The content of a TMLU, and of its review, stays in the team.** Only a fact about a review leaves Responsibilities & TMLUs ([the team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md)).
- **Business Support supports and holds nothing.** Where the team asks for facilitation of a review, the TMLU facilitator holds no TMLU record ([TMLU facilitation holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md)). Facilitation and coaching are services the team requests, never a condition of a review.
- **The current TMLU stands until an agreed one replaces it** in the team's own TMLU records (`pt:catalog/contract/tmlu-record-keeping`, guarantee 1 and its error rows).
- **Evidence is not a review.** What AI compares, or what progress tracking shows, is material for the people who review; the judgement is theirs (graph mode reason, a candidate).

- **Resolution before removal or escalation.** A review or direct renegotiation is the team's own condition before it decides a removal or escalates an unfulfilled commitment; Business Support's coaching stays offered, never a condition (steward survey, Management 10).
- **A member who disagrees with a revision** follows the consensus-failure route (steward survey, Management 8).
- **A personal stake.** A member with a personal stake in another member's review declares it and stands aside (steward survey, Management other 18).

Not settled; each is an open question:

- The review shows commitments not met and the member does not disagree: what follows beyond a revision or the escalation route.
- The member leaves the team, or is on a long absence, while a review is open.

## Rules it depends on

- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): where a revision is agreed by the team.
- [TMLU facilitation holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md) (Business Support Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- The TMLU procedures sit in Governance (Management domain map, Decisions from review, "Who owns the TMLU procedures?"). No catalog entry states them; they are the Management Team's to write.

## Used by

- `pt:journey/member-removal`, "Removing a member from the team", stage 2.
- `pt:journey/tmlu-review`, "Reviewing members' TMLUs", stages 1 and 2.
- `pt:journey/member-exchange` (stage 2), `pt:journey/responsibility-reallocation` (3), `pt:journey/long-absence-cover` (5), `pt:journey/team-process-improvement` (3).

## Specification

[`../specifications/tmlu-review.feature`](../specifications/tmlu-review.feature)

## Contract

[`../contracts/tmlu-review.md`](../contracts/tmlu-review.md) (draft)

## Personal data

A member's commitments, the evidence set against them, what is said in a review and its result are personal data, held in the team's own TMLU records, in Responsibilities & TMLUs. None of it is stored in this repository.

## Open questions

1. Settled; no longer open: **a review is a condition** of a removal decision (after the removal is raised and recorded) and of escalating an unfulfilled commitment, unless a direct renegotiation is held instead (steward survey, Management 10 and 12).
2. **The TMLU procedures.** Governance owns them; their content is not recorded: the interval of a scheduled review ("quarterly" is in the operating model as a proposal and in the Business Support domain map's description of TMLU facilitation), who takes part in a review, who may ask for one and how its result is reached. No context-map row brings the procedures to Responsibilities & TMLUs.
3. **How a revision becomes the member's TMLU.** The graph says the review revises a TMLU "when responsibilities change"; `pt:journey/tmlu-review` agrees revisions by consensus and records them; `pt:journey/responsibility-reallocation`, `pt:journey/member-exchange` and `pt:journey/long-absence-cover` have no agreement stage. Settled: a revision is negotiated (TMLU negotiation) and agreed by the team's consensus with the member as a decider (steward survey, Management 8). Still open: the three journeys without an agreement stage (listed for the graph).
4. **What follows when the member disagrees, or commitments are not met.** The operating model's progression (direct discussion, renegotiation, Business Support's help, corrective commitments, a consensus-based membership decision) is a proposal; Business Support's part is now conflict coaching and advice, not mediation (Business Support domain map).
5. Settled; no longer open: the reviewed member is a decider on their own TMLU (Management 8); a personal stake in another member's review is declared and the member stands aside (Management other 18).
6. **What AI may read.** The mode lets AI compare commitments with delivered work; nothing agreed says which agent may read a member's TMLU. For Data Management & Security (Business Support Team) and the Technical Team. Who else in the team may read a TMLU is open in TMLU record keeping.
7. **Where the result of a review is kept and for how long:** whether it is part of the TMLU record and under the same retention.
8. **What a review passes to Profit share and bonus allocation** (`pt:journey/tmlu-review`, "Leads to"); no source says which fact, if any.
9. **Role question, parked:** who holds the TMLU steward role, and whether "member" needs a role of its own in the graph.
10. **Law.** No legal point is stated. Law on a review of a member's commitments as an employment or performance record, and on what an employer must keep or disclose of it (US federal and the states involved, which are not listed; Canada by province), has no source in the RAG.
