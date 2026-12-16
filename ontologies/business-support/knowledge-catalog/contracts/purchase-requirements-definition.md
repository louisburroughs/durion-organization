---
id: bss:catalog/contract/purchase-requirements-definition
status: accepted
steward: bss:role/sourcing-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/purchase-requirements-definition
graph_nodes: [bss:capability/purchase-requirements-definition]
sources:
  - bss:catalog/capability/purchase-requirements-definition
  - bss:catalog/specification/purchase-requirements-definition
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/sourcing-purchasing-to-contract-support-vendor-contracts
  - bss:catalog/contract/contract-drafting
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
---

# Purchase requirements definition: capability contract

Promises a team that asks for it draft requirements drawn from the need it stated and a draft request it can send to vendors, handed back as help the team reviews. It never promises, and never returns, a request sent to a vendor, a choice of vendor, an order, a payment or an approval. Written for `bss:journey/purchase-advice`, stage 2; `tech:journey/build-or-buy-decision` was not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for help | That a team asks for help defining its purchase requirements (entry, "Starts when") | Purchasing & outside services (Product Team), over the row "sourcing and vendor advice", which both maps show one-way, out to the team (Open question 6) | no | always |
| The need | What the team needs a good or an outside service for, as the team states it (specification, Background) | Purchasing & outside services (Product Team); the Team purchasing coordinator in `bss:journey/purchase-advice` | no. A vendor may be a sole trader, recorded by trading name only, with privacy requirements applying (C-02, bss5-061); whether that changes this flag is open (Open question 7) | always |
| The published vendor security requirements | The security requirements vendors must meet, as published (entry, Exceptions) | Security policy & risk (Business Support), through the Vendor security liaison's contribution (graph). No context-map row carries them to this subdomain (Open question 4) | no | *Proposed:* when the request must carry them; which purchases those are is Open |
| *Proposed.* Request and requirements templates | The templates kept for self-service use (graph, Procurement guidance curator's contribution) | Sourcing & purchasing advice | no | Open (entry, open question 9) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Draft purchase requirements | What the purchase must provide, drawn from the need the team stated; a draft the team reviews | Purchasing & outside services (Product Team) | no (subject to Open question 7) |
| Draft request to vendors | A request the team can send to the vendors it chooses; a draft, sent by nobody but the team | Purchasing & outside services (Product Team) | no (subject to Open question 7) |
| Pointer to the Technical Team | Where the need is a technical component: that the team reaches the Technical Team's build-or-buy evaluation and vendor and licence assessment by a service request (decisions-steward-survey.md, Procurement Advisory 4) | Purchasing & outside services (Product Team) | no |
| *Proposed.* The vendor contract facts | What the requirements establish about the purchase, for the drafting of a vendor contract (Contract drafting contract, Inputs) | Contract support (Business Support), over the row "vendor contracts"; what passes, when, and on whose say is Open (Open question 2) | Open |
| *Proposed.* Record of the help | Open (entry, open question 9) | Open | Open |

## Preconditions

1. The team has asked for the help. Nothing requires a team to ask (policy `procurement-advice-is-advisory`; context map, "Enable, don't gate").
2. The team has stated its need (specification, Background).
3. Where the request must carry vendor security requirements: they are published (scenario "A draft request carries the published vendor security requirements unchanged"); made true by Vendor security requirements (`bss:capability/vendor-security-requirements`, Security policy & risk; entry being written in the same run).

## Guarantees

1. The team receives draft requirements drawn from the need it stated and a draft request it can send to vendors. Scenario: "A team receives draft requirements and a draft request to vendors for its need".
2. What the team requires, whether it approaches vendors, which vendors, and the sending of the request stay with the team; no approval from Business Support is needed for the request. Scenario: "The team reviews and sends the request; the help sends nothing and approves nothing".
3. It sends no request to a vendor, chooses no vendor, places no order, pays nothing and charges the team nothing for the help. Same scenario; domain map, scope decisions "Procurement" and "Funding".
4. Where the team changes or sets aside the drafts, the requirements and the request are what the team decides they are. Scenario: "The team changes the drafts and its own version stands".
5. Published vendor security requirements are stated in the draft request as published; the help never sets, changes or waives one. Scenario: "A draft request carries the published vendor security requirements unchanged".
6. Where the need is a technical component, the team is pointed to a service request for the Technical Team's build-or-buy evaluation and vendor and licence assessment; no build-or-buy decision is taken here. Scenario: "A technical component is pointed to the Technical Team by service request". Procurement Advisory 4.

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. No scenario covers any of these; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not stated its need (precondition 2) | `bss.not-ready.purchase-need-not-stated` | Nothing is drafted; nothing is decided for the team | States the need, then asks again |
| The capability is asked to send the request to vendors, choose a vendor or place the order | `bss.declined.vendor-request-stays-with-team` | Nothing is sent, chosen or ordered (guarantees 2 and 3) | The team sends its own request and buys within its limits |
| *Proposed.* The request must carry vendor security requirements and none is published (precondition 3) | `bss.undecided.request-without-vendor-security-requirements` | No security requirement is written in place of a published one (guarantee 5) | Open: Open question 4 |
| *Proposed.* What the requirements establish is to pass to Contract support for a vendor contract | `bss.undecided.vendor-contract-facts-handover` | Nothing is passed on by an unrecorded rule | The team gives the facts with its own contract request; the open question stays raised (Open question 2) |
| *Proposed.* The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: Open question 3 |
| *Proposed.* The review afterwards finds a draft already handed over to be wrong | `bss.undecided.purchase-requirements-found-wrong-at-review` | Open; the team's decisions stay its own | Open: Open question 8 |
| *Proposed.* Drafts are looked for and none has been prepared | `bss.not-found.no-purchase-requirements-drafted` | Nothing is returned as a draft | Asks for the help |

A need that is a technical component is no longer an error: the team is pointed to a service request to the Technical Team (guarantee 6; Procurement Advisory 4), so `bss.undecided.build-or-buy-routing-of-buying-request` is not used here; it is retired (second open register, point 16, confirmed 10 December 2026).

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: precondition 1, guarantees 2, 3 and 4, and the declined error.
- Context map, design principle 2 (security policies are accepted as they are, with help to meet them): guarantee 5. Not a catalog rule.

## Related capabilities

Edges within `bss:journey/purchase-advice` and `tech:journey/build-or-buy-decision` (capability entry, "Used by"), and three edges the graph still holds from stage 4 of `bss:journey/contract-request-to-signature`. Open: that stage no longer uses this capability (round 4b), so the basis of those three rows is gone; whether they stay is a graph change for the steward (with `bss-legal`, `pt-finance` and `bss-data-management-security`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/quote-comparison` | requires | `bss:capability/purchase-requirements-definition` | The requirements are the basis of the comparison (Procurement Advisory 1) |
| `bss:capability/purchase-requirements-definition` | requires | `bss:capability/vendor-security-requirements` | Precondition 3 holds only because that capability defined the requirements (stage 3 before stage 4; graph, Vendor security liaison's contribution). Conditional: only where the request must carry them |
| `bss:capability/purchase-requirements-definition` | parallel_with | `bss:capability/contract-drafting` | Same stage 4, "Drafting of the contract". The Contract drafting contract names "The vendor contract facts" as an input from Sourcing & purchasing advice but not as a numbered precondition, and the hand-over is open, so not `requires` |
| `pt:capability/outside-service-contracting` | precedes | `bss:capability/purchase-requirements-definition` | Stage 1 before stage 4; no output of it is named as a precondition here |
## Links

- Capability entry: [`../capabilities/purchase-requirements-definition.md`](../capabilities/purchase-requirements-definition.md)
- Specification: [`../specifications/purchase-requirements-definition.feature`](../specifications/purchase-requirements-definition.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support domain map, scope decisions "Procurement" and "Funding"; Decisions from review, "Who buys, and who advises?"
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md), over the row "sourcing and vendor advice" (exists; its "Exposed" table does not yet list the drafts); [`sourcing-purchasing-to-contract-support-vendor-contracts.md`](sourcing-purchasing-to-contract-support-vendor-contracts.md), over the row "vendor contracts" (written in this run; mostly open).

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. Settled: the capability is not at stage 4 of `bss:journey/contract-request-to-signature` (round 4b).
2. What passes to Contract support for a vendor contract, when, and whether directly or only through the team (entry, open question 1). Would add a scenario and decide whether the edge to Contract drafting is `requires`.
3. Which teams may ask: the Technical Team (`tech:journey/build-or-buy-decision`) appears as a user of an advice the domain map scopes to Product Teams (entry, open question 5).

Parked:

4. A request drafted when no vendor security requirements are published, which purchases must carry them, and the missing context-map row for them (entry, open question 2).
5. Settled: a need that is a technical component goes to the Technical Team by service request (guarantee 6; Procurement Advisory 4).
6. The team's request and need travel against a one-way row (entry, open question 6).
7. Whether a need or a request can name an individual; if so, inputs and outputs are personal data (entry, open question 7).
8. The review afterwards and what follows when it finds a draft wrong (entry, open question 4).
9. The record of the help, the service level and the self-service templates (entry, open question 9); the legal effect of a request sent to vendors (entry, open question 8; evidence needed).
