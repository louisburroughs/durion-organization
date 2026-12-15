---
id: tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [tech:subdomain/component-sourcing-build-or-buy, tech:capability/shared-vendor-selection]
rule_kind: application-policy
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement

The Technical Team keeps selecting the vendor for a component every product depends on. It holds no contract with that vendor, owns no relationship with it and runs no change that follows from the choice.

## Statement

1. The vendor for a component every product depends on, such as the billing provider, is **selected in the Technical Team**, in Component sourcing (build or buy). The choice binds on technical fit, even though the buy-or-build criteria only recommend. Preparing the supplier risk assessment and exit plan, confirming the vendor checks, holding the contract and signing sit in Procurement, with the CTO's agreement to the supplier risk assessment and exit plan (Shared Operations 5); Procurement does not select the vendor again.
2. The **contract** with that vendor is **held in Procurement** (Management Team), which owns the relationship, including supplier risk and exit planning. The Technical Team holds no such contract.
3. The contract is **drafted in Business Support's Legal domain**. The Technical Team drafts none.
4. A mandatory cross-team change that follows from a choice of vendor is **tracked by the Management Team** (Shared services management). The Technical Team supplies the method and tooling; it runs nothing in production.
5. A vendor that fails the checks **returns to the Technical Team**; the recommendation stands as "returned: checks failed" until Build-or-buy evaluation confirms or changes it (L4).

## Where it comes from

- Technical Team domain map, Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?": "No. The Management Team tracks the change (Shared services management), holds the contract (Procurement) and arranges cover. The Technical Team supplies the method and tooling and keeps selecting the vendor; it still runs nothing in production." (`ontologies/technical/domain-models/domain-map.md`).
- Management Team domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?": "**Procurement**, including supplier risk and exit planning. The Technical Team keeps selecting the vendor and Business Support's Legal drafts." (`ontologies/management/domain-models/domain-map.md`).
- Technical Team context map, Management Team: "Component sourcing (build or buy) | Selection of vendors every product depends on | Out to the team". Management Team context map: "Technical Team | Procurement | Selection of vendors every product depends on | Into the Management Team".
- Technical Team domain map, Decisions from review, "Does a recommendation-only criterion change who binds on a vendor every product depends on? (14 December 2026)": the buy-or-build criteria only recommend; for a vendor every product depends on, the Technical Team's choice still binds on technical fit. Its verb was superseded by The Board on 15 December 2026 (approval round 2, open point 4): Procurement confirms the vendor checks, contracts and signs, and does not select the vendor again.
- Management Team steward-survey decisions, Shared Operations 5: "Procurement prepares the risk assessment and exit plan and the CTO must agree" (`ontologies/management/domain-models/decisions-steward-survey.md`).
- L4 (9 December 2026): a vendor that fails the checks returns to the Technical Team (`ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md`).

## Standing of this entry

A policy, not an invariant: a choice about how Durion divides the work between three teams, which a recorded decision could change. The domain maps it cites are themselves `status: draft`. It restates the two decisions from the selecting side only; the holding side is in the Management catalog ([Corporate buying sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) and the contract of Shared vendor contract ownership).

## Not settled by this rule

- What makes a vendor one "every product depends on". Neither decision defines it; the only example given is the billing provider.
- Who in the Technical Team must agree a selection (outside it, Procurement only confirms the checks and does not select again: 14 December 2026 row, as superseded on 15 December 2026).
- A vendor that passes the checks but will not sign on acceptable terms (parked as an open question in the Management domain map).
- Who decides that a vendor must be replaced (Management journey map, *Exiting or replacing a critical vendor*, stage 4, gap: "Who decides to exit a shared vendor is not set").

## Governs

- [`../capabilities/shared-vendor-selection.md`](../capabilities/shared-vendor-selection.md)
