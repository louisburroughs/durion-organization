---
id: mgmt:review/open-register-2-confirm-round-2-pt-go-to-market
status: draft
owner: pt-go-to-market
---

# Round 2: pt-go-to-market (Marketing, Sales & customer contracts, Pricing & subscriptions, Business analytics)

Responses to the items [`../ROUND-2.md`](../ROUND-2.md) lists for `pt-go-to-market` (Q-014, Q-032, Q-047, Q-052, Q-053, Q-066, Q-089, Q-126, Q-130, Q-134, Q-138). Brief: [`../ROUND-2-BRIEF.md`](../ROUND-2-BRIEF.md). My round-1 answers are in [`../round-1/pt-go-to-market.md`](../round-1/pt-go-to-market.md). No policy content here: no figures, limits, periods or rule text. **No objections.**

| Item | Response |
| --- | --- |
| Q-014 | **Stand aside.** `mgmt.undecided.personal-stake-in-decision` is not a Go-to-Market code. |
| Q-032 | **Can live with** the candidate wording: Sales & customer contracts receives `screening-result` and `match-decision` (Go-to-Market 2; the drawn two-way row); the Product engineering row keeps only the trade-compliance programme and the classification. I can live with either form `mgmt-risk-compliance` chooses for its contract (relink the existing contract, or split the screening half onto a new contract Compliance to Sales & customer contracts). On my side the consumer stays `pt:operation/customer-screening-referral/record-screening-result`. |
| Q-047 | **Stand aside.** Management codes only. |
| Q-052 | **Can live with** the candidate wording. For the one event addressed to my domain, I name the receiving operation, as asked by `bss-legal` (Proposal): `bss:event/contract-drafting/contract-draft-for-deal` is consumed by `pt:operation/customer-terms-negotiation/record-agreed-terms`, as a `conditional` input "The draft contract for the deal" from `bss:subdomain/contract-support`, under `bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals` (the draft the terms are negotiated on, Legal 5). No new operation. The final draft after negotiation goes to signature routing, and Sales receives the signed result (domain map), so it needs no second Sales consumer. On `compliant-alternatives-given`, I stand aside: no drawn row brings it to a Go-to-Market subdomain. |
| Q-053 | **Can live with** the candidate wording. I name the operation (Proposal): the pricing advice event is consumed by `pt:operation/price-setting/record-price-proposal`, on its existing `conditional` input "Pricing advice" (never a precondition; `bss:catalog/policy/financial-advice-is-advisory`), once `bss-financial-advisory` changes the counterpart to `pt:subdomain/pricing-subscriptions` (Q-089 (b)). The input's note "Open: the row lands in Team budget & P&L" then goes. |
| Q-066 | **Can live with** "Already settled: kept as it is" (FINAL-SET mgmt2-010; the edge is already in the Product Team graph with `basis` and `condition`). |
| Q-089 | **Can live with** the candidate wording, both halves: (a) as `bss-financial-advisory` proposes (I stand aside on the substance; it is New product & ontology proposals' side); (b) the own two-way row to Pricing & subscriptions, the Team budget & P&L row narrowed to "expense, budget and funding advice", and the advice half of `pt.undecided.pricing-inputs-handover-not-agreed` falling away (the code stays, narrowed, for the published pricing limit). |
| Q-126 | **Stand aside.** Technical codes only. |
| Q-130 | **Can live with** the candidate wording. My codes stand as in my round-1 table: `contract-measure-against-signature-limit` and `negotiated-term-against-pricing-limit` P; `customer-data-use-in-analysis` E with P; `marketing-compliance-check-before-release` E (Q-131); `opportunity-won-not-defined` settled under Q-134; the four with a Proposal (`subscription-change-handover-not-agreed`, `subscription-change-outside-plan-rules`, `billing-and-revenue-data-source-undefined`, `launch-handover-not-agreed`) need the agreements named there (`pt-customer-experience`, `pt-product-evolution`, `pt-finance`) before they are retired. |
| Q-134 | **Can live with** Option A, won at signature, with `pt.undecided.opportunity-won-not-defined` replaced by `pt.not-found.customer-contract-not-in-register`. |
| Q-138 | **Can live with** the candidate wording: remove `pt:journey/price-and-plan-change` `uses` `pt:capability/billing-integration-operation` at stage 6. My round-1 Proposal on stage 6's roles and name (drop `pt:role/delivery-engineer`; rename to "Hand-over of agreed prices and plans for configuration in central billing") is separate and stays for confirmation; my consent does not depend on it. |

## Crossed positions

None of my items has crossed positions (Q-061 and Q-063 are not mine).

## Open questions and knock-on effects

- Q-052 and Q-053, if taken: one `events` entry with `direction: consumes` each in `ontologies/product-team/tools/operations/customer-terms-negotiation.yaml` (which now reads `events: []`, with a note that no cross-domain contract carries the drafting link to it) and `ontologies/product-team/tools/operations/price-setting.yaml`, plus the input added to `record-agreed-terms`; then `generate_tools.py`.
