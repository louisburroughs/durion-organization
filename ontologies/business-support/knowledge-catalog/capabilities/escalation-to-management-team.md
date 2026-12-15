---
id: bss:catalog/capability/escalation-to-management-team
status: accepted
steward: bss:role/bss-consensus-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/escalation-to-management-team]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - bss:catalog/capability/consensus-decision-making
  - bss:catalog/contract/consensus-decision-making
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Conflict 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 6 and 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-086)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (section 2; bss3-043; R-12; P-17)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-02, K-03, K-04)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-059, bss4-060; W rows bss4-016)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, R-12)
---

# Escalation to Management Team

Taking an issue the Business Support Team cannot resolve by consensus, after facilitation, to the Management Team for a decision, and referring to it an issue that crosses teams or cannot wait for consensus. In *Resolving a team's deadlock* it is used at stage 3, "Preparation and escalation to the Management Team".

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Business Support Team's **Team Management** domain ("Making the team's own collective decisions by consensus. Unresolved issues go first to consensus facilitation by a Coaching & Advice member who steps outside the debate and helps the team reach consensus (Business Support carries no message between sides), then to the Management Team for a decision, which returns to the team on a hiring decision", Business Support domain map). The subdomain says where the responsibility sits; it does not act. This is the team's own escalation; helping *other* teams escalate sits in Coaching & Advice.

The graph relates the capability to:

- Strategy & Governance, Management Team: "intake and resolution of escalated deadlocks" ("resolving escalated deadlocks", Management domain map, Governance).
- Consensus facilitation & escalation support, Business Support Team: "report of which earlier steps were taken".
- Enterprise risk, Management Team: "declaration and coordination of an emergency that crosses teams or cannot wait for consensus".

The Business Support context map (Management Team table) carries, from this subdomain, two-way rows to Governance: the team's own unresolved matters (hiring decisions and any other) and a first TMLU still not agreed, each for the Management Team's decision, with the decision back (The Board, E-0 to E-3). They are realized by two cross-domain contracts: [`consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated`](../contracts/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md) for a hiring decision and [`consensus-decisions-escalation-to-governance-escalated-matters`](../contracts/consensus-decisions-escalation-to-governance-escalated-matters.md) for any other matter (fourth open register, bss4-016). A third row, "Referral of a possible emergency, to Enterprise risk", carries an emergency referral; it has no contract yet (Open question 2).

## Roles

- **Accountable:** Business Support consensus steward (`bss:role/bss-consensus-steward`): "convening the Business Support Team's own consensus decisions, keeping their record, and carrying unresolved issues to the Management Team, without authority over members" (graph). It sends the matter to the Management Team and records the Management Team's decision: The Board gave this task to each team's "Consensus facilitator" (E-3, `open-register-3/REVISIT.md`); in the Business Support Team the role that convenes and records the team's own consensus is the consensus steward, because `bss:role/consensus-facilitator` is Coaching & Advice's role, which helps other teams and must stay outside the team's own debate (The Board, K-02, 10 December 2026: the consensus steward sends and records, not the Coaching & Advice facilitator). The role is held by a member the team chooses by consensus, rotating at the quarterly TMLU review, and the steward never takes part in facilitating the same matter (The Board, R-12, 10 December 2026, option A as worded in `open-register-3/CHOICES.md`; bss3-080).
- **Contributing:** none in the graph.
- **Who judges and presents the issue:** the Business Support Team's members ("Members judge that consensus has failed and present the issue", graph mode reason). No role in the graph stands for "a member", so none is named.
- **On the other side:** in `bss:journey/unresolved-issue-escalation`, stage 3, the Chief executive officer (`mgmt:role/chief-executive-officer`). In `mgmt:journey/escalated-deadlock-resolution`, stage 6, the Chief executive officer, the Chief technology officer, the Governance rules steward and the Management Team consensus facilitator. The Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) receives a team's escalation, checks that facilitation took place, frames it for the Management Team's consensus and records the decision and any referral to the board of directors; the CEO stays accountable for the process (The Board, R-12, option A, fourth open register).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Members judge that consensus has failed and present the issue; AI drafts the escalation record from the steps already taken."

So an AI agent may draft the escalation record in a session a person is driving; it neither judges that consensus has failed nor takes an issue to the Management Team.

## Starts when

"The team cannot reach consensus, or an issue crosses teams or cannot wait for consensus" (`bss:journey/unresolved-issue-escalation`, trigger). In the journeys that use it:

- `mgmt:journey/escalated-deadlock-resolution`, stage 3: a decision the team cannot reach by consensus is still unresolved after facilitation and conflict coaching (stages 1 and 2).
- `bss:journey/unresolved-issue-escalation`, stage 2: the team has recognised that consensus has failed (stage 1; "The point at which the team treats consensus as failed is not defined", gap).
- `bss:journey/unfulfilled-commitment-resolution`, stage 4: an unfulfilled TMLU commitment is still unresolved after direct discussion, renegotiation and conflict coaching.
- `bss:journey/service-complaint-resolution`, stage 4: no remedy is agreed with the complaining team. A service complaint between teams uses the same route (Management Strategy & Governance 7; open register 2, pt2-039); the stage gap that says it is not decided is listed for the graph.
- A hiring decision (to open a vacancy, or to select a candidate) on which consensus is still not reached after consensus facilitation (Business Support domain map, Decisions from review, 5 December 2026).

## Ends when

The issue has been taken to the Management Team for a decision (Governance), or referred to it as an emergency (Enterprise risk), and the Management Team's decision has been recorded by the consensus steward (E-3, `open-register-3/REVISIT.md`). `bss:journey/unresolved-issue-escalation` puts the recording and application in Team decision log (stage 4).

The resolution is not this capability: it is Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`), in Governance. Declaring and coordinating an emergency is not this capability either: it sits in the Management Team's Enterprise risk.

## Exceptions

Settled by a source:

- **The path (The Board, E-0 to E-3, 10 December 2026; `open-register-3/REVISIT.md`).** A matter the team cannot reach by consensus goes to Business Support for facilitation (for this team's own disagreement, a Coaching & Advice member who steps outside the debate), then to the **Management Team for a decision**. The consensus steward sends it and records the Management Team's decision. The team never sends a matter to the board of directors itself: The board of directors weighs in only when the Management Team cannot reach consensus, and that referral is recorded on the Management side. This replaces the earlier route through Governance to the board of directors "with each member's position" (Strategy & Governance 6 and 7, pt2-039 and C-32 as far as they concern it).
- **A hiring decision goes to facilitation first.** The same route as every other matter: consensus facilitation first (Consensus facilitation & escalation support), then the Management Team (Business Support domain map, Decisions from review, 5 December 2026; E-0).
- **The Management Team's decision on a hiring decision is not the team's decision.** It is input: the matter goes back to the team, which must then reach consensus itself, and no vacancy is opened and nobody is handed over for employment on it alone (E-2; K-03 and K-04; on opening a vacancy, L-29a (it binds) is the Management Team's own case only, The Board, round 5b, 15 December 2026; Management domain map, Decisions from review, 5 December 2026; [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md), guarantee 8).
- **The matter stays undecided in the team until the Management Team decides.** A matter without consensus is not a decision of the team, and no vote or tie-breaker settles it ([Consensus decision-making](consensus-decision-making.md), Exceptions, "No consensus").
- **The team does not lead an emergency that crosses teams.** "Does Business Support lead emergencies that cross teams? No. The Management Team declares and coordinates them and makes the binding decisions. Business Support keeps coordinating security incidents below that level" (Business Support domain map, Decisions from review). The capability refers; it does not declare.
- **What the Management Team learns of the earlier steps is the process history only.** "Only that process history is shared, not the content of coaching" (Business Support domain map, Decisions from review, "What is shared on escalation?"; [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md)). That report sits in Consensus facilitation & escalation support (`bss:capability/escalation-process-history`), not here; the escalation record drafted here names steps, never what was said in coaching.

- **The team's own disagreement is facilitated like any other team's.** A Coaching & Advice member who is not party to the matter facilitates it, so the step that comes before a hiring decision is escalated can be tried for this team too (steward survey, Coaching & Advice 6, 7 December 2026; the earlier "parked, not decided" is settled).
- **Every matter goes through direct discussion and facilitation first.** Direct discussion and consensus facilitation must come before escalation, coaching only where it applies; a service complaint between teams uses the same route; a reserved matter is referred, not escalated (Management `decisions-steward-survey.md`, Strategy & Governance 7, kept where E-0 to E-3 do not replace it). Any member may call for escalation once facilitation was tried and brought no consensus, on the team's own statement; Business Support checks only that facilitation took place (The Board, P-17, 10 December 2026). The consensus steward then sends the matter (E-3).
- **The Management Team's decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (not on a hiring decision).** The Management Team decides the matter by its own consensus. Its decision binds the Business Support Team on every matter but a hiring decision, where it is input and the matter goes back to the team and the team must still reach consensus (The Board, E-2, 10 December 2026). It is recorded as the Management Team's decision, kept apart from the team's own consensus. This replaces "direction, binding only on a reserved matter" (Strategy & Governance 6).
- **The team does not go to the board of directors.** There is no second step from the team: a matter the Management Team has decided is settled for the team (or, on a hiring decision, back with the team for its own consensus). The board of directors weighs in only when the Management Team cannot reach consensus, and that referral and the board's answer are recorded on the Management side (E-0, E-3). This replaces the earlier route "to the board of directors with each member's position, through Governance" (pt2-039; open register 2, confirmation point 6; C-02 A; Q-086 option B; C-32 as far as it concerns the board's answer binding a team), and the operation `record-board-referral` agreed in round 2 (bss3-043) is not added.
- **The board's answer comes back on the same row.** Where the Management Team could not agree and referred the matter to the board of directors, the board's answer reaches the team on the row that carries the Management Team's decision back; no row runs between the team and the board of directors. The consensus steward records it as "The board's answer, given on the Management Team's referral", apart from the team's own consensus. It binds the team on a decision that belongs to the team; on a hiring decision it is input and the matter goes back to the team (fourth open register, bss4-059; K-03, K-04).
- **A stalled matter stays escalated.** If the Management Team has not decided, it tells the team at once when it finds it cannot agree, and in any case after 10 working days with no decision and every 10 working days after that; each notice says only that the matter has stalled and at which step (The Board, P-09, fourth open register). The matter stays undecided in the team.
- **An unfulfilled TMLU commitment takes the same route.** There is no separate route: facilitation is the same as for any matter, and the steps already taken are reported as for any matter. The Management Team's decision binds on the team's matter after the team and facilitation have both failed, but it cannot set or change the member's commitments (K-05); where a way through needs a changed commitment, it goes back to the team and the member as a TMLU revision. A case that may lead to termination leaves this route for Employment & separation (fifth open register, bss5-057, option A, worded by `bss-coaching-advice`).
- **A risk that cannot wait is referred, not reported.** A risk the team finds between quarterly risk reports goes into the next report; one that cannot wait goes to Enterprise risk as a referral of a possible emergency, from this capability (fourth open register, bss4-060; Team risk reporting).
- **No persistent-deadlock criteria are needed.** Any member may escalate once consensus facilitation has failed, so the "criteria for persistent deadlock" the operating model lists as "To define" (evidence only) do not gate an escalation (steward survey, Conflict 4 and Coaching & Advice 1; open register 2, confirmation point 16, which retires `bss.undecided.own-persistent-deadlock-criteria`).

Not settled; each is an open question:

- What makes an issue one that "cannot wait for consensus", and the contract for the emergency-referral row.

## Rules it depends on

No new rule was written.

- [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team catalog), as far as the sources extend it to every team: an unresolved matter is undecided, never outvoted.
- [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md), guarantee 8 of its contract: the route for a hiring decision and what its outcome yields.
- [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md): what an escalation record may say of earlier coaching.
- Recorded decisions with no catalog entry, cited directly: Business Support domain map, Decisions from review, "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (5 December 2026), "What is shared on escalation?" and "Does Business Support lead emergencies that cross teams?"; Management domain map, Decisions from review, the rows of 5 December 2026 on the route and on what the outcome of an escalation yields.

The operating model's section "Consensus, not voting" ("an unresolved issue must be escalated to the Management Team") is evidence, not policy.

## Used by

- `mgmt:journey/escalated-deadlock-resolution`, "Resolving a team's deadlock", stage 3, Preparation and escalation to the Management Team.
- `bss:journey/unresolved-issue-escalation` (stage 2, Hand-over of the issue with the steps already taken).
- `bss:journey/unfulfilled-commitment-resolution` (stage 4, Escalation to the Management Team).
- `bss:journey/service-complaint-resolution` (stage 4, Escalation when no remedy is agreed).
- `bss:journey/escalation-support` (stage 1, Escalation by the team).

The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/escalation-to-management-team.feature`](../specifications/escalation-to-management-team.feature)

## Contract

[`../contracts/escalation-to-management-team.md`](../contracts/escalation-to-management-team.md) (draft). The crossing of an escalated hiring decision to the Management Team: [`../contracts/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md`](../contracts/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md) (draft); of any other matter: [`../contracts/consensus-decisions-escalation-to-governance-escalated-matters.md`](../contracts/consensus-decisions-escalation-to-governance-escalated-matters.md) (draft).

## Personal data

What an escalated issue holds depends on the matter. A hiring decision concerns candidates; an unfulfilled TMLU commitment concerns a member. The issue and the escalation record are held in the team's own records, in Consensus decisions & escalation, and, once escalated, in Governance; none is stored in this repository. The content of a TMLU stays in the team's own TMLU records ([The Business Support Team keeps its own TMLU records](../policies/business-support-team-keeps-its-own-tmlu-records.md)); how an escalated TMLU matter is put without it is not recorded (Open questions 7).

## Open questions

1. Settled; no longer open: the escalation rows from Consensus decisions & escalation to Governance are two-way for every matter (E-0 to E-3), and both have a cross-domain contract (fourth open register, bss4-016). The decision, the board's answer and the stall notice come back as `management-decision-returned`, `board-answer-returned` and `escalation-stalled` from `mgmt:capability/escalated-deadlock-resolution` (fifth open register, pt5-042, mgmt5-006).
2. **The emergency referral.** The row "Consensus decisions & escalation | Referral of a possible emergency, to Enterprise risk" exists (Business Support context map, Management Team table), and a risk between quarterly reports that cannot wait goes on it (bss4-060). Still open: what makes an issue one that cannot wait, and the row's contract and event.
3. Settled; no longer open: Business Support's own disagreement is facilitated by a Coaching & Advice member who is not party to it (steward survey, Coaching & Advice 6, 7 December 2026).
4. Settled; no longer open: no criteria for a persistent deadlock are needed; any member may escalate once consensus facilitation has failed (steward survey, Conflict 4 and Coaching & Advice 1; open register 2, confirmation point 16). The stage 1 gap of `bss:journey/unresolved-issue-escalation` that names the criteria is listed for the graph.
5. Settled; no longer open: direct discussion and consensus facilitation come first on every matter (Strategy & Governance 7), and the Management Team's decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself) (The Board, E-2, 10 December 2026, which replaces "binding only on a reserved matter"). The outcome of `bss:journey/unresolved-issue-escalation` ("The Management Team has resolved the issue, and the team has recorded and applied the resolution") fits E-2 except on a hiring decision; listed for the graph.
6. Settled; no longer open: an unresolved service complaint between teams uses the same route (Strategy & Governance 7; pt2-039). The stage 4 gap of `bss:journey/service-complaint-resolution` is listed for the graph.
7. **What an escalation record holds**, and how a matter that rests on a member's TMLU or on candidates is put to Governance without content that stays in the team. Not recorded.
8. Settled; no longer open: the Management Team's Consensus facilitator receives the escalation and records the decision; the Management Team decides by its own consensus (The Board, R-12, option A, fourth open register).
9. **Whether the team itself tells the Management Team which steps it has taken.** The graph's mode reason has AI draft "the escalation record from the steps already taken"; the recorded decision has the Management Team learn the process history from Business Support's Coaching & Advice domain. When the escalating team is Business Support itself, both are the same team; whether the two reports are one is not recorded.
10. **What happens when the team resolves the issue itself after escalating** is not recorded. Settled: the team sends nothing to the board of directors; the Management Team decides, and a referral to the board of directors is the Management Team's own, recorded on its side (E-0, E-3). No `record-board-referral` operation is added here (bss3-043 is superseded by E-0 to E-3).
11. Settled; no longer open: the consensus steward records the Management Team's decision here (`record-escalation-outcome`; E-3), and Team decision log keeps it in the team's record.
12. Settled; no longer open: any member may escalate once facilitation has failed (Management Strategy & Governance 7; pt2-039).
13. Settled; no longer open: the consensus steward is a member the team chooses by consensus, rotating at the quarterly TMLU review (The Board, R-12, 10 December 2026). E-3's "Consensus facilitator" means this role in the Business Support Team (The Board, K-02, 10 December 2026).
14. Settled; no longer open: The board's answer reaches the team on the row that carries the Management Team's decision back and is recorded as "The board's answer, given on the Management Team's referral" (fourth open register, bss4-059; closes C17 and C54).
