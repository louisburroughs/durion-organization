---
id: mgmt:catalog/contract/supplier-risk-and-exit-planning
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/supplier-risk-and-exit-planning
graph_nodes: [mgmt:capability/supplier-risk-and-exit-planning]
sources:
  - mgmt:catalog/capability/supplier-risk-and-exit-planning
  - mgmt:catalog/specification/supplier-risk-and-exit-planning
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/shared-vendor-contract-ownership
  - mgmt:catalog/contract/enterprise-risk-register
  - tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Supplier risk and exit planning: capability contract

Promises the Management Team and every team that depends on a vendor that a supplier risk assessment and an exit plan stand for that vendor only when the Corporate buyer has accepted them, and that neither exits a vendor, chooses a replacement, or drafts, signs or ends a contract. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The vendor to assess | Which vendor the corporation or every product depends on | For a vendor every product depends on: Component sourcing (build or buy), Technical Team (context map, "Selection of vendors every product depends on"). For a corporate vendor: Procurement (vendor sourcing and selection; corporate vendor management) | no | always |
| What depends on the vendor | Which products, teams or corporate services rely on the vendor | Open: no source says where this comes from | no | Open |
| The contract position | The terms that bear on leaving the vendor | Procurement (shared vendor contract ownership; corporate vendor management), once a contract is held | Open: a signed contract may name a signatory (shared vendor contract ownership, open question 9) | when a contract is held |
| What prompted a review | A vendor failure, a change of price or terms, or an announced end of service | Procurement; Open for other sources (trigger of *Exiting or replacing a critical vendor*) | no | when a review is prompted |
| The technical judgement on replacement vendors | A judgement on which vendors could replace this one | Chief technology officer (graph, contributing role) | no | when an exit plan is prepared. Open: whether it binds |
| The planning of the mandatory cross-team change | What an exit would require of every team, and by when | Shared services agreement owner (graph, contributing role; Shared services management, same domain) | no | when an exit plan for a vendor every product depends on is prepared |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The accepted supplier risk assessment | The assessed risk of losing the vendor | Procurement (held); Enterprise risk, for the enterprise register and the continuity plan (graph edge). Open: no context-map row carries it | no |
| The accepted exit plan | How Durion would leave or replace the vendor | Procurement (held); Shared services management, for the mandatory cross-team change an exit requires (graph edge; same domain) | no |
| The need for replacement vendors to be evaluated | That a replacement is to be evaluated for a vendor every product depends on | Component sourcing (build or buy), Technical Team (graph edge). Open: no context-map row carries it | no |
| The declined assessment or plan | That the Corporate buyer declined what was prepared | Procurement | no |

## Preconditions

1. The vendor is identified. For a vendor every product depends on, the Technical Team has selected it ("The risk of losing a vendor every product depends on is assessed and accepted"; Management domain map, Decisions from review); for a corporate vendor, it has been chosen or is managed in Procurement (entry, "Starts when").
2. The vendor is not a Product Team's own (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`, point 2; "A Product Team's own vendor is not assessed in Procurement").
3. For an exit plan to be prepared: a supplier risk assessment has been accepted for the vendor ("An exit plan is prepared for a vendor Durion depends on"). *Proposed shape:* the order comes from the scenario, not from a recorded rule.

## Guarantees

1. The supplier risk assessment that stands for a vendor is one the Corporate buyer accepted ("The risk of losing a vendor every product depends on is assessed and accepted"). Rests on the capability's candidate mode.
2. The exit plan that stands for a vendor is one the Corporate buyer accepted ("An exit plan is prepared for a vendor Durion depends on"). Rests on the capability's candidate mode.
3. No assessment or plan stands before the Corporate buyer has accepted it, and a declined one does not stand ("No assessment or plan stands before the Corporate buyer has accepted it").
4. An assessment or a plan exits no vendor, chooses no replacement, and drafts, signs or ends no contract (the first two scenarios; gap, *Exiting or replacing a critical vendor*, stage 4).
5. A replacement for a vendor every product depends on is never selected here ("A replacement for a vendor every product depends on is not chosen in Procurement").
6. A Product Team's own vendor is never assessed here ("A Product Team's own vendor is not assessed in Procurement").

## Error behaviour

Codes marked (existing) are in the Management `contracts/errors.md`; the others are new in this run and reported in its notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An assessment is to be prepared and the vendor is not identified: not selected by the Technical Team, and not chosen or managed in Procurement | `mgmt.not-ready.vendor-for-risk-assessment-not-identified` | Nothing is assessed | Has the vendor selected or chosen, then asks again |
| An exit plan is to be prepared and no supplier risk assessment has been accepted for the vendor | `mgmt.not-ready.supplier-risk-assessment-not-accepted` | No exit plan is prepared; no assessment stands (guarantee 3) | Takes the prepared assessment to the Corporate buyer |
| The accepted exit plan is asked for and the Corporate buyer has accepted none | `mgmt.not-ready.exit-plan-not-accepted` | No exit plan stands (guarantee 3) | Takes the prepared plan to the Corporate buyer |
| The Corporate buyer declines a prepared assessment | `mgmt.declined.supplier-risk-assessment-declined` | The assessment does not stand | Changes the assessment and proposes again |
| The Corporate buyer declines a prepared exit plan | `mgmt.declined.exit-plan-declined` | The plan does not stand; an accepted assessment still stands | Changes the plan and proposes again |
| The supplier risk position of a vendor is asked for and nothing has been prepared for it | `mgmt.not-found.supplier-risk-position-not-found` | Nothing is returned; the absence is not a finding that there is no risk | Checks the vendor asked about |
| The vendor is a Product Team's own | `mgmt.not-permitted.product-team-own-vendor` (existing) | Nothing is assessed or planned in Procurement (guarantee 6) | The Product Team manages its own vendor within its limits |
| A replacement for a vendor every product depends on is to be selected here | `mgmt.not-permitted.shared-vendor-selected-in-technical-team` (existing) | No replacement is selected in Procurement (guarantee 5) | Takes the need to the Technical Team's Component sourcing |
| An exit plan is to be acted on as the decision to exit, or it is needed who decides | `mgmt.undecided.shared-vendor-exit-decision` (existing) | No vendor is exited (guarantee 4) | Stops and raises the open question (entry, open question 2) |
| It is needed whether a vendor is one the corporation or every product depends on | `mgmt.undecided.shared-vendor-not-defined` (existing) | Open | Stops and raises the open question (entry, open question 3) |
| It is needed what the risk is measured against, how often it is reassessed, or what an exit plan must hold | `mgmt.undecided.supplier-risk-criteria-not-defined` | What was prepared still needs the Corporate buyer's acceptance (guarantee 3) | Stops and raises the open question (entry, open question 4) |
| It is needed whether contracting a newly selected vendor waits for an accepted assessment | `mgmt.undecided.supplier-risk-before-contract` | Open | Stops and raises the open question (entry, open question 1) |
| The accepted assessment is to be passed to Enterprise risk | `mgmt.undecided.risk-report-link-not-agreed` (existing) | The assessment stands in Procurement; nothing is passed on an assumed link | Stops and raises the open question (entry, open question 5) |
| A need for replacement vendors is to be passed to the Technical Team | `mgmt.undecided.replacement-vendor-request-not-agreed` | Nothing is passed on an assumed link | Stops and raises the open question (entry, open question 6) |
| An exit plan must say how Durion's data comes back or is destroyed | `mgmt.undecided.vendor-exit-data-return` (existing) | Open | Stops and raises the open question (entry, open question 9) |
| It is needed whether this capability, shared vendor contract ownership or corporate vendor management handles a matter on one vendor | `mgmt.undecided.shared-vendor-work-division` (existing) | Open | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement` (point 2): precondition 2, guarantee 6 and the first not-permitted error.
- Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?" (no catalog entry): where the capability sits, precondition 1 and guarantee 5.
- No rule on supplier risk itself exists to enforce (entry, "Rules it depends on").

## Related capabilities

Edges to other capabilities of `mgmt:journey/shared-vendor-contracting` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Supplier risk and exit planning | requires | Shared vendor selection (`tech:capability/shared-vendor-selection`) | Precondition 1, for a vendor every product depends on, holds only because the Technical Team selected the vendor (journey trigger; Management domain map, Decisions from review; context map, "Selection of vendors every product depends on") |
| Supplier risk and exit planning | precedes | Contract drafting (`bss:capability/contract-drafting`) | Order of the journey only (stage 2, then stage 3). Whether drafting waits for an accepted assessment is open (entry, open question 1), so no `requires` |
| Supplier risk and exit planning | precedes | Shared vendor contract ownership (`mgmt:capability/shared-vendor-contract-ownership`) | Order of the journey only (stage 2, then stage 5) |

Sanctions and export screening and Vendor security requirements are in the same stage. No source shows whether the three run side by side or in an order, so no edge is reported.

## Links

- Capability entry: [`../capabilities/supplier-risk-and-exit-planning.md`](../capabilities/supplier-risk-and-exit-planning.md)
- Specification: [`../specifications/supplier-risk-and-exit-planning.feature`](../specifications/supplier-risk-and-exit-planning.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review: "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"; "Who runs workplace technology and buys for the corporation?"
- Cross-domain contracts it relies on: the Technical Team's [`component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on`](../../../technical/knowledge-catalog/contracts/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md) (draft), for the selected vendor. None exists for supplier risk to Enterprise risk or for a request for replacement vendors: no context-map row carries either.

## Open questions

1. Whether an accepted assessment is a condition of contracting a newly selected vendor (entry, open question 1).
2. Who decides to exit a shared vendor (recorded gap); until then guarantee 4 keeps a plan as preparation only.
3. Supplier risk reaches Enterprise risk, and a request for replacement vendors reaches the Technical Team, with no context-map row (entry, open questions 5 and 6).
4. Guarantees 1 to 3 rest on a candidate mode, not on a recorded decision; whether the Chief technology officer's judgement binds for a vendor every product depends on is open (entry, open question 7).
5. Precondition 3 (assessment before plan) is a proposed order; no source states it.
6. What depends on a vendor, and where that fact comes from, is not recorded.
7. Whether any law requires an assessment or an exit plan for a vendor: no source in the RAG (US federal and the states involved; Canada).
