---
id: mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening
status: retired
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/compliance
  to: pt:subdomain/product-engineering
  carries: "Trade-compliance programme and screening out; each product's classification back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/compliance
  - pt:subdomain/product-engineering
  - pt:subdomain/sales-customer-contracts
  - mgmt:capability/sanctions-and-export-screening
sources:
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, who owns trade compliance)
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/sanctions-and-export-screening
  - mgmt:catalog/specification/sanctions-and-export-screening
  - mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
---

# Trade screening for a Product Team: cross-domain contract

> **Retired (second confirmation cycle, Q-032, 10 December 2026).** The screening went to Sales & customer contracts: it is governed by [`compliance-to-sales-customer-contracts-trade-screening`](compliance-to-sales-customer-contracts-trade-screening.md), on the row Compliance to Sales & customer contracts. Q-032 says this contract "then covers the programme only"; the programme and the classification already have their own contract on the Product engineering row ([`compliance-to-product-engineering-trade-compliance-programme-and-classification`](compliance-to-product-engineering-trade-compliance-programme-and-classification.md)), so nothing is left for this one and it is retired rather than duplicated. The id is kept. The text below is kept as it stood, for the record; whether to retire it or keep it narrowed to the programme is for the Management steward to confirm.

What a Product Team may expect of the screening Compliance carries out on a prospective customer the team refers: a result it can act on, decided only in Compliance. This contract covers the **screening** half of the row. The programme and the classification that comes back belong to the trade-compliance programme (`mgmt:capability/trade-compliance-programme`), which has no entry yet, and are not governed here.

## Context-map link realized

The two maps word the row differently:

- Management context map, team interfaces: `| Product Teams | Compliance | Trade-compliance programme and screening out; each product's classification back | Two-way |` (`ontologies/management/domain-models/context-map.md`). This table does not name the Product Team subdomain.
- Product Team context map, "Management Team": `| Product engineering | Trade-compliance programme and screening from the Management Team; the product's classification back | Two-way |` (`ontologies/product-team/domain-models/context-map.md`). This table does not name the Management Team subdomain.

The Product Team map places the row in Product engineering. The graphs place the screening of a customer elsewhere: `mgmt:capability/sanctions-and-export-screening` relates to `pt:subdomain/sales-customer-contracts` ("source of the customers to be screened; action on the result"), and `pt:capability/customer-screening-referral` is part of Sales & customer contracts. Neither wording is chosen here (open question 1).

## Owner

**Compliance**, Risk & Compliance domain, Management Team, owns the meaning of the screening and its result and so governs this contract. The Product Team is its customer: it owns the referral, its customer relationship and its product's classification. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The screening result | That a referred party is cleared, or that a match awaits a decision | yes where the party is a person; flagged yes until decided. Held in Compliance. Open: where and for how long | Once the party has been screened |
| The decision on a match | That the party is cleared or blocked | as above | Once the Trade compliance officer has decided |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The party to be screened | The prospective customer's identity, as far as screening needs it. Open: which facts | yes where the party is a person; flagged yes until decided | With the referral, before terms are agreed (`pt:capability/customer-screening-referral`, graph description) |
| The product's classification | How the team has classified its own product under the programme | no | Open: how it is used in screening (`pt:journey/product-trade-classification`, stage 6) |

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

Codes are raised by the capability contract; those marked *new* are proposed in this run.

| When | Code | What the other side does next |
| --- | --- | --- |
| The referral does not identify the party well enough to screen | `mgmt.not-ready.party-to-screen-not-identified` (*new*) | Completes the referral and refers again |
| The result is asked for while a match awaits a decision | `mgmt.not-ready.screening-match-not-decided` (*new*) | May go on negotiating; does not sign or activate until the decision clears the party (Go-to-Market 2) |
| The decision on a match is that the party is blocked | `mgmt.declined.party-blocked-on-screening` (*new*) | Closes the opportunity; the result binds (Go-to-Market 2) |
| The programme has not said what is screened, against what | `mgmt.undecided.screening-scope-not-defined` (*new*) | Stops and raises the open question |

## Links

- Capability contracts on each side: Compliance: [`sanctions-and-export-screening`](sanctions-and-export-screening.md). Product Team: `pt:catalog/contract/customer-screening-referral` (being written in the same run).
- Specifications: [`../specifications/sanctions-and-export-screening.feature`](../specifications/sanctions-and-export-screening.feature)
- Rules: [`../policies/trade-compliance-programme-and-screening-sit-in-compliance.md`](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md)
- Decisions: Management domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?"

## Open questions

1. Which Product Team subdomain is the other end of the row for screening a customer: Product engineering (Product Team context map) or Sales & customer contracts (both graphs). The front matter copies the Product Team map. Needs agreement from `pt-go-to-market` and `pt-product-development`.
2. *Decided 7 December 2026 (steward survey, Product Team, Go-to-Market 2):* a blocked result binds and closes the opportunity; negotiation may go on while a match awaits a decision; signing and activation wait for the result. What the prospect is told on a blocked result is not decided.
3. The programme and the classification half of the row have no contract; they are for the trade-compliance programme's own run.
4. Which facts about a prospective customer are handed over, where the screening record is held and which privacy rules cover it. Needs agreement from `bss-data-management-security`.
5. Self-service sign-ups have no referral by a person; whether this contract covers them is open.
