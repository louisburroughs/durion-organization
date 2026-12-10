---
id: mgmt:catalog/contract/calculated-allocation-confirmation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/calculated-allocation-confirmation
graph_nodes: [mgmt:capability/calculated-allocation-confirmation]
sources:
  - mgmt:catalog/capability/calculated-allocation-confirmation
  - mgmt:catalog/specification/calculated-allocation-confirmation
  - mgmt:catalog/capability/profit-participation-rule-setting
  - mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-077)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-002)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-004)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-005)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-006)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-018)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-020)
---

# Calculated allocation confirmation: capability contract

Promises Business Support that no figure that feeds a team's profit participation is issued before a person in Accounting & financial reporting has confirmed the calculated allocation against the books, and that a declined confirmation issues nothing and sends the calculation back. It confirms or declines; it does not calculate or change the figures. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The calculated allocation, as returned | Each team's share as calculated under the rules, reviewed by a Business Support role | Business Support, Product economics & profit participation (`bss:capability/profit-participation-calculation`; cross-domain contract `mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`) | no. Open: whether an allocation ever names a member | always |
| The books | Each team's closed results for the period and the closed consolidated results the figures are confirmed against | Accounting & financial reporting (`mgmt:capability/team-and-consolidated-bookkeeping`; same subdomain) | no | always |
| The rules version in force for the period | Which version of the profit participation rules applies to the period | Accounting & financial reporting (`mgmt:capability/profit-participation-rule-setting`; same subdomain) | no | always |
| The decision to confirm or to decline | That the person has confirmed, or declined to confirm | Accounting & financial reporting; the Financial controller as candidate | no | before any confirmation takes effect |
| The reason for a decline | Which of the three tests (guarantee 6) failed and the difference found, in words | Accounting & financial reporting; the Financial controller as candidate | no (it names no person) | for a decline |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The confirmation of the calculated allocation | That the allocation was confirmed against the books (the confirmed outcome only) | Business Support, Product economics & profit participation (event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed`, consumed by `bss:operation/profit-participation-calculation/issue-profit-participation`; second open register, bss2-020) | no |
| The decline, with its reason | That the allocation was not confirmed, which test failed and the difference found | Business Support, Product economics & profit participation (event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined`, consumed by `bss:operation/profit-participation-calculation/propose-profit-participation` to start the recalculation; second open register, mgmt2-005, mgmt2-006) | no |

## Preconditions

1. A Business Support role has reviewed the calculated allocation and returned it (scenario "A calculated allocation is confirmed against the books before it is issued", Given; "Nothing is confirmed that Business Support has not reviewed and returned").
2. For confirming or declining: a person in Accounting & financial reporting has made the decision (same scenario; mode ai-led-human-approved).

## Guarantees

1. No calculated allocation is issued until a person in Accounting & financial reporting has confirmed it against the books ("An unconfirmed allocation is not issued"; Financial Advisory 9).
2. Only an allocation Business Support has reviewed and returned is confirmed ("Nothing is confirmed that Business Support has not reviewed and returned").
3. A confirmation takes effect only on the person's decision; the comparison with the books, which may run by rule, confirms nothing by itself (mode ai-led-human-approved with secondary deterministic; open register item bss-027). No scenario states the comparison.
4. A declined confirmation issues nothing and sends the calculation back to Business Support to be made again ("A person declines to confirm and the calculation is made again").
5. The calculated figures are not changed by confirming or declining ("Confirmation does not change the figures").

## Error behaviour

Codes marked *new* are proposed in the notes of open register item mgmt-077 and are not in `errors.md` yet. No scenario covers the not-ready code.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Confirmation is asked for and no reviewed, returned calculated allocation exists | `mgmt.not-ready.calculated-allocation-not-returned` (*new*) | Nothing is confirmed (guarantee 2) | Waits for Business Support to return the allocation |
| Figures are to be issued before the allocation is confirmed | `mgmt.not-ready.calculated-allocation-not-confirmed` (*new*) | Business Support holds the figures (guarantee 1) | Waits for the confirmation |
| The person declines to confirm | `mgmt.declined.calculated-allocation-not-confirmed` (*new*) | Nothing is issued; the calculation is made again (guarantee 4) | Business Support calculates again |

## Rules enforced

- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: the Management Team sets the rules; Business Support applies them (guarantees 1 and 5).
- Guarantee 3 rests on the capability's mode as proposed, not on a catalog rule.
- No external constraint is enforced.

## Related capabilities

Edges proposed in the notes of open register item mgmt-077; the graph is not changed here.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Calculated allocation confirmation | requires | Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | The figures are confirmed against the books |
| Calculated allocation confirmation | relates_to | Profit participation calculation (`bss:capability/profit-participation-calculation`) | Business Support returns the allocation and issues it only after the confirmation (order: propose, review, confirmation, issue) |
| Calculated allocation confirmation | relates_to | Profit participation rule-setting (`mgmt:capability/profit-participation-rule-setting`) | The rules the confirmed figures were calculated under |

## Links

- Capability entry: [`../capabilities/calculated-allocation-confirmation.md`](../capabilities/calculated-allocation-confirmation.md)
- Specification: [`../specifications/calculated-allocation-confirmation.feature`](../specifications/calculated-allocation-confirmation.feature)
- Rules: [`../policies/profit-participation-rules-set-by-management-applied-by-business-support.md`](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md)
- Cross-domain contract it serves: [`accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`](accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md)

## Open questions

1. What the confirmation tests against the books (entry, open question 1).
2. Whether a declined confirmation carries a reason (entry, open question 2).
3. Whether an allocation can name a member (entry, open question 3).
4. The edges above and the journey use are proposals until the steward adds them to the graph.
