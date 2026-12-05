---
id: pt:catalog/capability/bonus-structure-design
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/bonus-structure-design]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# Bonus structure design

Setting the team's bonus structure within corporate rules and sending the resulting bonus allocations to be paid.

This is a candidate capability (`props.status: candidate` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Profit participation allocation**, in the Product Team's **Finance** domain (`pt:subdomain/profit-participation-allocation`). The domain map gives the subdomain "allocating the team's share of net subscription profits to marketing, bonuses or R&D, and setting its bonus structure within corporate rules".

The graph relates the capability to three other subdomains:

- **Responsibilities & TMLUs** (Product Team, Management domain): destination of the bonus structure, alongside members' responsibilities.
- **Payroll & benefits** (Management Team, Human Resources): payout of the bonus allocations.
- **Governance** (Management Team): the corporate rules the structure must stay within.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Profit participation steward (`pt:role/profit-participation-steward`). The role prepares the team's decision and passes the agreed bonus structure and allocations on to be paid within corporate rules. It does not decide the structure: the team does.
- **Contributing:** Membership coordinator (`pt:role/membership-coordinator`): membership changes affecting who the bonus structure covers.
- **In the journey "Setting the bonus structure and sending bonuses for payout":**
  - Stage 1 (reading of the corporate bonus and pay rules): Profit participation steward, with the People and pay framework steward (Management Team, `mgmt:role/people-and-pay-framework-steward`).
  - Stage 2 (design or update of the bonus structure): Profit participation steward, Membership coordinator, TMLU steward (`pt:role/tmlu-steward`).
  - Stage 3 (agreement by consensus): Consensus facilitator (`pt:role/consensus-facilitator`), Profit participation steward.
  - Stage 4 (submission of bonus allocations for payout): Profit participation steward, with the Payroll and benefits administrator (Management Team, `mgmt:role/payroll-and-benefits-administrator`).

## How it is done

Candidate, from the graph:

- **Mode:** AI-assisted, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Fairness and trust between members need people to set the structure; calculating and sending allocations is then rule-based."

## Starts when

From the trigger of the journey (candidate):

- The team agrees the bonus portion of its profit share (the outcome of `pt:journey/profit-share-allocation`), or
- the team decides to change its bonus structure.

A membership change that affects who the structure covers reaches the capability through the Membership coordinator (graph); whether it starts a redesign by itself is not recorded (open question 6).

## Ends when

- The team has agreed its bonus structure by consensus, within corporate rules, and the structure is available to Responsibilities & TMLUs (Product Team context map, link "bonus structure").
- The bonus allocations that result from the agreed structure and the bonus portion have been agreed by the team and sent to Payroll & benefits to be paid (context map, "bonus allocations | Out to the Management Team"). Paying them, with tax withheld, is not this capability: it is `mgmt:capability/bonus-payout`, `mgmt:capability/payroll-processing` and `mgmt:capability/payroll-tax-withholding` (stage 4).

## Exceptions

- **The team does not reach consensus on the structure or on the allocations.** No structure is set and no allocations are sent. Nothing is settled by a vote or a tie-breaker; Business Support can coach and advise the team, and an unresolved issue goes to the Management Team (invariant Consensus, never voting; domain map, Consensus decisions & escalation).
- **The draft structure does not stay within corporate rules.** It is not set (domain map: "within corporate rules"). What the corporate rules are is not recorded, so today nothing can be checked against them (open question 1).
- **A person who is not a member of the team would take part in defining the structure.** Membership in the Product Team is required to take part (operating model; evidence, see the policy).
- **A member's own interest in a bonus allocation.** Every member has a personal stake in the structure and in their own allocation. How that is handled is not stated beyond the conflict-of-interest rule, which Governance sets and no catalog holds (journey gap on stage 3; open question 2).
- **The bonus portion of the profit share has not been agreed.** A structure can still be designed, but no allocations can be calculated or sent.

## Rules it depends on

- [The team sets its own bonus structure, within corporate rules](../policies/bonus-structure-within-corporate-rules.md) (`pt`, policy; new with this entry).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): the structure and the allocations are agreed by consensus.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (`mgmt`, policy), point 6: base pay stays the published rate; profit sharing adds to it. The bonus structure does not change base pay.

Recorded statements this capability rests on, for which no catalog rule entry exists yet and which this entry does not turn into rules:

- "Code of conduct and conflict-of-interest rule" reaches the team from Governance (Product Team context map, Management Team; Management domain map, Decisions from review). Its content is not recorded.
- Payroll & benefits pays "the bonuses teams allocate from their profit participation" (Management domain map). The rule would belong to the Management Team.
- "Base salary, team profit participation and shareholder equity are distinct" (operating model, "Profit participation and compensation"; evidence only).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/bonus-structure-and-payout`, Setting the bonus structure and sending bonuses for payout | 2, Design or update of the bonus structure |
| `mgmt:journey/profit-share-bonus-payout`, Paying the bonuses a team allocates (Management graph) | 2, Allocation of bonuses by the team |

The Product Team journey's stage 4 ("Submission of bonus allocations for payout") names this capability's accountable role, and the capability's description includes sending the allocations, but the graph's `uses` edge is at stage 2 only (open question 9).

## Specification

[`../specifications/bonus-structure-design.feature`](../specifications/bonus-structure-design.feature)

## Contract

[`../contracts/bonus-structure-design.md`](../contracts/bonus-structure-design.md) (draft). Cross-domain contracts: [`bonus allocations` to Payroll & benefits](../contracts/profit-participation-allocation-to-payroll-benefits-bonus-allocations.md); [`bonus structure` to Responsibilities & TMLUs](../contracts/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure.md).

## Open questions

1. **The corporate rules a bonus structure must stay within are not recorded**, nor is the subdomain that sets them. The graph points to Governance; the journey's stage 1 uses Role and pay frameworks (Talent acquisition) and Business Support's alignment of its materials to them, neither of which holds a bonus rule. Until this is settled, "within corporate rules" cannot be checked and no scenario states what a rule requires.
2. **How a member's own interest in the structure and in their allocation is handled.** Every member has one. The conflict-of-interest rule is Governance's and is not in a catalog (journey gap on stage 3; the same question is open in Consensus decision-making's contract).
3. **Whether the allocations need a consensus of their own each time**, or follow by rule from a structure the team has already agreed. The journey's stage 3 names "the structure and allocations"; the graph's reason says calculating and sending is "then rule-based". The contract follows the journey; the steward should confirm.
4. **What the allocations must add up to.** Whether they may be less than the agreed bonus portion, what happens to a remainder, and what happens when the profit participation for a period is nil or a loss, wait on the profit definitions (domain map open question 4).
5. **What a bonus structure may be based on** (role, responsibility, TMLU commitments, equal shares, anything else) is not recorded. The context map sends the structure to Responsibilities & TMLUs and the journey names the TMLU steward at stage 2, but no source says how responsibilities or TMLUs enter the structure, or whether the structure is written into TMLUs.
6. **Who the structure covers** when membership changes within a period (a member who joins, leaves the team, is removed from the team, resigns or is on a long absence), and whether a person who is no longer a member or no longer an employee can receive an allocation. What Payroll checks before paying is a recorded gap in `mgmt:journey/profit-share-bonus-payout`, stage 3.
7. **Timing.** How often a structure is set, for which period allocations are made, and by when they must reach Payroll, are not recorded (operating model: "payout timing" is listed as still to define).
8. **Legal constraints on a bonus structure and on bonus pay** are not in the RAG: US federal and state law (the states where members work are not listed), and Canada. Listed as evidence needed in the review notes; no legal point is stated here.
9. **Whether sending the allocations is part of this capability at stage 4**, as the graph description says, or only stage 2, as the `uses` edge says.
10. **The role "Profit participation steward" is a candidate.** Who holds it is a role question, parked in the Management domain map's open questions.
