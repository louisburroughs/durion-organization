---
id: mgmt:catalog/contract/supplier-risk-and-exit-planning
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 13)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 22)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 4)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-060)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-073)
---

# Supplier risk and exit planning: capability contract

Promises the Management Team and every team that depends on a vendor that a supplier risk assessment and an exit plan stand for that vendor only when the Corporate buyer has accepted them, with the CTO's agreement for a vendor every product depends on and the risk within appetite (decisions-steward-survey.md, Shared Operations 5), and that neither exits a vendor, chooses a replacement, or drafts, signs or ends a contract. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The vendor to assess | Which vendor the corporation or every product depends on | For a vendor every product depends on: Component sourcing (build or buy), Technical Team (context map, "Selection of vendors every product depends on"). For a corporate vendor: Procurement (vendor sourcing and selection; corporate vendor management) | no | always |
| *Proposed.* What depends on the vendor | Which products, teams or corporate services rely on the vendor | Open: no source says where this comes from | no | Open |
| The contract position | The terms that bear on leaving the vendor | Procurement (shared vendor contract ownership; corporate vendor management), once a contract is held | *Proposed:* Open: a signed contract may name a signatory (shared vendor contract ownership, open question 9) | when a contract is held |
| What prompted a review | A vendor failure, a change of price or terms, or an announced end of service | *Proposed:* Procurement; Open for other sources (trigger of *Exiting or replacing a critical vendor*) | no | when a review is prompted |
| The technical judgement on replacement vendors | A judgement on which vendors could replace this one | Chief technology officer (graph, contributing role) | no | when an exit plan is prepared |
| The CTO's agreement | That the CTO agrees with the assessment or the exit plan | Chief technology officer | no | always, for a vendor every product depends on (Shared Operations 5) |
| The risk appetite | The level of risk Durion accepts | Enterprise risk, as the board approved it, on the row Enterprise risk and Procurement (both ways) (Shared Operations 5 and 8; mgmt-071) | no | always, to accept an assessment (Shared Operations 5) |
| The planning of the mandatory cross-team change | What an exit would require of every team, and by when | Shared services agreement owner (graph, contributing role; Shared services management, same domain) | no | when an exit plan for a vendor every product depends on is prepared |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The accepted supplier risk assessment | The assessed risk of losing the vendor | Procurement (held); Enterprise risk, for the enterprise register and the continuity plan, on the row Enterprise risk and Procurement (second confirmation cycle, 10 December 2026; `mgmt.undecided.risk-report-link-not-agreed` retired) | no |
| The accepted exit plan | How Durion would leave or replace the vendor | Procurement (held); Shared services management, for the mandatory cross-team change an exit requires (graph edge; same domain) | no |
| *Proposed.* The need for replacement vendors to be evaluated | That a replacement is to be evaluated for a vendor every product depends on | Component sourcing (build or buy), Technical Team (graph edge). Open: no context-map row carries it | no |
| Supplier-risk findings for the watch | Findings on a shared component's vendor (failure, unmet requirements, risk) | The Technical Team's recommended component watch (`tech:capability/recommended-component-watch`, Component sourcing), whose finding triggers Build-or-buy evaluation (Architecture & Standards 13), on the row "Supplier-risk findings, for the watch in Component sourcing" (Architecture & Standards 13) | no |
| *Proposed.* The declined assessment or plan | That the Corporate buyer declined what was prepared | Procurement | no |

## Preconditions

1. The vendor is identified. For a vendor every product depends on, the Technical Team has recommended it and its choice binds on technical fit, and Procurement confirms the vendor checks and contracts with the vendor ("The risk of losing a vendor every product depends on is assessed and accepted"; conflict 22; open point 4); for a corporate vendor, it has been chosen or is managed in Procurement (entry, "Starts when").
2. The vendor is the corporation's own or one every product depends on, and not a Product Team's own (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`, point 2; "A Product Team's own vendor is not assessed in Procurement"; open point 2).
3. For an exit plan to be prepared: a supplier risk assessment has been accepted for the vendor ("An exit plan is prepared for a vendor Durion depends on").
4. For an assessment or plan to stand for a vendor every product depends on: the CTO has agreed (Shared Operations 5; "Without the CTO's agreement nothing stands for a vendor every product depends on").
5. For an assessment to be accepted: the risk is within the risk appetite (Shared Operations 5; "A risk above the appetite is not accepted").

## Guarantees

1. The supplier risk assessment that stands for a vendor is one the Corporate buyer accepted ("The risk of losing a vendor every product depends on is assessed and accepted").
2. The exit plan that stands for a vendor is one the Corporate buyer accepted ("An exit plan is prepared for a vendor Durion depends on").
3. *Proposed.* No assessment or plan stands before the Corporate buyer has accepted it, and a declined one does not stand ("No assessment or plan stands before the Corporate buyer has accepted it").
4. An assessment or a plan exits no vendor, chooses no replacement, and drafts, signs or ends no contract; an exit is decided by the Management Team by consensus, after Enterprise risk has checked the continuity plan against the vendor ("An exit is decided by the Management Team after the continuity plan is checked"; Shared Operations 5).
5. A replacement for a vendor every product depends on comes from the Technical Team's evaluation and recommendation, which binds on technical fit; confirming the vendor checks (a confirmation of the checks, not of the Technical Team's choice) and contracting with the vendor sit in Procurement, and a vendor that fails the supplier risk assessment, the exit plan or the vendor security and privacy check returns to the Technical Team with the failed check and why, nothing being contracted meanwhile; the recommendation stands as "returned: checks failed" until Build-or-buy evaluation confirms the same vendor once the failure is remedied or approves a changed recommendation, which comes back on the existing selection row and restarts the checks; a failed check, or terms not agreed (guarantee 11), are the only reasons for a return, and another vendor may be suggested from Procurement only as a candidate for that evaluation (leftover L4; conflict 22; open point 4; "A replacement for a vendor every product depends on comes from the Technical Team's evaluation").
6. A Product Team's own vendor is never assessed here ("A Product Team's own vendor is not assessed in Procurement"). On request Procurement Advisory gives the team guidance and a checklist; the team makes and keeps its own result, and nobody outside the team approves it. The risk of a team's vendor reaches Enterprise risk through the team's own risk report (open point 2).
7. The supplier risk check runs while vendors are assessed and is a condition of signature: no contract with a newly selected vendor is signed without an accepted assessment, and a failed check returns the matter to the Technical Team, with the failed check and why, for a vendor every product depends on (guarantee 5; leftover L4), and to selection for the corporation's own purchase ("No contract is signed before the supplier risk check is accepted"; Shared Operations 6). Supplier risk is among the results Procurement records for a vendor contract, Signature routing checks only that the results that apply to that route are on record, without judging them, Legal does not judge it, and Enterprise risk does not assess individual vendors (conflict 12; "Supplier risk is recorded as a result and the enterprise risk register assesses no individual vendor"). The condition covers the corporation's own purchases and the vendors every product depends on, and the result is produced here (open point 2); a team's own vendor contract needs no Procurement result.
8. No risk above the risk appetite is accepted ("A risk above the appetite is not accepted"; Shared Operations 5).
9. Findings on a shared component's vendor are fed into the Technical Team's recommended component watch; a changed recommendation is approved there, in Build-or-buy evaluation, not here (Architecture & Standards 13; "Supplier-risk findings feed the Technical Team's watch").
10. An exit plan for replacing a vendor every product depends on has the new contract signed before any switch-over and the old contract end only when every product has switched or has an agreed fallback (Architecture & Standards 15; "An exit plan keeps the old contract until every product has switched").
11. A vendor every product depends on that passes the checks but will not sign on acceptable terms is not a failed check: "returned: terms not agreed" and why are recorded in Procurement, with `record-vendor-return`, the return goes to the Technical Team on the same existing row as a failed check (no new event and no new Technical operation), nothing is contracted meanwhile, and the recommendation stands as "returned" until Build-or-buy evaluation confirms or changes it (mgmt-055, mgmt-060; "A vendor that will not sign on acceptable terms is returned to the Technical Team").
12. The vendor security and privacy check results reach Procurement as advice before the buying choice, from Security policy & risk and from Privacy & data protection, and are not an approval gate (mgmt-073).

## Error behaviour

Codes marked (existing) are in the Management `contracts/errors.md`; the others are new in this run and reported in its notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An assessment is to be prepared and the vendor is not identified: not selected by the Technical Team, and not chosen or managed in Procurement | `mgmt.not-ready.vendor-for-risk-assessment-not-identified` | Nothing is assessed | Has the vendor selected or chosen, then asks again |
| An exit plan is to be prepared and no supplier risk assessment has been accepted for the vendor | `mgmt.not-ready.supplier-risk-assessment-not-accepted` | No exit plan is prepared; no assessment stands (guarantee 3) | Takes the prepared assessment to the Corporate buyer |
| *Proposed.* The accepted exit plan is asked for and the Corporate buyer has accepted none | `mgmt.not-ready.exit-plan-not-accepted` | No exit plan stands (guarantee 3) | Takes the prepared plan to the Corporate buyer |
| *Proposed.* The Corporate buyer declines a prepared assessment | `mgmt.declined.supplier-risk-assessment-declined` | The assessment does not stand | Changes the assessment and proposes again |
| *Proposed.* The Corporate buyer declines a prepared exit plan | `mgmt.declined.exit-plan-declined` | The plan does not stand; an accepted assessment still stands | Changes the plan and proposes again |
| *Proposed.* The supplier risk position of a vendor is asked for and nothing has been prepared for it | `mgmt.not-found.supplier-risk-position-not-found` | Nothing is returned; the absence is not a finding that there is no risk | Checks the vendor asked about |
| The vendor is a Product Team's own | `mgmt.not-permitted.product-team-own-vendor` (existing) | Nothing is assessed or planned in Procurement (guarantee 6) | The Product Team manages its own vendor within its limits |
| A vendor every product depends on is to be contracted here and the Technical Team has not evaluated and recommended it | `mgmt.not-permitted.shared-vendor-not-evaluated-by-technical-team` (replaces `mgmt.not-permitted.shared-vendor-selected-in-technical-team`) | No replacement is selected in Procurement (guarantee 5) | Takes the need to the Technical Team's Component sourcing for evaluation |
| An exit plan is to be acted on as the decision to exit | `mgmt.not-ready.vendor-exit-not-decided` | No vendor is exited (guarantee 4) | Takes the exit to the Management Team's consensus, after Enterprise risk checks the continuity plan |
| For a vendor every product depends on, the CTO has not agreed | `mgmt.not-ready.cto-agreement-not-given` | The assessment or plan does not stand (precondition 4) | Takes it to the CTO |
| The assessed risk is above the risk appetite | `mgmt.declined.supplier-risk-above-appetite` | The risk is not accepted (guarantee 8) | Changes the plan; a failed check before signature returns a vendor every product depends on to the Technical Team with the failed check and why (guarantee 5), and the corporation's own purchase to selection |
| A contract with a newly selected vendor is to be signed and no assessment has been accepted | `mgmt.not-ready.vendor-checks-not-passed` | Nothing is signed (guarantee 7) | Completes the check; if it failed, returns the vendor to the Technical Team (shared vendor) or to selection (corporate purchase), naming the failed check and why |
| *Proposed.* It is needed whether a vendor is one the corporation or every product depends on | `mgmt.undecided.shared-vendor-not-defined` (existing) | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It is needed what the risk is measured against, how often it is reassessed, or what an exit plan must hold | `mgmt.undecided.supplier-risk-criteria-not-defined` | What was prepared still needs the Corporate buyer's acceptance (guarantee 3) | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A need for replacement vendors is to be passed to the Technical Team | `mgmt.undecided.replacement-vendor-request-not-agreed` | Nothing is passed on an assumed link | Stops and raises the open question (entry, open question 6) |
| *Proposed.* An exit plan must say how Durion's data comes back or is destroyed | `mgmt.undecided.vendor-exit-data-return` (existing) | Open | Stops and raises the open question (entry, open question 9) |
| *Proposed.* It is needed whether this capability, shared vendor contract ownership or corporate vendor management handles a matter on one vendor | `mgmt.undecided.shared-vendor-work-division` (existing) | Open | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement` (point 2): precondition 2, guarantee 6 and the first not-permitted error.
- Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?" (no catalog entry): where the capability sits, precondition 1 and guarantee 5.
- No rule on supplier risk itself exists to enforce (entry, "Rules it depends on").

## Related capabilities

Edges to other capabilities of `mgmt:journey/shared-vendor-contracting` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Supplier risk and exit planning | requires | Shared vendor selection (`tech:capability/shared-vendor-selection`) | Precondition 1, for a vendor every product depends on, holds only because the Technical Team selected the vendor (journey trigger; Management domain map, Decisions from review; context map, "Selection of vendors every product depends on") |
| Supplier risk and exit planning | precedes | Contract drafting (`bss:capability/contract-drafting`) | Order of the journey (stage 2, then stage 3); the check is a condition of signature, not of drafting (Shared Operations 6) |
| Shared vendor contract ownership (`mgmt:capability/shared-vendor-contract-ownership`) | requires | Supplier risk and exit planning | Guarantee 7: no signature without the accepted check (Shared Operations 6) |

Sanctions and export screening and Vendor security requirements are in the same stage. No source shows whether the three run side by side or in an order, so no edge is reported.

## Links

- Capability entry: [`../capabilities/supplier-risk-and-exit-planning.md`](../capabilities/supplier-risk-and-exit-planning.md)
- Specification: [`../specifications/supplier-risk-and-exit-planning.feature`](../specifications/supplier-risk-and-exit-planning.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review: "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"; "Who runs workplace technology and buys for the corporation?"
- Cross-domain contracts it relies on: the Technical Team's [`component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on`](../../../technical/knowledge-catalog/contracts/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md) (draft), for the selected vendor. Supplier risk reaches Enterprise risk on the row Enterprise risk and Procurement (both ways); no cross-domain contract is written for it. A request for replacement vendors has no context-map row.

## Open questions

1. Decided (Shared Operations 6): an accepted assessment is a condition of signature.
2. Decided (Shared Operations 5): the Management Team decides an exit by consensus after Enterprise risk checks the continuity plan. The risk appetite and the continuity check travel on the row Enterprise risk and Procurement (both ways) (Shared Operations 5 and 8; mgmt-071).
3. Supplier risk reaches Enterprise risk on the row Enterprise risk and Procurement, and the findings for the recommended component watch reach the Technical Team on the row "Supplier-risk findings, for the watch in Component sourcing" (Architecture & Standards 13). Still open: a request for replacement vendors has no context-map row (entry, open question 6).
4. Guarantees 1 and 2 are decided by the specification's decided scenarios; guarantee 3 rests on a proposed scenario; the CTO's agreement for a vendor every product depends on is decided (Shared Operations 5).
5. What depends on a vendor, and where that fact comes from, is not recorded.
6. Whether any law requires an assessment or an exit plan for a vendor: no source in the RAG (US federal and the states involved; Canada).
7. Decided (9 December 2026, mgmt-055, mgmt-060): a vendor that passes the checks but will not sign on acceptable terms is returned to the Technical Team as "returned: terms not agreed" (guarantee 11), carried on the cross-domain contract for the existing Procurement row to the Technical Team and received by the re-recommendation path of `tech:capability/shared-vendor-selection`. Closed.
