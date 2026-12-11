---
id: bss:catalog/capability/quote-comparison
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/quote-comparison]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/purchase-requirements-definition
  - bss:catalog/contract/vendor-selection-guidance
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-091)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-08, bss3-055)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-15, bss4-069)
  - ontologies/management/domain-models/reviews/open-register-4/CHOICES.md (P-15, option A)
---

# Quote comparison

Helping a team compare vendor quotes on a like-for-like basis before it chooses. The comparison is handed to the team; the team chooses, and places its own order.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: map` in the graph). It is written for the journey *Advising a team on a purchase* (`bss:journey/purchase-advice`, stage 6). What the capability does in the other journeys that use it is covered only as far as the graph's description reaches. Nothing here is agreed until the steward approves it.

## Where it sits

Subdomain **Sourcing & purchasing advice**, in the **Procurement Advisory** domain of the Business Support Team (`bss:subdomain/sourcing-purchasing`). The domain map gives the subdomain "Helping a team work out what to buy and how: sourcing options, comparing quotes and buying within its budget and limits". (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to one other place:

- **Purchasing & outside services** (Product Team, Finance), "source of the quotes; the choice". Both teams' context maps carry the row "sourcing and vendor advice", from Sourcing & purchasing advice out to the team. The row is one-way; the team's request and its quotes travel the other way (Open questions, 3).

Inside the domain, the Vendor selection guidance contract names "Compared quotes" as an input from this capability, over the row "Sourcing & purchasing advice | Vendor management advice | vendors chosen". The two subdomains are in one domain and may share a model.

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Sourcing advisor (`bss:role/sourcing-advisor`).
- **Contributing:** Procurement guidance curator (`bss:role/procurement-guidance-curator`), "Upkeep of the quote-comparison template".
- **On the team's side:** the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`), named with this capability at stage 6 of the journey.

## How it is done

Candidate, from the graph: mode **AI-autonomous**, secondary mode **deterministic**; provider **in-house**. Reason given there: "Normalising quotes to a like-for-like table is extraction and arithmetic; the team makes the choice and a role samples results afterwards." Under this mode the comparison reaches the team without a prior review by a Business Support role, and the accountable role samples results afterwards. That is a proposal in the graph, not a decision (Open questions, 5).

## Starts when

A team that holds quotes from vendors, and has settled its purchase requirements, asks for help comparing them. In `bss:journey/purchase-advice` that is "Comparison of vendor quotes", after the definition of the purchase requirements (stage 2) and the review of sourcing options (stage 4); the guidance on budget and outside-buying limits comes after the comparison, as its own stage (decisions-steward-survey.md, Procurement Advisory 2; the graph still lists it first). The journey's trigger is "A Product Team asks Business Support for help buying a good or outside service for its product".

## Ends when

The team holds a comparison of the quotes it provided, on a like-for-like basis, and makes its own choice with it (stage 7, "Team decision and placing of the order"). If the comparison is later found wrong, a corrected comparison and a notice reach the team, even after it has ordered (Procurement Advisory 3). The capability ends with a comparison handed to the team: never with a vendor chosen, a quote accepted or refused, a price negotiated, an order placed or anything paid.

## Exceptions

Settled by a recorded source:

- **The team has provided no quotes.** Nothing is compared; the team provides its quotes and asks again. The quotes are the team's: Purchasing & outside services is the "source of the quotes" (graph).
- **The capability is asked to obtain quotes from vendors.** It does not: the request to vendors is sent only by the team (Purchase requirements definition contract; error `bss.declined.vendor-request-stays-with-team`).
- **The capability is asked to choose the vendor or the quote.** It does not: "Product Teams place their own orders and manage their own vendors within their limits" (domain map, Scope decisions, "Procurement").
- **The team sets the comparison aside, or chooses on a ground the comparison does not show.** The choice is the team's and stands as the team decides (rule below).
- **What "like-for-like" rests on.** The comparison is built on the team's purchase requirements and a short fixed set of elements (decisions-steward-survey.md, Procurement Advisory 1). The fixed set has eight elements (The Board, third open register P-08, bss3-055, 10 December 2026): (1) total cost over the contract term; (2) pricing basis and currency; (3) fit to each purchase requirement; (4) term and notice; (5) start date; (6) service level; (7) payment terms; (8) how long the quote is valid. A quote that leaves an element out has it flagged as a gap, never assumed.
- **How the comparison is laid out.** One fixed table: one column per quote and one row per element, published by the Procurement guidance curator as the quote-comparison template (The Board, fourth open register P-15, bss4-069, 11 December 2026, option A of `CHOICES.md`). Total cost shows one-off costs, recurring costs and the total on separate lines; amounts stay in each quote's currency and are never converted unless the team asks; fit has one sub-row per team requirement, marked met, partly met or not met. Taxes, fees and assumptions go on their own line exactly as each quote states them, "not stated" where a quote is silent, never worked out by Business Support. A missing element shows as "gap". The table ranks nothing and recommends no supplier. Internal practice, not checked against outside evidence (the agent's flag).
- **No quote-comparison template is published.** The comparison is issued anyway: a published template is not a precondition (Procurement Advisory 1). It still follows the fixed table above.
- **A quote does not fit.** A quote that cannot be put on the same basis as the others, or that leaves out what the others state, is shown as it is, with its gaps flagged, and the team is advised to query the vendor. It is not left out and no figure is assumed for it (Procurement Advisory 1).
- **Budget and limits.** The comparison does not show the quotes against the team's budget or the outside-buying limits; that guidance is its own stage, Budget and limit guidance, which comes after the comparison (Procurement Advisory 2).
- **A comparison already handed over is found wrong.** It is corrected and the team is notified, even after the team has ordered (Procurement Advisory 3). The team's choice stays its own.

Not settled; each is an open question:

- A request from a team that is not a Product Team (Open questions, 6).
- What the Sourcing advisor samples afterwards, and how often (Open questions, 5).
- Whether what a vendor's quote contains may be shared beyond the team that received it (Open questions, 7).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (`bss:catalog/policy/procurement-advice-is-advisory`, draft): advice and guidance only; giving it "chooses no vendor for the team and is never a routine approval of a purchase".

Not rule entries, but recorded: teams are not charged for the help (domain map, Scope decisions, "Funding"); the outside-buying limits are set by the Management Team and published by Business Support in the service catalog, and have no values yet (domain map, Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?").

No new rule is written with this entry. No recorded source states how many quotes a team must obtain, or that it must obtain any.

## Used by

- `bss:journey/purchase-advice`, stage 6, "Comparison of vendor quotes"
- `bss:journey/vendor-renewal-or-exit-advice`, stage 2
- `bss:journey/recruiting-partner-sourcing-advice`, stage 2
- `bss:journey/plan-does-not-fit`, stage 3
- `bss:journey/external-training-programme-adoption`, stage 2

The first was examined for this draft.

## Specification

[`../specifications/quote-comparison.feature`](../specifications/quote-comparison.feature)

## Contract

[`../contracts/quote-comparison.md`](../contracts/quote-comparison.md) (draft). The comparison crosses to the team under [`../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (draft; its "Exposed" table marks quote comparison Open until this entry exists).

## Evidence

Nothing in the Business Support or Management RAG covers the handling of vendors' quotes (confidentiality of a quote, fair dealing between competing vendors, competition law on sharing one vendor's prices with another), in any jurisdiction. This entry states no law. The points are listed as evidence needed in the run's notes (United States: federal and the states involved, which are not listed; then Canada).

## Open questions

1. **Settled: which elements are compared.** The basis is the team's purchase requirements and a short fixed set of elements, with no template precondition (decisions-steward-survey.md, Procurement Advisory 1). The set is the eight elements under Exceptions, a missing element flagged as a gap and never assumed (The Board, third open register P-08, bss3-055, 10 December 2026; internal practice, not checked against outside evidence). How each element is shown is settled too: one fixed table, with one-off and recurring costs apart and taxes and fees as each quote states them (The Board, fourth open register P-15, bss4-069; Exceptions). Still open: the template itself is not yet written by the Procurement guidance curator, and where it is published (question 10).
2. **A quote that cannot be compared.** Settled: shown as it is, gaps flagged, the team advised to query the vendor (Procurement Advisory 1).
3. **The team's request and quotes travel against a one-way row** ("sourcing and vendor advice"; that cross-domain contract, open question 1).
4. **Budget and limits in the comparison.** Settled: the comparison does not show them; Budget and limit guidance is its own stage after the comparison (Procurement Advisory 2). In the graph the journey's stages 5 and 6 are still in the old order; the change is listed for the graph.
5. **The sampling afterwards.** What the Sourcing advisor samples, and how often, is not recorded. What follows when a comparison already handed over is found wrong is settled: it is corrected and the team notified, even after ordering (Procurement Advisory 3).
6. **Which teams may ask.** The domain map scopes the help to Product Teams; other journeys use the capability for Business Support's own buying. Needs agreement from `mgmt-shared-operations` and `tech-architecture-standards`.
7. **What a quote may hold and who may see it.** A quote is a vendor's document given to the team. Whether it may hold personal data (a vendor's contact, or a sole trader's trading name: a vendor may be one person, recorded by trading name only, with privacy requirements applying; The Board, C-02, bss5-061), whether it may be confidential to the team, and where and for how long quotes and comparisons are kept, are not recorded. Needs agreement from `bss-data-management-security`.
8. **What passes to Vendor management advice.** The Vendor selection guidance contract takes "Compared quotes" as an input "when quotes were compared"; what passes and when over the row "vendors chosen" is open (`bss.undecided.vendors-under-consideration-handover`).
9. **A technical component.** Stage 3 of the journey is the Technical Team's build-or-buy check; how a buying request is routed there is the journey's recorded gap. Whether quotes are compared before that decision is not recorded. Needs agreement from `tech-architecture-standards`.
10. **The service level** (service catalog), where the template is published, and the candidate role names.
