---
id: bss:catalog/contract/quote-comparison
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/quote-comparison
graph_nodes: [bss:capability/quote-comparison]
sources:
  - bss:catalog/capability/quote-comparison
  - bss:catalog/specification/quote-comparison
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/purchase-requirements-definition
  - bss:catalog/contract/vendor-selection-guidance
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-091)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-08, bss3-055)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-15, bss4-069)
  - ontologies/management/domain-models/reviews/open-register-4/CHOICES.md (P-15, option A)
---

# Quote comparison: capability contract

Promises a team that asks for it a comparison, on a like-for-like basis built on its purchase requirements, of the vendor quotes the team provided, handed back as help with the team's own choice, and a correction if it is later found wrong. It never promises, and never returns, a choice of vendor, an accepted or refused quote, a request to a vendor, an order, a payment or an approval. Written for `bss:journey/purchase-advice`, stage 6; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for a comparison | That a team asks for help comparing vendor quotes (entry, "Starts when") | Purchasing & outside services (Product Team), over the row "sourcing and vendor advice", which both maps show one-way, out to the team (Open question 3) | no | always |
| The vendors' quotes | The quotes the team obtained from vendors for the purchase (graph: "source of the quotes") | Purchasing & outside services (Product Team); the Team purchasing coordinator | Open: whether a quote may name a vendor's contact is not recorded; a vendor may be a sole trader, recorded by trading name only, with privacy requirements applying (C-02, bss5-061) (Open question 6) | always |
| The purchase requirements | What the purchase must provide, as the team settled them; the basis of the comparison (decisions-steward-survey.md, Procurement Advisory 1) | Purchasing & outside services (Product Team); drafted with Purchase requirements definition (`bss:capability/purchase-requirements-definition`, same subdomain) where the team asked for that help | no | always |
| The short fixed set of elements | The eight elements every quote is compared on (Procurement Advisory 1; The Board, third open register P-08, bss3-055): total cost over the term; pricing basis and currency; fit to each requirement; term and notice; start date; service level; payment terms; quote validity | Sourcing & purchasing advice | no | always |
| The quote-comparison template | The standing template the comparison is laid out to: one fixed table, one column per quote and one row per element, published by the Procurement guidance curator (The Board, fourth open register P-15, bss4-069; guarantee 10). Not yet written; not a precondition (Procurement Advisory 1) | Sourcing & purchasing advice; the Procurement guidance curator | no | conditional: used when published |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Quote comparison | The quotes the team provided, set side by side against the team's purchase requirements and the fixed set of elements; a quote that does not fit is shown as it is with its gaps flagged and advice to query the vendor; help the team may use or set aside | Purchasing & outside services (Product Team) | Open (Open question 6) |
| Correction notice | That a comparison already handed over was found wrong, with the corrected comparison, sent even after the team has ordered (Procurement Advisory 3) | Purchasing & outside services (Product Team) | Open (Open question 6) |
| Compared quotes | The same comparison, for guidance on the team's choice of vendor | Vendor management advice (same domain), row "vendors chosen"; what passes and when is Open (Open question 7) | Open (Open question 6) |
| Record of the comparison | Open (entry, open question 7) | Open | Open |

## Preconditions

1. The team has asked for the comparison. Nothing requires a team to ask (policy `procurement-advice-is-advisory`; context map, "Enable, don't gate").
2. The team has provided the quotes it obtained (specification, Background).
3. The team has settled its purchase requirements, which are the basis of the comparison (Procurement Advisory 1; scenario "The comparison is built on the team's purchase requirements and a short fixed set of elements"). The team may settle them itself or with Purchase requirements definition. No published template is a precondition.

## Guarantees

1. The team receives a comparison of the quotes it provided, on a like-for-like basis. Scenario: "A team receives a like-for-like comparison of the quotes it provided". The basis is the team's purchase requirements and a short fixed set of eight elements (guarantee 6; P-08).
2. Which quote the team takes and which vendor it chooses stay with the team, which places its own order; no approval from Business Support is needed. Scenario: "The team chooses and buys; the comparison chooses nothing and approves nothing".
3. It chooses no vendor, accepts and refuses no quote, places no order, pays nothing and charges the team nothing for the comparison. Same scenario; domain map, scope decisions "Procurement" and "Funding".
4. Where the team chooses on a ground the comparison does not show, the vendor is the one the team chose. Scenario: "The team sets the comparison aside and its own choice stands".
5. Only the quotes the team provided are compared; no request for a quote is sent to a vendor. Scenario: "Only the quotes the team obtained are compared".
6. The quotes are compared against the team's purchase requirements and on the same short fixed set of elements, and the comparison is issued whether or not a quote-comparison template is published. The fixed set is eight elements: total cost over the contract term; pricing basis and currency; fit to each purchase requirement; term and notice; start date; service level; payment terms; how long the quote is valid. An element a quote leaves out is flagged as a gap, never assumed. Scenarios: "The comparison is built on the team's purchase requirements and a short fixed set of elements"; "A comparison is issued although no quote-comparison template is published"; "An element a quote leaves out is flagged as a gap, never assumed". Procurement Advisory 1; The Board, third open register P-08 (bss3-055), 10 December 2026.
7. A quote that cannot be put on the same basis as the others, or leaves out what the others state, is shown as it is with its gaps flagged, and the team is advised to query the vendor; it is not left out and no figure is assumed for it. Scenario: "A quote that does not fit is shown as it is, with its gaps flagged". Procurement Advisory 1.
8. The comparison does not show the quotes against the team's budget or the outside-buying limits; that guidance is its own stage after the comparison (Budget and limit guidance). Scenario: "The comparison does not weigh the quotes against the budget or the limits". Procurement Advisory 2.
9. A comparison found wrong after it was handed over is corrected and the team is notified, even after the team has ordered; the team's choice and order stay its own. Scenario: "A comparison found wrong is corrected and the team is told, even after it has ordered". Procurement Advisory 3.
10. The comparison is laid out as one fixed table: one column per quote and one row per element, the quote-comparison template the Procurement guidance curator publishes (The Board, fourth open register P-15, bss4-069, 11 December 2026, option A of `CHOICES.md`). The rows are: total cost over the term, with one-off costs, recurring costs and the total on separate lines; pricing basis and currency, with amounts never converted unless the team asks; fit, one sub-row per team requirement, marked met, partly met or not met; term, renewal and notice; start or delivery date; service level and support; payment terms; how long the quote is valid. Taxes, fees and assumptions go on their own line exactly as each quote states them, "not stated" where a quote is silent, and are never worked out by Business Support. A missing element shows as "gap" (guarantee 6). The table ranks nothing and recommends no supplier (guarantee 3). Scenario: "The comparison is one fixed table that ranks nothing". Internal practice; not checked against outside evidence (the agent's flag). Which US states' sales taxes, or Canada's GST/HST and provincial taxes, a quote carries is not worked out here (taxes are shown as stated).

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. No scenario covers any of these but the second and third; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has provided no quotes (precondition 2) | `bss.not-ready.quotes-not-provided` | Nothing is compared; nothing is decided for the team | Provides its quotes, then asks again |
| The team has stated no purchase requirements (precondition 3) | `bss.not-ready.purchase-requirements-not-stated` | Nothing is compared | Settles its requirements, itself or with Purchase requirements definition, then asks again |
| The capability is asked to choose the vendor or the quote, or to approve or refuse the team's choice | `bss.declined.vendor-choice-stays-with-team` (existing) | No vendor is chosen, approved or refused (guarantees 2 and 3) | The team chooses its own vendor, within its limits |
| The capability is asked to obtain a quote from a vendor, or to place the order | `bss.declined.vendor-request-stays-with-team` (existing) | No request is sent and no order placed (guarantees 3 and 5) | The team sends its own request and buys within its limits |
| The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: Open question 5 |
| It must be known whether a quote may be shared beyond the team, or holds personal data | `bss.undecided.quote-content-handling` | Nothing in a quote is passed beyond the comparison for the team that provided it | Open: Open question 6 |
| The compared quotes are to pass to Vendor management advice | `bss.undecided.vendors-under-consideration-handover` (existing) | Nothing is passed on by an unrecorded rule | The team provides the comparison when it asks for selection guidance; the open question stays raised (Open question 7) |
| A comparison is looked for and none has been given | `bss.not-found.no-quote-comparison-given` | Nothing is returned as a comparison | Asks for the comparison |

The team has stated no purchase requirements (precondition 3): nothing is compared and the team settles its requirements, itself or with Purchase requirements definition, then asks again. Its code is `bss.not-ready.purchase-requirements-not-stated`.

No longer errors (decisions-steward-survey.md, Procurement Advisory 1 to 3): no published template (the comparison is issued; guarantee 6), a quote that does not fit (shown with gaps flagged; guarantee 7), budget and limits (not in the comparison; guarantee 8), and a comparison found wrong (corrected and the team notified; guarantee 9). The codes `bss.not-found.no-quote-comparison-template-published`, `bss.undecided.quote-not-comparable`, `bss.undecided.quote-comparison-against-budget-and-limits` and `bss.undecided.quote-comparison-found-wrong-at-review` are no longer used here. The three `undecided` codes are retired (second open register, point 16, confirmed 10 December 2026).

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: precondition 1, guarantees 2, 3 and 4, and the declined errors.
- The Board's policy answers P-08 (third open register) and P-15 (fourth open register): guarantees 6 and 10. No policy entry holds them yet; they are stated in the guarantees.
- Purchase requirements definition contract (the request to vendors is sent only by the team): guarantee 5. Not a catalog rule.

## Related capabilities

Edges within `bss:journey/purchase-advice` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/quote-comparison` | requires | `bss:capability/purchase-requirements-definition` | The purchase requirements are the basis of the comparison (Procurement Advisory 1; precondition 3). The graph still has `precedes`; the change is listed for the graph. The team may also settle the requirements without that help |
| `bss:capability/sourcing-options-advice` | precedes | `bss:capability/quote-comparison` | Stage 4 before the comparison |
| `bss:capability/quote-comparison` | precedes | `bss:capability/budget-and-limit-guidance` | Budget and limit guidance is its own stage after the comparison (Procurement Advisory 2). The graph still has the opposite edge; the change is listed for the graph |
| `bss:capability/quote-comparison` | precedes | `pt:capability/product-purchasing` | Stage 6 before stage 7. Not `requires`: the team may choose and order without the comparison |
| `bss:capability/quote-comparison` | precedes | `pt:capability/consensus-decision-making` | Stage 6 before stage 7; as above |

No edge is reported to the Technical Team's capabilities of stage 3: whether quotes are compared before or after a build-or-buy decision is not recorded (entry, open question 9).

## Links

- Capability entry: [`../capabilities/quote-comparison.md`](../capabilities/quote-comparison.md)
- Specification: [`../specifications/quote-comparison.feature`](../specifications/quote-comparison.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support domain map, scope decisions "Procurement" and "Funding"; Decisions from review, "Who buys, and who advises?" and "Who sets the limits for outside buying, delegated signature and team pricing?"
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md), over the row "sourcing and vendor advice" (exists; its "Exposed" table marks quote comparison Open). The row "vendors chosen" joins two subdomains of one domain, which may share a model, so no cross-domain contract is written for it.

## Open questions

Questions 2, 4 and the second half of 8 were settled by the steward survey (decisions-steward-survey.md, Procurement Advisory 1 to 3), and question 1 by The Board (third open register P-08; fourth open register P-15); the rest are parked.

1. Settled: the short fixed set is eight elements (guarantee 6; P-08, bss3-055), laid out as one fixed table that the Procurement guidance curator publishes as the template (guarantee 10; P-15, bss4-069), through the tool design's operation `publish-quote-comparison-template` (fifth open register bss5-027). The template itself is not yet written (entry, open question 1).
2. Settled: a quote that does not fit is shown as it is, with its gaps flagged and advice to query the vendor (guarantee 7).
3. The team's request and quotes travel against a one-way row (cross-domain contract for "sourcing and vendor advice", open question 1).
4. Settled: the comparison does not show budget and limits; that guidance is its own stage after the comparison (guarantee 8).
5. Which teams may ask (entry, open question 6).
6. What a quote may hold and who may see it: personal data, confidentiality, and where quotes and comparisons are kept (entry, open question 7).
7. What passes to Vendor management advice over "vendors chosen", and when (entry, open question 8).
8. What the sampling afterwards covers and how often (entry, open question 5). What follows when a comparison is found wrong is settled (guarantee 9).
9. Whether quotes are compared before or after the Technical Team's build-or-buy decision for a technical component (entry, open question 9); the service level and where the template is published (entry, open question 10).
