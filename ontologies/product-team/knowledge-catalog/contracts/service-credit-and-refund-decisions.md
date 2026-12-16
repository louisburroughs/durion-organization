---
id: pt:catalog/contract/service-credit-and-refund-decisions
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/service-credit-and-refund-decisions
graph_nodes: [pt:capability/service-credit-and-refund-decisions]
sources:
  - pt:catalog/capability/service-credit-and-refund-decisions
  - pt:catalog/specification/service-credit-and-refund-decisions
  - pt:catalog/policy/team-decides-service-credits-and-refunds
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/contract/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges
  - mgmt:catalog/contract/refund-and-credit-issuance
  - pt:catalog/contract/budget-tracking-and-variance
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-090, Q-093)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-025, mgmt3-047, pt3-046 code 43, P-20, P-31, P-64, R-31)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-03, P-17)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-18)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-056, pt4-057)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-023, mgmt4-011)
  - pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund
---

# Service credit and refund decisions: capability contract

Promises a customer that a request for a credit or refund, or a case that suggests one is owed, is decided by the team in Customer success & accounts, and that nothing is passed on to be issued until a person has approved the decision. It promises Revenue collection & billing operations (Management Team) that what reaches it is a decision the team has made, and it promises Business Support that its advice is used as advice. It issues nothing itself and states no law. The grouping of inputs and outputs, and the name "credit or refund case", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request or the case | That a customer asks for a credit or refund, or that a missed service level or complaint suggests one is owed, with the case facts | External party: customers; Customer support (same domain; Support specialist: "Case facts behind a credit or refund request") | *Proposed:* Open: yes where the customer is a person or a contact person is named; held in Customer success & accounts | always |
| What the contract obliges | The signed contract's terms and the service levels promised to the customer | Sales & customer contracts (customer contract register; graph: "source of the signed contract and the service levels promised, from the contract register"). *Proposed:* Open: no context-map row (open question 3) | *Proposed:* Open, as above | always |
| Advice on what the contract obliges | The approved written advice | Contract support, Business Support Team (context map, section 4: "Advice on what a contract obliges when a service credit or refund is considered") | *Proposed:* Open, as above | when the team asks for it |
| Advice on the financial effect | What the credit or refund does to the team's revenue and results | Pricing, budgeting & expense advisory, Business Support Team (context map, section 4: "Advice on the financial effect of a service credit or refund") | no | when the team asks for it |
| The team pricing limit | The published limit credits and refunds fall under, read by the one limit check against the value published in the service catalog (steward survey, Finance 11). Draft value (The Board, 10 December 2026; open register 3, P-31): a credit or refund up to one month's fees. "One month's fees" (open register 4, P-17, draft): the customer's current recurring fee for one month on the day of the request, after any agreed discount and before sales taxes; for a yearly plan one twelfth of the yearly fee for the current plan year; only the product the credit concerns; one-off fees left out. Dollar cap (open register 4, P-03, draft; the Management Team sets it, K-18): the same figure that caps one purchase a team makes alone, the lower of 10% of the team's yearly budget and 2.5% of the company's annual operating budget, applied to one customer's credits and refunds over 12 months. Draft measure (P-64): see the next row | Governance (Management Team) sets it; Service catalog & service levels (Business Support Team) publishes it. *Proposed:* Open: not yet published, the cap's dollar amount is not known until the first operating budget and the team's budget are approved, and no context-map row brings it to Customer success & accounts (open questions 1 and 3) | no | *Proposed:* Open |
| The customer's discretionary credits and refunds in the last 12 months | What the amount is measured as against the limit: the amount plus every other discretionary credit or refund to the same customer in the last 12 months; credits promised in the signed contract do not count (open register 3, P-64) | This capability's own decided cases (same subdomain) | yes where the customer is a person | always, to measure a credit or refund against the limit |
| The approval of the decision | Approved or declined | Customer success partner | no | before anything is passed on |
| Governance's answer on an above-limit credit or refund | That Governance approved that one credit or refund as a recorded exception, or declined it; the team pricing limit is unchanged. One event for both answers, `mgmt:event/above-limit-price-decision/price-exception-decided`, consumed by `approve-credit-or-refund-decision` (open register 3, pt3-025, mgmt3-047). The CEO decides; the Corporate secretary records the exception and returns it to the team (R-31) | Governance (Management Team), Above-limit price decision (`mgmt:capability/above-limit-price-decision`; open register pt-022; Strategy & Governance 5; mgmt2-010; open register 2, Q-093), on the [above-limit cross-domain contract](customer-success-accounts-to-governance-above-limit-credit-or-refund.md) (open register 4, pt4-023, mgmt4-011) | *Proposed:* Open, as above | only for a credit or refund above the team pricing limit, before it is passed on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The credit or refund case | The request or case, what the contract obliges, any advice received and the recommended decision | Customer success partner | *Proposed:* Open, as above |
| The decided credit or refund | That the team has decided a service credit or refund for a customer, and what it is (context map, section 4: "Service credits and refunds the team has decided, to be issued through central billing"). *Proposed:* Open: what it carries (open question 6) | Revenue collection & billing operations, Management Team ([cross-domain contract](customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided.md)) | *Proposed:* Open, as above |
| *Proposed.* The decision, for the customer | What was decided on the request | External party: customers. Open: how and where it is communicated (open question 7) | Open, as above |
| An above-limit credit or refund, for decision | A credit or refund the team plans that is above the team pricing limit, as a request for a recorded exception, sent by the command `request-above-limit-credit-or-refund` (open register 3, pt3-025) | Governance (Management Team), Above-limit price decision (`mgmt:capability/above-limit-price-decision`), by the Go-to-Market 7 route (steward survey, Finance 11; open register pt-022; Strategy & Governance 5; open register 2, Q-093, confirmed by The Board on 10 December 2026), on the [above-limit cross-domain contract](customer-success-accounts-to-governance-above-limit-credit-or-refund.md) (open register 4, pt4-023) | *Proposed:* Open, as above |

No output carries the cost of decided credits and refunds: an issued credit or refund reaches the team from the books as a cost that reduces net subscription profit (steward survey, Finance 10). It lowers revenue in the period the books record it, and so that period's profit and profit participation; a closed period is never reopened (open register 3, P-20, draft).

Above the limit, the decided credit or refund goes to Revenue collection & billing operations together with Governance's recorded exception, on the existing cross-domain contract; no event goes straight from Governance to Refund and credit issuance (open register 3, pt3-025 clarification B4, mgmt3-047).

## Preconditions

1. There is a case: a customer has asked for a credit or refund, or a missed service level or complaint suggests one is owed (scenario "A credit or refund decided within the team pricing limit is passed to central billing to issue", first Given).
2. *Proposed.* To pass a decided credit or refund on: the Customer success partner has approved the decision (scenario "Nothing is passed on until a person has approved the decision").
3. To pass a decided credit or refund on: it is within the team pricing limit, by the one limit check against the value published in the service catalog (scenario "A credit or refund decided within the team pricing limit is passed to central billing to issue"; [credit and refund rule](../policies/team-decides-service-credits-and-refunds.md), point 2; `bss:capability/delegated-limits-publication` publishes the limit; steward survey, Finance 11). The value (one month's fees, P-31) and the measure (the 12-month total for the customer, P-64) are draft decisions of 10 December 2026 (open register 3); what "one month's fees" means (P-17) and the rule for the dollar cap (P-03) are draft decisions of 11 December 2026 (open register 4). *Proposed:* Open: they are not yet published in the service catalog and the cap's dollar amount is not known until the budgets are approved, so this cannot be checked today (open question 1).

## Guarantees

1. A credit or refund decided within the team pricing limit and approved is passed to Revenue collection & billing operations to be issued through central billing ("A credit or refund decided within the team pricing limit is passed to central billing to issue").
2. *Proposed.* Nothing is passed on until the Customer success partner has approved the decision; a recommendation changes nothing for the customer ("Nothing is passed on until a person has approved the decision"; rests on the candidate mode).
3. The capability issues nothing itself: it applies no credit and returns no money ("A credit or refund decided within the team pricing limit is passed to central billing to issue", last Then; credit and refund rule, point 3).
4. A decision that no credit or refund is given is recorded for the case and passes nothing on ("A decision to give no credit or refund passes nothing to central billing").
5. Business Support's advice is neither a condition of the decision nor a decision: the team decides with or without it ("Business Support's advice does not decide").
6. No separate limit is applied to credits and refunds ("Credits and refunds fall under the team pricing limit and no other").
7. Nothing is treated as within or above the team pricing limit by assumption, and the limit is not set, changed or waived here (entry, Exceptions and open question 1; no scenario, because the limit has no value).
8. A credit or refund above the team pricing limit may be planned here but is decided by the Management Team, as for signature: it goes as a request to Governance, which approves that one credit or refund as a recorded exception, or declines it, through Above-limit price decision, and does not change the team pricing limit. Nothing above the limit is passed to central billing on the team's decision; Revenue collection & billing operations applies it once Governance's recorded exception exists ("A credit or refund above the team pricing limit goes to the Management Team"; steward survey, Finance 11; open register pt-022; Strategy & Governance 5; open register 2, Q-093).
9. A decision commits no spend outside the team's agreed budget: nothing commits spend until the agreed budget holds it ("A decision commits no spend the agreed budget does not hold"; steward survey, Finance 7).
10. At a product's wind-down, unused prepayments are refunded by rule under the retirement decision and are not decided here; discretionary credits are still decided here until the team is gone, and by Product portfolio management (Management Team) after that ("At a wind-down, refunds of unused prepayments are not decided here"; steward survey, Finance & Investor Relations 7).
11. A service credit after a breach, including a credit in a settlement, is decided here within the team pricing limit and above the limit by the Management Team (guarantee 8); no separate capability decides it ("A service credit after a breach is decided here within the team pricing limit"; open register, pt-056). Telling customers of the breach is not done here: it is `pt:capability/customer-breach-notice-delivery`.
12. A credit or refund is measured against the team pricing limit as its amount plus every other discretionary credit or refund to the same customer in the last 12 months; credits promised in the signed contract do not count ("A credit or refund is measured with the customer's other discretionary credits and refunds of the last 12 months"; open register 3, P-64, draft).
13. "One month's fees" is read as the customer's current recurring fee for one month on the day of the request, after any agreed discount and before sales taxes; for a yearly plan, one twelfth of the yearly fee for the current plan year; only the fee for the product the credit or refund concerns; one-off fees (setup, migration, training) left out. *Proposed:* The dollar cap applies on top ("One month's fees is the current monthly fee for the product concerned"; open register 4, P-17, draft). A credit or refund that concerns several products is split by product, as the team states in its request, and each part is tested against that product's current monthly fee; *Proposed:* the dollar cap applies to the whole credit ("A credit that concerns several products is split by product"; open register 5, P-18, draft).

## Error behaviour

`pt.not-found.customer-contract-not-in-register` and `pt.not-permitted.matter-reserved-outside-team` exist; the other codes are new with this contract and are proposed in the notes. `pt.not-ready.above-limit-item-not-decided` is proposed by `pt-finance` (steward survey, Finance 11) and is defined in errors.md. No code is defined for a decision that would commit spend the agreed budget does not hold (guarantee 9; open question 11). No scenario covers the `undecided` and `not-found` rows; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A decision is asked for and there is no request and no case | `pt.not-ready.no-credit-or-refund-case` | No recommendation is prepared and nothing changes for the customer | Records the request or the case first |
| *Proposed.* What the contract obliges is to be read and the customer's contract is not in the register | `pt.not-found.customer-contract-not-in-register` | Nothing is assumed about what the contract obliges | Has the register brought up to date in Sales & customer contracts |
| *Proposed.* A credit or refund is to be passed on and the Customer success partner has not approved the decision | `pt.not-ready.credit-or-refund-decision-not-approved` | Nothing is passed to central billing (guarantee 2) | Has the Customer success partner approve or decline it |
| *Proposed.* The Customer success partner declines the recommended decision | `pt.declined.credit-or-refund-recommendation-not-accepted` | The recommendation does not stand; nothing is passed on | Has the case assessed again |
| *Proposed.* It must be said whether a credit or refund is within the team pricing limit and the limit has no value or measure (narrowed, open register 3, pt3-046 code 43: the above-limit case has its own code). Retires, with no replacement, once the Management Team sets the dollar cap (K-18; P-31) (open register 4, pt4-056; C30) | `pt.undecided.credit-or-refund-against-pricing-limit` | Nothing is treated as within or above the limit by assumption (guarantee 7) | Stops and raises the open question (open question 1) |
| A planned credit or refund is above the team pricing limit and the Management Team has not decided it | `pt.not-ready.above-limit-item-not-decided` | Nothing is passed to central billing on the team's decision (guarantee 8) | Sends it with `request-above-limit-credit-or-refund` to Governance (Above-limit price decision), and waits for `price-exception-decided` (the recorded exception or the decline) |
| A refund of unused prepayments at a product's wind-down is asked to be decided here | `pt.not-permitted.matter-reserved-outside-team` | Nothing is decided here; the refund follows the rule under the retirement decision (guarantee 10) | Leaves it to the retirement decision's rule |
| A separate limit for credits and refunds is asked for | `pt.declined.no-separate-limit-for-credits-and-refunds` | None is applied (guarantee 6) | Uses the team pricing limit |
| The capability is asked to set, change or waive the team pricing limit | `pt.not-permitted.matter-reserved-outside-team` | The limit is unchanged (guarantee 7) | Takes it to Governance (Management Team) |
| The capability is asked to issue the credit or refund itself | `pt.not-permitted.credit-or-refund-issued-through-central-billing` | Nothing is issued here (guarantee 3) | Passes the decision to Revenue collection & billing operations |
| A decision is held back, or treated as made, on the ground of Business Support's advice alone | `pt.not-permitted.credit-or-refund-advice-is-not-a-decision` | The decision stays with the team (guarantee 5) | Decides in Customer success & accounts |
| *Proposed.* A case is looked for and none is held | `pt.not-found.credit-or-refund-case-not-found` | Nothing is changed | Checks whether the request was recorded |
| *Proposed.* The contract's terms or the published limit is to cross a domain boundary and no agreed message carries it | `pt.undecided.credit-or-refund-handover-not-agreed` | Nothing passes on an unrecorded link | Stops and raises the open question (open question 3) |
| *Proposed.* A credit or refund is due at a single subscription's ending, or at a product's sale or spin-off, and no rule says who decides it | `pt.undecided.credit-or-refund-at-ending-or-wind-down` | Nothing is decided on an assumed rule | Stops and raises the open question (open question 8) |

## Rules enforced

- `pt:catalog/policy/team-decides-service-credits-and-refunds`: preconditions 1 and 3, guarantees 1, 3, 5, 6, 12 and 13 (points 9 and 10 for "one month's fees" and the dollar cap).
- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit` (points 2 and 4): precondition 3, guarantees 6 and 7.
- `pt:catalog/policy/team-keeps-its-customer-contract-register`: the input "What the contract obliges" is read from the register.
- `bss:catalog/policy/financial-advice-is-advisory`: guarantee 5.
- Precondition 2 and guarantee 2 rest on the graph's candidate mode and its reason; no rule in a catalog states them.

## Related capabilities

Edges to capabilities of `pt:journey/budget-tracking-and-variance`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Refund and credit issuance (`mgmt:capability/refund-and-credit-issuance`) | requires | Service credit and refund decisions | That contract's precondition 1 ("A Product Team has decided the credit or refund in Customer success & accounts") holds only because this capability produced the decision |
| Credit and refund advice (`bss:capability/credit-and-refund-advice`) | parallel_with | Service credit and refund decisions | Both are stage 2; the advice is not a condition of the decision (guarantee 5), so no `requires`. Written in the direction the graph holds it (Business Support graph, edge from the advice; that contract's table lists it the same way) |
| Service credit and refund decisions | precedes | Budget tracking and variance (`pt:capability/budget-tracking-and-variance`) | Stage 2 before stage 3. Mere order: the cost reaches the budget from the books once issued, not from this capability (steward survey, Finance 10) |
| Service credit and refund decisions | precedes | Above-limit price decision (`mgmt:capability/above-limit-price-decision`) | Only for a credit or refund above the team pricing limit: the team's request comes before Governance's recorded exception. `precedes`, not `requires`, as for `price-setting` (mgmt2-010). Basis: open register pt-022; Finance 11; open register 2, Q-093. For the Product Team graph. In `pt:journey/service-credit-or-refund` the call is the branch `above-limit-credit-or-refund` at stage 4 (open register 4, pt4-057) |

## Links

- Capability entry: [`../capabilities/service-credit-and-refund-decisions.md`](../capabilities/service-credit-and-refund-decisions.md)
- Specification: [`../specifications/service-credit-and-refund-decisions.feature`](../specifications/service-credit-and-refund-decisions.feature)
- Rules: [`../policies/team-decides-service-credits-and-refunds.md`](../policies/team-decides-service-credits-and-refunds.md), [`../policies/prices-and-plans-within-the-team-pricing-limit.md`](../policies/prices-and-plans-within-the-team-pricing-limit.md), [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md), [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions: Product Team domain map, Decisions from review, "Who owns what the team owes a customer after a contract is signed (the register of signed contracts, promised service levels, service credits and refunds)?", "Which Product Team subdomain decides a service credit or refund for a customer?", "Is there a separate delegated limit for service credits and refunds?" and "Where does Business Support's advice on service credits and refunds sit?"
- Cross-domain contracts it relies on: [`customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided.md`](customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided.md) (written with this contract); [`customer-success-accounts-to-governance-above-limit-credit-or-refund.md`](customer-success-accounts-to-governance-above-limit-credit-or-refund.md) (open register 4, pt4-023); [Contract support to Customer success & accounts, advice on what a contract obliges](../../../business-support/knowledge-catalog/contracts/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges.md) (Business Support Team). The row for the advice on the financial effect is owned on the Business Support side.

## Open questions

1. The team pricing limit has a draft value (up to one month's fees, P-31) and a draft measure (the 12-month total, P-64), set by The Board on 10 December 2026 (open register 3), and a draft meaning of "one month's fees" (P-17) and rule for the dollar cap (P-03), set by The Board on 11 December 2026 (open register 4). None is published in the service catalog, and the cap's dollar amount is known only once the first operating budget and the team's budget are approved; the Management Team sets it (K-18). Whether a credit or refund is within the limit cannot be checked until then. Precondition 3 cannot be tested until then. What happens to one above it is settled (steward survey, Finance 11: the Management Team decides it), and so is where it goes (open register pt-022; Strategy & Governance 5; open register 2, Q-093, confirmed by The Board on 10 December 2026): a request to Governance, decided in Above-limit price decision as a recorded exception. The context-map row that carries the request and the answer is drawn in both maps, and its cross-domain contract is written (open register 4, pt4-023).
2. Whether the decision is the Customer success partner's alone or the team's by consensus, for all cases or some.
3. No context-map row brings the contract's terms and promised service levels, or the published team pricing limit, to Customer success & accounts. The row for an above-limit credit or refund is drawn in both maps (Product Team context map, Management Team section: "Above-limit credit or refund: the team's request, to Governance; Governance's recorded exception or decline back (Q-093)", two-way). The command and the answer event are settled (open register 3, pt3-025), and the [cross-domain contract](customer-success-accounts-to-governance-above-limit-credit-or-refund.md) now carries them, with the request event `pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested` (*Proposed* id; open register 4, pt4-023, mgmt4-011). Governance's side still has to add the `emits` and `consumes` entries in `above-limit-price-decision.yaml`.
4. Settled (steward survey, Finance 10): an issued credit or refund reaches the team from the books as a cost; nothing is sent from here to Team budget & P&L.
5. Whether anything comes back from central billing (issued, failed, returned). The row is one-way.
6. What the decided credit or refund carries, and what "service credit" and "refund" consist of.
7. How the decision is communicated to the customer, and whether that is part of this capability.
8. Who decides a credit or refund due at a single subscription's ending, or at a product's sale or spin-off. At a wind-down it is settled (steward survey, Finance & Investor Relations 7): unused prepayments are refunded by rule under the retirement decision, discretionary credits stay here until the team is gone (then Product portfolio management), and billing ends after the refunds.
9. Whether the two pieces of advice arrive as one answer or two.
10. Guarantee 7 has no scenario. No legal point is stated; US federal and state law (states not listed) and Canadian federal and provincial law on refunds and consumer protection would bear on the decision and no source is in the RAG.
11. How a decision is checked against the agreed budget before it commits spend (Finance 7), and what error is returned when the budget does not hold it; no code is defined.
