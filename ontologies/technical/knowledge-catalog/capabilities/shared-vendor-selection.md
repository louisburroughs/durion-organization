---
id: tech:catalog/capability/shared-vendor-selection
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/shared-vendor-selection]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Component sourcing (build or buy); scope decision "Billing"; Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?")
  - ontologies/technical/domain-models/context-map.md (Management Team, "Selection of vendors every product depends on"; "billing requirements ⇄ standard billing service"; subdomain link Component sourcing to Reusable frameworks & components)
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/role-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?")
  - ontologies/management/domain-models/context-map.md (Technical Team, Procurement)
  - ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on; Exiting or replacing a critical vendor)
  - ontologies/product-team/domain-models/journey-map.md (Contracting an outside service provider)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys)
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/shared-vendor-contract-ownership
  - bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 13)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 22)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 4)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-060)
---

# Shared vendor selection

Recommends, and when needed re-recommends, the vendor for a component every product depends on (build or buy, technical fit), and hands the recommendation over for contracting. The Technical Team's choice binds on technical fit. It holds no contract, drafts and signs nothing, owns no relationship with the vendor and runs no change that follows from the choice. Procurement confirms that the vendor checks (supplier risk assessment and exit plan) are met and contracts with the vendor: it holds the contract and signs, and Legal drafts. Its confirmation is of the checks, not of the Technical Team's choice, and a vendor that fails the checks returns to the Technical Team (decided 9 December 2026, conflict 22; verb settled on 9 December 2026, open point P4). This applies to vendors every product depends on, not to a Product Team's own vendor choices; "selects" stays the verb for the corporation's own purchases. The capability keeps its name and the word "selection" for the Technical Team's choice.

## Where it sits

Subdomain **Component sourcing (build or buy)**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- the Management Team's **Procurement** subdomain ("the contract and relationship, including supplier risk and exit planning"). The context maps carry it: Technical context map, Management Team, "Component sourcing (build or buy) | Recommendation of vendors every product depends on | Out to the team"; Management context map, "Technical Team | Procurement | Recommendation of vendors every product depends on | Into the Management Team" (open point 4). The choice is the first input of [Shared vendor contract ownership](../../../management/knowledge-catalog/capabilities/shared-vendor-contract-ownership.md) (Management Team, draft).
- Business Support's **Contract support** subdomain ("drafting of the vendor contract"). No context-map row runs between Component sourcing and Contract support; the drafting row runs from Contract support to Procurement (Open questions 6).
- **Reusable frameworks & components**, in the same domain ("provision of the integration to the selected vendor's service"); context-map row "Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components".

## Roles

- **Accountable:** Sourcing analyst (`tech:role/sourcing-analyst`), who decides with AI analysis (graph mode reason).
- **Contributing:** Component maintainer (`tech:role/component-maintainer`): "Integration requirements for the selected vendor's service".
- **Named in a journey stage, not on the capability:** Reference architect (`tech:role/reference-architect`), in `mgmt:journey/shared-vendor-contracting`, stage 1.
- **On the receiving side:** Corporate buyer (`mgmt:role/corporate-buyer`); the Management graph also has the Chief technology officer (`mgmt:role/chief-technology-officer`) contribute a technical judgement on the vendor's fit to contract ownership.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Every product depends on the choice and it is handed over for contracting, so an accountable person decides with AI analysis."

## Starts when

- Products need a component every product depends on and a vendor is to be chosen for it; for the standard billing service, once the billing requirements are set and billing providers have been assessed (`tech:journey/billing-service-sourcing-and-integration`, stages 1 to 3).
- Procurement returns the recommended vendor because it fails the supplier risk assessment, the exit plan or the vendor security and privacy check; the recommendation then stands as "returned: checks failed" until Build-or-buy evaluation confirms the same vendor or approves a changed recommendation (decided 9 December 2026, L4).
- A shared component's vendor "fails, ends the service, changes terms, or no longer meets requirements" and is to be replaced (`tech:journey/shared-vendor-reselection`, trigger and stage 2; `mgmt:journey/supplier-exit`, stage 3, "Evaluation of replacement vendors").
- The Management Team declares a change every team must make by a fixed date that needs a replacement vendor or component (`tech:journey/mandatory-change-method-supply`, stage 2).
- In `pt:journey/outside-service-contracting`, stage 1, "Check for an existing corporate vendor contract": a Product Team about to engage an outside service provider. What that stage asks of this capability is not recorded (Open questions 5).

## Ends when

The Sourcing analyst has decided which vendor every product is to depend on, and the choice has been handed over for contracting (graph description). Contracting, the relationship, the integration and any mandatory change are other capabilities' work.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Selecting holds no contract.** The contract is held and the relationship owned in Procurement; drafting sits in Business Support's Legal domain ([policy](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md), points 2 and 3).
- **Selecting runs no change.** A mandatory change that follows is tracked by the Management Team; the Technical Team supplies the method and tooling (same policy, point 4).
- **A vendor that fails the checks returns to the Technical Team (decided 9 December 2026, L4).** The return names the failed check and why (supplier risk assessment, exit plan or the vendor security and privacy check); nothing is contracted meanwhile. The recommendation does not fall automatically: it stands as "returned: checks failed", and no hand-over for contracting stands on it, until `tech:capability/build-or-buy-evaluation` either confirms the same vendor once the failure is remedied or approves a changed recommendation. The outcome comes back to Procurement on the existing selection row ("Recommendation of vendors every product depends on") and restarts the checks. A failed check is the only reason for a return; Procurement may suggest another vendor only as a candidate for the Technical Team's evaluation, which decides whether to evaluate it. This applies only to a vendor every product depends on, not to a Product Team's own vendor.
- **A vendor that passes the checks but will not sign on acceptable terms returns the same way (decided 9 December 2026, mgmt-055).** Procurement records "returned: terms not agreed" and the return goes to the Technical Team on the same existing selection row as a failed check. This capability re-recommends, and the earlier recommendation stands as "returned" until `tech:capability/build-or-buy-evaluation` confirms or changes it. No new event and no new Technical operation carry it: the return is received by the existing re-recommendation path (mgmt-060).
- **A Product Team's own vendor is not selected here.** Product Teams place their own orders and manage their own vendors within their limits ([Corporate buying sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md), point 2, Management Team, draft).
- **A team considers shared vendors first and is not bound to them.** Procurement publishes which vendors are shared and holds their contracts; this capability keeps selecting them; a product's end leaves them untouched (steward survey, Finance 13).
- **AI analysis is not a selection.** The accountable person decides (graph mode reason; candidate).

Not settled; each is an open question:

- What makes a vendor one every product depends on (Open questions 1).
- Who must agree a selection (Open questions 2).
- Who decides that a vendor must be replaced (Open questions 4).

## Rules it depends on

- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft; written with this entry from two Decisions from review rows).
- [Corporate buying sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (Management Team, draft), points 1 and 2.
- Technical domain map, scope decision "Billing": one standard billing service for every product, "most likely a third party to keep PCI compliance and sales-tax handling out of Durion". Recorded; no catalog entry. No requirement of card-data or sales-tax rules is stated here: the RAG holds no source for them (see the notes' evidence needed).
- Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (repository context-map rule). Vendor security requirements have a Business Support entry (`bss:capability/vendor-security-requirements`); no context-map row brings them to Component sourcing (Open questions 6).
- [Engineering principles: architecture](../policies/engineering-principles-architecture.md) (accepted), EP-ARC-09.

## Used by

- `pt:journey/outside-service-contracting`, "Contracting an outside service provider", stage 1, Check for an existing corporate vendor contract. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/billing-service-sourcing-and-integration` (stage 3), `tech:journey/shared-vendor-reselection` (stage 2), `tech:journey/mandatory-change-method-supply` (stage 2), `mgmt:journey/shared-vendor-contracting` (stage 1) and `mgmt:journey/supplier-exit` (stage 3).

## Specification

[`../specifications/shared-vendor-selection.feature`](../specifications/shared-vendor-selection.feature)

## Contract

[`../contracts/shared-vendor-selection.md`](../contracts/shared-vendor-selection.md) (draft). Cross-domain: [`../contracts/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md`](../contracts/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md) (draft).

## Personal data

None is needed. A selection names a vendor, which is an organization. Where a vendor is a sole trader, or a contact person at a vendor is named, that is personal data held where the work sits, in Component sourcing, and, once handed over, in Procurement; never in this repository.

## Open questions

1. **What makes a vendor one "every product depends on".** No decision defines it; the billing provider is the only example. The Management side stops on the same point (`mgmt.undecided.shared-vendor-not-defined`). Until it is defined, nothing says which choices of vendor sit here and which are a team's own.
2. **Who must agree a selection.** The graph has one accountable role decide. `mgmt:journey/shared-vendor-contracting`, stage 1, also names the Reference architect; the Management graph has the Chief technology officer give a technical judgement on the vendor's fit; whether the Technical Team's consensus is needed is not recorded.
3. **A selected vendor fails a later check or cannot be contracted.** Decided (conflict 22; verb settled by open point P4; closed by L4, 9 December 2026): the supplier risk assessment and exit plan (and the vendor security and privacy check) stay conditions of signing, and Procurement returns a vendor that fails them to the Technical Team, with the failed check and why; Procurement may not choose a vendor the Technical Team has not evaluated and may suggest another vendor only as a candidate for evaluation. The earlier recommendation does not fall automatically: it stands as "returned: checks failed" in the recommendation and adoption register until Build-or-buy evaluation confirms the same vendor or approves a changed recommendation, which goes back on the existing selection row and restarts the checks (see Exceptions). A vendor that passes the checks but will not sign on acceptable terms is settled too (mgmt-055, 9 December 2026): Procurement records "returned: terms not agreed" and the return goes to the Technical Team on the same row; this capability re-recommends and the earlier recommendation stands as "returned" until Build-or-buy evaluation confirms or changes it. The following is background. In `mgmt:journey/shared-vendor-contracting` screening, security and supplier risk (stage 2) and drafting and negotiation (stage 3) come after selection; in `tech:journey/billing-service-sourcing-and-integration` vendor security requirements are used in stage 2, before selection. Whether the selection then falls and a reselection starts is not recorded.
4. **Who decides that a vendor must be replaced.** Decided (steward survey, Architecture & Standards 13): Recommended component watch covers vendor failure and unmet requirements, fed by Procurement's Supplier risk and exit planning; its finding triggers Build-or-buy evaluation, which approves a changed recommendation, and that starts a reselection here. Reselection selects a replacement; it does not decide the exit of the contract. During the switch-over the new contract is signed before any product switches, the old one ends only when every product has switched or has an agreed fallback, and each team approves its own release by consensus (Architecture & Standards 15); none of that is done here. Whether this closes the gap on `mgmt:journey/supplier-exit`, stage 4, is for `mgmt-shared-operations`.
5. **What `pt:journey/outside-service-contracting`, stage 1, asks of this capability.** The stage checks for an existing corporate vendor contract, which is held in Procurement. Procurement publishes which vendors are shared and a team considers them first without being bound (Finance 13); whether a Product Team is told which vendors have been selected, by whom, and before a contract exists, is not recorded; the context-map row to Product Teams is Procurement's ("Contracts with vendors every product depends on"), and no row runs from Component sourcing to a Product Team for it.
6. **Links the graph has and the context maps do not:** Component sourcing to Contract support ("drafting of the vendor contract"); vendor security requirements into Component sourcing.
7. **What a selection holds** beyond the vendor chosen: the requirements it was chosen against, the alternatives considered, the licence basis, an exit route. Not recorded. `tech:capability/vendor-and-licence-assessment` and `tech:capability/build-or-buy-evaluation` (same subdomain) may supply some of it.
8. **Which US states' (and later Canadian provinces') sales-tax handling a billing provider must support** depends on where customers are, which is not listed (gap, `tech:journey/billing-service-sourcing-and-integration`, stage 2). It bears on the assessment before a billing provider is selected.
9. **Role question, parked:** who holds the Sourcing analyst role is a role question for the Management domain map's open questions.
