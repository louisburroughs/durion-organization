---
id: pt:catalog/contract/operating-budget-planning
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/operating-budget-planning
graph_nodes: [pt:capability/operating-budget-planning]
sources:
  - pt:catalog/capability/operating-budget-planning
  - pt:catalog/specification/operating-budget-planning
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - bss:catalog/capability/budget-planning-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Operating budget planning: capability contract

Promises a Product Team that the cost of a planned hire is set against its operating budget, so the team knows whether the hire fits before the vacancy is opened. Written for `pt:journey/member-hiring`, stage 2 ("Check of the hire against the team budget"); the capability's other eight journeys were not examined. The capability sits in **Team budget & P&L** (`pt:subdomain/team-budget-pl`). It is a draft of a candidate capability; all roles named are candidates.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The membership need | The team's consensus decision that it needs a new member (stage 1) | Consensus decisions & escalation; Membership & hiring | no | always (spec scenario 2, first Given) |
| The cost of the planned hire | A cost for a planned position, not for a person; how it is made up is Open (question 3) | Membership & hiring; Membership coordinator | no | always (spec scenario 2, second Given) |
| The team's operating budget | The budget the cost is set against | Team budget & P&L; Team finance steward | no | always (spec scenario 2, When) |
| Budget advice | Advice on the draft, or alternatives when the hire does not fit; defined by `bss:catalog/contract/budget-planning-advice` (expected id) | Pricing, budgeting & expense advisory (Business Support Team) | no | when the team asks for it; whether asking is required is Open there (Business Support entry, open question 2) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The result of the check | Whether the planned hire fits the team's operating budget (fits / does not fit) | The Product Team; Membership & hiring, for stage 3 | no |
| The team's decision on an alternative | Which funding, phasing, pricing or cost alternative the team takes, if any | The Product Team | no |
| A revised agreed budget, recorded by the team | The team's consensus decision | Team budget & P&L | no (when the hire changes the budget; whether that is needed here is Open, question 2) |

## Preconditions

1. The team has identified, by consensus, a need for a new member (journey trigger and stage 1; Consensus decision-making, [`consensus-not-voting`](../invariants/consensus-not-voting.md)).
2. The cost of the planned hire has been supplied (spec scenario "The cost of a planned hire is set against the team's operating budget"; capability entry, Roles).
3. The team has an operating budget to set the cost against (same scenario; made true by this capability in `pt:journey/operating-budget-setting`). Whether it must be the agreed budget for the current period is Open (the budget period is not recorded; entry, open question 7).

## Guarantees

1. The team knows whether the planned hire fits its operating budget, and has that result before the vacancy is opened (scenario "The cost of a planned hire is set against the team's operating budget").
2. A result of "does not fit" is an outcome, not a failure: the team may ask Business Support for advice, is given alternatives, and decides which, if any, to take (scenario "A planned hire does not fit the budget and Business Support helps find a path").
3. The result never comes from Business Support as an approval or a refusal of the hire (same scenario; [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)).
4. A budget, or a change to it, is agreed only by consensus and recorded by the team; never by a majority vote or a tie-breaker (scenarios "The team agrees its operating budget by consensus" and "The team cannot reach consensus on the budget").
5. It promises nothing about fit with the corporate personnel and budget procedures: they are not defined (journey gap on stage 2; domain map open question 3).

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No consensus decision on the membership need exists | `pt.not-ready.membership-need-not-agreed` | No result is given; the budget is unchanged | Return to stage 1 |
| The cost of the planned hire has not been supplied | `pt.not-ready.hire-cost-not-supplied` | No result is given; the budget is unchanged | Supply the cost (Membership & hiring) and ask again |
| The team has no operating budget to set the cost against | `pt.not-ready.operating-budget-missing` | No result is given | Set the budget first (`pt:journey/operating-budget-setting`) |
| The caller asks whether the hire fits the corporate personnel and budget procedures | `pt.undecided.hire-budget-procedures-undefined` | Only the result against the team's own budget is given | Raise the open question (domain map open question 3) |
| The hire does not fit and the team takes no alternative | `pt.undecided.hire-not-fitting-no-alternative` | The result "does not fit" stands; no rule says whether the hire stops, is deferred or goes to a funding request | Stop and raise the open question (question 1) |
| The hire changes the budget and the team does not reach consensus on the change | Open: the code belongs to Consensus decision-making's contract | The budget is not agreed and stays as it was (scenario "The team cannot reach consensus on the budget") | Ask Business Support to coach and advise; an unresolved issue goes to the Management Team |

Failures of the advice itself are defined by `bss:catalog/contract/budget-planning-advice`, not here.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 1 and guarantee 4.
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: the reason the check exists in this journey; its content is undefined, so it shows only as guarantee 5 and the `undecided` code.
- `bss:catalog/policy/financial-advice-is-advisory` (Business Support's rule; honoured from the team's side): guarantee 3.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/operating-budget-planning` | requires | `pt:capability/consensus-decision-making` | Precondition 1 is true only because the team reached consensus on the need (stage 1; spec scenario 2) |
| `pt:capability/responsibility-allocation` | precedes | `pt:capability/operating-budget-planning` | Stage 1 comes before stage 2; no source shows the check uses its output |
| `pt:capability/operating-budget-planning` | precedes | `mgmt:capability/hiring-procedures` | Stage 2 before stage 3; the result is held "before the vacancy is opened". Whether stage 3 needs the result is Open (procedures undefined) |
| `pt:capability/operating-budget-planning` | precedes | `mgmt:capability/role-and-pay-frameworks` | Stage 2 before stage 3 |
| `pt:capability/operating-budget-planning` | precedes | `bss:capability/role-and-pay-framework-alignment` | Stage 2 before stage 3 |
| `pt:capability/operating-budget-planning` | precedes | `mgmt:capability/conditions-of-employment-publication` | Stage 2 before stage 3 |

No typed edge is reported to `bss:capability/budget-planning-advice` (same stage). The advice starts on the team's separate request, so it is not triggered; it works on this capability's draft, so the two are not parallel; and no source says the check cannot end without it. Left to Business Support's contract.

## Links

- Capability entry: [`../capabilities/operating-budget-planning.md`](../capabilities/operating-budget-planning.md)
- Specification: [`../specifications/operating-budget-planning.feature`](../specifications/operating-budget-planning.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md); [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): none recorded for this capability.
- Cross-domain contracts it relies on: none written. The advice is covered by Business Support's capability contract `bss:catalog/contract/budget-planning-advice` (expected id; `../../../business-support/knowledge-catalog/contracts/budget-planning-advice.md`), over the context-map row "Team budget & P&L | pricing, expense, budget and funding advice | Two-way" (Product Team context map, Business Support Team).

## Open questions

1. **A hire that does not fit and for which no alternative is taken.** No rule says what follows, and the journey has no branch to `pt:journey/budget-revision` or `bss:journey/plan-does-not-fit`. Would change the journey's stages (already noted in `../../domain-models/reviews/member-hiring-phase-5.md`).
2. **Whether the check needs its own consensus decision** when the hire changes the agreed budget. Stage 2 lists no Consensus decision-making. Would change stage 2's capabilities (already noted in the phase 5 review).
3. **How a planned hire is costed** (published base pay only, or with benefits, employer payroll taxes and equipment) and where the figures come from. Parked; needs agreement from `mgmt-human-resources` and `mgmt-finance-investor-relations`. The answer depends on US federal law and the state the hire works in (state unknown), and differs in Canada.
4. **No context-map row carries the cost of a planned hire** from Membership & hiring to Team budget & P&L, and stage 2 does not list the Membership coordinator, though the graph and the specification name that role as the source. The input is stated from the specification; no link is invented here. Parked.
5. **The corporate personnel and budget procedures are not defined** (domain map open question 3). Parked there; this contract runs into it at guarantee 5.
6. **Whether the budget must be the agreed one for the current period**; the budget period is not recorded. Parked.
7. None of the parked points in the Management domain map, open question 8, touches this contract.
