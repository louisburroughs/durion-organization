---
id: tech:catalog/contract/shared-vendor-selection
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/shared-vendor-selection
graph_nodes: [tech:capability/shared-vendor-selection]
sources:
  - tech:catalog/capability/shared-vendor-selection
  - tech:catalog/specification/shared-vendor-selection
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/shared-vendor-contract-ownership
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 13)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 22)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 4)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-060)
  - tech:catalog/policy/engineering-principles-architecture
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
---

# Shared vendor selection: capability contract

Promises Procurement, and every team whose product will depend on the vendor, that a vendor handed over for contracting was decided on by the Sourcing analyst in Component sourcing; and promises that selecting holds no contract, drafts and signs nothing, owns no relationship with the vendor and runs no change. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for a shared component's vendor | That products need a component every product depends on, and which. *Proposed:* Open: what makes a component one every product depends on (entry, open question 1) | *Proposed:* Open; Component sourcing (build or buy). For the standard billing service: the billing requirements, from the Management Team (context map, "billing requirements ⇄ standard billing service") | no | always |
| The requirements the vendor must meet | What the vendor's service must do for every product. *Proposed:* Open: what a selection is chosen against (entry, open question 7) | Component sourcing (build or buy); for integration, the Component maintainer (`tech:role/component-maintainer`, graph: "Integration requirements for the selected vendor's service") | no | always |
| *Proposed.* An analysis of candidate vendors | How candidate vendors compare against the requirements, prepared with AI | Component sourcing (build or buy), same subdomain | no | always |
| That a vendor must be replaced | That the vendor of a shared component fails, ends the service, changes terms or no longer meets requirements, as a changed recommendation approved in Build-or-buy evaluation on the watch's finding | Component sourcing, same subdomain (Recommended component watch finds it, fed by Procurement's Supplier risk and exit planning; Build-or-buy evaluation approves the changed recommendation; steward survey, Architecture & Standards 13) | no | when a vendor is reselected |
| A return of the vendor | That the recommended vendor failed the supplier risk assessment, the exit plan or the vendor security and privacy check, with the failed check and why (L4, 9 December 2026); or that it passed the checks but will not sign on acceptable terms, recorded by Procurement as "returned: terms not agreed" (mgmt-055, 9 December 2026) | Procurement (Management Team), on the existing selection row; carried on the cross-domain contract for that row (mgmt-060) | no | when a vendor fails a check or will not sign on acceptable terms |
| The Sourcing analyst's decision | Which vendor every product is to depend on | Sourcing analyst (`tech:role/sourcing-analyst`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The shared vendor selection | Which vendor every product is to depend on, for which component. *Proposed:* Open: what else it holds (entry, open question 7) | Component sourcing (build or buy) | no; yes where the vendor is a sole trader or a contact person is named, held in Component sourcing |
| The selection, handed over for contracting | The selection of the vendor | Procurement (Management Team), by the context-map row "Selection of vendors every product depends on"; first input of `mgmt:catalog/contract/shared-vendor-contract-ownership` | as above; once handed over, held in Procurement |
| The selected vendor's service, for integration | Which vendor's service the integration is to be provided to | Reusable frameworks & components, same domain (context-map row "sourced or built components"); Component maintainer | no |
| That nothing was selected | That the request was for a team's own vendor, *Proposed:* or that no decision stands | Whoever asked | no |

## Preconditions

1. A need for the vendor of a component every product depends on is stated, with the requirements the vendor must meet (specification, first scenario, Given). Open: what makes a vendor one every product depends on (entry, open question 1); until it is defined, a doubtful case stops on `tech.undecided.shared-vendor-not-defined`.
2. For a reselection: it is recognised that the vendor must be replaced (specification, "A replacement vendor is selected when the vendor of a shared component must be replaced", Given; `tech:journey/shared-vendor-reselection`, stage 1): Build-or-buy evaluation has approved a changed recommendation on the watch's finding (steward survey, Architecture & Standards 13).
3. The Sourcing analyst has decided which vendor every product is to depend on (graph mode reason; specification, "Analysis of vendors is not a selection until the Sourcing analyst has decided").

## Guarantees

1. *Proposed.* A vendor is selected only by the Sourcing analyst's decision; an analysis of candidate vendors, however complete, selects nothing and nothing is handed over on it ("Analysis of vendors is not a selection until the Sourcing analyst has decided").
2. A decided selection is recorded in Component sourcing and handed over to Procurement for contracting ("The vendor for a component every product depends on is selected and the choice handed over for contracting"; context-map row "Selection of vendors every product depends on").
3. Selecting holds no contract: the Technical Team holds no contract with the vendor, drafts and signs none and owns no relationship with it; the contract is held in Procurement ("Selecting a vendor holds no contract and runs no change"; `tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`, points 2 and 3).
4. Selecting runs no change: a mandatory change that follows from the choice is tracked by the Management Team (same scenario; same policy, point 4).
5. When a vendor must be replaced, the replacement is selected and handed over in the same way, and reselecting closes no contract: the earlier contract stays held in Procurement until it is closed there ("A replacement vendor is selected when the vendor of a shared component must be replaced"). Under Architecture & Standards 15 the new contract is signed before any product switches over, and the old one ends only when every product has switched or has an agreed fallback; each team approves its own release by consensus. None of that is done here.
6. A Product Team's own outside service provider is never selected here ("A Product Team's own outside service provider is not selected here"; `mgmt:catalog/policy/corporate-buying-sits-in-procurement`, point 2).
7. The selected vendor's service is made known for integration in Reusable frameworks & components (first scenario; context-map row "sourced or built components").
8. The Technical Team's choice binds on technical fit. Procurement confirms that the vendor checks (supplier risk assessment and exit plan) are met and contracts with the vendor: it holds the contract and signs, and Legal drafts. Its confirmation is of the checks, not of the Technical Team's choice. The supplier risk assessment and exit plan stay conditions of signing, and a vendor that fails them goes back to the Technical Team. Nothing is contracted that skips the vendor checks (decided 9 December 2026, conflict 22 and open point P4; "Procurement confirms the vendor checks and contracts with the recommended vendor" and "A vendor that fails the vendor checks returns to the Technical Team"). This applies to vendors every product depends on, not to a Product Team's own vendor choices.
9. A vendor that fails the supplier risk assessment, the exit plan or the vendor security and privacy check returns to the Technical Team with the failed check and why, and nothing is contracted meanwhile. A failed check is the only reason for a return; Procurement may suggest another vendor only as a candidate for the Technical Team's evaluation, and the Technical Team decides whether to evaluate it ("A vendor that fails the vendor checks returns to the Technical Team"; decided 9 December 2026, L4). The recommendation does not fall automatically: it stands as "returned: checks failed", and no hand-over for contracting stands on it, until Build-or-buy evaluation either confirms the same vendor once the failure is remedied or approves a changed recommendation; that outcome comes back to Procurement on the same selection row and restarts the checks ("A returned recommendation is confirmed again or replaced in Build-or-buy evaluation"). Only an approved changed recommendation ends the earlier one, and a replacement is then selected as a reselection (guarantee 5).
10. A vendor that passes the checks but will not sign on acceptable terms is returned to the Technical Team as "returned: terms not agreed", on the same existing selection row as a failed check; nothing is contracted meanwhile. The recommendation stands as "returned" and this capability re-recommends through the existing re-recommendation path, until Build-or-buy evaluation confirms or changes it. No new event and no new Technical operation carry the return (mgmt-055, mgmt-060, 9 December 2026).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A selection is to be recorded, read as standing or handed over, and the Sourcing analyst has not decided | `tech.not-ready.vendor-selection-not-decided` | No vendor is selected and nothing is handed over (guarantee 1) | Puts the analysis to the Sourcing analyst |
| A selection is asked for and no need, or no requirements the vendor must meet, is stated | `tech.not-ready.shared-component-requirements-not-stated` | Nothing is selected | States the need and the requirements; for the billing service, the Management Team's billing requirements |
| *Proposed.* A selection is asked about and none has been made for the component | `tech.not-found.no-shared-vendor-selected` | Nothing is returned as a selection; an analysis is not returned in its place | Asks for a selection; the Management side's code for the same absence is `mgmt.not-ready.shared-vendor-not-selected` |
| The capability is asked to draft, sign or hold a contract, own the vendor relationship, assess supplier risk, or run or track a change | `tech.declined.selection-holds-no-contract-and-runs-no-change` | Nothing of it is done here (guarantees 3 and 4) | Procurement for the contract and relationship; Business Support's Contract support for drafting; Shared services management for a mandatory change |
| The capability is asked to choose a Product Team's own vendor | `tech.declined.not-a-shared-component-vendor` | No vendor is selected (guarantee 6) | The Product Team selects and manages its own vendor, with Business Support's advice |
| *Proposed.* It is in doubt whether a vendor is one every product depends on, and no rule says | `tech.undecided.shared-vendor-not-defined` | Nothing is selected on an assumption | Stops and raises the open question (entry, open question 1). The Management side's code is `mgmt.undecided.shared-vendor-not-defined` |
| *Proposed.* A selection is to stand and it is needed whether anyone besides the Sourcing analyst must agree it | `tech.undecided.vendor-selection-agreement-not-defined` | Open | Stops and raises the open question (entry, open question 2) |
| A selection is to be handed over, or read as standing for contracting, and it is returned with the failed check named (supplier risk assessment, exit plan, or vendor security and privacy check) | `tech.not-ready.vendor-selection-returned-checks-failed` | The recommendation stands as "returned: checks failed"; nothing is contracted and no hand-over stands on it (guarantee 9) | Has Build-or-buy evaluation confirm the same vendor once the failure is remedied, or approve a changed recommendation |
| A selection is to be handed over, or read as standing for contracting, and it is returned as "returned: terms not agreed" | `tech.not-ready.vendor-selection-returned-terms-not-agreed` | The recommendation stands as "returned"; nothing is contracted and no hand-over stands on it (guarantee 10) | Has Build-or-buy evaluation confirm or change the recommendation |
| A reselection is asked for and Build-or-buy evaluation has approved no changed recommendation for the component | `tech.not-ready.recommendation-change-not-approved` | The earlier selection stays as recorded | Has the watch's finding taken to Build-or-buy evaluation (precondition 2; Architecture & Standards 13) |
| *Proposed.* A Product Team asks, in checking for an existing corporate vendor contract, which vendors have been selected | `tech.undecided.selection-notice-to-product-teams` | Nothing is told on this contract; contracts with shared vendors are made known by Procurement | Stops and raises the open question (entry, open question 5); asks Procurement for the contract |
| *Proposed.* The selected vendor withdraws, or the selection is withdrawn, before a contract is signed | `tech.withdrawn.vendor-selection-withdrawn` | The selection no longer stands. Procurement is told on the existing selection row (L4, 9 December 2026) | Asks for a reselection |

## Rules enforced

- `tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`: guarantees 2 to 5 and the first declined error.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement` (point 2): guarantee 6.
- [`tech:catalog/policy/engineering-principles-architecture`](../policies/engineering-principles-architecture.md) (EP-ARC-09), named by the accepted specification. Which term it enforces is open.

## Related capabilities

Edges to other capabilities of `pt:journey/outside-service-contracting` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Shared vendor contract ownership (`mgmt:capability/shared-vendor-contract-ownership`) | requires | Shared vendor selection | Its contract's precondition 1 ("The vendor is one every product depends on and was selected in the Technical Team's Component sourcing") holds only because of guarantee 2 here; its error `mgmt.not-ready.shared-vendor-not-selected` |

No edge to Corporate vendor management (`mgmt:capability/corporate-vendor-management`), in the same stage, is reported: its contract takes a supplier chosen in Procurement's own vendor sourcing and selection, not this selection. No edge to Vendor security requirements, Security risk assessment, Vendor selection guidance, Contract drafting, Contract negotiation support, Outside service contracting, Signature routing, Above-limit contract signature, Retention schedule management, Corporate records keeping or Team vendor management is reported: in this journey they serve a Product Team's own provider, and no source shows them giving this capability anything or taking anything from it.

## Links

- Capability entry: [`../capabilities/shared-vendor-selection.md`](../capabilities/shared-vendor-selection.md)
- Specification: [`../specifications/shared-vendor-selection.feature`](../specifications/shared-vendor-selection.feature)
- Rules: [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md); [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (Management Team)
- Decisions: Technical domain map, Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?"; Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"
- Cross-domain contracts it relies on: [`component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md`](component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md) (draft, written with this contract). On the holding side: [`shared-vendor-contract-ownership`](../../../management/knowledge-catalog/contracts/shared-vendor-contract-ownership.md) (Management Team).

## Open questions

1. What makes a vendor one every product depends on (entry, open question 1): precondition 1 and guarantee 6 rest on it.
2. Whether the Sourcing analyst's decision is enough for a selection to stand (entry, open question 2).
3. Decided (conflict 22; closed by L4, 9 December 2026): a vendor that fails a check returns to the Technical Team (guarantees 8 and 9); the recommendation stands as "returned: checks failed" until Build-or-buy evaluation confirms or changes it; Procurement is told on the existing selection row. Decided (mgmt-055, 9 December 2026): a vendor that passes the checks but will not sign on acceptable terms returns the same way as "returned: terms not agreed" (guarantee 10).
4. Decided (steward survey, Architecture & Standards 13): the watch's finding triggers Build-or-buy evaluation, which approves a changed recommendation; that is what starts a reselection (entry, open question 4). The reused code's meaning in `errors.md` names the watch as its source contract and is to be widened.
5. `pt:journey/outside-service-contracting`, stage 1, uses this capability, and nothing here promises a Product Team anything: no context-map row runs from Component sourcing to a Product Team for selections (entry, open question 5).
6. The graph relates the capability to Contract support for the drafting of the vendor contract; no context-map row runs between the two, so nothing is handed to Contract support under this contract (entry, open question 6).
7. Vendor security requirements and supplier risk findings reach the selection on no context-map row (entry, open question 6).
8. What a selection holds beyond the vendor chosen (entry, open question 7).
9. No law is stated. Card-data and sales-tax rules that bear on choosing a billing provider (US: federal and the states involved, not listed; Canada differs federally and by province) have no source in the RAG.
