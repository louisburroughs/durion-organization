---
id: bss:catalog/capability/escalation-to-management-team
status: draft
steward: TBD
version: 0.1.0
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
---

# Escalation to Management Team

Taking an issue the Business Support Team cannot resolve by consensus to the Management Team for resolution, and referring to it an issue that crosses teams or cannot wait for consensus. In *Resolving a team's deadlock* it is used at stage 3, "Preparation and escalation to the Management Team".

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Business Support Team's **Team Management** domain ("Making the team's own collective decisions by consensus. Unresolved issues go to the Management Team", Business Support domain map). The subdomain says where the responsibility sits; it does not act. This is the team's own escalation; helping *other* teams escalate sits in Coaching & Advice.

The graph relates the capability to:

- Strategy & Governance, Management Team: "intake and resolution of escalated deadlocks" ("resolving escalated deadlocks", Management domain map, Governance).
- Consensus facilitation & escalation support, Business Support Team: "report of which earlier steps were taken".
- Enterprise risk, Management Team: "declaration and coordination of an emergency that crosses teams or cannot wait for consensus".

The context maps carry, from this subdomain, escalation for **hiring decisions only**: "Consensus decisions & escalation | Business Support's own hiring decisions escalated when consensus is still not reached after facilitation | Out to the team" (Business Support context map, Management Team; mirrored in the Management context map as "Business Support Team | Governance | Business Support's own hiring decisions escalated when consensus is still not reached after facilitation | Into the Management Team"). No row carries the escalation of any other matter from this subdomain, and the only emergency-referral row on the Business Support side starts in Security operations & incident response (Open questions 1 and 2).

## Roles

All candidates from the graph; none is agreed.

- **Accountable:** Business Support consensus steward (`bss:role/bss-consensus-steward`): "convening the Business Support Team's own consensus decisions, keeping their record, and carrying unresolved issues to the Management Team, without authority over members" (graph).
- **Contributing:** none in the graph.
- **Who judges and presents the issue:** the Business Support Team's members ("Members judge that consensus has failed and present the issue", graph mode reason). No role in the graph stands for "a member", so none is named.
- **On the other side:** in `bss:journey/unresolved-issue-escalation`, stage 3, the Chief executive officer (`mgmt:role/chief-executive-officer`). In `mgmt:journey/escalated-deadlock-resolution`, stage 6, the Chief executive officer, the Chief technology officer, the Governance rules steward and the Management Team consensus facilitator. Which of them receives a Business Support escalation is not stated (Open questions 8).

## How it is done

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

The issue has been taken to the Management Team for resolution (Governance), or referred to it as an emergency (Enterprise risk). *Proposed:* the capability also covers taking back what the Management Team returns, so that the team can record and apply it; `bss:journey/unresolved-issue-escalation` puts the recording and application in Team decision log (stage 4), and no source says where the receipt itself sits.

The resolution is not this capability: it is Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`), in Governance. Declaring and coordinating an emergency is not this capability either: it sits in the Management Team's Enterprise risk.

## Exceptions

Settled by a source:

- **A hiring decision goes to consensus facilitation first.** "The same route as a Product Team: consensus facilitation first (Consensus facilitation & escalation support), then escalation to the Management Team (Governance)" (Business Support domain map, Decisions from review, 5 December 2026).
- **The outcome of an escalated hiring decision is not the team's decision.** It only returns the matter to the team; the team must then reach consensus itself, and no vacancy is opened and nobody is handed over for employment on the outcome of an escalation alone (Management domain map, Decisions from review, 5 December 2026; [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md), guarantee 8).
- **The matter stays undecided in the team meanwhile.** A matter without consensus is not a decision of the team, and no vote or tie-breaker settles it ([Consensus decision-making](consensus-decision-making.md), Exceptions, "No consensus").
- **The team does not lead an emergency that crosses teams.** "Does Business Support lead emergencies that cross teams? No. The Management Team declares and coordinates them and makes the binding decisions. Business Support keeps coordinating security incidents below that level" (Business Support domain map, Decisions from review). The capability refers; it does not declare.
- **What the Management Team learns of the earlier steps is the process history only.** "Only that process history is shared, not the content of coaching" (Business Support domain map, Decisions from review, "What is shared on escalation?"; [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md)). That report sits in Consensus facilitation & escalation support (`bss:capability/escalation-process-history`), not here; the escalation record drafted here names steps, never what was said in coaching.

- **The team's own disagreement is facilitated like any other team's.** A Coaching & Advice member who is not party to the matter facilitates it, so the step that comes before a hiring decision is escalated can be tried for this team too (steward survey, Coaching & Advice 6, 7 December 2026; the earlier "parked, not decided" is settled).
- **Every matter goes through direct discussion and consensus facilitation first.** Direct discussion and consensus facilitation must come before escalation, coaching only where it applies; any member may escalate once facilitation has failed; a service complaint between teams uses the same route; a reserved matter is referred, not escalated (Management `decisions-steward-survey.md`, Strategy & Governance 7; open register 2, pt2-039).
- **The outcome on any matter is direction.** Governance resolves the escalated deadlock by Management Team consensus, and the outcome is direction that returns the matter to the team, binding only on a reserved matter (Strategy & Governance 6; pt2-039).
- **A team that still cannot agree goes to The Board.** If the team still cannot reach consensus after the matter has returned to it, the matter goes to The Board with each member's position, through Governance, which puts the matter to the board (pt2-039; open register 2, confirmation point 6; Technical `decisions-steward-survey.md`, Team Management 3; open register, FINAL-SET tech-066). The board's answer comes back through Governance, binds the team, and is recorded in Consensus decision-making as the board's answer (The Board, C-02 A, 10 December 2026; open register 2 confirm-apply, Q-086 option B). Except on a hiring decision (The Board, C-32, 10 December 2026): there the board's answer is direction, the team must still reach consensus itself, and nobody is handed over on the board's answer alone (the decision of 5 December 2026 stands).
- **No persistent-deadlock criteria are needed.** Any member may escalate once consensus facilitation has failed, so the "criteria for persistent deadlock" the operating model lists as "To define" (evidence only) do not gate an escalation (steward survey, Conflict 4 and Coaching & Advice 1; open register 2, confirmation point 16, which retires `bss.undecided.own-persistent-deadlock-criteria`).

Not settled; each is an open question:

- By which link an emergency referral leaves this subdomain, and what makes an issue one that "cannot wait for consensus".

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

[`../contracts/escalation-to-management-team.md`](../contracts/escalation-to-management-team.md) (draft). The crossing of an escalated hiring decision to the Management Team: [`../contracts/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md`](../contracts/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md) (draft).

## Personal data

What an escalated issue holds depends on the matter. A hiring decision concerns candidates; an unfulfilled TMLU commitment concerns a member. The issue and the escalation record are held in the team's own records, in Consensus decisions & escalation, and, once escalated, in Governance; none is stored in this repository. The content of a TMLU stays in the team's own TMLU records ([The Business Support Team keeps its own TMLU records](../policies/business-support-team-keeps-its-own-tmlu-records.md)); how an escalated TMLU matter is put without it is not recorded (Open questions 7).

## Open questions

1. **No context-map row carries the escalation of a matter that is not a hiring decision** from Consensus decisions & escalation. The domain map says "Unresolved issues go to the Management Team"; the only row is for hiring decisions. No row carries the Management Team's resolution or direction back to the team for any matter; the hiring row runs "Out to the team" only.
2. **No context-map row carries an emergency referral from this subdomain.** The Business Support map's row is "Security operations & incident response | Emergency referrals to the Management Team; its emergency declaration and coordination back | Two-way"; the Management map's row names the Business Support Team as a whole. Whether a team matter that "crosses teams or cannot wait for consensus" leaves through that row, a new one, or is not this subdomain's to refer, is not recorded; nor is what makes an issue one that cannot wait.
3. Settled; no longer open: Business Support's own disagreement is facilitated by a Coaching & Advice member who is not party to it (steward survey, Coaching & Advice 6, 7 December 2026).
4. Settled; no longer open: no criteria for a persistent deadlock are needed; any member may escalate once consensus facilitation has failed (steward survey, Conflict 4 and Coaching & Advice 1; open register 2, confirmation point 16). The stage 1 gap of `bss:journey/unresolved-issue-escalation` that names the criteria is listed for the graph.
5. Settled; no longer open: direct discussion and consensus facilitation come first on every matter, and the outcome on a matter that is not a hiring decision is direction that returns it to the team, binding only on a reserved matter (Management Strategy & Governance 6 and 7; open register 2, pt2-039). The outcome of `bss:journey/unresolved-issue-escalation` ("The Management Team has resolved the issue, and the team has recorded and applied the resolution") states the old position and is listed for the graph.
6. Settled; no longer open: an unresolved service complaint between teams uses the same route (Strategy & Governance 7; pt2-039). The stage 4 gap of `bss:journey/service-complaint-resolution` is listed for the graph.
7. **What an escalation record holds**, and how a matter that rests on a member's TMLU or on candidates is put to Governance without content that stays in the team. Not recorded.
8. **Which Management role receives and resolves a Business Support escalation.**
9. **Whether the team itself tells the Management Team which steps it has taken.** The graph's mode reason has AI draft "the escalation record from the steps already taken"; the recorded decision has the Management Team learn the process history from Business Support's Coaching & Advice domain. When the escalating team is Business Support itself, both are the same team; whether the two reports are one is not recorded.
10. **What happens when the team resolves the issue itself after escalating.** Settled: a team that still cannot reach consensus after the matter is returned to it sends it to The Board with each member's position (open register 2, pt2-039). No operation records that referral.
11. **Where the receipt of the Management Team's outcome sits** (this capability, as proposed above, or Team decision log).
12. Settled; no longer open: any member may escalate once facilitation has failed (Management Strategy & Governance 7; pt2-039).
13. **Role question, parked:** who holds the Business Support consensus steward role, and whether it rotates, is for the Management domain map's open questions.
