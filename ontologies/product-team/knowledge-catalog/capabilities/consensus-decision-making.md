---
id: pt:catalog/capability/consensus-decision-making
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/consensus-decision-making]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Consensus decision-making

Reaching the team's collective decisions by consensus, never by voting. The Product Team has no managers, so this is how anything the team decides together becomes a decision.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three other Product Team subdomains: Responsibilities & TMLUs (source of commitments and gaps), Project management (source of progress and trade-offs) and Product roadmap & improvement (destination of team decisions on the roadmap).

## Roles

All candidates from the graph; none is agreed.

- **Accountable:** Consensus facilitator (`pt:role/consensus-facilitator`).
- **Contributing (graph-wide):** Work coordinator (progress and trade-offs brought for the team's decision), Roadmap steward (roadmap options presented for consensus), Team finance steward (budget, forecast and variance questions prepared for decision), and others the graph lists per topic.
- **In the hiring journey:** TMLU steward and Membership coordinator at stage 1; Membership coordinator and People-practice trainer (Business Support Team) at stage 5.

The facilitator is accountable for the decision being reached properly, not for its content. The decision belongs to the members.

## How it is done

Candidate, from the graph: mode **human-only**, provider **in-house**. Reason given there: "Consensus is the members' own agreement and accountability; AI may prepare material but cannot consent for anyone."

## Starts when

A matter that the team must decide collectively is raised. In the hiring journey this happens twice:

- Stage 1: a possible gap in the team's membership is brought to the team (from Responsibility allocation).
- Stage 5: the team has interviewed candidates and must choose one.

## Ends when

The team has reached consensus and the matter is a decision of the team, or consensus has not been reached and the matter leaves this capability undecided (see Exceptions).

Recording the decision is a separate candidate capability (`pt:capability/team-decision-record`), not part of this one.

## Exceptions

- **No consensus.** The matter stays undecided inside the team. A majority does not decide it and nobody breaks the tie. Business Support can coach the team through it and advise it; an unresolved issue goes to the Management Team. Asking for that help and escalating are separate candidate capabilities (`pt:capability/facilitation-and-mediation-requests`, `pt:capability/deadlock-escalation`).
- **Matter within one member's delegated authority.** Not a collective decision: individuals act independently within agreed delegated authority (operating model, "Consensus, not voting").
- **Matter reserved outside the team.** The team cannot decide it by consensus; see the reserved column of "What the team decides, and what is reserved" in the domain map.
- **A member has a personal stake.** The graph holds a separate candidate capability for conflict of interest handling; the rule it applies comes from the Management Team (context map: "Code of conduct and conflict-of-interest rule", into the Product Team). How it changes a consensus decision is not recorded; see Open questions.

## Rules it depends on

- [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- In the hiring journey, stage 5: [`../policies/team-selects-its-own-members.md`](../policies/team-selects-its-own-members.md)

## Used by

- `pt:journey/member-hiring`, "Hiring a team member":
  - stage 1, Identification of the membership need
  - stage 5, Interviewing and selection of the candidate by the team
- `pt:journey/consensus-decision`, "Making a team decision by consensus" (stages 1 and 3), which is this capability's own journey.
- Many other journeys in all seven Product Team domains (the graph holds about sixty `uses` edges to this capability); see [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md). They are not taken through phase 5 yet.

## Specification

[`../specifications/consensus-decision-making.feature`](../specifications/consensus-decision-making.feature)

## Contract

[`../contracts/consensus-decision-making.md`](../contracts/consensus-decision-making.md) (draft)

## Open questions

1. **What counts as consensus?** No source defines it: every member's stated agreement, or no member's reasoned objection (consent)? The specification avoids depending on the answer.
2. **Who must take part** for a decision to stand, and how is a member's absence (including a long absence) treated?
3. **Escalation procedure and the criteria for persistent deadlock** are still to define (domain map, open question 2). No scenario states when a failed consensus becomes a deadlock.
4. **Time limits.** None is recorded for reaching a decision or for a hiring decision in particular.
5. **Does a candidate for membership, or a member with a personal stake, take part in the decision?** Depends on the Management Team's conflict-of-interest rule, which is not yet in a catalog.
6. **Is every hiring-related decision collective?** The journey makes both the need (stage 1) and the selection (stage 5) consensus decisions. No source says whether a team may delegate either to one member under "agreed delegated authority".
7. **Role question, parked:** who holds the Consensus facilitator role, and whether it rotates, is a role question for the Management domain map's open questions.
