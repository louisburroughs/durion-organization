---
id: bss:catalog/contract/sourcing-options-advice
status: accepted
steward: bss:role/sourcing-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/sourcing-options-advice
graph_nodes: [bss:capability/sourcing-options-advice]
sources:
  - bss:catalog/capability/sourcing-options-advice
  - bss:catalog/specification/sourcing-options-advice
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets
  - bss:catalog/contract/recruiting-partner-search
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 1)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-034, P-07)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-16, bss4-070, C13)
  - ontologies/management/domain-models/reviews/open-register-4/CHOICES.md (P-16, option A)
---

# Sourcing options advice: capability contract

Promises a team that asks for it the sourcing routes open to it for the need it stated, including a pointer to a vendor already held in the Management Team's Procurement for every product, handed back as advice. It never promises, and never returns, a choice of route or vendor, an order, a payment or an approval. Written for `bss:journey/recruiting-partner-engagement`, stage 2; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for advice | That a team asks what to buy and how it could be sourced (entry, "Starts when") | Purchasing & outside services (Product Team), over the row "sourcing and vendor advice", which both maps show one-way, out to the team (Open question 6). For Business Support's own outside coaching or legal help: the owning role, the Self-management coach (`bss:role/self-management-coach`) or the Regulatory advisor (`bss:role/regulatory-advisor`) (Service Management 1) | no | always |
| The need | What the team needs a good or an outside service for, as the team states it (specification, Background) | Purchasing & outside services (Product Team) | no. A vendor may be a sole trader, recorded by trading name only, with privacy requirements applying (C-02, bss5-061); whether that changes this flag is open (Open question 8) | always |
| Partner requirements | What the team needs from a recruiting partner (Recruiting partner search contract, Outputs) | Recruiting partner sourcing (Business Support), over the row "partner requirements" | no | when the need is a recruiting partner |
| The team's budget | Only the budget line and amount the team shares with its request; nothing of a team's budget passes automatically over the row "team budgets" (third open register bss3-034, 10 December 2026) | The team itself, with its request (Purchasing & outside services, Product Team) | no (subject to the "team budgets" contract's open question 4) | when the team shares it |
| Vendors held for every product | Which vendors every product depends on are held in the Management Team's Procurement | *Proposed:* Procurement (Management Team). No context-map row carries it (Open question 2) | no | when one may serve the need |
| Procurement's published list of shared vendors | Which providers are "used across teams": a provider is on the list once a second Durion team uses it or asks to use it for the same kind of service; Procurement adds it and keeps and publishes the list (The Board, fourth open register P-16, bss4-070, option A) | Procurement (Management Team), as the event `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed` (fifth open register mgmt5-028) | no | when the need may be for something used across teams, including an AI model provider account |
| Vendors already in use | Pointers to vendors already in use (graph, Vendor relationship advisor's contribution) | Vendor management advice (same domain). What is held is not recorded: "No inventory of each team's vendors is held outside the team" (`bss:journey/buying-rule-change-propagation`, stage 4, gap) | no | *Proposed:* Open |
| *Proposed.* Guide to the open sourcing routes | The self-service guide (graph, Procurement guidance curator's contribution) | Sourcing & purchasing advice. Not written (Open question 1) | no | Open |
| Summary of a vendor incident | A summary of the outcome of a security or data incident at the team's vendor and of the notification decision, without the incident record (decisions-steward-survey.md, Procurement Advisory 10) | Security operations & incident response (Business Support). No context-map row carries it yet | no: the record, which may hold personal data, does not cross | conditional: in `bss:journey/vendor-failure-advice`, when the failure was such an incident |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Sourcing options | The sourcing routes open to the team for its need, with a pointer to a vendor held for every product where one serves the need; advice the team may follow or not | Purchasing & outside services (Product Team). In this journey, through Recruiting partner sourcing in one hand-back with the fitting partners (guarantee 6; People Enablement 11). For Business Support's own outside help, the owning role that asked (Service Management 1) | no (subject to Open question 8) |
| *Proposed.* The vendors under consideration | Which vendors the options brought into view, for guidance on the team's choice | Vendor management advice (same domain), row "vendors chosen"; what passes and when is Open (Open question 5) | no (subject to Open question 8) |
| *Proposed.* Record of the advice | Open (entry, open question 11) | Open | Open |

## Preconditions

1. The advice has been asked for: by the team, or, for a recruiting partner, by the partner requirements reaching Sourcing & purchasing advice after the team asked for help finding a partner. Nothing requires a team to ask (policy `procurement-advice-is-advisory`; context map, "Enable, don't gate").
2. The need is stated (specification, Background). For a recruiting partner: the partner requirements have reached Sourcing & purchasing advice (scenario "A recruiting partner is sourced with the same advice as any other service"); made true by Recruiting partner search (`bss:capability/recruiting-partner-search`, contract guarantee 2).

## Guarantees

1. The team receives the sourcing routes open to it for the need it stated. Scenario: "A team receives the sourcing routes open to it for its need".
2. Where a vendor that serves the need is already held in the Management Team's Procurement for every product, the options point the team to it. Scenario: "The advice points to a vendor already held for every product". How such a vendor becomes known is Open (Open question 2).
3. A recruiting partner is sourced with the same advice as any other outside service. Scenario: "A recruiting partner is sourced with the same advice as any other service".
4. What the team buys, by which route and from whom stay with the team, which places its own order; no approval from Business Support is needed. Scenario: "The team decides and buys; the advice chooses nothing and approves nothing".
5. It chooses no route and no vendor, places no order, pays nothing, charges the team nothing for the advice, and never sets, changes or waives a limit. Same scenario; domain map, scope decisions "Procurement" and "Funding"; policy `procurement-advice-is-advisory`, "What it does not change".
6. A vendor already held in Procurement is listed and the team may choose it but need not; for a recruiting partner, the advice reaches the team through Recruiting partner sourcing in one hand-back with the fitting partners. Scenarios: "The advice points to a vendor already held for every product"; "A recruiting partner is sourced with the same advice as any other service". People Enablement 11.
7. Where the need is a technical component, the options point the team to a service request for the Technical Team's build-or-buy evaluation and vendor and licence assessment; no build-or-buy decision is taken here. Scenario: "A technical component is pointed to the Technical Team by service request". Procurement Advisory 4.
8. Where the need is for something used across teams, the options state that the Management Team's Procurement buys it and holds the contract; where it is the team's own AI model provider account, that the team buys and holds it within its limits. The limit for such an account is the team's outside-buying limit, as for any outside service; there is no separate figure (The Board, third open register P-07, bss3-054 value 2, 10 December 2026; the limit's value is set under mgmt3-075). Scenarios: "Something used across teams is bought by the Management Team's Procurement"; "A team's own AI model provider account is bought by the team within its limits". Procurement Advisory 4. A provider is "used across teams" when it is on Procurement's published list of shared vendors; Procurement adds a provider once a second team (of any Durion team) uses it or asks to use it for the same kind of service, and until then the first team's account stays its own, bought within its outside-buying limit (P-07). The advice reads the list, tells the team which case it is in, and decides nothing (The Board, fourth open register P-16, bss4-070 and C13, 11 December 2026, option A of `CHOICES.md`; the "second team" trigger is the agent's Proposal with no outside source). Scenarios: "A provider on Procurement's list of shared vendors is pointed to Procurement"; "A provider not on the list stays the team's own account".
9. Where the advice follows a vendor incident, it draws on the summary of the incident's outcome and the notification decision and never on the incident record. Scenario: "Advice after a vendor incident draws on a summary, not the incident record". Procurement Advisory 10.
10. Where Business Support lacks coaching or legal capacity and buys outside help for its own services, the owning role receives the same advice a team would, as the first part of the purchase stage (sourcing advice, contract, signature routing) before the engagement; the purchase is from Business Support's own team budget, within its limits, and the advice chooses and approves nothing. Service Management 1. No scenario yet: the specification was not in the request from `bss-service-management`.

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. No scenario covers any of these; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The need is not stated, or, for a recruiting partner, no partner requirements have arrived (precondition 2) | `bss.not-ready.sourcing-need-not-stated` | Nothing is set out; nothing is decided for the team | States the need, then asks again |
| The capability is asked to choose the route or the vendor, or to place the order | `bss.declined.sourcing-decision-stays-with-team` | Nothing is chosen or ordered (guarantees 4 and 5) | The team decides and buys within its limits |
| *Proposed.* It must be known which vendors are held in the Management Team's Procurement | `bss.undecided.shared-vendor-pointer-source` | No vendor is presented as held for every product on a guess (guarantee 2). Whether the team must use a held vendor is settled: it need not (guarantee 6) | Open: Open question 2; the team may ask the Management Team's Procurement itself |
| *Proposed.* A route depends on an outside-buying limit and the limits have no values | `bss.undecided.delegated-limit-values` (existing) | No limit is set, assumed or waived (guarantee 5) | Raises the open question; the routes are still set out |
| *Proposed.* The request comes from a team that is neither a Product Team nor Business Support buying outside coaching or legal help for its own services | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: Open question 4 |
| *Proposed.* It must be known whether a purchase is unusual or large enough for a person to join | `bss.undecided.person-joining-sourcing-advice` | Open | Open: Open question 9 |
| *Proposed.* The vendors under consideration are to pass to Vendor management advice | `bss.undecided.vendors-under-consideration-handover` | Nothing is passed on by an unrecorded rule | The team states its vendors when it asks for selection guidance; the open question stays raised (Open question 5) |
| *Proposed.* The review afterwards finds advice already handed over to be wrong | `bss.undecided.sourcing-options-found-wrong-at-review` | Open; the team's decisions stay its own | Open: Open question 9 |
| *Proposed.* Sourcing options are looked for and none has been given | `bss.not-found.no-sourcing-options-given` | Nothing is returned as advice | Asks for the advice |

A need that is a technical component is no longer an error: it is pointed to a service request to the Technical Team (guarantee 7; Procurement Advisory 4), so `bss.undecided.build-or-buy-routing-of-buying-request` is not used here; it is retired (second open register, point 16, confirmed 10 December 2026). A budget the team has not shared is not an error either: no budget is assumed, and `bss.undecided.team-budget-handover-to-sourcing` is retired (third open register bss3-034).

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: precondition 1, guarantees 4 and 5, and the declined error.
- `bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog`: guarantee 5 (no limit set, changed or waived).
- Context map, section 1, row "partner requirements" ("Recruiting partners are sourced with the same advice as any other service"): guarantee 3. Not a catalog rule.

## Related capabilities

Edges within `bss:journey/recruiting-partner-engagement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/service-request-intake` | precedes | `bss:capability/sourcing-options-advice` | Stage 1 before stage 2. The request taken in is for help finding a partner, not for this advice, so not `requires` |
| `bss:capability/sourcing-options-advice` | requires | `bss:capability/recruiting-partner-search` | Precondition 2 holds, for a recruiting partner, only because that capability passed on the partner requirements (its guarantee 2). Same stage 2 |
| `bss:capability/sourcing-options-advice` | parallel_with | `bss:capability/recruiting-partner-performance-review` | Same stage 2; neither needs the other's output |
| `bss:capability/sourcing-options-advice` | precedes | `bss:capability/vendor-security-requirements-guidance` | Stage 2 before stage 3 |
| `bss:capability/sourcing-options-advice` | precedes | `bss:capability/vendor-selection-guidance` | Stage 2 before stage 4. The hand-over of the vendors under consideration is Open and the team may state them itself, so not `requires` |

## Links

- Capability entry: [`../capabilities/sourcing-options-advice.md`](../capabilities/sourcing-options-advice.md)
- Specification: [`../specifications/sourcing-options-advice.feature`](../specifications/sourcing-options-advice.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md); [`../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md`](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md)
- Decisions: Business Support domain map, scope decisions "Procurement", "Funding" and "Buying services from outside"; Decisions from review, "Who buys, and who advises?" and "Who sets the limits for outside buying, delegated signature and team pricing?"
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md), over the row "sourcing and vendor advice" (exists; its "Exposed" table marks sourcing options Open); [`pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md`](pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md), over the row "team budgets" (exists). None exists for the row "partner requirements": what is exposed there is owned in Recruiting partner sourcing, so it is not written from this side. The row "vendors chosen" joins two subdomains of one domain, which may share a model, so no cross-domain contract is written for it.

## Open questions

Questions 3 and 7 were settled by the steward survey (Procurement Advisory 4; People Enablement 11), and question 2 in part; 4 is for the steward; the rest are parked.

1. Which sourcing routes exist in full; the self-service guide is not written (entry, open question 1).
2. How the vendors held in the Management Team's Procurement are known here, and what counts as "used across teams" (entry, open question 2). That a team need not use a held vendor is settled (guarantee 6). What counts as "used across teams" is settled: a provider on Procurement's published list of shared vendors (guarantee 8; fourth open register P-16, bss4-070). Settled: the list reaches this subdomain on the row from Procurement as the event `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed` (vendor and kind of service, no personal data), emitted by `record-shared-vendor-listing` (fifth open register mgmt5-028, option a); Procurement keeps and publishes it. Still open: how the vendors held for every product are known here.
3. Settled: a technical component goes to the Technical Team by service request (guarantee 7).
4. Which teams may ask (entry, open question 4). Settled for Business Support's own outside coaching or legal help (guarantee 10; Service Management 1).
5. What passes to Vendor management advice over "vendors chosen", and when (entry, open question 6).
6. The team's request and need travel against a one-way row (cross-domain contract for "sourcing and vendor advice", open question 1).
7. Settled: in this journey the advice reaches the team through Recruiting partner sourcing, in one hand-back with the fitting partners (guarantee 6).
8. Whether a need or an option can name an individual; if so, inputs and outputs are personal data (entry, open question 10).
9. When a person joins for an unusual or large purchase, and the review afterwards (entry, open question 5).
10. What "partner requirements" are, and the missing cross-domain contract for that row (entry, open question 8); whether "sourced with the same advice as any other service" becomes a policy (entry, open question 9); the record of the advice and the service level (entry, open question 11).
