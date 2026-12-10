---
id: bss:catalog/capability/consensus-decision-making
status: draft
steward: TBD
version: 0.1.0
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

Subdomain **Consensus decisions & escalation**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map: "Making the team's own collective decisions by consensus. Unresolved issues go to the Management Team."

The graph relates the capability to Consensus facilitation & escalation support ("facilitation of consensus when asked") and to Governance in the Management Team ("the code of conduct and the conflict-of-interest rule the team applies"). The second is a context-map row: "Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into Business Support". Since the decision of 5 December 2026 the context map also carries the team's own failed hiring consensus to Consensus facilitation & escalation support, and its own hiring decisions, escalated when consensus is still not reached after facilitation, to the Management Team.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Business Support consensus steward (`bss:role/bss-consensus-steward`): convening the team's consensus decisions, "without authority over members".
- **Contributing:** the graph lists no contributing role for this capability.
- **In the hiring journey:** Business Support consensus steward and Business Support membership coordinator at stage 3; Business Support membership coordinator, Business Support consensus steward and People-practice trainer at stage 6.

The steward is accountable for the decision being reached properly, not for its content. The decision belongs to the members.

## How it is done

Candidate, from the graph: mode **human-only**, with **AI-assisted** as a secondary mode; provider **in-house**. Reason given there: "Consensus is the members' own agreement and accountability; AI can only prepare options and summaries beforehand."

## Starts when

A matter the team must decide collectively is raised. In the hiring journey this happens twice:

- Stage 3, Consensus on opening a vacancy, and definition of the vacancy: a staffing need has been stated (stage 1, Staffing needs identification) and the planned hire checked against the team budget (stage 2, Operating budget management), with a result of "fits", and the team must decide, knowing both, whether to open a vacancy. This is the only consensus before selection: the need is not agreed by a consensus decision of its own. On a result of "does not fit" the decision to open cannot be taken (decisions of 5 December 2026, Management domain map, Decisions from review; see Exceptions).
- Stage 6, Selection of the new member by the team: the team has candidates for its vacancy and must choose one.

## Ends when

The team has reached consensus and the matter is a decision of the team, or consensus has not been reached and the matter leaves this capability undecided (see Exceptions).

Recording the decision so members can find and revisit it is a separate candidate capability (`bss:capability/team-decision-log`), not part of this one.

## Exceptions

- **No consensus.** The matter stays undecided inside the team. A majority does not decide it and nobody breaks the tie ([consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), as extended to this team; see Rules). An unresolved issue goes to the Management Team (domain map); taking it there is a separate candidate capability (`bss:capability/escalation-to-management-team`).
- **No consensus on a hiring decision** (to open the vacancy, stage 3, or to select a candidate, stage 6). The route is the same as a Product Team's: Business Support's consensus facilitation first (subdomain Consensus facilitation & escalation support; `bss:capability/consensus-facilitation`), then escalation to the Management Team (Governance, which resolves escalated deadlocks; `mgmt:capability/escalated-deadlock-resolution`). The outcome is not the team's decision: it only returns the matter to the team. The escalation gives direction, and the team must then reach consensus itself before anything proceeds. No vacancy is opened and nobody is selected on the outcome of an escalation alone (decisions of 5 December 2026, Management domain map, Decisions from review: "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" and "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"). Business Support's own disagreement is facilitated by a Coaching & Advice member not party to it (steward survey, Coaching & Advice 6). If the team still cannot reach consensus after the matter has returned to it, the matter goes to The Board with each member's position (open register 2, pt2-039).
- **No consensus on any other matter.** The same route: direct discussion and consensus facilitation before escalation (coaching only where it applies), any member may escalate once facilitation has failed, and the outcome is direction that returns the matter to the team, binding only on a reserved matter; a team that still cannot agree sends the matter to The Board with each member's position (Management `decisions-steward-survey.md`, Strategy & Governance 6 and 7; open register 2, pt2-039).
- **The board's answer binds the team.** It comes back through Governance and is recorded as its own outcome kind, "the board's answer", kept apart from the team's own consensus and never recorded as what the team decided (The Board, C-02 A, 10 December 2026; open register 2 confirm-apply, Q-086 option B). Except on a hiring decision (The Board, C-32, 10 December 2026): there the board's answer is direction, the team must still reach consensus itself, and nobody is handed over on the board's answer alone (the decision of 5 December 2026 stands).
- **Opening a vacancy for a planned hire that does not fit the budget.** The team's consensus to open a vacancy can only be taken on a result of "fits" from its own budget check; a result of "does not fit" stops the vacancy, and the members' agreement to open it anyway does not make it a decision of the team (decision of 5 December 2026). The check is the team's own and nobody approves or confirms it. What the team does next is not recorded ([Operating budget management](operating-budget-management.md), open question 3).
- **Matter within one member's delegated authority.** Not a collective decision: "Individuals act independently within agreed delegated authority" (operating model, "Consensus, not voting"; evidence).
- **Matter reserved to the Management Team.** The team cannot decide it by consensus. The context map names reserved decisions (contracts above delegated limits, IP assignment, escalated deadlocks); the Business Support domain map has no table of what the team decides and what is reserved.
- **A member has a personal stake.** The rule the team applies comes from Governance (context-map row above). How it changes a consensus decision is not recorded; see Open questions.

## Rules it depends on

No new rule is written for this capability.

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft). That entry is worded for a Product Team. For the Business Support Team, points 1 and 3 rest on the Business Support domain map ("Making the team's own collective decisions by consensus. Unresolved issues go to the Management Team.") and points 2 and 4 on the operating model, which speaks of every team ("Teams must reach consensus on collective decisions; majority votes and internal tie-breakers are not permitted."). Whether one entry should state the rule for every team is parked.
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
4. Settled; no longer open: facilitation of the team's own decisions. A matter the team cannot reach by consensus, hiring or other, goes through direct discussion and Business Support's consensus facilitation, then escalation to the Management Team (decision of 5 December 2026; Strategy & Governance 7; pt2-039); the team's own disagreement is facilitated by a Coaching & Advice member not party to it (steward survey, Coaching & Advice 6). Only the hiring route has context-map rows.
5. **Does a member with a personal stake take part in the decision?** Depends on the Management Team's conflict-of-interest rule, which is not yet in a catalog.
6. **Is every hiring-related decision collective?** The journey makes both opening the vacancy (stage 3) and the selection (stage 6) consensus decisions. No source says whether the team may delegate either to one member under "agreed delegated authority".
7. **Time limits.** None is recorded for reaching a decision.
8. **What is reserved** from the Business Support Team's own decisions is not set out in its domain map as it is for a Product Team.
9. **Role question, parked:** who holds the Business Support consensus steward role, and whether it rotates, is a role question for the Management domain map's open questions.
10. Settled; no longer open: what an escalation's outcome yields for a hiring decision. It does not count as the team's own decision: it only returns the matter to the team, as direction, and the team must then reach consensus itself; no vacancy is opened and nobody is handed over for employment on the outcome of an escalation alone (decision of 5 December 2026, Management domain map, Decisions from review; Exceptions).
11. Settled; no longer open: a team that still cannot reach consensus after the matter has returned to it with direction sends the matter to The Board with each member's position, on any matter; the outcome binds only on a reserved matter (Management Strategy & Governance 6; open register 2, pt2-039). The board's answer binds the team and is recorded as the board's answer (The Board, C-02 A; Q-086 option B), except on a hiring decision, where it is direction only (The Board, C-32).
