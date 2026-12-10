---
id: pt:catalog/contract/deadlock-escalation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/deadlock-escalation
graph_nodes: [pt:capability/deadlock-escalation]
sources:
  - pt:catalog/capability/deadlock-escalation
  - pt:catalog/specification/deadlock-escalation
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/contract/facilitation-and-mediation-requests
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - bss:catalog/contract/escalation-readiness-guidance
  - tech:catalog/contract/escalation-to-management
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-073)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 11)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 6, 15 and 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-046, Q-086, Q-087)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-049)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-06, C-31, C-32)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (section 2; P-17; R-34, R-40, R-42)
---

# Deadlock escalation: capability contract

Promises the team's members that an issue they cannot resolve by consensus is sent to the Management Team for a decision only on a member's decision to escalate once Business Support's consensus facilitation (mediation) has failed, that every matter goes to consensus facilitation first, that nothing said in coaching goes with it, and that the Management Team's decision comes back and is recorded as the Management Team's: it binds the team, except on a hiring decision, where it is direction and the team must still reach consensus itself. The team never sends a matter to The Board; The Board weighs in only when the Management Team cannot reach consensus (The Board, E-0 to E-3, 10 December 2026, third open register `REVISIT.md`; they supersede tech-066, pt-116, pt2-039, Strategy & Governance 6 and 7 as far as they concern the outcome and the board, second-register confirmation 6, and C-02, C-06 item 2 and C-32 as far as they concern the board's answer binding a team). It sits in **Consensus decisions & escalation** (Product Team, Management domain). `mgmt:journey/escalated-deadlock-resolution` uses it at stage 3. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The unresolved issue | A matter the team must decide collectively and has not decided | Consensus decisions & escalation (`pt:capability/consensus-decision-making`, "No decision") | depends on the matter; held in the team's own records | always |
| A member's decision to escalate | That a member of the team has decided to escalate the issue; any member may, once consensus facilitation has failed, on the team's own statement, with no test of being stuck (Management decisions steward survey, Strategy & Governance 7; P-17) | A member of the team, recorded by the Consensus facilitator (`pt:role/consensus-facilitator`; no role is added for a member as such, R-34) | no | always |
| The steps already taken | Which steps the team has taken to resolve the issue (direct discussion, renegotiation, facilitation, conflict coaching); never the content of coaching | Consensus decisions & escalation; assembled with AI assistance (graph mode reason) | depends on the matter | always |
| That consensus facilitation has been tried | That Business Support's consensus facilitation was tried on the matter and consensus is still not reached | Consensus facilitation & escalation support, Business Support Team, on the Product Team context-map row "Requests for consensus facilitation on any matter ...; facilitation, and notice that help has ended, back" (Consensus decisions & escalation, two-way) | no | always (Strategy & Governance 7; for a hiring decision also the decision of 5 December 2026) |
| The Management Team's outcome | What the Management Team returns on the escalated issue | Governance, Management Team (context-map row "limits, contract signature, escalations", two-way) | depends on the matter | when an outcome is given |
| Each member's position | Each member's own position on a matter the team still cannot agree after an escalation's outcome has returned it | Consensus decisions & escalation; each member states their own (no role in the graph stands for a member) | yes | when the matter is sent to the board (Q-087) |
| The board's answer | The board's answer on a matter the team sent to it, brought back through Governance (`mgmt:capability/board-reporting` brings it in; `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome` sends it on) | Governance, Management Team, on the row that carried the matter out made two-way, "...; the board's answer back through Governance" (Product Team context map line 284; drawn by the cartographer) | depends on the matter | when the board has answered (Q-086, option B; The Board's answer C-02) |

Guidance from Business Support on which resolution steps remain (`bss:capability/escalation-readiness-guidance`) may inform the members; it is not an input this capability waits for.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The escalated issue | That the team has an issue it cannot resolve by consensus, what the issue is and which steps have been taken | Governance, Management Team (context-map row "limits, contract signature, escalations"; Management map: "escalated deadlocks in"); submitted by the Team governance liaison (`pt:role/team-governance-liaison`) | depends on the matter; what it may hold is Open (open question 5) |
| That the issue is escalated and still undecided | A fact about the issue | Consensus decisions & escalation (Consensus facilitator) | no |
| The outcome as returned to the team | Direction that returns the matter to the team: for a hiring decision, and for any other matter, binding only on a reserved matter (Management Strategy & Governance 6; open register 2, pt2-039) | Consensus decisions & escalation, for the team's own consensus (`pt:capability/consensus-decision-making`); routed by the Team governance liaison | depends on the matter |
| The unresolved matter, for the board | A matter the team still cannot agree after an escalation's outcome has returned it, with each member's position; the team only sends it, and Governance puts it to the board (Q-087; second-register confirmation 6) | Governance, Management Team, on the row "A matter the team still cannot agree after an escalation's outcome has returned it to the team, put to the board through Governance" (Product Team context map line 284); event `pt:event/deadlock-escalation/unresolved-matter-handed-over` | depends on the matter |
| The board's answer, as recorded | The board's answer, recorded as the board's answer and kept apart from the team's own consensus; it binds the team, except on a hiring decision where it is direction and the team must still reach consensus (The Board's answers C-02 and C-32, 10 December 2026) | Consensus decisions & escalation (Consensus facilitator); routed by the Team governance liaison | depends on the matter |

## Preconditions

1. The team has sought consensus on the issue and has not reached it (scenario "An issue the team cannot resolve by consensus is taken to the Management Team"; made true by `pt:capability/consensus-decision-making`, error row `pt.declined.consensus-not-reached`). A reserved matter is referred, not escalated, so it never comes here (Strategy & Governance 7; Q-046, second confirmation cycle).
2. A member of the team has decided to escalate; any member may do so alone once consensus facilitation has failed (scenario "A drafted escalation is not an escalation"; graph mode reason, a candidate; Management decisions steward survey, Strategy & Governance 7).
3. For every matter: direct discussion (the team has sought consensus, precondition 1) and Business Support's consensus facilitation have been tried and consensus is still not reached; coaching is a step only where it applies (Strategy & Governance 7). For a hiring decision this was already decided (scenario "A hiring decision is escalated only after consensus facilitation"; Management domain map, Decisions from review, 5 December 2026; `pt:catalog/contract/consensus-decision-making`, guarantee 8).
4. For a commitment a member has not fulfilled: a TMLU review or a direct renegotiation has been held first (scenario "An unfulfilled commitment is escalated only after a TMLU review or renegotiation"; made true by `pt:capability/tmlu-review` or `pt:capability/tmlu-negotiation`; steward survey, Management 10). Business Support's coaching stays offered and is never a condition.
5. For sending a matter to the board: an escalation's outcome has returned the matter to the team and is recorded, and the team has sought consensus on it again and still not reached it (open register, tech-066; second-register confirmation 6; Q-087).

## Guarantees

1. An issue that meets the preconditions is taken to the Management Team (Governance) for resolution (scenario "An issue the team cannot resolve by consensus is taken to the Management Team"; domain map, "unresolved issues go to the Management Team").
2. The issue stays undecided in the team while it is escalated; no vote or tie-breaker settles it (same scenario; `pt:catalog/invariant/consensus-not-voting`).
3. No matter is escalated before Business Support's consensus facilitation has been tried (scenario "A hiring decision is escalated only after consensus facilitation", for a hiring decision; Strategy & Governance 7 for every matter, no scenario yet).
4. An outcome the Management Team gives is routed back to the team. For a hiring decision it is direction and is never recorded or used as the team's decision: the team must reach consensus itself, and no vacancy is opened and nobody is handed over for employment on the outcome alone (scenario "The outcome of an escalated hiring decision returns the matter to the team"; Management domain map, Decisions from review, 5 December 2026). On a matter that is not a hiring decision the outcome is likewise direction that returns the matter to the team, binding only on a reserved matter; Governance reaches it by Management Team consensus (scenario "The outcome on a matter other than a hiring decision returns the matter to the team"; Management decisions steward survey, Strategy & Governance 6; open register 2, pt2-039). A team that still cannot agree after the return sends the matter to The Board with each member's position (open question 7; tech-066), through Governance, which puts the matter to the board (second-register confirmation 6; guarantee 9).
5. Nothing is taken to the Management Team on a draft alone: an AI agent may assemble the record of steps already taken and draft the escalation, and a member decides to escalate and the members own the case (scenario "A drafted escalation is not an escalation").
6. The escalation and the record of steps already taken name the steps and never hold the content of coaching (scenario "The escalation names the steps taken and never the content of coaching"; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
7. It resolves nothing itself: the resolution sits in Governance (`mgmt:capability/escalated-deadlock-resolution`; Management domain map, "It resolves issues escalated when teams cannot reach consensus"). No scenario.
8. An unfulfilled commitment is not escalated before a TMLU review or a direct renegotiation; conflict coaching is never required first (scenario "An unfulfilled commitment is escalated only after a TMLU review or renegotiation"; steward survey, Management 10).
9. A matter that meets precondition 5 is sent to Governance with each member's position, and that is the team's whole step: putting it to the board is Governance's step. There is no second escalation, nothing is decided for the team, no position is recorded on a member's behalf, and the status quo stands until the board answers; Business Support's consensus facilitation may be offered again (scenario "A matter the team still cannot agree after an escalation's outcome is sent to the board through Governance"; Q-087; tech-066; second-register confirmation 6).
10. The board's answer comes back through Governance and is recorded as the board's answer, kept apart from the team's own consensus; it binds the team on every matter except a hiring decision, where it is direction: the team must still reach consensus itself, no vacancy is opened and nobody is handed over for employment on the board's answer alone (scenarios "The board's answer binds the team and is recorded as the board's answer" and "The board's answer on a hiring decision is direction"; The Board's answers C-02 and C-32 "The board's answer binds the team and is recorded as the board's answer"; Q-086, option B; The Board's answer C-02, 10 December 2026).

## Error behaviour

Codes with the prefix `pt` are new with this contract unless marked (exists); the others exist in the named team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not sought consensus on the issue | `pt.not-ready.consensus-not-sought` | Nothing is escalated | Take the matter to the team's consensus decision (Consensus decision-making) |
| No member has decided to escalate (only a draft exists, prepared by an AI agent or a role) | `pt.not-ready.escalation-not-decided-by-members` | Nothing is taken to the Management Team; a draft stays in the team | Put the draft to the team's members; any member may decide to escalate once facilitation has failed (Strategy & Governance 7) |
| A matter is to be escalated and Business Support's consensus facilitation has not been tried | `pt.not-ready.consensus-facilitation-not-tried` | The matter is not escalated and stays undecided | Ask Business Support for consensus facilitation first (Facilitation and mediation requests; Strategy & Governance 7, and for a hiring decision the decision of 5 December 2026) |
| An unfulfilled commitment is to be escalated and no TMLU review or direct renegotiation has been held | `pt.not-ready.tmlu-review-not-held` (exists) | Nothing is escalated (guarantee 8) | Hold a TMLU review or renegotiate the commitment directly first (steward survey, Management 10) |
| It matters what the escalation may hold about named members or candidates | `pt.undecided.escalation-content` | Open: only what the issue is and which steps were taken is passed on | Stop and raise the open question (open question 5) |
| The record of steps or the escalation would hold what was said in coaching | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | No coaching content is held or passed on (guarantee 6) | Name the steps only |
| A reserved matter is to be escalated (for example a constraint referred from compliant-path design) | `pt.not-permitted.matter-reserved-outside-team` (exists) | Nothing is escalated | Take it to where it is reserved (referred, not escalated; Strategy & Governance 7; Q-046) |
| A matter that is not reserved is to be escalated without a failed consensus after consensus facilitation | `pt.not-ready.consensus-facilitation-not-tried` | Nothing is escalated | As in the row above for that code (Q-046) |
| The outcome of an escalated matter that is not a reserved matter (a hiring decision or any other), or the board's answer, is to be recorded or used as the team's own consensus decision | `pt.declined.escalation-outcome-not-the-teams-decision` | Nothing stands as the team's own consensus; for a hiring decision no vacancy is opened and nobody is handed over on an escalation's outcome (guarantee 4); the board's answer is recorded as the board's answer (guarantee 10) | Take the matter, with the direction, back to the team's consensus decision; record the board's answer as the board's answer |
| An outcome or the board's answer is to be recorded, an escalation read, or a matter sent to the board, and no such issue has been drafted or escalated, or no escalation's outcome has returned it | `pt.not-found.no-escalated-issue` | Nothing is recorded and nothing is sent | Check which issue is meant |
| A matter is to be sent to the board and the team has not sought consensus on it again since the escalation's outcome returned it | `pt.not-ready.consensus-not-sought` | Nothing is sent (precondition 5) | Take the matter, with the direction, to the team's consensus decision first |
| The team reaches consensus on the issue, or the matter falls away, after it has been escalated | `pt.withdrawn.escalated-issue-resolved-in-team` | Open; the handling is not recorded | Tell Governance; raise the open question (open question 7) |

The earlier rows for `pt.undecided.persistent-deadlock-criteria`, `pt.undecided.escalation-procedure-not-defined` and `pt.undecided.who-decides-to-escalate` were removed on 10 December 2026: Strategy & Governance 7 settles which steps come first and who may escalate, the row to Governance carries the escalation, and confirmation 6 the route to The Board (second-register confirmations 15 and 16). The row for `pt.undecided.escalation-without-failed-consensus` was removed in the second confirmation cycle (Q-046, 10 December 2026): a reserved matter is referred, not escalated (Strategy & Governance 7), and any other matter without a failed consensus is caught by `pt.not-ready.consensus-facilitation-not-tried`.

Business Support telling the Management Team the steps already taken is not this capability: that exchange is between the two of them (Business Support domain map, "What is shared on escalation?").

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 2.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 6.
- Precondition 3 and guarantees 3 and 4 rest on the decisions of 5 December 2026 (Management domain map, Decisions from review); guarantee 4 for other matters rests on Management Strategy & Governance 6 (open register 2, pt2-039); precondition 2, and precondition 3 and guarantee 3 for other matters, rest on Strategy & Governance 7. Precondition 5 and guarantee 9 rest on tech-066, second-register confirmation 6 and Q-087; guarantee 10 on Q-086 and The Board's answer C-02 (10 December 2026). No policy or invariant in a catalog states them yet.
- Guarantee 5 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only. Proposed; the two edges with `bss:capability/consensus-facilitation` and `pt:capability/facilitation-and-mediation-requests` follow Q-049 (edge type a Proposal, confirmed by The Board, C-31, 10 December 2026) and are for the steward to put in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/deadlock-escalation` | requires | `pt:capability/consensus-decision-making` | Precondition 1 holds only because the team sought consensus and that capability gave "consensus not reached" (journey stage 1 before stage 3; trigger "A team cannot reach consensus on a matter") |
| `pt:capability/facilitation-and-mediation-requests` | precedes | `pt:capability/deadlock-escalation` | Stage 1 before stage 3. Every request for consensus facilitation goes through this capability (Management 11); the condition on escalation is carried by `deadlock-escalation` `requires` `bss:capability/consensus-facilitation`. Order only (Q-049) |
| `pt:capability/tmlu-review` | precedes | `pt:capability/deadlock-escalation` | Precondition 4 and guarantee 8, for an unfulfilled commitment only and not `requires`; the edge is not drawn the other way round (open register, pt-073) |
| `pt:capability/deadlock-escalation` | requires | `bss:capability/consensus-facilitation` | Precondition 3, guarantee 3 and the error row `pt.not-ready.consensus-facilitation-not-tried`: consensus facilitation has been **tried** (not that it succeeded), for every matter (Strategy & Governance 7; Business Support Coaching & Advice 1; `facilitation-and-mediation-requests` guarantee 4). Not for a reserved matter, which is referred, not escalated. Consensus facilitation only, not conflict coaching, mediation or escalation-readiness guidance. Replaces `bss:capability/consensus-facilitation` `precedes` this capability (Q-049) |
| `pt:capability/deadlock-escalation` | parallel_with | `bss:capability/escalation-readiness-guidance` | Same stage 3; the guidance tells the team which steps remain and nothing waits for it (`bss:catalog/contract/escalation-readiness-guidance`, guarantee 3 and `bss.not-ready.escalation-readiness-check-not-requested`) |
| `pt:capability/deadlock-escalation` | triggers | `mgmt:capability/escalated-deadlock-resolution` | Guarantee 1: the escalated issue is what Governance resolves (graph relation "receipt and resolution of escalations"; stage 3 to stage 6) |
| `pt:capability/deadlock-escalation` | precedes | `bss:capability/escalation-process-history` | Stage 3 before stage 4: on escalation the Management Team asks Business Support which steps were taken (Business Support domain map). The team does not start that exchange, so not `triggers` |

No typed edge is proposed from this capability to `mgmt:capability/board-reporting` for a matter sent to the board: Governance receives it (`mgmt:operation/board-reporting/propose-board-pack`, Q-087), and no decision names an edge type. No edge to `bss:capability/escalation-to-management-team` or `tech:capability/escalation-to-management` (same stage): they are the other teams' counterparts, used by whichever team is deadlocked. No edge to `pt:capability/team-decision-record` (stage 7) beyond the order of the stages: that record holds a decision the team reached by consensus, and whether an escalation's outcome is recorded there is not stated.

## Links

- Capability entry: [`../capabilities/deadlock-escalation.md`](../capabilities/deadlock-escalation.md)
- Specification: [`../specifications/deadlock-escalation.feature`](../specifications/deadlock-escalation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`coaching-content-stays-behind-confidentiality-wall`](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Product Team domain map, Management domain row "Consensus decisions & escalation" and open question 2. Management domain map, Decisions from review, 5 December 2026 ("When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?", which names the Product Team route; "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"). Business Support domain map, Decisions from review, "What is shared on escalation?".
- Capability contracts it follows or hands to: [`consensus-decision-making.md`](consensus-decision-making.md), [`facilitation-and-mediation-requests.md`](facilitation-and-mediation-requests.md); Business Support Team: [`escalation-readiness-guidance`](../../../business-support/knowledge-catalog/contracts/escalation-readiness-guidance.md); Technical Team's counterpart: [`escalation-to-management`](../../../technical/knowledge-catalog/contracts/escalation-to-management.md). `mgmt:capability/escalated-deadlock-resolution` is being written in the same run.
- Cross-domain contracts it relies on: [`consensus-decisions-escalation-to-governance-escalations.md`](consensus-decisions-escalation-to-governance-escalations.md) (draft), for the escalation crossing to Governance and the outcome coming back.

## Open questions

1. Settled (Management decisions steward survey, Strategy & Governance 7; second-register confirmation 16): direct discussion and consensus facilitation come before escalation, and any member may escalate once facilitation has failed. No step here waits on criteria for a "persistent deadlock"; whether the domain map's open question 2 needs any as policy content is parked (open register 2, pt2-067, P).
2. Settled: the Product Team context-map row "Requests for consensus facilitation on any matter, and for a check of remaining steps; facilitation, and notice that help has ended, back" (Consensus decisions & escalation, two-way, Business Support Team) carries the input "That consensus facilitation has been tried".
3. Settled (Strategy & Governance 7): for every matter, direct discussion and consensus facilitation come first, and coaching only where it applies; for an unfulfilled commitment also a TMLU review or direct renegotiation, never conflict coaching as a condition (precondition 4; steward survey, Management 10). Strategy & Governance 7 also says Escalated deadlock resolution asks Business Support for the steps already taken; whether the Management Team may send an escalation back for more steps is for `mgmt-strategy-governance`.
4. Settled (Strategy & Governance 7): any member may escalate, alone, once facilitation has failed.
5. What an escalation holds, and how a matter resting on a member's TMLU or on candidates is put without content that stays in the team.
6. Settled (Management decisions steward survey, Strategy & Governance 6; open register 2, pt2-039): on a matter that is not a hiring decision the Management Team's outcome is direction that returns the matter to the team, binding only on a reserved matter (guarantee 4). The row for `pt.undecided.escalation-outcome-for-other-matters` was removed.
7. What happens when the team resolves the issue itself after escalating. Settled for a matter returned to the team that it still cannot agree (open register, tech-066, Board choice): there is no second escalation to Governance; nothing is decided for the team and the status quo stands, and the team sends the matter to The Board with each member's position; facilitation may be offered again. It applies to every matter, as the hiring route does. Settled in the second confirmation cycle (10 December 2026): the team's step is only the sending to Governance (`hand-over-unresolved-matter`, Q-087; guarantee 9); the board's answer comes back through Governance, is recorded as the board's answer and binds the team, except on a hiring decision (Q-086; The Board's answers C-02 and C-32; guarantee 10). Still open: what happens when the team reaches consensus itself after escalating, before an outcome comes back (`pt.withdrawn.escalated-issue-resolved-in-team`).
8. Settled (Q-046, second confirmation cycle, 10 December 2026): a reserved matter is not referred here; it is referred, not escalated (Strategy & Governance 7), and raises `pt.not-permitted.matter-reserved-outside-team`. `pt.undecided.escalation-without-failed-consensus` is no longer raised. The stage 6 gap of `bss:journey/compliant-path-design` stays `bss-legal`'s and is not touched by this.
9. Which Management Team role receives the escalation.
10. Guarantee 7 has no scenario.
11. No legal point is stated; none has a source in the RAG.
12. What a matter sent to the board holds beyond each member's position is as open as open question 5. Which role sends it and which role records the board's answer are role questions (Management domain map open question 13).
