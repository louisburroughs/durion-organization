---
id: pt:catalog/capability/deadlock-escalation
status: accepted
steward: pt:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/deadlock-escalation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026, where a failed hiring consensus goes; what the outcome of an escalation yields)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md (Resolving a team's deadlock)
  - ontologies/business-support/domain-models/domain-map.md (Decisions from review, "What is shared on escalation?")
  - ontologies/business-support/domain-models/journey-map.md
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/contract/facilitation-and-mediation-requests
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - bss:catalog/contract/escalation-readiness-guidance
  - tech:catalog/contract/escalation-to-management
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 6 and 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-06, C-31, C-32)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (section 2; P-17; R-34, R-40, R-42)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-01 to K-07)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-038, bss4-059, C54)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, P-34, P-35, R-12)
---

# Deadlock escalation

Taking an issue that stays unresolved after direct discussion, renegotiation, facilitation and conflict coaching to the Management Team.

This capability is the team's own act of escalating. Seeking consensus is Consensus decision-making; asking Business Support for help is Facilitation, coaching and advice requests; resolving the escalated deadlock sits in the Management Team's Governance (`mgmt:capability/escalated-deadlock-resolution`). It resolves nothing itself.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team): "When consensus fails, Business Support can coach the team through it, advise it and facilitate ... If the team and facilitation both fail, the team's Consensus facilitator sends the matter to the Management Team for a decision and records that decision" (domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Governance in the Management Team ("receipt and resolution of escalations") and to Consensus facilitation & escalation support in the Business Support Team ("support for the escalation").

## Roles

- **Accountable:** Consensus facilitator (`pt:role/consensus-facilitator`), whose description includes "preparing an escalation when consensus fails, without any authority over members or decisions". It sends the matter to the Management Team and records the Management Team's decision (The Board, E-3; R-40, R-42, 10 December 2026).
- **Contributing:** the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`): receives the escalation (R-12).
- **Any member of the team** may decide to escalate once consensus facilitation has failed (Management decisions steward survey, Strategy & Governance 7; P-17); the members own the case (graph mode reason). No role is added for a team member as such (R-34, The Board's choice).
- **In the journey, on other sides:** Business Support's Consensus facilitator (`bss:role/consensus-facilitator`); in the Management Team, the Chief executive officer and the Chief technology officer at the resolution stage. The Management Team's Consensus facilitator, besides receiving the escalation, checks that facilitation took place, frames it for the Management Team's consensus and records the decision; the CEO stays accountable for the process (The Board, R-12, 11 December 2026; R-20).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Members decide to escalate and own the case; AI can assemble the record of steps already taken."

## Starts when

The team has sought consensus on a matter it must decide collectively, has not reached it, and the issue stays unresolved (graph description; trigger of `mgmt:journey/escalated-deadlock-resolution`: "A team cannot reach consensus on a matter"; stage 3, "Preparation and escalation to the Management Team").

## Ends when

The issue is with the Management Team (Governance) for a decision and still undecided in the team; and, when the Management Team gives its decision, the Consensus facilitator has recorded it as the Management Team's decision and routed it back to the team (E-3). Recording a decision the team then reaches is Team decision record.

## Exceptions

Settled by the sources:

- **The issue stays undecided in the team.** Escalating settles nothing; no vote or tie-breaker settles it meanwhile ([Consensus, never voting](../invariants/consensus-not-voting.md)).
- **Every matter goes to consensus facilitation first.** A decision to open a vacancy or to select a candidate that the team cannot reach by consensus goes first to Business Support's consensus facilitation, then by escalation to the Management Team (Management domain map, Decisions from review, 5 December 2026; `pt:catalog/contract/consensus-decision-making`, guarantee 8). For every matter, direct discussion and consensus facilitation come before escalation (coaching only where it applies), and any member may escalate once facilitation has failed; a reserved matter is referred, not escalated (Management decisions steward survey, Strategy & Governance 7).
- **The Management Team's decision on a hiring decision is input and the matter goes back to the team.** The team must then reach consensus itself before anything proceeds. No vacancy is opened and nobody is handed over for employment on the outcome of an escalation alone (Management domain map, Decisions from review, 5 December 2026; E-2; The Board, K-03, 10 December 2026: "management will give input and send it back to the team").
- **A hiring decision still without consensus after that input.** No vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need (The Board, K-04, 10 December 2026). This replaces the open question that asked what follows.
- **A binding decision does not set a member's TMLU.** A Management decision cannot stand in for a member's own agreement to a TMLU; it settles the team's position, and the TMLU is not agreed until the member agrees (The Board, K-05).
- **The Management Team's decision on a decision that belongs to the team binds it, but only after the team and facilitation have both failed.** A team that cannot reach consensus gets consensus facilitation: a Coaching & Advice member, outside the debate, helps the team reach consensus, and Business Support carries no messages between sides (The Board, K-01). Only if consensus still fails does the Management Team decide, and that decision binds the team (The Board, K-03; E-0, E-2), except on a hiring decision (above). It is recorded as the Management Team's decision, apart from the team's own consensus, by the Consensus facilitator (E-3). A matter that does not belong to a team (a reserved matter) is not decided this way (K-03). This replaces Strategy & Governance 6 for a team's own decisions.
- **A team never sends a matter to the board of directors.** The board of directors weighs in only when the Management Team cannot reach consensus, and that referral is recorded on the Management side (E-0, E-3). This supersedes the earlier route by which a team that still could not agree after the return sent the matter, with each member's position, to the board through Governance (open register, tech-066; second-register confirmation 6; open register 2, Q-086 and Q-087; The Board's answers C-02, C-06 item 2, and C-32 as far as it concerned the board's answer). The operation `hand-over-unresolved-matter` was removed.
- **A reserved matter is referred, not escalated.** It never comes to this capability (Strategy & Governance 7; open register 2, Q-046).
- **The escalation never carries the content of coaching.** The Management Team learns which earlier steps were taken from Business Support, "not the content of coaching" (Business Support domain map, Decisions from review, "What is shared on escalation?"; [coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md)). The team's own record of steps names the steps only.
- **A draft is not an escalation.** An AI agent may assemble the record of steps already taken; a member decides to escalate and the members own the case (graph mode reason, a candidate; Strategy & Governance 7).
- **An unfulfilled commitment goes to a TMLU review or direct renegotiation first.** That step is a condition before the team escalates; Business Support's coaching stays offered and is never a condition (steward survey, Management 10, 7 December 2026).
- **Business Support does not escalate for the team.** Its guidance on which steps remain declines to decide or to escalate (`bss:catalog/contract/escalation-readiness-guidance`, guarantee 3; code `bss.declined.escalation-decision-stays-with-team`). Asking for that guidance is not a condition of escalating.
- **A deadlock is persistent once facilitation has ended.** There is no separate test: once Business Support's facilitation has been tried and has ended, and the team states it still has no consensus, the matter may be escalated (The Board, P-34, 11 December 2026; P-17).
- **What an escalation holds.** Six items, in order: the decision needed, the options and the date needed; why it belongs to the team and is not a reserved matter; the steps taken, including that facilitation was held and has ended (with the date of the help-ended notice), with no content of coaching or facilitation; the positions, without naming members unless a member asks to be named; whether it is a hiring decision; and only the personal data the matter needs (The Board, P-35, 11 December 2026).
- **The team resolves the issue itself after escalating.** The team's consensus stands: the Consensus facilitator records it and withdraws the escalation, telling Governance only that the matter is settled in the team, and when. A decision handed back before the withdrawal stands as recorded; one that arrives after it is not recorded (fourth open register, pt4-038).
- **The board's answer on a referral.** Where the Management Team could not agree and referred the matter to the board of directors, the board's answer reaches the team on the same row as the Management Team's decision and is recorded as "The board's answer, given on the Management Team's referral", apart from the team's own consensus; on a hiring decision it is input (fourth open register, bss4-059; C54).
- **A stalled escalation.** The team is told at once if the Management Team finds it cannot agree, and in any case after 10 working days with no decision and every 10 working days after; each notice says only that the matter has stalled and at which step (The Board, P-09, 11 December 2026).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft).
- [Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support Team, draft).
- The two decisions of 5 December 2026 on where a failed hiring consensus goes and on what the outcome yields (Management domain map, Decisions from review). No policy or invariant in a catalog states them yet; they are carried by `pt:catalog/contract/consensus-decision-making`, guarantee 8.

## Used by

- `mgmt:journey/escalated-deadlock-resolution`, "Resolving a team's deadlock", stage 3, Preparation and escalation to the Management Team.
- Other journeys in the graphs, not taken through phase 5 here: `bss:journey/escalation-support` (stage 1), `bss:journey/tmlu-commitment-dispute` (stage 7), `bss:journey/compliant-path-design` (stage 6; that `uses` edge is to be removed, bss3-039, third open register: a reserved matter is referred to Compliance, not escalated).

## Specification

[`../specifications/deadlock-escalation.feature`](../specifications/deadlock-escalation.feature)

## Contract

[`../contracts/deadlock-escalation.md`](../contracts/deadlock-escalation.md) (draft). Cross-domain contract for the escalation crossing to Governance: [`../contracts/consensus-decisions-escalation-to-governance-escalations.md`](../contracts/consensus-decisions-escalation-to-governance-escalations.md) (draft).

## Personal data

An unresolved issue may concern named members (a disagreement over a TMLU commitment) or candidates (a selection). An escalation holds only the personal data the matter needs: a candidate by applicant reference only, a member named only if that member asks, and nothing about health, family or other protected matters (P-35). The team's record of the issue and of the steps taken is held in the team, in Consensus decisions & escalation. None of it is stored in this repository.

## Open questions

1. **Escalation procedure.** Settled (Strategy & Governance 7; second-register confirmation 16): direct discussion and consensus facilitation first, then any member may escalate. Settled (P-17, third open register): no test of being stuck; Business Support checks only that facilitation took place. The journey's stage 3 gap is for the steward.
2. **Steps that must come first.** Settled: for every matter direct discussion and consensus facilitation, coaching only where it applies (Strategy & Governance 7); for an unfulfilled commitment also a TMLU review or direct renegotiation (steward survey, Management 10).
3. **The decision to escalate.** Settled (Strategy & Governance 7): any member may escalate, alone, once facilitation has failed.
4. **Settled: what an escalation holds** (The Board, P-35, 11 December 2026; pt4-076). See Exceptions.
5. **Settled: the decision on other matters** (The Board, E-2 and K-03, 10 December 2026, superseding Strategy & Governance 6 and pt2-039 on this point): the Management Team's decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and not on a hiring decision, where it is input (Exceptions). The journey's outcome reads "The matter is resolved, by the team or by the Management Team" (graph text), which fits E-0.
6. **After escalating.** Settled (pt4-038, fourth open register, 11 December 2026): when the team reaches consensus itself after escalating, it withdraws the escalation (see Exceptions). The earlier settlement for a matter the team still could not agree after the return (to the board with each member's position, tech-066) is superseded by E-0 to E-3. Settled by K-04: when a hiring decision still has no consensus after the Management Team's input, no vacancy is opened, nobody is handed over, and the team may withdraw the need.
7. **Settled: the receiving role** (The Board, R-12, 11 December 2026; pt4-085): `mgmt:role/management-consensus-facilitator` receives a Product Team's escalation. Settled on the team's side: the Consensus facilitator sends and records (E-3; R-40, R-42). On the Management side the Management Team's Consensus facilitator records a referral to the board of directors (K-07).
8. **Settled: referral of a reserved matter** (open register 2, Q-046, 10 December 2026). A reserved matter is referred, not escalated (Strategy & Governance 7), so it raises `pt.not-permitted.matter-reserved-outside-team` here; `pt.undecided.escalation-without-failed-consensus` is no longer raised. The stage 6 `uses` of this capability in `bss:journey/compliant-path-design` is removed (bss3-039, third open register; `pt-management` and `mgmt-risk-compliance` consent); that journey's gap stays `bss-legal`'s.
9. **Law.** No legal point is stated. Whether an escalated workplace disagreement creates duties for the employer (US federal and the states involved, which are not listed; Canada by province) has no source in the RAG.
