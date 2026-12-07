---
id: bss:catalog/capability/tmlu-review
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/tmlu-review]
sources:
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Coaching & Advice; Decisions from review, "Who keeps TMLU records?", "What is shared on escalation?", "Does Business Support act as a neutral go-between (a mediator) inside a team?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the TMLU procedures?")
  - bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - bss:catalog/contract/tmlu-negotiation
  - bss:catalog/contract/tmlu-record-keeping
  - bss:catalog/contract/tmlu-commitment-mediation
  - bss:catalog/contract/escalation-process-history
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/capability/tmlu-review
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 16)
---

# TMLU review

Reviewing each Business Support Team member's TMLU commitments periodically and renegotiating those that no longer fit (graph description). In the journey *Resolving an unfulfilled TMLU commitment* it is where the team first looks, in a direct discussion between members, at a commitment that is not being met.

A TMLU (Team Member Letter of Understanding) is a member's commitment to the team, not a job description. This capability is the reviewing. The renegotiating the graph description names is done in TMLU negotiation (`bss:capability/tmlu-negotiation`), which the journeys put in a stage of its own; this capability does not keep the record (TMLU record keeping), does not coach (Coaching & Advice) and does not escalate (Escalation to Management Team).

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Business Support Team's **Team Management** domain ("Allocating responsibilities and negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records", domain map). This is the team's own self-management, not Business Support's service to other teams. A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Conflict coaching & advice (`bss:subdomain/mediation-conflict-resolution`, Coaching & Advice): "conflict coaching over unfulfilled commitments". No context-map row carries anything between the team's own Responsibilities & TMLUs and Conflict coaching & advice; the only row is from TMLU facilitation ("unfulfilled commitments"), written for teams Business Support serves (Open questions, 4).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Business Support TMLU record keeper (`bss:role/bss-tmlu-record-keeper`).
- **Contributing:** none recorded in the graph.
- **In the journeys:** the Business Support work coordinator (`bss:role/bss-work-coordinator`) beside the record keeper where commitments are reviewed against work delivered (`bss:journey/tmlu-review-cycle`, stage 2; `bss:journey/team-work-planning-cycle`, stage 5); the TMLU facilitator (`bss:role/tmlu-facilitator`) in the preparation of a scheduled review (`bss:journey/tmlu-review-cycle`, stage 1).

The people who review are the member and the rest of the team. No graph role stands for "the member whose TMLU it is" (Open questions, 10).

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can schedule reviews and flag commitments that no longer fit the work; members hold the review and renegotiate."

So an AI agent may prepare a review and flag a commitment; the review and its result are the members'. The operating model (a working draft; evidence, not policy) proposes "quarterly reviews" and says "AI must not make consequential personnel decisions". The TMLU procedures, which would set the interval and how a review is held, sit in Governance (Management Team) and are not in a catalog (Open questions, 2).

## Starts when

- A member's TMLU commitment has been missed by its agreed date, and a member raises it (trigger of `bss:journey/unfulfilled-commitment-resolution`; stage 1, "Direct discussion within the team"). Any member may raise it, the member concerned included; the direct discussion is part of this review (steward survey, Team Management 7, 7 December 2026).
- A TMLU review falls due under the TMLU procedures, or a member or the team asks for one (trigger of `bss:journey/tmlu-review-cycle`).
- The team's work and members' commitments diverge (`bss:journey/team-work-planning-cycle`, stage 5), or a member returns from a long absence (`bss:journey/long-absence-cover`, stage 4).

## Ends when

The people in the review have reached a result about the commitments under review. For a scheduled review the journey's outcome is "Each member's TMLU is confirmed or renegotiated, and the record is updated" (`bss:journey/tmlu-review-cycle`); renegotiation is stage 4 and recording stage 5 of that journey. For an unfulfilled commitment, *Proposed* shape: the result is that the commitment is being met after the direct discussion, or that it is to be renegotiated (stage 2, TMLU negotiation). Neither result changes the TMLU by itself.

## Exceptions

Settled by the sources:

- **A flag is not a review.** What an AI agent flags, or what progress tracking shows, is material for the people who review; the judgement is theirs (graph mode reason, a candidate). Progress tracking only shows deviations; it never opens a review of a member (steward survey, Team Management 7).
- **A held review comes before renegotiation.** A commitment is renegotiated in TMLU negotiation only after a review of it has been held (steward survey, Team Management 7).
- **The content of a TMLU, and of its review, stays in the team.** Only a fact about a review leaves Responsibilities & TMLUs ([The Business Support Team keeps its own TMLU records](../policies/business-support-team-keeps-its-own-tmlu-records.md), points 1 and 4; point 4 *Proposed* there).
- **The current TMLU stands until a renegotiated one replaces it** in the team's own TMLU records (`bss:catalog/contract/tmlu-record-keeping`, guarantee 1; `bss:catalog/contract/tmlu-negotiation`, guarantee 1).
- **A review ends nobody's employment.** Only the Management Team ends employment ([invariant](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)); in this journey a termination is something the journey "leads to" in the Management Team, never a result of the review.
- **A review does not escalate.** Escalation to the Management Team is stage 4 and sits in Consensus decisions & escalation (`bss:capability/escalation-to-management-team`). On escalation the Management Team learns which steps were taken, never what was said (domain map, Decisions from review, "What is shared on escalation?").
- **Business Support's services hold nothing of it.** TMLU facilitation holds no TMLU record ([policy](../policies/tmlu-facilitation-holds-no-tmlu-record.md)); what is said in conflict coaching stays behind the confidentiality wall ([policy](../policies/coaching-content-stays-behind-confidentiality-wall.md)).

Not settled; each is an open question:

- The direct discussion does not settle the commitment and the member does not agree that it is unmet.
- A member with a personal stake in another member's review (the conflict-of-interest rule is Governance's and is not in a catalog).
- Conflict coaching of the team's own members: Business Support may coach its own team by a member not party to the matter (steward survey, Team Management 16), but no context-map row carries the matter from the team's own Responsibilities & TMLUs to Conflict coaching & advice (the journey's stage 3 gap).
- The member leaves the team, or starts a long absence, while a review is open.

## Rules it depends on

- [The Business Support Team keeps its own TMLU records](../policies/business-support-team-keeps-its-own-tmlu-records.md) (Business Support Team, draft).
- [TMLU facilitation holds no TMLU record](../policies/tmlu-facilitation-holds-no-tmlu-record.md) (Business Support Team, draft).
- [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- The TMLU procedures sit in Governance (Management domain map, Decisions from review, "Who owns the TMLU procedures?"). No catalog entry states them.

No new rule is written for this capability.

## Used by

- `bss:journey/unfulfilled-commitment-resolution`, "Resolving an unfulfilled TMLU commitment", stage 1, Direct discussion within the team.
- Not taken through phase 5 yet: `bss:journey/tmlu-review-cycle` (stages 1 and 2), `bss:journey/quarterly-tmlu-review` (2), `bss:journey/long-absence-cover` (4), `bss:journey/team-work-planning-cycle` (5).

## Specification

[`../specifications/tmlu-review.feature`](../specifications/tmlu-review.feature)

## Contract

[`../contracts/tmlu-review.md`](../contracts/tmlu-review.md) (draft)

## Personal data

A member's commitments, a flag or evidence set against them, that a named member's commitment is said not to be met, what is said in a review and its result are personal data, held in the team's own TMLU records, in Responsibilities & TMLUs. None of it is stored in this repository.

## Open questions

1. Settled; no longer open: the direct discussion is part of TMLU review (steward survey, Team Management 7, 7 December 2026). The journey's stage 1 gap can be closed in the graph.
2. **The TMLU procedures.** Governance owns them; their content is not recorded: the interval of a scheduled review ("quarterly" is a proposal in the operating model), who takes part, who may ask for one and how a result is reached. The only context-map row carries them to TMLU facilitation, not to the team's own Responsibilities & TMLUs.
3. Settled; no longer open: an unfulfilled commitment is one missed by its agreed date, and any member may raise it, the member concerned included (steward survey, Team Management 7, 7 December 2026). The glossary term "Unfulfilled TMLU commitment" needs the same wording.
4. **The hand-over to conflict coaching.** The graph relates this capability to Conflict coaching & advice; no context-map row carries it from the team's own Responsibilities & TMLUs (`bss.undecided.tmlu-commitment-coaching-for-team-without-link`). That Business Support may coach its own team by a member not party to the matter is settled (steward survey, Team Management 16).
5. **How the steps already taken become known on escalation.** The Management Team learns from Business Support which steps were taken (domain map); how the fact that a direct discussion was held reaches Escalation process history is not described (`bss:catalog/contract/escalation-process-history`, open question 1).
6. **What AI may read.** The mode lets AI flag commitments that no longer fit; nothing agreed says which agent may read a member's TMLU (for Data Management & Security). Who else in the team may read a TMLU is open in TMLU record keeping.
7. **Where the result of a review is kept and for how long**, and whether it is part of the TMLU record and under the same retention.
8. **What follows when the member disagrees** with the result, or with the finding that a commitment is not met.
9. **Whether the reviewed member takes part in decisions on their own TMLU,** and how a personal stake in another member's review is handled.
10. **Role question, parked:** who holds the Business Support TMLU record keeper role, and whether "member" needs a role of its own in the graph.
11. **Law.** No legal point is stated. Law on a review of an employee's commitments as an employment or performance record, and on what must be kept or disclosed of it (US federal and the states involved, which are not listed; Canada by province), has no source in the RAG.
