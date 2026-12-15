---
id: pt:catalog/capability/member-exchange
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/member-exchange]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
---

# Member exchange

Arranging exchanges of members with other teams. The people concerned are already employees of Durion Software Solutions, so nobody is hired and nobody's employment ends.

## Where it sits

Subdomain **Membership & hiring**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to no other subdomain. Inside the domain, the context map carries "new members" from Membership & hiring to Responsibilities & TMLUs ("New members negotiate their commitments"). No context-map row carries an exchange to another team, to the Management Team or to Business Support (Open questions, 5).

## Roles

- **Accountable:** Membership coordinator (`pt:role/membership-coordinator`).
- **Contributing:** TMLU steward (`pt:role/tmlu-steward`; reallocation of responsibilities affected by the exchange).
- **In the journey's first stage:** Consensus facilitator (`pt:role/consensus-facilitator`), for the team's agreement to the exchange (`pt:journey/member-exchange`, stage 1).

The coordinator is accountable for the exchange being carried through; the agreement is the team's.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, provider **in-house**. Reason given there: "Exchanges are infrequent agreements between teams and the members concerned, resting on personal consent and trust." No AI agent takes part.

## Starts when

The team, or another team, proposes an exchange of members (trigger of `pt:journey/member-exchange`).

## Ends when

The exchange is agreed in each team and recorded as agreed, so that the outgoing member's responsibilities can be reallocated and the incoming member's commitments agreed (`pt:journey/member-exchange`, stages 2 and 3); or no exchange is agreed.

The journey's outcome, "the exchanged members work in their new teams with agreed commitments", is reached after this capability ends: reallocation and commitments sit in Responsibilities & TMLUs, and the incoming member is brought into the team through [New member onboarding](new-member-onboarding.md). The employment side of the move (role, pay, profit-share eligibility, record, access) is the journey `mgmt:journey/employee-transfer-between-teams`, which starts when "two teams agree that an employee moves from one to the other".

## Exceptions

Settled by a recorded rule or decision:

- **No consensus in the team.** No exchange is agreed and nobody moves; the route is set for every matter: facilitation, then the Management Team decides (E-0 to E-3, K-01, K-03; [consensus, never voting](../invariants/consensus-not-voting.md), point 3). Still open: whether an exchange is a hiring decision, on which the Management Team's decision is input (K-03), as it is for a Technical Team selection (pt4-037) (Open questions, 4).
- **The other team does not agree.** No exchange: the capability arranges exchanges "with other teams", and the journey has the exchange agreed "in each team". One team cannot arrange an exchange alone.
- **Employment.** An exchange ends nobody's employment; ending employment is reserved to the Management Team ([only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).
- **A member leaves the team with nobody coming in return, by the team's decision.** Not this capability: the candidate capability Member removal from team.
- **A member comes from those the Technical Team makes available, or from outside Durion.** Not this capability: see [Technical Team member selection](technical-team-member-selection.md) and [Member selection and hiring](member-selection-and-hiring.md).
- **A new team's first members, or a team being rebuilt.** The members are chosen in Product portfolio management: see [Team rebuild cooperation](team-rebuild-cooperation.md).

Not settled; each is an open question:

- A member concerned does not want to move.
- The other team is the Technical Team, the Business Support Team or the Management Team.
- The exchange is not one member for one member, or is for a fixed time.
- Members move because the Management Team has decided a product transfer or a split of the team (`pt:journey/product-transfer`, stage 5).

## Rules it depends on

- [The team arranges exchanges of members](../policies/team-arranges-member-exchanges.md) (Product Team, draft; written with this entry).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft): this capability sets no commitment and holds no TMLU.

## Used by

- `pt:journey/member-exchange`, "Exchanging members with another team", stage 1, Proposal and agreement of the exchange in each team.
- `mgmt:journey/employee-transfer-between-teams`, "Moving an employee between teams", stage 1, Receipt of the agreed move.
- `bss:journey/person-access-lifecycle`, "Granting, changing and removing a person's access", stage 3, Change of access on a move or change of responsibilities.
- `pt:journey/product-transfer`, "Transferring a product to successors or another team", stage 5, Moving of members and responsibilities.

Only `mgmt:journey/employee-transfer-between-teams` has been taken through the standard run with this entry.

## Specification

[`../specifications/member-exchange.feature`](../specifications/member-exchange.feature)

## Contract

[`../contracts/member-exchange.md`](../contracts/member-exchange.md) (draft)

## Open questions

1. **The procedure for exchanges between teams is not defined**, nor how the other team's agreement is recorded (gap on stage 1 of `pt:journey/member-exchange`; Product Team domain map, open question 3, "Hiring and transfer procedures"). In particular: whether a stated membership need, a published role or the team's own budget check is a condition. The decisions of 5 December 2026 on the budget check and the vacancy speak of a hire.
2. Settled: **the members' own agreement.** Each member who moves must agree and may withdraw before the move takes effect; every agreed move, with the agreement and any withdrawal, is reported to Advancement outcome intake in Talent retention, which records the role after the move; pay changes only if the role does (Management steward survey, Human Resources 10, 7 December 2026).
3. **Which teams.** The domain map says "other teams" without naming them. The other teams' domain maps record no exchange. For the Technical Team, its domain map says a member moves to another team only when that team selects the member; whether a Product Team member may move into the Technical Team, the Business Support Team or the Management Team by exchange is not recorded.
4. **Where a failed consensus goes.** The route is set for every matter: facilitation, then the Management Team decides (E-0 to E-3, K-01, K-03). Still open: whether an exchange is a hiring decision, on which the Management Team's decision is input (K-03), as it is for a Technical Team selection (pt4-037).
5. **Who is told of an agreed exchange, and how.** The Management Team's Advancement outcome intake receives it (Human Resources 10), but no context-map row carries it yet. No context-map row carries an agreed exchange to the other team, to the Management Team (Human Resources) or to Business Support (Identity & access management). The Management journey records that "no HR capability receives a transfer explicitly; it falls between New-hire intake and Advancement outcome intake"; the Business Support journey records that "no signal from a team to Identity & access management when responsibilities move is described".
6. **Role, pay and profit-share eligibility.** Whether an exchange changes a member's role or pay is not recorded; "how profit share is apportioned in the year of a move is not decided in the profit participation rules" (gap on stage 3 of `mgmt:journey/employee-transfer-between-teams`). Whether the published conditions of employment apply to a member exchange is parked in the Management domain map (open question 8).
7. **Shape of an exchange.** Whether an exchange is always one member for one member, whether it may be for a fixed time, and whether a member returns: not recorded.
8. **A move the Management Team decides.** `pt:journey/product-transfer` uses this capability at stage 5 after the Management Team decides a transfer or a split. Whether such a move is an exchange the team agrees by consensus, or something else, is not recorded.
9. **What each team is told about the member coming to it**, what it may keep, and for how long. No legal point is stated here: no source is in the RAG for an internal move between teams (US federal law first, then the states involved, not listed; Canada differs by province).
10. **Role question, parked:** who holds the Membership coordinator role is a role question for the Management domain map's open questions.
