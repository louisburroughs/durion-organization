---
id: mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening
status: accepted
steward: mgmt:role/trade-compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes: mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/compliance
  to: pt:subdomain/sales-customer-contracts
  carries: "Trade-screening referrals; the result back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/compliance
  - pt:subdomain/sales-customer-contracts
  - mgmt:capability/sanctions-and-export-screening
  - pt:capability/customer-screening-referral
sources:
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, who owns trade compliance)
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/sanctions-and-export-screening
  - mgmt:catalog/specification/sanctions-and-export-screening
  - mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
  - mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-032; work item W-04)
---

# Trade screening for a Product Team's customer: cross-domain contract

What a Product Team may expect of the screening done in Compliance on a prospective customer the team refers: a result it can act on, decided only in Compliance. It realizes the screening on the row between Compliance and Sales & customer contracts, which both graphs and both maps have. It was split from [`compliance-to-product-engineering-trade-compliance-programme-and-screening`](compliance-to-product-engineering-trade-compliance-programme-and-screening.md) by the second confirmation cycle (Q-032, consent of `mgmt-risk-compliance`, `pt-go-to-market` and `pt-product-development`, confirmed by The Board on 10 December 2026). The programme and the product's classification stay on the Product engineering row, under [`compliance-to-product-engineering-trade-compliance-programme-and-classification`](compliance-to-product-engineering-trade-compliance-programme-and-classification.md).

## Context-map link realized

- Product Team context map, "Management Team": `| Sales & customer contracts | Trade-screening referrals; the result back | Two-way |` (`ontologies/product-team/domain-models/context-map.md`).
- Management context map, team interfaces: the Product Teams and Compliance row "Trade-screening referrals in, from Sales & customer contracts; the screening result out (Q-032)" (`ontologies/management/domain-models/context-map.md`).

## Owner

**Compliance**, Risk & Compliance domain, Management Team, owns the meaning of the screening and its result and so governs this contract. The Product Team is its customer: it owns the referral and its customer relationship. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The screening result (`mgmt:event/sanctions-and-export-screening/screening-result`) | That a referred party is cleared, or that a match awaits a decision | yes where the party is a person; flagged yes until decided. Held in Compliance. *Proposed:* Open: where and for how long | Once the party has been screened |
| The decision on a match (`mgmt:event/sanctions-and-export-screening/match-decision`) | That the party is cleared or blocked | as above | Once the Trade compliance officer has decided |

Both events are consumed in Sales & customer contracts by `pt:operation/customer-screening-referral/record-screening-result` (Q-032).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The party to be screened | The prospective customer's identity, as far as screening needs it. *Proposed:* Open: which facts | yes where the party is a person; flagged yes until decided | With the referral, before terms are agreed (`pt:capability/customer-screening-referral`) |

The product's classification is not required on this row: it comes back on the Product engineering row and is held in Compliance for screening (`compliance-to-product-engineering-trade-compliance-programme-and-classification`).

## Permitted interactions

Kind of interface: a **published constraint with help to meet it**. The screening result is not a judgement on the team's deal; it rests on the programme. The result is a condition of signing and of activation, not of negotiation: the team may go on negotiating while a match awaits a decision, signs and activates only once the party is cleared, and a blocked result binds and closes the opportunity; a self-service sign-up waits for a clear result before billing (steward survey, Product Team, Go-to-Market 2; `mgmt:catalog/contract/sanctions-and-export-screening`, guarantee 8).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product Team (the Account executive, in Sales & customer contracts) | Refer a prospective customer; read the result of its own referral; act on it | Decide a screening result, or treat advice as a result |
| Compliance (the Trade compliance officer) | Screen the referred party; decide what follows a match; record both | Classify the team's product; negotiate, approve or refuse the team's terms |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Screening result | none | Reported for the Management glossary |
| Match | none | Reported for the Management glossary |
| Cleared; Blocked | none | The journey's words; for a prospective customer "blocked" binds and closes the opportunity (Go-to-Market 2) |
| Trade-compliance advice | Business Support | Advice only; decides nothing |

## Error behaviour

Codes are raised by the capability contract `mgmt:catalog/contract/sanctions-and-export-screening`.

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The referral does not identify the party well enough to screen | `mgmt.not-ready.party-to-screen-not-identified` | Completes the referral and refers again |
| The result is asked for while a match awaits a decision | `mgmt.not-ready.screening-match-not-decided` | May go on negotiating; does not sign or activate until the decision clears the party (Go-to-Market 2) |
| The decision on a match is that the party is blocked | `mgmt.declined.party-blocked-on-screening` | Closes the opportunity; the result binds (Go-to-Market 2) |
| *Proposed.* The programme has not said what is screened, against what | `mgmt.undecided.screening-scope-not-defined` | Stops and raises the open question |

## Links

- Capability contracts on each side: Compliance: [`sanctions-and-export-screening`](sanctions-and-export-screening.md). Product Team: [`customer-screening-referral`](../../../product-team/knowledge-catalog/contracts/customer-screening-referral.md).
- Specifications: [`../specifications/sanctions-and-export-screening.feature`](../specifications/sanctions-and-export-screening.feature)
- Rules: [`../policies/trade-compliance-programme-and-screening-sit-in-compliance.md`](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md)
- Decisions: Management domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?"; second confirmation cycle, Q-032 (10 December 2026).

## Open questions

1. *Settled (second confirmation cycle, Q-032):* the other end of the screening is Sales & customer contracts, not Product engineering.
2. *Decided 7 December 2026 (steward survey, Product Team, Go-to-Market 2):* a blocked result binds and closes the opportunity; negotiation may go on while a match awaits a decision; signing and activation wait for the result. A blocked prospect is given only the one fixed message that Durion cannot go ahead with the sale, from Sales & customer contracts; any further question is referred to Compliance (approval round 5c, decided scenario). What may be disclosed beyond that message is open (needs evidence, E-07).
3. Which facts about a prospective customer are handed over, where the screening record is held and which privacy rules cover it. Needs agreement from `bss-data-management-security`.
4. Settled in part (steward survey, Go-to-Market 2): a self-service sign-up is screened too and is not billed until its result is clear (Subscription order handling, guarantee 9). Still open: how a self-service sign-up is referred with no person, and whether this contract or another carries it.
5. A vendor screened at selection (Product Teams and Compliance, "A request to screen a vendor at selection; the result back") and a proposed supplier from Procurement travel on their own rows, not this one.
