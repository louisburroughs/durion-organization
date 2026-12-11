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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-090)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-093)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-031, P-20, P-31, P-64, R-31)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-045, P-03, P-17)
---

# Credit and refund advice: capability contract

Promises a Product Team that asks for it a view of what a service credit or refund it is considering or has promised does financially, handed back as advice. It never promises, and never returns, a decision, an approval, a refusal, a credit, a refund or an entry in the books, and it says nothing on what the contract obliges. Written for `pt:journey/budget-tracking-and-variance`, stage 2. It was decided on 7 December 2026 (Product Team, Finance 10) that the capability leaves that stage: it supplies nothing to the team's budget tracking, where an issued credit or refund arrives from the books as a cost that reduces net subscription profit (open question 1). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for advice | That a team asks for advice on the financial effect of a service credit or refund (entry, "Starts when"). An input fact; asking is the team's choice | Customer success & accounts (Product Team); candidate role Customer success partner | Open: yes where the request names a customer who is a person; whether the customer's identity is needed at all is not recorded (open question 6). Flagged yes until decided; held in Customer success & accounts | always |
| The service credit or refund | What the team is considering or has promised: which product, and what the credit or refund is. Open: what it is stated in (entry, open question 2) | Customer success & accounts (Product Team) | Open, as above | always |
| Product results | The product's actual figures (glossary, "Product results") | Product economics & profit participation (Business Support; same domain; context-map row "product results") | no | when the team has them; without them partial advice goes out (guarantee 8; second confirmation cycle, Q-090, 10 December 2026) |
| The team pricing limit | The published limit credits and refunds fall under (glossary, "Team pricing limit"). Values decided (third open register, P-31): a credit or refund up to one month's fees, under an upper dollar cap the Management Team sets (K-18). "One month's fees" is the customer's current recurring fee for one month on the day of the request, after any agreed discount and before sales taxes; for a yearly plan one twelfth of the yearly fee for the current plan year; for the product the credit concerns only; one-off fees left out (fourth open register, P-17). The dollar cap is the P-03 figure (the lower of 10% of the team's yearly budget and half of the board line), with no dollar amount until the first operating budget (fourth open register, P-03). Not yet published | Service catalog & service levels (Business Support) | no | when the team asks whether the credit or refund is within the limit |
| The customer's other discretionary credits and refunds in the last 12 months | What the credit or refund is measured as against the limit: its amount plus every other discretionary credit or refund to the same customer in the last 12 months; credits promised in the signed contract do not count (P-64). The team states the total with its request, and the advice says it rests on the team's figure (fourth open register, bss4-045) | Customer success & accounts (Product Team), with the request; Revenue collection & billing operations is not read | Open, as the request | when the team asks whether the credit or refund is within the limit |
| The team's budget | Open: the graph has the Pricing and budget advisor contribute the fit "within the team pricing limit and budget"; no row for this advice carries a budget (entry, open question 7) | Open | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Advice on the financial effect | What the service credit or refund does to the team's costs, product P&L and profit participation (`bss:journey/credit-refund-financial-effect`, description). What each is measured in is Open | Customer success & accounts (Product Team), over the [cross-domain contract](pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md) | Open, as the request |
| Advice on the effect on profit participation | That the credit or refund is booked as a cost in the period the books record it, and so lowers that period's profit and the team's participation; a closed period is never reopened (guarantee 10; third open register, P-20). No participation figure is calculated here | Customer success & accounts (Product Team) | no |
| The effect, for product results and profit participation | The credit or refund reaches product results and the participation calculation through the books, in the period they record it (P-20); nothing passes from this advice to the calculation | Product economics & profit participation (Business Support; same domain), through the books | no |
| Record of the advice | Open (entry, open question 9) | Open | Open |

## Preconditions

1. A Product Team has asked for the advice. Nothing requires a team to ask (policy `financial-advice-is-advisory`; scenario "A team is told the financial effect of a service credit or refund").
2. The team has stated the service credit or refund it is considering or has promised (same scenario, Given).
3. *Removed by the second confirmation cycle (Q-090, 10 December 2026; an extension of Financial Advisory 5):* product results are no longer a precondition. They are used when the team has them (made available by Product P&L reporting, `bss:capability/product-p-l-reporting`); without them partial advice goes out (guarantee 8).

## Guarantees

1. The team receives advice on what the service credit or refund does to its costs, product P&L and profit participation (K-23: booked as a cost; fifth open register, bss5-017), whether it is considering the credit or refund or has promised it. Scenario: "A team is told the financial effect of a service credit or refund".
2. The decision on the service credit or refund stays with the team, in Customer success & accounts; the capability ends with advice, never a decision, an approval or a refusal. Same scenario; entry, "Ends when".
3. The team's decision stands whatever the advice says and needs no approval from Business Support. Scenario: "The team decides, whatever the advice says".
4. The advice covers the financial effect only; it says nothing on what the contract obliges, which is advised in Contract support. Scenario: "The advice covers the financial effect and not what the contract obliges".
5. It issues no service credit or refund, records nothing in the books, and the team is not charged for the advice. Scenario: "Advice issues nothing and records nothing in the books".
6. The only limit it refers to is the team pricing limit published in the service catalog; no separate limit for service credits and refunds is applied, and the advice never goes beyond the Management Team's limits. Scenario: "No limit of its own applies to a service credit or refund"; policy `financial-advice-is-advisory`, "What it does not change".
7. It supplies nothing to the team's budget tracking: the cost of an issued credit or refund reaches the team from the books, as a cost that reduces net subscription profit. Scenario: "An issued credit or refund reaches the team's budget tracking from the books" (Product Team decisions, Finance 10).
8. When the team has no product results, the advice still goes out, as partial advice on the effect the credit or refund itself has on the team's costs and budget, naming the missing inputs; nothing about a credit's effect needs a results baseline. Scenario: "Without product results, partial advice still goes out" (second confirmation cycle, Q-090, 10 December 2026; an extension of Financial Advisory 5).
9. When the credit or refund would fall above the team pricing limit, the advice states the effect and that the credit or refund is above the limit, nothing more. The credit or refund takes the Go-to-Market 7 route: a request to Governance (Management Team), which approves that one price, credit or refund as a recorded exception through `mgmt:capability/above-limit-price-decision` and does not change the limit; Revenue collection & billing operations applies it once Governance's recorded exception exists. The advice never makes that request on the team's behalf and is not part of Governance's answer. Scenario: "A credit or refund above the limit is advised on and goes to Governance as a request" (second confirmation cycle, Q-093, 10 December 2026; Strategy & Governance 5; `FINAL-SET.md` pt-022; mgmt2-010). In `bss:journey/credit-refund-financial-effect` this is the branch `above-limit-credit-or-refund` at stage 4, rejoining at stage 5; the CEO decides and the Corporate secretary records the exception and returns it to the team (third open register, bss3-031; R-31).
10. The advice states the effect on profit participation as the decided rule gives it: the credit or refund is booked as a cost in the period the books record it, so it lowers that period's profit and the team's participation, and a closed period is never reopened. No participation figure is calculated or issued by this advice. Scenario: "A credit or refund counts in profit participation through the P&L" (third open register, P-20).
11. Where the advice says whether the credit or refund is within the team pricing limit, it measures the amount plus every other discretionary credit or refund to the same customer in the last 12 months, leaving out credits promised in the signed contract, against one month's fees (third open register, P-31, P-64). One month's fees is measured as P-17 says (Inputs, the team pricing limit), and the 12-month total is the figure the team states with its request; the advice says it rests on that figure (fourth open register, P-17, bss4-045). A credit that concerns several products is split by product, as the team states in its request, and each part is tested against that product's current monthly fee; the dollar cap applies to the whole credit (fifth open register, P-18 A). No scenario: the dollar amount of the cap (P-03, set at the first operating budget) and publication are still open.

It promises nothing about whether a credit or refund is within the team pricing limit while the limit is not published with its values (open question 5).

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. No scenario covers the `undecided` and `not-found` rows; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The service credit or refund has not been stated (precondition 2) | `bss.not-ready.credit-or-refund-not-stated` | No advice is given; nothing is decided for the team | States the credit or refund, then asks again |
| No actual product results exist yet, for example a new product | None: not an error. Partial advice on the effect of the credit or refund itself on the team's costs and budget goes out, naming the missing inputs (guarantee 8). It replaces `bss.undecided.no-product-results-baseline`, which retires (second confirmation cycle, Q-090) | No effect on product results is given as if a baseline existed | The team reads the partial advice; its decision stays its own |
| The team asks for the credit or refund to be decided, approved or refused here | `bss.declined.financial-effect-advice-decides-nothing` | Nothing is decided; the advice stands as advice (guarantees 2 and 3) | Decides itself, in Customer success & accounts |
| The capability is asked to issue a credit or refund, or to record one in the books | `bss.not-permitted.credit-or-refund-issued-through-central-billing` | Nothing is issued or recorded here (guarantee 5) | Passes its decision to Revenue collection & billing operations (Management Team) |
| The team asks here what the contract obliges | `bss.declined.contract-obligation-advised-in-contract-support` | Nothing is said on what the contract obliges (guarantee 4) | Asks Contract support (Contract obligation advice) |
| Whether the credit or refund is within the team pricing limit is asked, and the limit is not yet published with its values | `bss.undecided.delegated-limit-values` (existing) | The credit or refund is not presented as within or outside the limit | Waits for publication: the values are decided (P-31, P-17), the cap is a rule (P-03) whose dollar amount is set at the first operating budget |
| The credit or refund would fall above the team pricing limit | None: not an error. The advice states the effect and that it is above the limit (guarantee 9). It replaces `bss.undecided.credit-or-refund-outside-pricing-limit`, which retires (second confirmation cycle, Q-093) | No advice is given as if it were within the limit | Customer success & accounts sends the credit or refund to Governance as a request (`mgmt:capability/above-limit-price-decision`), if it still wants it |
| The effect on the team's profit participation is asked for | None: not an error. The advice states the effect through the P&L (guarantee 10). It replaces `bss.undecided.credit-and-refund-effect-on-profit-participation`, which retires (third open register, P-20) | No participation figure is calculated here | Reads the advice; the figure comes from the participation calculation for the period the books record the credit or refund in |
| The review afterwards finds advice already given to be wrong | `bss.undecided.financial-effect-advice-found-wrong-at-review` | Open; the team's decision stays its own | Stops and raises the open question (entry, open question 4) |
| Advice is looked for and none has been given | `bss.not-found.no-financial-effect-advice-given` | Nothing is returned as advice | Asks for the advice |

## Rules enforced

- `bss:catalog/policy/financial-advice-is-advisory`: precondition 1, guarantees 2, 3 and 6, and the "decides nothing" error.
- `bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog` (point 3): guarantees 6 and 9.
- The Board's policy answers of 10 December 2026 (third open register, P-20; P-31 and P-64): guarantees 10 and 11. Written into the Management Team's profit rules and limits by the Management Team; honoured from this side.
- Business Support decisions, Financial Advisory 5, extended to this advice by the second confirmation cycle (Q-090): guarantee 8. Product Team decisions, Go-to-Market 7, and Management decisions, Strategy & Governance 5 (`FINAL-SET.md` pt-022; mgmt2-010; Q-093): guarantee 9. Honoured from this side; the route is Governance's and the Product Team's.
- Business Support domain map, Decisions from review ("Where does Business Support's advice on service credits and refunds sit?"; "Which Product Team subdomain decides a service credit or refund for a customer?"; "Who handles finance transactions?") and scope decision "Funding": guarantees 2, 4 and 5. Not catalog rules of this team.
- No external constraint is enforced: no accounting or tax source on credits and refunds is in the RAG.

## Related capabilities

Edges within `pt:journey/budget-tracking-and-variance` only. The capability leaves that journey's stage 2 (Product Team decisions, Finance 10), so every edge below goes with it once the graph is changed; they are kept here until then.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/credit-and-refund-advice` | parallel_with | `pt:capability/service-credit-and-refund-decisions` | Same stage 2, "Inclusion of service credit and refund costs"; this journey gives no order between them. Not `requires` either way: the decision does not wait on the advice (guarantee 3), and the advice is on a credit or refund still considered or only promised |
| `bss:capability/credit-and-refund-advice` | parallel_with | `mgmt:capability/refund-and-credit-issuance` | Same stage 2; neither is named as the other's input |
| `bss:capability/credit-and-refund-advice` | precedes | `pt:capability/budget-tracking-and-variance` | Stage 2 comes before stage 3. To be removed: the comparison takes the cost of credits and refunds from the books, not from this capability (Finance 10) |
| `pt:capability/commercial-results-reporting` | precedes | `bss:capability/credit-and-refund-advice` | Stage 1 comes before stage 2; no output of it is named as a precondition |
| `mgmt:capability/budget-spend-tracking` | precedes | `bss:capability/credit-and-refund-advice` | Stage 1 before stage 2; order only |
| `mgmt:capability/company-card-administration` | precedes | `bss:capability/credit-and-refund-advice` | Stage 1 before stage 2; order only |
| `mgmt:capability/employee-expense-reimbursement` | precedes | `bss:capability/credit-and-refund-advice` | Stage 1 before stage 2; order only |
| `bss:capability/team-usage-reporting` | precedes | `bss:capability/credit-and-refund-advice` | Stage 1 before stage 2; order only |

Not reported: `requires` on `bss:capability/product-p-l-reporting` (product results are no longer a precondition, Q-090, and it is not a capability of this journey). No edge is reported to `mgmt:capability/above-limit-price-decision`: the request goes from the team's `pt:capability/service-credit-and-refund-decisions`, not from this advice (Q-093; that edge is `pt-customer-experience`'s).

## Links

- Capability entry: [`../capabilities/credit-and-refund-advice.md`](../capabilities/credit-and-refund-advice.md)
- Specification: [`../specifications/credit-and-refund-advice.feature`](../specifications/credit-and-refund-advice.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md`](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md)
- Decisions: Business Support domain map, Decisions from review, "Where does Business Support's advice on service credits and refunds sit?"; "Which Product Team subdomain decides a service credit or refund for a customer?"; "Is there a separate delegated limit for service credits and refunds?"; "Who handles finance transactions?"; scope decision "Funding" (no charges to teams)
- Cross-domain contracts it relies on: [`pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md`](pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md), over the row "Advice on the financial effect of a service credit or refund" (written in this run). Product results come over a link inside the Financial Advisory domain, so no cross-domain contract. No context-map row carries anything from this capability to Team budget & P&L, and none is needed: the capability leaves the budget-tracking stage (Finance 10).
- Neighbouring contracts: [`contract-obligation-advice.md`](contract-obligation-advice.md) (what the contract obliges); [`refund-and-credit-issuance`](../../../management/knowledge-catalog/contracts/refund-and-credit-issuance.md) (Management Team; issue through central billing); [`budget-tracking-and-variance`](../../../product-team/knowledge-catalog/contracts/budget-tracking-and-variance.md) (Product Team; the comparison at stage 3)

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. *Decided 7 December 2026 (Product Team, Finance 10):* the capability does not belong in stage 2 of `pt:journey/budget-tracking-and-variance`; an issued credit or refund reaches the team from the books (guarantee 7). The graph's stage and edges are still to change.
2. Whether the advice reaches a team before or after a role has reviewed it, and what follows when the review finds it wrong (entry, open question 4). Would add a scenario and change the operations.
3. *Decided 10 December 2026 (third open register, P-20):* through the P&L, in the period the books record it; a closed period is never reopened (guarantee 10).

Parked:

4. What the financial effect is measured in (entry, open question 2).
5. The value of the team pricing limit and what it measures for a credit or refund (entry, open question 5). *Decided 10 December 2026 (second confirmation cycle, Q-093):* a credit or refund above the limit goes to Governance as a request (guarantee 9). *Decided 10 December 2026 (third open register, P-31, P-64):* one month's fees under a dollar cap, measured on a 12-month total (guarantee 11). *Decided 11 December 2026 (fourth open register):* what one month's fees means (P-17); the cap as a rule (P-03); the team states the 12-month history (bss4-045). Still open: publication, the cap's dollar amount (first operating budget), and a credit that concerns several products at once.
6. Personal data in a request that names a customer who is a person (entry, open question 8).
7. One joint answer with Contract support's advice, or two (entry, open question 6); the team's budget as an input (entry, open question 7).
8. The record of the advice, the service level, and final credits and refunds when a product ends (entry, open questions 9 and 10).
