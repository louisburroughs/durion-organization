---
id: tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/component-sourcing-build-or-buy
  to: mgmt:subdomain/procurement
  carries: "Recommendation of vendors every product depends on"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/component-sourcing-build-or-buy, mgmt:subdomain/procurement]
sources: [ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-060), ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, tech:catalog/capability/shared-vendor-selection, tech:catalog/specification/shared-vendor-selection, tech:catalog/contract/shared-vendor-selection, tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement, mgmt:catalog/contract/shared-vendor-contract-ownership, mgmt:catalog/policy/corporate-buying-sits-in-procurement]
---

# Component sourcing (build or buy) to Procurement, selection of vendors every product depends on: cross-domain contract

Promises the Management Team that a vendor reaching Procurement as the one every product is to depend on was decided on in the Technical Team's Component sourcing, and leaves the contract, the relationship, supplier risk and exit planning to Procurement.

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Component sourcing (build or buy) | Recommendation of vendors every product depends on: the Technical Team's choice binds on technical fit; Procurement confirms the vendor checks and contracts with the vendor (decided 9 December 2026, open point 4) | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Other Durion teams: "Technical Team | Procurement | Recommendation of vendors every product depends on; its choice binds on technical fit, Procurement confirms the vendor checks and contracts with the vendor (decided 9 December 2026, open point 4) | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses the same in substance. The Management map names the Technical Team and no subdomain; the sending subdomain is taken from the Technical map.

## Owner

Component sourcing (build or buy) (Technical Team, Architecture & Standards) owns the meaning of a shared vendor selection. Procurement (Management Team, Shared Operations) is its customer and owns what follows: the contract and the relationship, including supplier risk and exit planning. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/shared-vendor-selection`. Receiving capability: `mgmt:capability/shared-vendor-contract-ownership` (its contract's first input and precondition 1).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The selection of the vendor | Which vendor every product is to depend on, for which component. *Proposed:* Open: what else it holds (open question 2) | no; *Proposed:* yes where the vendor is a sole trader or a contact person is named, held in Component sourcing and, once handed over, in Procurement | Once the Sourcing analyst has decided (selection contract, guarantees 1 and 2) |
| A reselection | Which vendor is to replace the vendor of a shared component | *Proposed:* as above | Once the Sourcing analyst has decided on the replacement (selection contract, guarantee 5) |
| That a selection no longer stands | That the selected vendor withdrew or the selection was withdrawn before a contract was signed. Told on this row (L4, 9 December 2026) | no | When it is withdrawn |
| The outcome after a return | That Build-or-buy evaluation confirmed the same vendor once the failure was remedied, or approved a changed recommendation; it restarts the checks (L4, 9 December 2026) | no | After a return, once Build-or-buy evaluation has decided |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A vendor returned for failing the checks | That the vendor failed the supplier risk assessment, the exit plan or the vendor security and privacy check, with the failed check and why. It travels on the existing row from Procurement into the Technical Team ("A vendor that fails the supplier risk assessment, the exit plan or the vendor security and privacy check, or passes the checks but will not sign on acceptable terms (\"returned: terms not agreed\"), with the failed check or the reason, returned to the Technical Team; nothing is contracted meanwhile"); a failed check (L4) or terms not agreed (mgmt-055, next row) are the only reasons for a return | no | When Procurement's checks fail |
| A vendor returned because terms were not agreed | That the vendor passed the checks but will not sign on acceptable terms; Procurement records "returned: terms not agreed". It travels on the same existing row as a failed check and is received by the existing re-recommendation path of Shared vendor selection; the earlier recommendation stands as "returned" until Build-or-buy evaluation confirms or changes it (mgmt-055, mgmt-060, 9 December 2026) | no | When a vendor that passed the checks will not sign on acceptable terms |
| *Proposed.* Nothing else is recorded as flowing back on this row | A decision to exit | no | Open: parked as an open question in the Management domain map (open question 4) |

For the standard billing service, the Management Team's billing requirements reach Component sourcing on another row ("billing requirements ⇄ standard billing service"); this contract does not carry them.

## Permitted interactions

Kind of interface: an **agreed message** from the Technical Team to the Management Team. It is not an approval gate in either direction: no source has Procurement approve a selection, and a selection obliges nobody to sign a contract.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Component sourcing (build or buy) | Hand over a selection, or a reselection, once the Sourcing analyst has decided | Hand over an analysis as a selection; draft, sign or hold the contract; own the vendor relationship (`tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`) |
| Procurement (Management Team) | Take the selection into contracting; hold the signed contract and own the relationship; ask whether a vendor has been selected; confirm the vendor checks and contract with the vendor; return a vendor that fails a check, with the failed check and why, or that will not sign on acceptable terms ("returned: terms not agreed"); suggest another vendor as a candidate for the Technical Team's evaluation | Return a vendor for any reason but a failed check or terms not agreed; contract anything meanwhile; choose a vendor the Technical Team has not evaluated; select the vendor every product depends on (`mgmt:catalog/contract/shared-vendor-contract-ownership`, guarantee 3: "Holding the contract selects no vendor") |
| Either side | | Treat a Product Team's own vendor as a shared vendor (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`, point 2) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Shared vendor (a vendor every product depends on) | Technical Team | In the Technical and Management glossaries (draft). What makes a vendor one is open on both sides |
| *Proposed.* Shared vendor selection | Technical Team | Proposed term; not yet in a glossary |
| *Proposed.* Reselection | Technical Team | Proposed term; not yet in a glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A selection is expected and the Sourcing analyst has not decided | `tech.not-ready.vendor-selection-not-decided` | Waits for, or asks for, the selection; its own side raises `mgmt.not-ready.shared-vendor-not-selected` |
| *Proposed.* A selection is asked about and none has been made | `tech.not-found.no-shared-vendor-selected` | Asks for a selection |
| The Technical Team is asked through this link to draft, sign or hold the contract, own the relationship or run a change | `tech.declined.selection-holds-no-contract-and-runs-no-change` | Procurement holds the contract; Contract support drafts; Shared services management tracks a mandatory change |
| *Proposed.* It is in doubt whether a vendor is one every product depends on | `tech.undecided.shared-vendor-not-defined` | Either side stops and raises the open question; the Management side's code is `mgmt.undecided.shared-vendor-not-defined` |
| A vendor fails a check made after selection and is returned | `tech.not-ready.vendor-selection-returned-checks-failed` | Waits for Build-or-buy evaluation to confirm the same vendor or approve a changed recommendation; contracts nothing meanwhile |
| The selection is withdrawn before a contract is signed | `tech.withdrawn.vendor-selection-withdrawn` | Stops contracting on it and asks for a reselection; told on this row |

## Links

- Capability contracts on each side: [`shared-vendor-selection.md`](shared-vendor-selection.md); Management Team: [`shared-vendor-contract-ownership`](../../../management/knowledge-catalog/contracts/shared-vendor-contract-ownership.md).
- Specifications: [`../specifications/shared-vendor-selection.feature`](../specifications/shared-vendor-selection.feature)
- Rules: [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md); [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md)
- Decisions: Technical domain map, Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?"; Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"

## Open questions

1. What makes a vendor one every product depends on. Neither side's decision defines it.
2. What a selection holds beyond the vendor chosen (requirements, alternatives considered, licence basis, exit route), and what of it Procurement needs for contracting.
3. Settled (L4, 9 December 2026): Procurement learns that a selection no longer stands, and the outcome after a return, on this row. What happens to drafting already under way is not decided.
4. Settled in part (L4): a vendor that fails the checks returns on the existing row into the Technical Team. Settled (mgmt-055, mgmt-060): a vendor that passes the checks but will not sign on acceptable terms returns on the same row as "returned: terms not agreed". Still open: a decision to exit (parked as an open question in the Management domain map).
5. Whether the Chief technology officer's technical judgement on the vendor's fit (Management graph, contributing role of contract ownership) is given before or after the selection, and whether it can undo one.
6. Needs agreement from `mgmt-shared-operations`: the Management side is stated only as its context map and its contract of Shared vendor contract ownership state it.
