---
id: bss:catalog/capability/sourcing-options-advice
status: accepted
steward: bss:role/sourcing-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/sourcing-options-advice]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets
  - bss:catalog/contract/recruiting-partner-search
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal other 19)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 1)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-16, bss4-070, C13)
  - ontologies/management/domain-models/reviews/open-register-4/CHOICES.md (P-16, option A)
---

# Sourcing options advice

Helps a Product Team work out what to buy and which sourcing routes are open to it, including a vendor already held in the Management Team's Procurement for every product. The options are advice handed to the team; the team decides what to buy and by which route, and places its own order.

It is written for the journey *Finding and engaging a recruiting partner for a team* (`bss:journey/recruiting-partner-engagement`, stage 2). What the capability does in the other journeys that use it is covered only as far as the graph's description reaches.

## Where it sits

Subdomain **Sourcing & purchasing advice**, in the **Procurement Advisory** domain of the Business Support Team (`bss:subdomain/sourcing-purchasing`). The domain map gives the subdomain "Helping a team work out what to buy and how: sourcing options, comparing quotes and buying within its budget and limits". (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to three other places:

- **Purchasing & outside services** (Product Team, Finance), "destination of the advice; the decision and the placing of the order". Both teams' context maps carry the row "sourcing and vendor advice", out to the team; its cross-domain contract exists and marks sourcing options Open.
- **Recruiting partner sourcing** (Business Support, People Enablement), "source of partner requirements; sourced with the same advice". The Business Support context map carries the row "Recruiting partner sourcing | Sourcing & purchasing advice | partner requirements | Recruiting partners are sourced with the same advice as any other service"; at domain level, "People Enablement → Procurement Advisory | Customer–supplier | Recruiting partners are sourced like any other vendor."
- **Procurement** (Management Team), "the contracts with vendors every product depends on, which the advice points a team to". One context-map row links Procurement to Sourcing & purchasing advice: Procurement's published list of shared vendors, read here (fifth open register mgmt5-028); no row carries the vendors held for every product (Open questions, 2).

Two more rows touch the subdomain: "team budgets" in from Pricing, budgeting & expense advisory ("Sourcing advice works within the team's budget"; cross-domain contract exists; nothing of a team's budget passes automatically, only the budget line and amount the team shares with its request, third open register bss3-034) and "vendors chosen" out to Vendor management advice, in the same domain ("Advice follows a vendor from selection into the relationship").

## Roles

- **Accountable:** Sourcing advisor (`bss:role/sourcing-advisor`).
- **Contributing:** Vendor relationship advisor (`bss:role/vendor-relationship-advisor`), "Pointers to vendors already in use and to the Management Team's corporate vendors"; Procurement guidance curator (`bss:role/procurement-guidance-curator`), "Self-service guide to the open sourcing routes".
- **In this journey** (stage 2, "Search for suitable recruiting partners"): the Recruiting partner liaison (`bss:role/recruiting-partner-liaison`) and the Sourcing advisor. The stage names no Product Team role.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, with **AI-assisted** as a secondary mode; provider **in-house**. Reason given there: "Advice only and the team decides; AI can set out routes and held vendors, with a person joining for unusual or large purchases." Under the main mode the advice reaches the team without a prior review by a Business Support role and the accountable role reviews it afterwards. What makes a purchase "unusual or large" is not recorded (Open questions, 5). That is a proposal in the graph, not a decision.

## Starts when

A team that has a need asks what to buy and how it could be sourced.

- In `bss:journey/recruiting-partner-engagement` that is stage 2, "Search for suitable recruiting partners": a team's request for help finding a recruiting partner has been taken in with its hiring need (stage 1), and the partner requirements pass from Recruiting partner sourcing to Sourcing & purchasing advice (contract `bss:catalog/contract/recruiting-partner-search`, guarantee 2: "The partner requirements go to Sourcing & purchasing advice and the team receives the same sourcing advice as for any other outside service").
- In `bss:journey/purchase-advice` it is stage 4, after the purchase requirements are defined.

## Ends when

The team holds the sourcing routes open to it for its need, with a pointer to a vendor already held in the Management Team's Procurement for every product where one serves the need, and takes its own decision. The capability ends with advice handed to the team: never with a route chosen for the team, a vendor chosen, an order, a payment or an approval. Where the team goes on to choose among vendors, the vendors under consideration are available to Vendor management advice (graph; context-map row "vendors chosen"; Open questions, 6).

## Exceptions

Settled by a recorded source:

- **The need is not stated.** Nothing is set out; the team states the need and asks again.
- **The need is a recruiting partner.** It is sourced "with the same advice as any other service" (context map): no separate route, rule or approval applies because the service is recruiting.
- **The team takes another route, or none.** What it buys and how stand as the team decides; "a team may buy a service from outside within limits" (context map, design principle 1; domain map, Scope decisions, "Buying services from outside").
- **The capability is asked to choose the route or the vendor, or to place the order.** It does not (rule below).
- **A route depends on an outside-buying limit.** The limits are set by the Management Team and published in the service catalog; the advice never sets, changes or waives one (policy below, "What it does not change"). No limit has a value yet (`CLAUDE.md`, Known gaps).
- **The need is a technical component.** The team reaches the Technical Team's build-or-buy evaluation and vendor and licence assessment by a service request; the advice points the team to that request and takes no build-or-buy decision (decisions-steward-survey.md, Procurement Advisory 4; needs agreement from `tech-architecture-standards`).
- **The need is for something used across teams.** The Management Team's Procurement buys it and holds the contract; the advice points the team there (Procurement Advisory 4; needs agreement from `mgmt-shared-operations`). A provider is "used across teams" when it is on Procurement's published list of shared vendors; Procurement adds a provider once a second team (of any Durion team) uses it or asks to use it for the same kind of service. The advice reads the list, tells the team which case it is in, and decides nothing (The Board, fourth open register P-16, bss4-070 and C13, 11 December 2026; the "second team" trigger is the agent's Proposal, with no outside source).
- **The need is the team's own AI model provider account.** The team buys it and holds the account within its limits, like any outside service (Procurement Advisory 4). The limit is the team's outside-buying limit; there is no separate figure for such accounts (The Board, third open register P-07, bss3-054 value 2, 10 December 2026). The limit itself has no value yet (mgmt3-075). Until the provider is on Procurement's list of shared vendors, the team's account stays its own (P-16).
- **A vendor Procurement already holds serves the need.** It is listed among the options; the team may choose it but need not (People Enablement 11, said there of recruiting partners).
- **The need is a recruiting partner.** The sourcing advice reaches the team through Recruiting partner sourcing, in one hand-back with the fitting partners (People Enablement 11).
- **The advice is given after a vendor failure that was a security or data incident** (`bss:journey/vendor-failure-advice`, stage 4). It draws on a summary of the incident's outcome and the notification decision, never on the incident record itself (Procurement Advisory 10; needs agreement from `bss-data-management-security`).

- **Business Support buys outside help for its own services.** When Business Support lacks coaching or legal capacity it buys outside help itself, from its own team budget and within its limits, through a purchase stage (sourcing advice, contract, signature routing) before the engagement; the Business Support role that owns the service (the Self-management coach for coaching, the Regulatory advisor for legal help) asks for this advice as a team would (decisions-steward-survey.md, Service Management 1).

Not settled; each is an open question:

- Which sourcing routes exist (Open questions, 1).
- How the vendors held in the Management Team's Procurement, and its list of shared vendors, are known to this capability (Open questions, 2).
- A request from a team that is neither a Product Team nor Business Support buying outside help for its own services (Open questions, 4).
- When a person joins, and what follows when the review afterwards finds advice wrong (Open questions, 5).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (`bss:catalog/policy/procurement-advice-is-advisory`, draft): advice and guidance only; the team places its own orders and manages its own vendors within its limits; the limits are the Management Team's.
- [The Management Team sets the delegated limits; Business Support publishes them in the service catalog](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (draft): where a route depends on the outside-buying limit.

Not rule entries, but recorded: teams are not charged for the advice (domain map, Scope decisions, "Funding"); "Recruiting partners are sourced with the same advice as any other service" (context map, section 1) is a context-map reason, not a domain-map statement, a decision or the operating model, so no policy is written from it (Open questions, 9).

No new rule is written with this entry.

## Used by

- `bss:journey/recruiting-partner-engagement`, stage 2, "Search for suitable recruiting partners"
- `bss:journey/recruiting-partner-sourcing-advice`, stage 1
- `bss:journey/purchase-advice`, stage 4
- `bss:journey/vendor-selection-advice`, stage 1
- `bss:journey/vendor-renewal-or-exit-advice`, stage 2
- `bss:journey/vendor-dependency-preparation`, stage 3
- `bss:journey/vendor-failure-advice`, stage 4
- `bss:journey/over-limit-purchase-advice`, stage 2
- `bss:journey/outside-buying-clarification`, stage 3
- `bss:journey/plan-does-not-fit`, stage 3
- `bss:journey/external-coach-engagement`, stage 2
- `bss:journey/external-programme-adoption`, stage 1
- `bss:journey/external-training-programme-adoption`, stage 2
- `mgmt:journey/spend-overview-cycle`, stage 4
- `pt:journey/product-purchase-to-payment`, stage 3
- `tech:journey/build-or-buy-decision`, stage 2
- `bss:journey/capacity-shortfall-response`, stage 4
- `pt:journey/team-vendor-exit`, stage 2, "Activation of the exit plan and choice of replacement"

Only the first was examined for this draft; `bss:journey/purchase-advice` was read for where the capability starts.

## Specification

[`../specifications/sourcing-options-advice.feature`](../specifications/sourcing-options-advice.feature)

## Contract

[`../contracts/sourcing-options-advice.md`](../contracts/sourcing-options-advice.md) (draft). The advice crosses to the team under [`../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (draft; it does not yet list sourcing options). The row "team budgets" has [`../contracts/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md`](../contracts/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md) (draft); under bss3-034 only what the team shares with its request reaches this capability. No cross-domain contract exists for the row "partner requirements"; it is owned on the Recruiting partner sourcing side (Open questions, 8).

## Evidence

Nothing in the Business Support or Management RAG covers sourcing or buying an outside service, or engaging a recruiting or staffing agency, in any jurisdiction. This entry states no law. The points are listed as evidence needed in the run's notes (United States: federal and the states involved, which are not listed; then Canada, federal and provincial).

## Open questions

1. **Which sourcing routes exist.** The sources name four: a vendor already held in the Management Team's Procurement (graph description), with anything used across teams bought there (Procurement Advisory 4); buying from outside within limits (domain map), which includes a team's own AI model provider account (Procurement Advisory 4); and, for a technical component, a service request for the Technical Team's build-or-buy evaluation and vendor and licence assessment (Procurement Advisory 4). No full list is recorded, and the "self-service guide to the open sourcing routes" is not written.
2. **How the vendors held in the Management Team's Procurement are known here.** No context-map row carries a list of them, or a request, between Sourcing & purchasing advice and the Management Team's Procurement; the only row carries the list of shared vendors. Whether a team must use such a vendor is settled for recruiting partners (it need not; People Enablement 11) and is taken here for any need. Which needs count as "used across teams" is settled: a provider on Procurement's published list of shared vendors, added once a second team uses it or asks to use it for the same kind of service (The Board, fourth open register P-16, bss4-070; Legal other 19 asked for a published rule). Settled: the list reaches this subdomain on the row from Procurement as the event `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed` (fifth open register mgmt5-028, option a). Procurement keeps and publishes the list. Still open: how the vendors held for every product are known here.
3. **Settled: a need that is a technical component.** The team makes a service request to the Technical Team's build-or-buy evaluation and vendor and licence assessment (Procurement Advisory 4). Which Technical Team subdomain takes the request and how is for `tech-architecture-standards`.
4. **Which teams may ask.** The domain map scopes the advice to Product Teams. Business Support's own buying of outside coaching or legal help is settled: its owning roles ask as a team would (Service Management 1). Other Business Support buying (`bss:journey/external-programme-adoption`), the Technical Team (`tech:journey/build-or-buy-decision`) and the Management Team (`mgmt:journey/spend-overview-cycle`) still appear as users with no decision. Needs agreement from `mgmt-shared-operations` and `tech-architecture-standards`.
5. **When a person joins, and the review afterwards.** "Unusual or large purchases" has no definition; no outside-buying limit has a value. What a role reviews after advice has reached the team, and what follows when it finds advice wrong, is not recorded.
6. **What passes to Vendor management advice, and when.** The row says "vendors chosen"; the graph and `bss:journey/vendor-selection-advice` stage 1 hand over the vendors under consideration, before any choice.
7. **Settled: who receives the advice in this journey.** The sourcing advice reaches the team through Recruiting partner sourcing, in one hand-back with the fitting partners (People Enablement 11). No context-map row yet links Recruiting partner sourcing to a Product Team (contract `bss:catalog/contract/recruiting-partner-search`, open question 1); that is for `bss-people-enablement`.
8. **What "partner requirements" are.** The Recruiting partner search contract names them "What the team needs from a partner"; the cross-domain contract for the row is not written (it would be owned in Recruiting partner sourcing). Needs agreement from `bss-people-enablement`.
9. **Whether "recruiting partners are sourced with the same advice as any other service" becomes a catalog policy**, in which team and of what kind. It is a context-map reason today.
10. **Partly settled: whether a need or a sourcing option can be or name an individual.** Yes: a vendor may be one person, a sole trader, recorded by trading name only, and privacy requirements apply to that vendor record (The Board, C-02, bss5-061). Still open, for Privacy & data protection: whether a trading-name-only record makes inputs and outputs here personal data.
11. **Whether the advice is recorded, where and for how long** (Records management & retention); the service level (service catalog); and the candidate role names.
