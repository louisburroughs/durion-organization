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
---

# Consensus decision-making

Making the Business Support Team's own collective decisions by consensus of its members. It is how anything the team decides together about itself becomes a decision. It is not the service by which Business Support helps other teams reach consensus; that is Consensus facilitation, in Coaching & Advice.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map: "Making the team's own collective decisions by consensus. Unresolved issues go to the Management Team."

The graph relates the capability to Consensus facilitation & escalation support ("facilitation of consensus when asked") and to Governance in the Management Team ("the code of conduct and the conflict-of-interest rule the team applies"). The second is a context-map row: "Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into Business Support".

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Business Support consensus steward (`bss:role/bss-consensus-steward`): convening the team's consensus decisions, "without authority over members".
- **Contributing:** the graph lists no contributing role for this capability.
- **In the hiring journey:** Business Support consensus steward at stage 2; Business Support membership coordinator, Business Support consensus steward and People-practice trainer at stage 6.

The steward is accountable for the decision being reached properly, not for its content. The decision belongs to the members.

## How it is done

Candidate, from the graph: mode **human-only**, with **AI-assisted** as a secondary mode; provider **in-house**. Reason given there: "Consensus is the members' own agreement and accountability; AI can only prepare options and summaries beforehand."

## Starts when

A matter the team must decide collectively is raised. In the hiring journey this happens twice:

- Stage 2, Consensus on opening a vacancy: a staffing need has been put to the team (from Staffing needs identification).
- Stage 6, Selection of the new member by the team: the team has candidates for its vacancy and must choose one.

## Ends when

The team has reached consensus and the matter is a decision of the team, or consensus has not been reached and the matter leaves this capability undecided (see Exceptions).

Recording the decision so members can find and revisit it is a separate candidate capability (`bss:capability/team-decision-log`), not part of this one.

## Exceptions

- **No consensus.** The matter stays undecided inside the team. A majority does not decide it and nobody breaks the tie ([consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), as extended to this team; see Rules). An unresolved issue goes to the Management Team (domain map); taking it there is a separate candidate capability (`bss:capability/escalation-to-management-team`).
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
  - stage 2, Consensus on opening a vacancy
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
3. **Escalation procedure and the criteria for persistent deadlock** are "To define" in the operating model. No scenario states when a failed consensus becomes a deadlock.
4. **Facilitation of the team's own decisions.** The graph relates this capability to Consensus facilitation & escalation support ("facilitation of consensus when asked"), a subdomain of the same team. No context-map row carries it, and no source says whether a facilitator may facilitate a decision of the team the facilitator is a member of. No scenario covers it.
5. **Does a member with a personal stake take part in the decision?** Depends on the Management Team's conflict-of-interest rule, which is not yet in a catalog.
6. **Is every hiring-related decision collective?** The journey makes both opening the vacancy (stage 2) and the selection (stage 6) consensus decisions. No source says whether the team may delegate either to one member under "agreed delegated authority".
7. **Time limits.** None is recorded for reaching a decision.
8. **What is reserved** from the Business Support Team's own decisions is not set out in its domain map as it is for a Product Team.
9. **Role question, parked:** who holds the Business Support consensus steward role, and whether it rotates, is a role question for the Management domain map's open questions.
