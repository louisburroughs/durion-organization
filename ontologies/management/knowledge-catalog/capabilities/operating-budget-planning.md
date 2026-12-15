---
id: mgmt:catalog/capability/operating-budget-planning
status: accepted
steward: mgmt:role/management-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/operating-budget-planning]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management; Decisions from review, 5 December 2026)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/common-operating-budget-planning
  - mgmt:catalog/specification/common-operating-budget-planning
  - mgmt:catalog/contract/common-operating-budget-planning
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 1)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-044, P-10)
---

# Operating budget planning

Setting the Management Team's own operating budget. In hiring, it is the capability through which the Management Team checks the cost of a planned hire of its own against that budget before a vacancy is opened.

This is a **binding entry**. The capability fills a slot of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`); the slot's files govern, and this entry adds only what is the Management Team's own.

## Where it sits

Subdomain **Team budget & profit-share allocation** (`mgmt:subdomain/team-budget`), in the Management Team's **Team Management** domain: the team's own self-management, not its reserved authority over other teams' money. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Project management ("source of the planned work to be costed"), in the same domain.

## Roles

- **Accountable:** Management Team budget steward (`mgmt:role/management-budget-steward`).
- **Contributing:** Management Team work coordinator (`mgmt:role/management-work-coordinator`), "Planned work to be costed".
- **In the hiring journey, stage 2:** Management Team budget steward and Management Team membership steward (`mgmt:role/management-membership-steward`) are the stage's roles. The graph has no contributing edge from the membership steward to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, provider **in-house**. Reason given there: "AI can build the budget from the plan and past spending; the team approves it because it is accountable."

The mode is the filler's, not the slot's: a slot has no mode. The approval the reason names is the team's agreement of its budget. It is not an approval of the check of a planned hire, which nobody approves or confirms (slot entry, Differences, 2); see open question 2.

## Fills the slot

`mgmt:capability/operating-budget-planning` `is_a` `mgmt:capability/common-operating-budget-planning`. These govern:

- Entry: [Operating budget planning (common)](common-operating-budget-planning.md)
- Specification: [`common-operating-budget-planning.feature`](../specifications/common-operating-budget-planning.feature)
- Contract: [`common-operating-budget-planning.md`](../contracts/common-operating-budget-planning.md) (draft)

This capability has no specification, contract or tool design of its own. The slot's starts, ends, exceptions and rules are not restated here.

## This team's bindings

| In the slot | In the Management Team |
| --- | --- |
| "The team" | The Management Team, for its own operating budget and its own hires only. Budgets of other teams, corporate retained funds and capital for the product portfolio are not this capability's (domain map: corporate retained funds belong to Capital planning). |
| The team's budget role (accountable) | Management Team budget steward (`mgmt:role/management-budget-steward`), which the graph has this capability `owned_by`. |
| The team's membership role (contributing, for the cost of a planned hire) | Management Team membership steward (`mgmt:role/management-membership-steward`), a role of the journey's stage 2. Bound from the journey stage; the graph has no contributing edge. |
| Other contributors (differ per team) | Management Team work coordinator, "Planned work to be costed" (graph). |
| The team's members, deciding the budget by consensus | The Management Team's members, in Consensus decision-making (`mgmt:capability/consensus-decision-making`, Consensus decisions & escalation). |
| The team's budget subdomain | Team budget & profit-share allocation (`mgmt:subdomain/team-budget`). |
| Stage 2 (`budget`) | `mgmt:journey/mgmt-member-hiring`, stage 2, "Check of the hire against the team budget". |
| Business Support's budget advice, optional at stage 2 of the shape | Not listed in this journey's stage 2 (journey map); no context-map row carries budget advice to the Management Team's own budget. |

Other Management Team capabilities it meets. The graph holds no typed edge from this filler itself; the slot's edges reach it through `is_a`, read with the Management Team's fillers of the other slots:

- **Membership needs assessment** (`mgmt:capability/membership-needs-assessment`, fills Need identification): it `precedes` this capability. The stated need comes before the check.
- **Consensus decision-making** (`mgmt:capability/consensus-decision-making`): this capability `precedes` it. The consensus to open the vacancy follows the check.
- **Vacancy definition** (`mgmt:capability/vacancy-definition`): it `requires` this capability. The vacancy cannot be opened until the team's own check gives "fits" against the existing budget.
- **Hiring procedures**, **Role and pay frameworks**, **Conditions of employment publication** (Talent acquisition, Human Resources): this capability `precedes` them, stage 2 before stage 3.

Where the slot leaves a point to the team:

- **A consensus on the budget that the team cannot reach.** The slot records that "what 'escalation' means for the Management Team's own budget is not recorded". The Management domain map does record the route for the Management Team's own deadlocks in general (Decisions from review, "How are the Management Team's own deadlocks resolved?": Business Support coaches the team through it; if that does not resolve it, the CEO or the CTO decides, depending on the domain and the weight of the matter), and the context map carries it ("Coaching through the Management Team's own deadlocks", Business Support Team with Consensus decisions & escalation). There is no weight test: every matter coaching did not resolve may go to the CEO or the CTO; weight decides only who answers (third open register P-28; fourth open register P-10). A budget is finance, so the answer is direction to the team (Own-deadlock handling, guarantees 10 and 13).
- **How the team is funded** (slot entry, Differences, 7). Not recorded for the Management Team's operating budget. The domain map records only that the corporation's own capital spending is planned in this subdomain, with larger items going to the board, and that the team's profit share is allocated with the board's approval.
- **The budget P-39 draws its line on** (fourth open register mgmt4-044 (a), with `mgmt-finance-investor-relations`' addition). The budget set here, once the team has agreed it by consensus, goes to the board for approval each year; the approved budget is the "board-approved annual budget" of P-39 and the "annual operating budget" whose 5% is the line for a single commitment. It includes the corporation's own capital spending (the 5% is taken of its total); it excludes funding envelopes, corporate retained funds and other teams' budgets. Once approved, it is registered once in Accounting & financial reporting. Whether the capital plan of `corporate-capital-spending-planning` counts as "in the budget" is Finance & Investor Relations' to word (policy `portfolio-capital-apart-from-corporate-own-spending` point 5).

## Recorded differences

None. The journey's `props.deviations` holds two differences (stage 1 adds Responsibility coverage review; stage 6 adds Decision conflict handling); neither touches this capability. Stage 2 has no difference from the shape.

## Used by

- `mgmt:journey/mgmt-member-hiring`, "Hiring a Management Team member", stage 2, Check of the hire against the team budget.
- `mgmt:journey/mgmt-operating-budget-cycle`, "Setting and running the Management Team's operating budget", stages 1 and 3.
- `mgmt:journey/mgmt-work-planning-cycle`, "Planning and tracking the Management Team's own work", stage 3.
- `mgmt:journey/workplace-technology-planning-cycle`, "Planning workplace technology and internal systems", stage 4.

Only the first has been taken through phase 5. The slot's files were written for the hiring journey; whether they hold for the other three is not examined.

## Personal data

None, as the slot's entry says: the cost set against the budget is the cost of a planned position, never of a person.

## Open questions

The slot's open questions apply and are not repeated. The Management Team's own:

1. **The graph description names the budget, not the check.** "Setting the Management Team's own operating budget" does not mention checking a planned cost; the check comes from the slot. The description is unchanged and stays a candidate.
2. **Mode and the check.** The filler's mode is AI-led and human-approved. Read onto the check of a planned hire, a human approval step would be the budget confirmation that the decision of 5 December 2026 rules out. No tool design is written for this capability; when one is, the check must be a result the team's own budget role records, not an approval. For the steward's attention only if the mode is kept for the check.
3. **A check the Management Team makes on itself.** Every team's check is its own and nobody confirms it. For the Management Team the same people also hold the reserved authority over corporate budget procedures, which are not defined (slot entry, open question 1). Whether that needs any safeguard is not recorded; none is proposed here.
4. *Settled (steward survey decision, Team Management 14, as corrected by Board answer 1, open register mgmt2-011, 10 December 2026):* a hire into a C-level role other than CEO or CTO is checked against the Management Team's operating budget as for any member. A founder is not hired: when a founder leaves, the board appoints the successor CEO or CTO (in Governance), and the Management Team's hiring journey assists and gives the board its view. Confirmation 1 of the second open register (10 December 2026) names the assisting steps as stating the need, describing the role, and screening and proposing candidates; *Settled (second confirmation cycle, Q-019, 10 December 2026):* for a successor CEO or CTO the budget check is information in the team's view to the board, not a gate; a result of "does not fit" is stated in the view and does not bind the board's choice. Point 6 of [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) binds only the opening of a team vacancy. The view reaches the board with the team's proposal through Board reporting's input "A matter for the board's approval".
5. **Budget advice.** Whether the Management Team takes Business Support's budget advice for its own budget, as the shape allows at stage 2, is not recorded and has no context-map row. Needs agreement from `bss-financial-advisory`.
6. **Role question, parked:** who holds the Management Team budget steward role (Management domain map, open question 7).
