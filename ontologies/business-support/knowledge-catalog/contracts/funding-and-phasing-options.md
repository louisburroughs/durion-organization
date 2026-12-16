---
id: bss:catalog/contract/funding-and-phasing-options
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/funding-and-phasing-options
graph_nodes: [bss:capability/funding-and-phasing-options]
sources:
  - bss:catalog/capability/funding-and-phasing-options
  - bss:catalog/specification/funding-and-phasing-options
  - bss:catalog/policy/alternatives-when-a-plan-does-not-fit
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice
  - mgmt:catalog/contract/capital-allocation
  - mgmt:catalog/contract/funding-envelope-accounting
  - pt:catalog/capability/operating-budget-planning
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-053)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-023)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-046, C-08, P-37)
---

# Funding and phasing options: capability contract

Promises a team whose plan does not fit its budget that funding, phasing or lower-cost alternatives are set out for it as advice, and that the choice stays with the team. It never promises that a fitting alternative exists, and never returns an approval, a refusal or a funding decision. Written for `pt:journey/new-product-initial-budget`, stage 2; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for alternatives | That a team asks for a way forward for a plan that does not fit (specification, scenario 1) | Team budget & P&L (Product Team); role Team finance steward (`pt:role/team-finance-steward`) | no | always |
| The plan and the shortfall | What the team plans and by how much it does not fit its budget (specification, Background) | Team budget & P&L (Product Team) | *Proposed:* no. Whether a plan can show a named member's pay is not recorded (Open question 8) | always |
| Product results | The product's actual figures (glossary, "Product results"), for modelling each alternative's effect (graph, Product economics analyst), as the team shares them with its request (Financial Advisory 7) | Product economics & profit participation (Business Support; same domain), or the team | no | when the team has them; without them partial advice goes out (open register bss-053) |
| Revenue and cost forecast | The team's forecast, as the team shares it with its request | Team budget & P&L (Product Team), assembled by the team | no | when the team has one; not required (open register bss-053) |
| *Proposed.* Lower-cost sourcing alternatives | Open: the graph has the Sourcing advisor contribute them; no context-map row carries them (entry, open question 8) | Open (the graph names the Sourcing advisor) | no | Open |
| The funding envelope of the product and team | Funding envelope (Management glossary). The product's own amount and period, from its costed business model, released in phases and reviewed at each (open register 3, P-01; no figure). *Proposed:* Open: no context-map row carries it here (entry, open question 4) | Product portfolio management (Management Team) sets and owns the funding record at the investment decision (P-01; C-08; fifth open register, pt5-040); Accounting & financial reporting keeps the copy it receives. *Proposed:* Open: which row carries it here | no | *Proposed:* Open |
| *Proposed.* The business model outline | Open: whether it is handed over as the plan for a newly authorized product (entry, open question 7) | Open | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The alternatives | Funding, phasing or lower-cost alternatives for the plan, as advice (context-map row "pricing, expense, budget and funding advice") | Team budget & P&L (Product Team) | no |
| The effect of each alternative on product results | When no product results exist, partial advice on the budget effect alone, naming the missing inputs (open register bss-053; guarantee 6); otherwise the modelled effect (entry, Roles: Product economics analyst) | Team budget & P&L (Product Team) | no |
| That no option fits, and what is missing | When no funding, phasing or lower-cost alternative makes the plan fit: a statement that no option fits, naming the remaining shortfall, or the inputs, funding or scope it lacked, as advice and never a refusal (open register 2, bss2-023) | Team budget & P&L (Product Team) | no |
| The route for more funding, named | That extra funding is a separate funding request from the team to Product portfolio management, which decides with Capital planning (Product Team decisions, Finance 9; open register 2, bss2-023). Named in the advice only: no request is made and no funding case is sent from Financial Advisory | Team budget & P&L (Product Team), in the advice | no |
| *Proposed.* Record of the alternatives | Open (entry, open question 10) | Open | Open |

## Preconditions

1. The team has asked for alternatives. Nothing requires a team to ask (policy `financial-advice-is-advisory`; specification, scenario "A plan that does not fit leads to alternatives, not a refusal").
2. The team has stated the plan and the shortfall (specification, Background). In the hiring and budget journeys a result of "does not fit" comes from the team's own check in Operating budget planning (`pt:capability/operating-budget-planning`) or from Budget planning advice (`bss:capability/budget-planning-advice`); in `pt:journey/new-product-initial-budget` it is true when what the newly authorized product needs does not fit its funding envelope (fourth open register, bss4-046).
3. *Removed by the decision of 9 December 2026 (open register bss-053):* product results and a forecast are no longer a precondition. They are used when the team has them (context map, row "Product economics & profit participation → Pricing, budgeting & expense advisory: product results"); without them partial advice goes out, as for Budget planning advice and Expense advice (Financial Advisory 5).

## Guarantees

1. The team is given funding, phasing or lower-cost alternatives for its plan, not a refusal. Scenario: "A plan that does not fit leads to alternatives, not a refusal".
2. The alternatives are advice. The choice among them, and the choice to take none, stays with the team, by consensus, and needs no approval from Business Support. Scenario: "The team decides, whatever alternatives are set out".
3. No alternative sets or changes a funding envelope, and none is presented as a funding decision of the Management Team. Scenario: "An alternative never sets or changes a funding envelope".
4. The team is not charged for the alternatives. Scenario: "The team is not charged for the alternatives"; domain map, scope decision "Funding".
5. It never goes beyond the Management Team's limits for pricing, outside buying and delegated signature, and never changes the team's budget: the budget is the team's (policy `financial-advice-is-advisory`, "What it does not change"; entry, "Ends when").

6. Without product results or a forecast, the team still receives partial advice on the effect on its budget alone, naming the missing inputs; the forecast is used when the team has one and is not required (open register bss-053). Scenario: "Without product results or a forecast, partial advice still goes out".
7. When no funding, phasing or lower-cost alternative makes the plan fit, the team still receives advice: it states that no option fits and names what is missing (the remaining shortfall, or the inputs, funding or scope it lacked); it is never a refusal, it names the separate funding request to Product portfolio management as the route for more funding, and the team decides by its own consensus what to do next (open register 2, bss2-023; Product Team decisions, Finance 9). Scenario: "When no alternative fits, the advice says so and names what is missing".

8. Before a product's first operating budget, "its budget" means the product's funding envelope (P-01): when what a newly authorized product needs does not fit its envelope and the team asks, alternatives are set out against the envelope, the envelope stays as it was set, and extra funding is named only as the team's own request to Product portfolio management (fourth open register, bss4-046; bss2-023). Scenario: "A new product's needs do not fit its funding envelope".

It does not guarantee that a fitting alternative exists; guarantee 7 says what the team receives when none does.

## Error behaviour

Codes are defined in [`errors.md`](errors.md), or are new and listed in this run's notes for it. No scenario covers any of these; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No plan or shortfall has been stated (precondition 2) | `bss.not-ready.plan-and-shortfall-not-stated` | No alternatives are worked out; nothing is decided for the team | States the plan and the shortfall, then asks again |
| No actual product results or forecast exist, for example a newly authorized product | None: not an error. Partial advice on the effect on the budget alone goes out, naming the missing inputs (guarantee 6); it replaces `bss.undecided.no-product-results-baseline` here (open register bss-053) | No effect on product results is given as if a baseline existed | The team reads the partial advice and may supply the missing inputs |
| The plan is what a newly authorized product needs, set against its funding envelope, and there is no budget yet | None: not an error. Before a first operating budget, "its budget" means the product's funding envelope, and alternatives are set out against it (guarantee 8; fourth open register, bss4-046). `bss.undecided.plan-against-funding-envelope` is no longer raised here | The envelope is unchanged (guarantee 3) | The team reads the alternatives and decides; extra funding is its own request to Product portfolio management |
| *Proposed.* A funding alternative is wanted for a product that is not yet profitable | `bss.undecided.funding-for-not-yet-profitable-product` | No funding alternative is named; phasing and lower-cost alternatives may still be set out | Open: P-37 (fourth open register) says such funding comes from the P-01 envelope and counts as a loss carried forward; no envelope figure exists yet, so the code stays until one does |
| An alternative needs funding beyond the team's budget or the product's funding envelope | None: not an error. The advice names the separate funding request to Product portfolio management as the route (guarantee 7); it replaces `bss.undecided.funding-beyond-budget-route` here (Product Team decisions, Finance 9; open register 2, bss2-023; the reading that this covers an alternative needing more funding as well as the no-fit case was confirmed by The Board, second open register confirmations, point 14, 10 December 2026) | The alternative is not presented as funded; the envelope is unchanged (guarantee 3) | The team decides by consensus whether to make the funding request |
| No funding, phasing or lower-cost alternative makes the plan fit | None: not an error. Advice goes out saying no option fits and naming what is missing (guarantee 7); it replaces `bss.undecided.no-fitting-alternative` here (open register 2, bss2-023) | Nothing is refused and nothing is decided for the team | The team decides by its own consensus what to do next |
| *Proposed.* An alternative depends on a limit for pricing, outside buying or delegated signature | `bss.undecided.delegated-limit-values` (existing) | The alternative is not presented as within the limits | Open: the limits have no values yet |
| *Proposed.* The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: entry open question 10 |

## Rules enforced

- `bss:catalog/policy/alternatives-when-a-plan-does-not-fit`: guarantee 1.
- `bss:catalog/policy/financial-advice-is-advisory`: precondition 1, guarantees 2 and 5.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 2 (the team's choice is by consensus).
- `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending` and the capital allocation contract (guarantee 5 there): guarantee 3 here. Honoured from this side; the rule is the Management Team's.

## Related capabilities

Edges within `pt:journey/new-product-initial-budget` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-business-model-outline` | precedes | `bss:capability/funding-and-phasing-options` | Stage 1 comes before stage 2. Not `requires`: no source says the outline is this capability's input (Open question 5) |
| `bss:capability/funding-and-phasing-options` | precedes | `pt:capability/operating-budget-planning` | Stage 2 comes before stage 3. Not `requires`: nothing says a first budget cannot be drafted without the alternatives; asking is the team's choice |

No typed edge is reported to `mgmt:capability/capital-allocation` or `mgmt:capability/funding-envelope-accounting` (same stage). The funding envelope would make this capability `require` them, but no context-map row carries the envelope here and no source says it is an input (Open questions 1 and 2), so the edge is not claimed.

## Links

- Capability entry: [`../capabilities/funding-and-phasing-options.md`](../capabilities/funding-and-phasing-options.md)
- Specification: [`../specifications/funding-and-phasing-options.feature`](../specifications/funding-and-phasing-options.feature)
- Rules: [`../policies/alternatives-when-a-plan-does-not-fit.md`](../policies/alternatives-when-a-plan-does-not-fit.md); [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [`portfolio-capital-apart-from-corporate-own-spending`](../../../management/knowledge-catalog/policies/portfolio-capital-apart-from-corporate-own-spending.md)
- Decisions: Business Support domain map, scope decision "Funding" (no charges to teams) and "Decisions from review" (the Management Team sets the limits; Business Support publishes them)
- Cross-domain contracts it relies on: [`pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md`](pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md), over the row "pricing, expense, budget and funding advice". That contract already exists, so none was written; its "Funding advice" rows are marked Open and can now be filled from this contract. Product results come over a link inside the Financial Advisory domain (a shared model), so no cross-domain contract.

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. *Decided 11 December 2026 (fourth open register, bss4-046):* the capability applies at stage 2 of `pt:journey/new-product-initial-budget`; before a first operating budget, "its budget" means the product's funding envelope (guarantee 8; entry, open question 1).
2. How the funding envelope is known in Pricing, budgeting & expense advisory: no context-map row carries it from Capital planning or from the books (entry, open question 4). Its content is partly decided (open register 3, P-01: own amount and period, set by the Management Team at the investment decision, released in phases, reviewed at each); any conditions beyond that are not defined. Who sets the envelope and owns its record is decided (C-08; fifth open register, pt5-040): Product portfolio management; Accounting & financial reporting keeps a copy. Needs agreement from `mgmt-finance-investor-relations` and `mgmt-strategy-governance`.
3. Funding for products not yet profitable (entry, open question 2; Product Team domain map, open question 4). *Decided 9 December 2026 (open register bss-053):* with no product results or forecast the alternatives are modelled on the budget effect alone, as partial advice naming the missing inputs (entry, open question 3). *Partly decided 11 December 2026 (fourth open register, P-37):* such funding comes from the P-01 envelope and counts as a loss carried forward; no envelope figure exists.
4. *Decided 10 December 2026 (open register 2, bss2-023; Product Team decisions, Finance 9):* when no alternative fits, advice goes out saying so and naming what is missing, never a refusal; the route for more funding is the team's separate funding request to Product portfolio management, which the advice names (guarantee 7; entry, open questions 5 and 6).

Parked:

5. Whether the business model outline is the plan handed over for a newly authorized product (entry, open question 7).
6. Lower-cost sourcing alternatives have no context-map row from Sourcing & purchasing advice (entry, open question 8). Needs agreement from `bss-procurement-advisory`.
7. Whether pricing is one of the alternatives (entry, open question 9); which teams may ask, the record of the alternatives and the service level (entry, open question 10); the candidate mode (entry, open question 11).
8. Whether a plan handed over can show a named member's pay. If it can, the input is personal data and this contract's column changes. Not recorded anywhere.
9. The cross-domain contract's "Funding advice" rows (Exposed, Required, Error behaviour) are still Open there; they were not edited in this run.
