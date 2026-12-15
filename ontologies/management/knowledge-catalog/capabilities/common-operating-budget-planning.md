---
id: mgmt:catalog/capability/common-operating-budget-planning
status: accepted
steward: mgmt:role/management-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/common-operating-budget-planning]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-123)
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/_schemas/README.md
  - pt:catalog/capability/operating-budget-planning
  - pt:catalog/specification/operating-budget-planning
  - pt:catalog/contract/operating-budget-planning
  - bss:catalog/capability/operating-budget-management
  - bss:catalog/specification/operating-budget-management
  - bss:catalog/contract/operating-budget-management
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-024)
---

# Operating budget planning (common)

The team plans and keeps its operating budget and checks a planned cost against it. In the common shape "Hiring a team member" it is the capability through which the cost of a planned hire is set against the team's operating budget before a vacancy is opened.

This is a **slot**: an abstract capability of the common journey shape (`props.abstract: true`, `props.status: accepted`), which each team fills with its own capability through `is_a`. This entry, its specification and its contract are written once, for "the team" (any of the four); a team adds only its bindings and its recorded differences (decision of 5 December 2026, Management domain map). Nothing here is invented for the slot: it is drawn from the two fillers that have catalog entries (Product Team, Business Support Team). Where they differ, the Product Team's wording is kept as the pattern and the point is listed under "Differences between the teams' versions", not decided.

## Where it sits

In each team's **Team Management** domain (in the Product Team, the **Finance** domain), in the subdomain its filler is `part_of`. A subdomain says where the responsibility sits; it does not act.

## Filled by

| Team | Filler | Subdomain | Catalog entry |
| --- | --- | --- | --- |
| Product Team | `pt:capability/operating-budget-planning` | Team budget & P&L (`pt:subdomain/team-budget-pl`), Finance | [entry](../../../product-team/knowledge-catalog/capabilities/operating-budget-planning.md) |
| Business Support Team | `bss:capability/operating-budget-management` | Team budget & profit-share allocation, Team Management | [entry](../../../business-support/knowledge-catalog/capabilities/operating-budget-management.md) |
| Technical Team | `tech:capability/operating-budget-planning` | `tech:subdomain/team-budget-profit-share-allocation` | [binding entry](../../../technical/knowledge-catalog/capabilities/operating-budget-planning.md) |
| Management Team | `mgmt:capability/operating-budget-planning` | `mgmt:subdomain/team-budget` | [binding entry](operating-budget-planning.md) |

## Roles

A slot names no team's role. The roles are bound per team, from each filler's graph edges (all candidates, none agreed):

- **Accountable:** the team's budget role. It keeps the budget current and understood so that the team can decide on it by consensus; it has no authority over members' decisions (Product Team entry).
- **Contributing:** the team's membership role, for the cost of a planned hire (Product Team entry; Business Support contract, input "The cost of the planned vacancy"). Other contributors differ per team (see Differences).
- **Deciding:** the team's members, by consensus, for the budget and any change to it.
- **From Business Support, on the team's request:** the budget advice of `bss:capability/budget-planning-advice`, which the common shape lists at stage 2 as optional.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

A slot has no mode and no provider. Each filler carries its own (candidates); they differ (see Differences).

## Starts when

- A new budget period approaches, or the current budget no longer fits the team's plans (Product Team entry; Business Support entry, "a budget period begins, or the team's funding changes").
- A need arises that the agreed budget does not cover. In "Hiring a team member (common shape)": a need for a new member has been stated (stage 1), and the cost of the planned hire is then checked against the team budget (stage 2). The need is not agreed by a consensus decision of its own before the check.

## Ends when

- The team has agreed the operating budget, or a revised budget, by consensus, and the team records the decision.
- In the hiring journey: the team knows whether the planned hire fits its operating budget. On a result of "fits" the journey moves to the consensus to open, and the opening of, the vacancy within corporate hiring procedures (stage 3), where the team decides knowing the need and the result of the check. On a result of "does not fit" the journey does not move to stage 3: the vacancy cannot be opened until the hire fits the existing budget (decision of 5 December 2026, Management domain map, Decisions from review; see Differences, 4).

## Exceptions

- **The planned hire does not fit the budget.** The result binds: the vacancy cannot be opened until the hire fits the existing budget, and the team's consensus to open it can only be taken on a result of "fits" (decision of 5 December 2026, Management domain map, Decisions from review). The check stays the team's own and nobody approves or confirms it. Opening the vacancy anyway by consensus, and changing the budget by consensus first so that the hire fits, were put to the steward and not chosen. Kept from the Product Team's version, as advice only: Business Support explores funding, phasing, pricing or cost alternatives with the team; it advises and the team decides (operating model, section 09; evidence only). Taking an alternative does not by itself open the vacancy; which alternatives can still lead to a result of "fits" against the existing budget is not recorded (open question 9). The two fillers' versions, written before the decision, were brought into line on 5 December 2026 (see Differences, 4).
- **The team cannot reach consensus on the budget or on a change to it.** The budget is not settled by a vote or a tie-breaker and stays as it was. Business Support can coach and advise; an unresolved issue goes to the Management Team (both fillers). For the Management Team's own budget: Business Support's coaching, then the CEO or the CTO, whose answer on finance is direction, then the board of directors (Team Management 2; D-02; E-1).
- **Fit with the corporate personnel and budget procedures.** They are not defined; this capability speaks for the team's own budget only (both fillers).
- **The team has no operating budget yet.** No check can be made (both fillers).

## Rules it depends on

No new rule is written for the slot.

- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (`mgmt`, policy, draft): a team selects and hires "within corporate personnel and budget procedures"; the reason the check exists in the hiring journey. The procedures are not defined.
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (`mgmt`, policy, draft): roles have published pay rates. Whether the published base pay is the figure a planned hire is costed at is not recorded.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (`pt`, invariant, draft): the budget is agreed by consensus. That entry is worded for a Product Team; for the other teams the same rule rests on their domain maps and the operating model.
- [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (`bss`, policy, draft): Business Support's advice neither approves nor refuses. It is worded for advice to Product Teams (see Differences, 4).

## Used by

- `mgmt:journey/common-member-hiring`, "Hiring a team member (common shape)", stage 2, Check of the hire against the team budget.
- Through its fillers, each team's own hiring journey and its other budget journeys; these are listed in the fillers' entries and are not repeated here.

## Specification

[`../specifications/common-operating-budget-planning.feature`](../specifications/common-operating-budget-planning.feature)

## Contract

[`../contracts/common-operating-budget-planning.md`](../contracts/common-operating-budget-planning.md) (draft)

## Personal data

None. The cost set against the budget is the cost of a planned position, never of a person: when the check is made nobody has been selected (both fillers' contracts). A member's pay is held in Human Resources (Management Team) and is not an input.

## Differences between the teams' versions

Listed, not decided, except items 1, 2 and 4. Unless stated, the common files keep the Product Team's wording. The Technical and Management fillers have binding entries only (graph descriptions: "Preparing and agreeing the Technical Team's operating budget"; "Setting the Management Team's own operating budget").

1. **Where the check falls in the hiring journey, and so its first precondition.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review): the need is stated at stage 1, the planned hire is checked against the budget at stage 2, and the only consensus before selection is the consensus to open the vacancy, at stage 3. The need is not agreed by a consensus decision of its own, so the first precondition of the check is that a membership need has been stated. The two fillers' versions were written before the decision and differed from it (Product Team: the need was identified by consensus before the check; Business Support: the check came at stage 3, after the consensus to open a vacancy); both were brought into line on 5 December 2026.
2. **What the check hands on.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review): the budget check is self-managed by the hiring team and is a check, not an approval. It gives a result only (the hire fits, or it does not, with what would have to change), which the team weighs in its consensus decision to open the vacancy; by the later decision of the same day the result binds (item 4). There is no budget confirmation: no role, no other team and not the Management Team confirms or approves the budget for a hire, and none is a condition of opening the vacancy or of the hand-over. The common files state the result only, as the Product Team's version does. The Business Support, Technical and Management versions carried a budget confirmation (Business Support: given by its budget role to Membership & hiring and taken as a precondition by Vacancy definition and Hiring under corporate procedures; the Management Team's hand-over contract: a precondition and an error code for an unconfirmed budget fit); their catalog files were brought into line on 5 December 2026.
3. **What is costed.** Product Team: "the cost of the planned hire" (a planned position). Business Support: "the cost of the planned vacancy" for a published role, supplied from Vacancy definition, which in the common shape comes a stage later.
4. **A hire that does not fit.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?"): the vacancy cannot be opened until the hire fits the existing budget. The check stays the team's own and nobody approves it, but its result binds: a result of "does not fit" stops the vacancy, and the team's consensus to open it can only be taken on a result of "fits". Opening anyway by consensus, and changing the budget by consensus first so that the hire fits, were not chosen. The common files state this. The two fillers' versions, written earlier, were brought into line on 5 December 2026: the Product Team's (`operating-budget-planning`) and the Business Support Team's own (`operating-budget-management`) both state that the result binds (guarantee 6 of each contract). Still not recorded: whether the Business Support Team takes budget advice from its own Financial Advisory domain for its own budget.
5. **Mode (candidates).** Product Team: AI-led and human-approved, AI-assisted second. Business Support: AI-assisted. The slot has none.
6. **Contributing roles and related subdomains.** Product Team: pricing, membership and purchasing roles contribute, and the capability relates to Pricing & subscriptions and to Business Support's advisory subdomain. Business Support: the graph lists no contributing role and no related subdomain.
7. **How the team is funded.** A Product Team budgets against its product's revenue and P&L. Business Support is funded by an agreed percentage of total company profits and does not charge teams. How the Technical and Management Teams' funding becomes a budget is not recorded here.
8. **Scope examined.** The Product Team's specification also covers agreeing the budget itself; Business Support's covers the hiring journey only.
9. **Order against the role and pay frameworks.** The Product Team's contract puts the check before Role and pay frameworks (stage 2 before stage 3); Business Support's puts Role and pay frameworks before the check (the published rate the cost rests on).

## Open questions

1. The corporate personnel and budget procedures a hire must fit are not defined (Product Team domain map, open question 3), so what "the hire fits the budget" must mean to the Management Team is unknown.
2. Settled; no longer open: a result of "does not fit" stops the vacancy, which cannot be opened until the hire fits the existing budget (Differences, 4). The number is kept so that references to the questions below still hold. What is still open is in questions 9 to 11.
3. How a planned hire is costed (published base pay only, or with benefits, employer payroll taxes and equipment) and where the figures come from. Needs agreement from `mgmt-human-resources` and `mgmt-finance-investor-relations`. The answer depends on US federal law and the state the hire works in (not known), and differs in Canada; no source is in the RAG.
4. Whether the check needs its own consensus decision when the hire changes the agreed budget; stage 2 of the shape lists no consensus capability. Since the decision of 5 December 2026 (Differences, 4) the hire must fit the existing budget, and changing the budget by consensus first so that the hire fits was not chosen; whether anything of this question remains is for the steward.
5. Settled; no longer open (Differences, 1). The number is kept so that references to the questions below still hold.
6. Settled; no longer open (Differences, 2). The number is kept so that references to the questions below still hold.
7. The budget period, and whether the budget must be the agreed one for the current period.
8. Who holds the team's budget role in each team is a role question, parked in the Management domain map's open questions.
9. *Closed in part (open register pt-123, 9 December 2026):* after "does not fit", Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request to Product portfolio management, and the vacancy is not opened while the hire does not fit. Still open: what the team does after a result of "does not fit" is not recorded: whether the need is dropped, kept or restated, whether and when the check may be made again, and which of the alternatives Business Support can set out (funding, phasing, pricing or cost) may still lead to a result of "fits" against the existing budget. *Narrowed (second open register, pt2-024, Board answer 5, 10 December 2026):* a revised draft budget never opens the vacancy for the hire that gave "does not fit"; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check. Whether the need is dropped, kept or restated and which alternatives may still lead to "fits" stay as stated above.
10. *Settled (second open register, pt2-024, 10 December 2026):* "the existing budget" is the agreed budget in force at the time of the check; a later check, in a new hiring journey, is made against the budget in force then. The number is kept so that references to the questions below still hold.
11. *Closed in part (second open register, pt2-024, 10 December 2026):* the binding result is a numbered point of the application policy, changeable by decision and not an invariant (Confirmation 3, 10 December 2026; [point 6 of Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md)). Still open: where the result is recorded, for how long a result of "fits" stands, and where it is noticed that a vacancy was opened without one. **Proposal, not a decision:** the budget planning capability records each result with its date and the agreed-budget version; a "fits" result stands until the vacancy is opened or that budget changes; the consensus to open the vacancy cites it. How long a "fits" result stands is for Product Team Finance to say. Nobody approves or confirms the check (Differences, 2), so this may not be answered with an approval.
