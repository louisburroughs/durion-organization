---
id: mgmt:catalog/contract/calculated-allocation-confirmation
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
| The calculated allocation, as returned | Each team's share as calculated under the rules, reviewed by a Business Support role | Business Support, Product economics & profit participation (`bss:capability/profit-participation-calculation`; cross-domain contract `mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`) | *Proposed:* no. Open: whether an allocation ever names a member | always |
| The books | Each team's closed results for the period and the closed consolidated results the figures are confirmed against | Accounting & financial reporting (`mgmt:capability/team-and-consolidated-bookkeeping`; same subdomain) | no | always |
| The rules version in force for the period | Which version of the profit participation rules applies to the period | Accounting & financial reporting (`mgmt:capability/profit-participation-rule-setting`; same subdomain) | no | always |
| The decision to confirm or to decline | That the person has confirmed, or declined to confirm | Accounting & financial reporting; *Proposed:* the Financial controller as candidate | no | before any confirmation takes effect |
| The reason for a decline | Which of the three tests (guarantee 6) failed and the difference found, in words | Accounting & financial reporting; *Proposed:* the Financial controller as candidate | no (it names no person) | for a decline |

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
3. A confirmation takes effect only on the person's decision; the comparison with the books, which may run by rule, confirms nothing by itself (mode ai-led-human-approved with secondary deterministic; open register item bss-027) ("The comparison with the books confirms nothing by itself").
4. A declined confirmation issues nothing and sends the calculation back to Business Support to be made again, with a reason stating which test failed and the difference found, and no personal data ("A person declines to confirm and the calculation is made again"; mgmt2-005).
5. The calculated figures are not changed by confirming or declining ("Confirmation does not change the figures").
6. The confirmation tests three things and nothing else: (1) each team's results the calculation used equal that team's closed results for the period in `mgmt:capability/team-and-consolidated-bookkeeping`; (2) the sum of the teams' shares equals the participation total the rules give on the closed consolidated results; (3) the rules version applied is the one in force for the period in `mgmt:capability/profit-participation-rule-setting`. It does not re-judge how the rules were applied to a team; that dispute keeps the Financial Advisory 9 route (scenarios "Each team's results are tested against its closed results", "The sum of the shares is tested against the participation total", "The rules version is tested against the version in force", "How the rules were applied to a team is not re-judged"; mgmt2-004).
7. A confirmation and a decline travel on separate events: `calculated-allocation-confirmed` carries the confirmed outcome only; `calculated-allocation-declined` carries the decline and its reason ("A confirmation is told on the confirmation event only", "A decline is told on its own event"; mgmt2-006, bss2-020).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Confirmation is asked for and no reviewed, returned calculated allocation exists | `mgmt.not-ready.calculated-allocation-not-returned` | Nothing is confirmed (guarantee 2) | Waits for Business Support to return the allocation |
| Figures are to be issued before the allocation is confirmed | `mgmt.not-ready.calculated-allocation-not-confirmed` | Business Support holds the figures (guarantee 1) | Waits for the confirmation |
| The person declines to confirm | `mgmt.declined.calculated-allocation-not-confirmed` | Nothing is issued; the reason goes with the decline; the calculation is made again (guarantee 4) | Business Support corrects what the reason names and calculates again |

## Rules enforced

- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: the Management Team sets the rules; Business Support applies them (guarantees 1 and 5).
- Guarantee 3 rests on the decided scenario "The comparison with the books confirms nothing by itself", not on a catalog rule; that the comparison may run by rule is the proposed mode.
- No external constraint is enforced.

## Related capabilities

The first two rows are decided (second open register, mgmt2-002; bss2-018, Board answer 2); the edges are in the graphs.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Calculated allocation confirmation | requires | Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | The figures are confirmed against the books (mgmt2-002; basis FINAL-SET mgmt-077, bss-027) |
| Profit participation calculation (`bss:capability/profit-participation-calculation`) | requires | Calculated allocation confirmation | Business Support issues only after the confirmation (order: propose, review, confirmation, issue); replaces the reverse `relates_to` this contract proposed earlier (bss2-018, Board answer 2) |
| Calculated allocation confirmation | relates_to | Profit participation rule-setting (`mgmt:capability/profit-participation-rule-setting`) | The rules the confirmed figures were calculated under; the rules version is test 3 (guarantee 6) |

## Links

- Capability entry: [`../capabilities/calculated-allocation-confirmation.md`](../capabilities/calculated-allocation-confirmation.md)
- Specification: [`../specifications/calculated-allocation-confirmation.feature`](../specifications/calculated-allocation-confirmation.feature)
- Rules: [`../policies/profit-participation-rules-set-by-management-applied-by-business-support.md`](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md)
- Cross-domain contract it serves: [`accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`](accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md)

## Open questions

1. *Settled* (mgmt2-004): what the confirmation tests is guarantee 6.
2. *Settled* (mgmt2-005): a decline carries a reason (guarantee 4). What bounds repeated declines stays open (entry, open question 2).
3. Whether an allocation can name a member (entry, open question 3).
4. *Settled* (mgmt2-002, bss2-018): the edges above are decided and in the graphs.
5. *Settled* (fourth open register, bss4-047, consent, 11 December 2026): the Management Team's own share is calculated in Business Support's Profit participation calculation and confirmed here, like any other team's allocation. Nothing is calculated, so nothing is confirmed, until the percentage (P-42; fourth register P-12: a percentage of company-wide distributable profit, none proposed until the first audited yearly accounts) and the profit definitions are set; `mgmt.not-ready.management-profit-share-not-calculated` stands until then. Whether the confirmed Management share also travels to Team budget & profit-share allocation on its own contract is `mgmt-team-management`'s and `bss-financial-advisory`'s apply note, not this contract's.
