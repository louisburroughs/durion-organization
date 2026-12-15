---
id: bss:catalog/capability/consensus-decision-making
status: accepted
steward: bss:role/bss-consensus-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/consensus-decision-making]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/consensus-decision-making
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Conflict 4)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-051, Q-086)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
---

# Consensus decision-making

Making the Business Support Team's own collective decisions by consensus of its members. It is how anything the team decides together about itself becomes a decision. It is not the service by which Business Support helps other teams reach consensus; that is Consensus facilitation, in Coaching & Advice.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map: "Making the team's own collective decisions by consensus. Unresolved issues go first to consensus facilitation by a Coaching & Advice member who steps outside the debate and helps the team reach consensus (Business Support carries no message between sides), then to the Management Team for a decision, which returns to the team on a hiring decision."

The graph relates the capability to Consensus facilitation & escalation support ("facilitation of consensus when asked") and to Governance in the Management Team ("the code of conduct and the conflict-of-interest rule the team applies"). The second is a context-map row: "Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into Business Support". The context map also carries the team's own failed consensus to Consensus facilitation & escalation support, and its rows to Governance carry the team's own unresolved matters, hiring and any other, and a first TMLU still not agreed, escalated when consensus is still not reached after facilitation (E-0 to E-3; fourth open register, bss4-016).

## Roles

- **Accountable:** Business Support consensus steward (`bss:role/bss-consensus-steward`): convening the team's consensus decisions, "without authority over members".
- **Contributing:** the graph lists no contributing role for this capability.
- **In the hiring journey:** Business Support consensus steward and Business Support membership coordinator at stage 3; Business Support membership coordinator, Business Support consensus steward and People-practice trainer at stage 6.

The steward is accountable for the decision being reached properly, not for its content. The decision belongs to the members.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, with **AI-assisted** as a secondary mode; provider **in-house**. Reason given there: "Consensus is the members' own agreement and accountability; AI can only prepare options and summaries beforehand."

## Starts when

A matter the team must decide collectively is raised. In the hiring journey this happens twice:

- Stage 3, Consensus on opening a vacancy, and definition of the vacancy: a staffing need has been stated (stage 1, Staffing needs identification) and the planned hire checked against the team budget (stage 2, Operating budget management), with a result of "fits", and the team must decide, knowing both, whether to open a vacancy. This is the only consensus before selection: the need is not agreed by a consensus decision of its own. On a result of "does not fit" the decision to open cannot be taken (decisions of 5 December 2026, Management domain map, Decisions from review; see Exceptions).
- Stage 6, Selection of the new member by the team: the team has candidates for its vacancy and must choose one.

## Ends when

The team has reached consensus and the matter is a decision of the team, or consensus has not been reached and the matter leaves this capability undecided (see Exceptions).

Recording the decision so members can find and revisit it is a separate candidate capability (`bss:capability/team-decision-log`), not part of this one.

## Exceptions

- **No consensus.** The matter stays undecided inside the team. A majority does not decide it and nobody breaks the tie ([consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), as extended to this team; see Rules). An unresolved issue goes first to consensus facilitation, then to the Management Team (domain map); taking it there is a separate candidate capability (`bss:capability/escalation-to-management-team`).
- **No consensus on a hiring decision** (to open the vacancy, stage 3, or to select a candidate, stage 6). The route is the same as a Product Team's: Business Support's consensus facilitation first (subdomain Consensus facilitation & escalation support; `bss:capability/consensus-facilitation`), then the Management Team for a decision (Governance; `mgmt:capability/escalated-deadlock-resolution`). On a hiring decision the Management Team's decision is input, not the team's decision (K-03): the matter goes back to the team, which must then reach consensus itself before anything proceeds. No vacancy is opened and nobody is selected on it alone (The Board, E-2, 10 December 2026; decisions of 5 December 2026, Management domain map, Decisions from review). On opening a vacancy this holds even though opening and selecting are separate decisions: the Management Team's decision is input, and L-29a (it binds) is the Management Team's own case only (The Board, round 5b, 15 December 2026). Business Support's own disagreement is helped to consensus by a Coaching & Advice member who steps outside the debate (steward survey, Coaching & Advice 6). The team never sends the matter to the board of directors itself (E-0).
- **No consensus on any other matter.** The same route: direct discussion and facilitation before escalation (coaching only where it applies; Strategy & Governance 7), any member may call for escalation once facilitation has failed (P-17), and the consensus steward sends the matter to the Management Team and records its decision (E-3). The Management Team's decision binds the team (E-2). The team never sends a matter to the board of directors: The board of directors weighs in only when the Management Team cannot reach consensus, recorded on the Management side (E-0, E-3). This replaces "direction, binding only on a reserved matter" and the route to the board of directors "with each member's position" (Strategy & Governance 6; pt2-039).
- **The Management Team's decision is recorded as its own outcome kind.** It is recorded as "the Management Team's decision", kept apart from the team's own consensus and never recorded as what the team decided; it binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself) (E-2, E-3). The outcome kind "the board's answer" (C-02 A; Q-086 option B) is no longer used by this team: the board answers the Management Team, not the team (E-0, E-3).
- **Opening a vacancy for a planned hire that does not fit the budget.** The team's consensus to open a vacancy can only be taken on a result of "fits" from its own budget check; a result of "does not fit" stops the vacancy, and the members' agreement to open it anyway does not make it a decision of the team (decision of 5 December 2026). The check is the team's own and nobody approves or confirms it. What the team does next is not recorded ([Operating budget management](operating-budget-management.md), open question 3).
- **Matter within one member's delegated authority.** Not a collective decision: "Individuals act independently within agreed delegated authority" (operating model, "Consensus, not voting"; evidence).
- **Matter reserved to the Management Team.** The team cannot decide it by consensus. The context map names reserved decisions (contracts above delegated limits, IP assignment, escalated deadlocks); the Business Support domain map has no table of what the team decides and what is reserved.
- **A member has a personal stake.** The rule the team applies comes from Governance (context-map row above). How it changes a consensus decision is not recorded; see Open questions.

## Rules it depends on

No new rule is written for this capability.

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft). That entry is worded for a Product Team. For the Business Support Team, points 1 and 3 rest on the Business Support domain map ("Making the team's own collective decisions by consensus. Unresolved issues go first to consensus facilitation by a Coaching & Advice member who steps outside the debate and helps the team reach consensus (Business Support carries no message between sides), then to the Management Team for a decision, which returns to the team on a hiring decision.") and points 2 and 4 on the operating model, which speaks of every team ("Teams must reach consensus on collective decisions; majority votes and internal tie-breakers are not permitted."). Whether one entry should state the rule for every team is parked.
- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft), point 1, "The team decides": the selection at stage 6 is the team's.
- [Screening is advisory](../policies/screening-is-advisory.md) (draft): a screening result never makes the decision at stage 6. Its open question 1 asks whether it reads for every requesting team.

## Used by

- `bss:journey/member-hiring`, "Hiring a Business Support Team member":
  - stage 3, Consensus on opening a vacancy, and definition of the vacancy
  - stage 6, Selection of the new member by the team
- `bss:journey/consensus-decision`, "Making a team decision by consensus" (stages 1 and 3), which is this capability's own journey.
- Other Business Support journeys, among them the operating budget cycle, profit-share allocation, capacity review, responsibility reallocation and new-service introduction; see [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md). They are not taken through phase 5 yet.

## Specification

[`../specifications/consensus-decision-making.feature`](../specifications/consensus-decision-making.feature)

## Contract

[`../contracts/consensus-decision-making.md`](../contracts/consensus-decision-making.md) (draft)

## Personal data

Each member's position on a matter is the member's own and is held by the team. At stage 6 the matter concerns candidates: who they are is held in Membership & hiring, the team's own records. Nothing about a person is stored in this repository.

## Open questions

1. **What counts as consensus?** No source defines it: every member's stated agreement, or no member's reasoned objection. The specification avoids depending on the answer.
2. **Who must take part** for a decision to stand, and how a member's absence (including a long absence) is treated. The Business Support Team spans eight service domains; no source says whether every member takes part in every decision.
3. Settled; no longer open: no criteria for a "persistent deadlock" (listed as "To define" in the operating model, evidence only) are needed before escalation. The steps before escalation are settled for every matter (Management Strategy & Governance 7; open register 2, pt2-039), and any member may escalate once consensus facilitation has failed (steward survey, Conflict 4 and Coaching & Advice 1). The code `bss.undecided.own-persistent-deadlock-criteria` is retired (open register 2, confirmation point 16).
4. Settled; no longer open: facilitation of the team's own decisions. A matter the team cannot reach by consensus, hiring or other, goes through direct discussion and Business Support's consensus facilitation, then escalation to the Management Team (decision of 5 December 2026; Strategy & Governance 7; pt2-039); the team's own disagreement is facilitated by a Coaching & Advice member not party to it (steward survey, Coaching & Advice 6).
5. **Does a member with a personal stake take part in the decision?** Depends on the Management Team's conflict-of-interest rule, which is not yet in a catalog. Settled in part (The Board, K-24, 10 December 2026): at the meeting a member with a personal stake gives facts when asked, then leaves (P-40); what is recorded follows P-27; both apply in every team. Governance's conflict-of-interest rule itself is still not in a catalog.
6. **Is every hiring-related decision collective?** The journey makes both opening the vacancy (stage 3) and the selection (stage 6) consensus decisions. No source says whether the team may delegate either to one member under "agreed delegated authority".
7. **Time limits.** None is recorded for reaching a decision.
8. **What is reserved** from the Business Support Team's own decisions is not set out in its domain map as it is for a Product Team.
9. Settled; no longer open: the Business Support consensus steward role is held by a member the team chooses by consensus, rotating at the quarterly TMLU review; the steward sends the matter and records the decision but never facilitates it (The Board, R-12, 10 December 2026; confirmed by R-07, option A, fifth open register).
10. Settled; no longer open: what the Management Team's decision yields for a hiring decision. It does not count as the team's own decision: it is input (K-03), the matter goes back to the team, and the team must then reach consensus itself (if it cannot, nothing proceeds until it agrees, and it may withdraw the need; K-04); no vacancy is opened and nobody is handed over for employment on it alone (The Board, E-2; decision of 5 December 2026, Management domain map, Decisions from review; Exceptions).
11. Settled; no longer open: the Management Team decides an escalated matter and its decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (not on a hiring decision) (The Board, E-2, 10 December 2026). The team never sends a matter to the board of directors (E-0, E-3). This replaces the earlier answer (Strategy & Governance 6; pt2-039; C-02 A; Q-086 option B; C-32 as far as it concerns the board's answer binding a team).
