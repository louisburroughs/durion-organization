---
id: bss:catalog/contract/credit-and-refund-advice
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/credit-and-refund-advice
graph_nodes: [bss:capability/credit-and-refund-advice]
sources:
  - bss:catalog/capability/credit-and-refund-advice
  - bss:catalog/specification/credit-and-refund-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect
  - bss:catalog/contract/product-p-l-reporting
  - bss:catalog/contract/profit-participation-calculation
  - bss:catalog/contract/delegated-limits-publication
  - mgmt:catalog/contract/refund-and-credit-issuance
  - pt:catalog/contract/budget-tracking-and-variance
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Credit and refund advice: capability contract

Promises a Product Team that asks for it a view of what a service credit or refund it is considering or has promised does financially, handed back as advice. It never promises, and never returns, a decision, an approval, a refusal, a credit, a refund or an entry in the books, and it says nothing on what the contract obliges. Written for `pt:journey/budget-tracking-and-variance`, stage 2; what the capability supplies to the team's budget tracking in that stage is Open (open question 1). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for advice | That a team asks for advice on the financial effect of a service credit or refund (entry, "Starts when"). An input fact; asking is the team's choice | Customer success & accounts (Product Team); candidate role Customer success partner | Open: yes where the request names a customer who is a person; whether the customer's identity is needed at all is not recorded (open question 6). Flagged yes until decided; held in Customer success & accounts | always |
| The service credit or refund | What the team is considering or has promised: which product, and what the credit or refund is. Open: what it is stated in (entry, open question 2) | Customer success & accounts (Product Team) | Open, as above | always |
| Product results | The product's actual figures (glossary, "Product results") | Product economics & profit participation (Business Support; same domain; context-map row "product results") | no | always; when none exist, see Error behaviour |
| The team pricing limit | The published limit credits and refunds fall under (glossary, "Team pricing limit") | Service catalog & service levels (Business Support). Its value is not defined | no | Open (entry, open question 5) |
| The team's budget | Open: the graph has the Pricing and budget advisor contribute the fit "within the team pricing limit and budget"; no row for this advice carries a budget (entry, open question 7) | Open | no | Open |
| Credits and refunds already decided or issued | Open: stage 2 of the tracking journey includes their cost; no source says this capability receives them (open question 1) | Open | Open | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Advice on the financial effect | What the service credit or refund does to the team's revenue and product P&L (`bss:journey/credit-refund-financial-effect`, description). What each is measured in is Open | Customer success & accounts (Product Team), over the [cross-domain contract](pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md) | Open, as the request |
| Advice on the effect on profit participation | Open: the journey names it; no rule says how a credit or refund enters the amount (open question 3) | Customer success & accounts (Product Team) | no |
| The effect, for product results and profit participation | Open: the graph has the effect shown in product results and contributed to the participation calculation (same domain); how is not recorded (open question 3) | Product economics & profit participation (Business Support; same domain) | no |
| The effect, for the team's budget tracking | Open: no context-map row carries anything from this capability to Team budget & P&L (open question 1) | Open | Open |
| Record of the advice | Open (entry, open question 9) | Open | Open |

## Preconditions

1. A Product Team has asked for the advice. Nothing requires a team to ask (policy `financial-advice-is-advisory`; scenario "A team is told the financial effect of a service credit or refund").
2. The team has stated the service credit or refund it is considering or has promised (same scenario, Given).
3. Product results for the team's product are available from Product economics & profit participation; made true by Product P&L reporting (`bss:capability/product-p-l-reporting`; specification, Background).

## Guarantees

1. The team receives advice on what the service credit or refund does to its revenue and product P&L, whether it is considering the credit or refund or has promised it. Scenario: "A team is told the financial effect of a service credit or refund".
2. The decision on the service credit or refund stays with the team, in Customer success & accounts; the capability ends with advice, never a decision, an approval or a refusal. Same scenario; entry, "Ends when".
3. The team's decision stands whatever the advice says and needs no approval from Business Support. Scenario: "The team decides, whatever the advice says".
4. The advice covers the financial effect only; it says nothing on what the contract obliges, which is advised in Contract support. Scenario: "The advice covers the financial effect and not what the contract obliges".
5. It issues no service credit or refund, records nothing in the books, and the team is not charged for the advice. Scenario: "Advice issues nothing and records nothing in the books".
6. The only limit it refers to is the team pricing limit published in the service catalog; no separate limit for service credits and refunds is applied, and the advice never goes beyond the Management Team's limits. Scenario: "No limit of its own applies to a service credit or refund"; policy `financial-advice-is-advisory`, "What it does not change".

It promises nothing about whether a credit or refund is within the team pricing limit (the limit has no value), about the effect on profit participation, or about the cost of credits and refunds in the team's budget tracking being complete (open questions 1, 3 and 5).

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. No scenario covers the `undecided` and `not-found` rows; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The service credit or refund has not been stated (precondition 2) | `bss.not-ready.credit-or-refund-not-stated` | No advice is given; nothing is decided for the team | States the credit or refund, then asks again |
| No actual product results exist yet, for example a new product (precondition 3) | `bss.undecided.no-product-results-baseline` (existing) | No effect is given as if a baseline existed | Open: stops and raises the open question |
| The team asks for the credit or refund to be decided, approved or refused here | `bss.declined.financial-effect-advice-decides-nothing` | Nothing is decided; the advice stands as advice (guarantees 2 and 3) | Decides itself, in Customer success & accounts |
| The capability is asked to issue a credit or refund, or to record one in the books | `bss.not-permitted.credit-or-refund-issued-through-central-billing` | Nothing is issued or recorded here (guarantee 5) | Passes its decision to Revenue collection & billing operations (Management Team) |
| The team asks here what the contract obliges | `bss.declined.contract-obligation-advised-in-contract-support` | Nothing is said on what the contract obliges (guarantee 4) | Asks Contract support (Contract obligation advice) |
| Whether the credit or refund is within the team pricing limit is asked, and the limit has no value | `bss.undecided.delegated-limit-values` (existing) | The credit or refund is not presented as within or outside the limit | Open: the limits have no values yet |
| The credit or refund would fall outside the team pricing limit | `bss.undecided.credit-or-refund-outside-pricing-limit` | No advice is given as if it were within the limit; nothing is assumed about where it goes | Stops and raises the open question (entry, open question 5) |
| The effect on the team's profit participation is asked for | `bss.undecided.credit-and-refund-effect-on-profit-participation` | No participation figure is given on an assumed rule | Stops and raises the open question (open question 3) |
| The effect, or the cost of credits and refunds decided or issued, is to pass to Team budget & P&L for budget tracking | `bss.undecided.credit-and-refund-cost-for-budget-tracking` | Nothing is passed on an unrecorded link | Stops and raises the open question (open question 1) |
| The review afterwards finds advice already given to be wrong | `bss.undecided.financial-effect-advice-found-wrong-at-review` | Open; the team's decision stays its own | Stops and raises the open question (entry, open question 4) |
| Advice is looked for and none has been given | `bss.not-found.no-financial-effect-advice-given` | Nothing is returned as advice | Asks for the advice |

## Rules enforced

- `bss:catalog/policy/financial-advice-is-advisory`: precondition 1, guarantees 2, 3 and 6, and the "decides nothing" error.
- `bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog` (point 3): guarantee 6.
- Business Support domain map, Decisions from review ("Where does Business Support's advice on service credits and refunds sit?"; "Which Product Team subdomain decides a service credit or refund for a customer?"; "Who handles finance transactions?") and scope decision "Funding": guarantees 2, 4 and 5. Not catalog rules of this team.
- No external constraint is enforced: no accounting or tax source on credits and refunds is in the RAG.

## Related capabilities

Edges within `pt:journey/budget-tracking-and-variance` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/credit-and-refund-advice` | parallel_with | `pt:capability/service-credit-and-refund-decisions` | Same stage 2, "Inclusion of service credit and refund costs"; this journey gives no order between them. Not `requires` either way: the decision does not wait on the advice (guarantee 3), and the advice is on a credit or refund still considered or only promised |
| `bss:capability/credit-and-refund-advice` | parallel_with | `mgmt:capability/refund-and-credit-issuance` | Same stage 2; neither is named as the other's input |
| `bss:capability/credit-and-refund-advice` | precedes | `pt:capability/budget-tracking-and-variance` | Stage 2 comes before stage 3. Not `requires`: no context-map row carries anything from this capability to the comparison (open question 1; that contract's question 3) |
| `pt:capability/commercial-results-reporting` | precedes | `bss:capability/credit-and-refund-advice` | Stage 1 comes before stage 2; no output of it is named as a precondition |
| `mgmt:capability/budget-spend-tracking` | precedes | `bss:capability/credit-and-refund-advice` | Stage 1 before stage 2; order only |
| `mgmt:capability/company-card-administration` | precedes | `bss:capability/credit-and-refund-advice` | Stage 1 before stage 2; order only |
| `mgmt:capability/employee-expense-reimbursement` | precedes | `bss:capability/credit-and-refund-advice` | Stage 1 before stage 2; order only |
| `bss:capability/team-usage-reporting` | precedes | `bss:capability/credit-and-refund-advice` | Stage 1 before stage 2; order only |

Not reported: `requires` on `bss:capability/product-p-l-reporting` (it makes precondition 3 true, but it is not a capability of this journey).

## Links

- Capability entry: [`../capabilities/credit-and-refund-advice.md`](../capabilities/credit-and-refund-advice.md)
- Specification: [`../specifications/credit-and-refund-advice.feature`](../specifications/credit-and-refund-advice.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md`](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md)
- Decisions: Business Support domain map, Decisions from review, "Where does Business Support's advice on service credits and refunds sit?"; "Which Product Team subdomain decides a service credit or refund for a customer?"; "Is there a separate delegated limit for service credits and refunds?"; "Who handles finance transactions?"; scope decision "Funding" (no charges to teams)
- Cross-domain contracts it relies on: [`pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md`](pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md), over the row "Advice on the financial effect of a service credit or refund" (written in this run). Product results come over a link inside the Financial Advisory domain, so no cross-domain contract. For the journey this run serves, no context-map row carries anything from this capability to Team budget & P&L, so none could be written.
- Neighbouring contracts: [`contract-obligation-advice.md`](contract-obligation-advice.md) (what the contract obliges); [`refund-and-credit-issuance`](../../../management/knowledge-catalog/contracts/refund-and-credit-issuance.md) (Management Team; issue through central billing); [`budget-tracking-and-variance`](../../../product-team/knowledge-catalog/contracts/budget-tracking-and-variance.md) (Product Team; the comparison at stage 3)

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. What this capability does at stage 2 of `pt:journey/budget-tracking-and-variance` (entry, open question 1). If it supplies or explains the cost of credits and refunds for the comparison, a context-map row to Team budget & P&L is missing and the edge to Budget tracking and variance becomes `requires`; if it does not, the capability does not belong in the stage.
2. Whether the advice reaches a team before or after a role has reviewed it, and what follows when the review finds it wrong (entry, open question 4). Would add a scenario and change the operations.
3. How a credit or refund enters profit participation, so that its effect can be advised (entry, open question 3). Would add a scenario.

Parked:

4. What the financial effect is measured in (entry, open question 2).
5. The value of the team pricing limit, what it measures for a credit or refund, and a credit or refund outside it (entry, open question 5).
6. Personal data in a request that names a customer who is a person (entry, open question 8).
7. One joint answer with Contract support's advice, or two (entry, open question 6); the team's budget as an input (entry, open question 7).
8. The record of the advice, the service level, and final credits and refunds when a product ends (entry, open questions 9 and 10).
