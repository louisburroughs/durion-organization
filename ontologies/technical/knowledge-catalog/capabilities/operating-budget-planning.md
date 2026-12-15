---
id: tech:catalog/capability/operating-budget-planning
status: accepted
steward: tech:role/team-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/operating-budget-planning]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/capability/common-operating-budget-planning
  - mgmt:catalog/specification/common-operating-budget-planning
  - mgmt:catalog/contract/common-operating-budget-planning
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 16)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management other 17)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 11)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-067)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-23)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-19)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-004)
---

# Operating budget planning

Preparing and agreeing the Technical Team's operating budget. In hiring it is where the team checks the cost of a planned hire against that budget before a vacancy is opened.

This is a **binding entry**: the capability fills a slot of the common shape *Hiring a team member*, and the slot's files govern. Only what is particular to the Technical Team is written here.

## Where it sits

Subdomain **Team budget & profit-share allocation**, in the Technical Team's **Team Management** domain ("The team's operating budget, and allocating its agreed percentage of total company profits", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Business Support's Pricing, budgeting & expense advisory ("advice on budgets and expenses").

## Roles

- **Accountable:** Team budget steward (`tech:role/team-budget-steward`).
- **Contributing:** Work coordinator (`tech:role/work-coordinator`), "Cost view of the team's planned work"; Consensus facilitator (`tech:role/consensus-facilitator`), "Facilitation of the team's agreement on the budget".
- **Deciding:** the Technical Team's members, by consensus, for the budget and any change to it.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft the budget from plans and past spending; the team agrees it by consensus and is accountable for it." The approval the mode speaks of is the team's agreement of its budget. It is not an approval of a hire's budget: the check of a planned hire is the team's own check, and nobody confirms or approves it (decision of 5 December 2026, Management domain map, Decisions from review).

## Fills the slot

`tech:capability/operating-budget-planning` `is_a` `mgmt:capability/common-operating-budget-planning` (graph). The slot's entry, specification and contract are written once, in the Management catalog, and **they govern**; this entry adds no rule and has no specification, contract or tool design of its own:

- Entry: [Operating budget planning (common)](../../../management/knowledge-catalog/capabilities/common-operating-budget-planning.md)
- Specification: [`common-operating-budget-planning.feature`](../../../management/knowledge-catalog/specifications/common-operating-budget-planning.feature)
- Contract: [`common-operating-budget-planning`](../../../management/knowledge-catalog/contracts/common-operating-budget-planning.md)

## This team's bindings

- **"The team"** is the Technical Team; "the team's operating budget" is its own.
- **The team's budget role** (accountable) is the Team budget steward (`tech:role/team-budget-steward`). The steward keeps the budget; the steward does not confirm or approve the budget for a hire.
- **The team's membership role** (contributing: the cost of a planned hire) is the Membership coordinator (`tech:role/membership-coordinator`), named in stage 2 of `tech:journey/member-hiring`. The graph has no contributing-role edge from it to this capability.
- **Contributing roles the slot does not name:** the Work coordinator and the Consensus facilitator (graph role edges, above).
- **From Business Support, on the team's request:** the budget advice of `bss:capability/budget-planning-advice`, which the shape lists at stage 2; in the journey the role is the Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`).
- **Capabilities it meets in `tech:journey/member-hiring`** (graph, `uses` edges):
  - stage 1 (`need`), before it: Staffing needs planning (`tech:capability/staffing-needs-planning`), which fills Need identification (common), with the team's own additions Mentor capacity monitoring and Responsibility cover planning;
  - stage 2 (`budget`), with it: `bss:capability/budget-planning-advice`;
  - stage 3 (`open`), after it: [Consensus decision-making](consensus-decision-making.md) and Vacancy definition (`tech:capability/vacancy-definition`), which fills Vacancy definition (common). The slot's rule that the vacancy can be opened only on a result of "fits" binds these fillers as it is written there.
- **The agreed budget in the Management Team's books.** Each team's agreed budget is written to the books the Management Team keeps, so spend is reported against it; the Technical Team still owns its budget and changes it by consensus (Technical decisions from the steward survey, Talent Development other 16 and Team Management other 17). Where it is written in the books sits with the Management Team (`mgmt-finance-investor-relations`); no context-map row from this subdomain carries the agreed budget there yet.
- **The sandbox line.** The monthly spending cap on the team's tools-development sandboxes is a line of the Technical Team's operating budget, agreed by consensus with the budget (fourth open register, tech4-067). *Draft (The Board, P-23):* AI may spend up to 10% of that line in the monthly operating budget on unattended upkeep; once that is used, further upkeep waits for a person. The size of the line is set by the team by consensus at its first operating budget, and the 10% applies to that amount; no figure is set now (fifth open register, P-19, option A, 11 December 2026; draft; open question 7). What the sandboxes are and what is spent on them is `tech-experimentation-innovation`'s.
- **A change to a profit rule or the team pricing limit.** Business Support's Financial Advisory tells every affected team the effect before the effective date, on a modelled figure that states the date (Business Support decisions from the steward survey, Financial Advisory 11). The team weighs it in its own budget; nothing in it changes the team's budget without the team's consensus.

## Recorded differences

None. The three differences in the `props.deviations` of `tech:journey/member-hiring` are capabilities the team adds to the `need` and `selection` stages; none touches this capability or the `budget` stage.

## Used by

- `tech:journey/member-hiring`, "Hiring a Technical Team member", stage 2, Check of the hire against the team budget.
- `tech:journey/operating-budget-cycle` (stages 1 and 3), `tech:journey/staffing-plan-review` (stage 2) and `tech:journey/research-agenda-cycle` (stage 5); none taken through phase 5 yet.

## Personal data

None, as in the slot: what is costed is a planned position, never a person.

## Open questions

1. The slot's open questions hold for this team as written there (how a planned hire is costed, the budget period, what the team does after a result of "does not fit", what "the existing budget" covers, how the binding result is held to).
2. **How the Technical Team's funding becomes a budget is not recorded** (the slot's difference 7). The domain map speaks of "its agreed percentage of total company profits" for the profit share; what the operating budget is drawn from, and who agrees its size with the team, is not stated.
3. **No context-map row carries Business Support's budget advice to this subdomain.** The graph relation and stage 2 of the journey show it; the Technical Team's context map has no row between Team budget & profit-share allocation and Pricing, budgeting & expense advisory, and Business Support's policy that financial advice is advisory is worded for Product Teams.
4. Settled; no longer open: the graph is corrected (Hiring within corporate procedures is no longer related to this subdomain). The number is kept so that references to the questions below still hold.
5. **The mode binds nothing in the slot.** The slot has no mode. Whether drafting the check of a planned hire by AI needs a team-level tool design is not decided, and none is written; whatever is designed may not put an approval on the check.
6. **Role question, parked:** who holds the Team budget steward role is for the Management domain map's open questions.
7. **The size of the sandbox line.** tech4-067 says the figure is "P-76's (tech4-075)"; The Board's answer to tech4-075 is P-23, which sets the unattended-upkeep share (10% of the line), not the line's size. *Settled as draft (P-19, option A, fifth open register):* the team sets the amount by consensus at its first operating budget; no figure is set now.
