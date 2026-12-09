---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/mgmt-shared-operations
status: draft
owner: Management Team (Governance)
---

# Conflict decisions carried through: mgmt-shared-operations

Conflicts 1, 2, 12, 13, 15, 18, 21, 22, 25 and 26, from `../OUTCOME.md`. Only files of capabilities that are `part_of` Standards, Shared services management, Workplace technology & support or Procurement were edited. No graph, `errors.md`, glossary, log, index, domain map, context map or generated file was edited. The checks were not run (no shell).

## Changed

| Conflict | File | What changed |
| --- | --- | --- |
| 1, 2, 25 | `knowledge-catalog/capabilities/joiner-and-leaver-setup.md` | Revocation at the departure time, handover planned in notice and not delaying it, order revoke, preserve, hold check, disposals each re-checking holds; the one signal to Identity & access management (no direct HR row); stale "handover first, then revocation" removed. |
| 1, 2, 25 | `knowledge-catalog/contracts/joiner-and-leaver-setup.md` | Guarantee 6 reworded; guarantees 9 (one sender), 10 (unfinished handover), 11 (order and re-check) added; error row cites 6 and 11. |
| 1, 2, 25 | `knowledge-catalog/specifications/joiner-and-leaver-setup.feature` | Leaver-signal scenario no longer waits for the handover and names the one signal; scenarios added for an unfinished handover and for the hold re-check at each disposal. |
| 2, 25 | `tools/operations/joiner-and-leaver-setup.yaml` | `request-leaver-access-revocation`: when to use at the departure time; guarantees 9 to 11 added. |
| 25 | `knowledge-catalog/capabilities/renewal-and-licence-tracking.md` | Licence release re-checks holds when it takes effect. |
| 25 | `knowledge-catalog/contracts/renewal-and-licence-tracking.md` | Guarantee 7 states the re-check. |
| 25 | `knowledge-catalog/specifications/renewal-and-licence-tracking.feature` | Scenario added: a licence release checks holds again. |
| 13 | `knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md` | Point 1 now says published and tracked here, later-date requests taken here, and that Compliance declares a legal-obligation change (third recorded basis); footnote 5. |
| 13 | `knowledge-catalog/capabilities/mandatory-cross-team-change-coordination.md` | Three recorded bases; Compliance declares legal changes; later-date requests taken here. |
| 13 | `knowledge-catalog/specifications/mandatory-cross-team-change-coordination.feature` | Scenarios added: Compliance declares a legal-obligation change; a team asks for a later date. |
| 13 | `knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md` | Input rows (legal basis, later-date request), preconditions 1 and 3, guarantee 11. |
| 13 | `tools/operations/mandatory-cross-team-change-coordination.yaml` | `publish-mandatory-change`: guarantee 11; note that Compliance declares a legal change. |
| 12, 22 | `knowledge-catalog/capabilities/vendor-sourcing-and-selection.md` | Combined wording for a vendor every product depends on (Technical Team recommends and binds on technical fit; Procurement selects among those evaluated, holds the contract, signs; checks stay conditions); supplier risk among recorded results; open question 9 answered. |
| 12, 22 | `knowledge-catalog/contracts/vendor-sourcing-and-selection.md` | Precondition 2, guarantees 5 and 7, the error row for a vendor not evaluated (plain-text code, to be defined), open question 6. |
| 12, 22 | `knowledge-catalog/specifications/vendor-sourcing-and-selection.feature` | The "not selected in Procurement" scenario replaced by four: selected among evaluated vendors, not evaluated, failing vendor returns, supplier risk on record. |
| 22 | `tools/operations/vendor-sourcing-and-selection.yaml` | `request-supplier-offers`: when-not-to-use reworded. |
| 12, 22 | `knowledge-catalog/capabilities/supplier-risk-and-exit-planning.md` | Replacement exception reworded; supplier risk a recorded result; Enterprise risk does not assess individual vendors. |
| 12, 22 | `knowledge-catalog/contracts/supplier-risk-and-exit-planning.md` | Precondition 1, guarantees 5 and 7, the error row (plain-text new code). |
| 12, 22 | `knowledge-catalog/specifications/supplier-risk-and-exit-planning.feature` | Scenario on the vendor assessed reworded; replacement scenario reworded; supplier-risk-as-recorded-result scenario added. |
| 22 | `knowledge-catalog/contracts/shared-vendor-contract-ownership.md` | Precondition 1 and guarantee 3 follow the combined wording. |
| 15 | `knowledge-catalog/capabilities/workplace-user-support.md` | "Outward" read as an effect Durion starts on its own authority; a customer-started charge within the offering is not one. |
| 15 | `knowledge-catalog/contracts/workplace-user-support.md` | Guarantee 8 states the same; a cap is optional and not set. |
| 26 | `knowledge-catalog/capabilities/corporate-purchasing.md` | Exception added: financing counsel engaged through Corporate purchasing, with Procurement's conditions. |

## Graph changes needed

| Conflict | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| 1 | Management | Remove the edge `mgmt:capability/offboarding` `triggers` `bss:capability/access-revocation` (HR 2); the path is `mgmt:capability/offboarding` to `mgmt:capability/joiner-and-leaver-setup` to `bss:capability/access-revocation` (`triggers`, check both exist). |
| 13 | Management | Add `mgmt:capability/obligations-register-publication` `relates_to` `mgmt:capability/mandatory-cross-team-change-coordination`, role "declaration of a change whose basis is a legal obligation" (confirm with `mgmt-risk-compliance` that Compliance's declaring capability is this one). |
| 22 | Management | Add `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` (the Technical Team's evaluation comes before Procurement's selection of a shared vendor). |

## Error codes needed

| Conflict | Team | Code | Meaning |
| --- | --- | --- | --- |
| 22 | Management | `mgmt.not-permitted.shared-vendor-not-evaluated-by-technical-team` | A vendor every product depends on is to be selected in Procurement and the Technical Team has not evaluated it; nothing is chosen and the matter goes to the Technical Team. Replace the plain text in the vendor sourcing and supplier risk contracts with the backticked code. |
| 22 | Management | `mgmt.not-permitted.shared-vendor-selected-in-technical-team` | Reword or retire in favour of the code above once no file outside `errors.md` and the notes uses it (the vendor sourcing operations file still lists it). |

## Context-map links implied

| Conflict | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 13 | Management, Compliance | Management, Shared services management | A change declared mandatory on a legal obligation, with its date, for publication and tracking | Customer/supplier |
| 22 | Management, Procurement | Technical, Component sourcing (build or buy) | A vendor that fails the supplier risk assessment or exit plan, or a wish for another vendor, returned for evaluation | Customer/supplier |
| 12 | Management, Procurement | Business Support, Contract support (Signature routing) | The supplier risk and other vendor results on record for a vendor contract (check existing rows first) | Customer/supplier |
| 26 | Management, Finance & Investor Relations (subdomain open) | Management, Procurement | An instruction to engage financing counsel as an outside service | Customer/supplier |

## Domain map

| Conflict | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| 22 | Management | The row "The Technical Team selects the vendor; Procurement holds the contract; Legal drafts" (about line 121) and the Technical Team's `shared-vendor-selection` wording: replace with the combined wording; needs a Board record and agreement from `tech-architecture-standards`. |
| 13 | Management | The Shared services management line that says it declares every mandatory change: Compliance declares a legal-obligation change; Shared services management publishes, tracks and takes later-date requests. |
| 26 | Management | The Procurement line on outside services: add financing counsel through Corporate purchasing, instructed by Finance & Investor Relations. |

## Other domains' files

| Conflict | Agent | File | What it needs |
| --- | --- | --- | --- |
| 1 | `mgmt-human-resources` | Offboarding entry, specification, contract | HR 2 reads "triggers access revocation through joiner-and-leaver-setup"; no direct edge or row to Identity & access management. |
| 2, 25 | `bss-data-management-security` | `access-revocation` contract, leaver journey stages | Preconditions 1 and 4 read "unless the departure is already effective"; middle stages in order: preservation, then hold check; each disposal stage states the hold re-check. |
| 12 | `bss-legal` | `signature-routing` contract, Legal 2 | Add "for vendors, the results Procurement records"; open question 10 closed; Legal does not judge the supplier risk. |
| 13 | `mgmt-risk-compliance` | Obligations publication entries and policy | Compliance declares a change from a legal obligation. Also `bss-legal`, Legal 14. |
| 22 | `tech-architecture-standards` | `shared-vendor-selection`, the Technical row | The Technical Team recommends and binds on technical fit; Procurement selects among vendors it has evaluated; a failing vendor returns to it. |
| 22 | `bss-procurement-advisory` | Procurement Advisory 4 notes | The verb on Procurement's step ("selects" or "recommends") is theirs to settle. |
| 26 | `mgmt-finance-investor-relations` | Capital-raise `contract-counsel` use | Instruct financing counsel through Corporate purchasing; the use stays until agreed. Also `mgmt-risk-compliance`: RC 14 unchanged. |
| 15 | `mgmt-finance-investor-relations` | Billing notes | Name Shared Operations 15 and the customer-started charge reading. |
| 18 | `pt-product-ontology` | `catalog-error-correction` journey | Correction method marked optional; review method required; stage and node ids open. |
| 21 | `tech-architecture-standards` | Technical Standards files | None needed beyond confirming the wording; files stay as they are. |

## Open points

| Conflict | Why it could not be carried through |
| --- | --- |
| 12 | Whether supplier risk covers team vendors, and who produces the result, were left open by the decision. |
| 13 | How a later-date request is decided, and how Compliance's declaration reaches Shared services management (no context-map row yet). |
| 15 | No cap figure is set. |
| 18 | No file in Shared Operations' subdomains cites Shared Operations other 20, so nothing was changed. |
| 21 | The decision says the files stay as they are; nothing was changed. |
| 22 | The verb on Procurement's step is open; the old error code stays in the operations file until the new one is defined. |
| 25 | `equipment-disposal` was not edited: guarantee 7 already re-checks holds at disposal. The order of the leaver journey's stages belongs to the cartographer and Business Support. |
| 26 | Which Finance & Investor Relations subdomain instructs is open; no separate Procurement entry was written, only an exception line in `corporate-purchasing`. |
| 2 | The joiner and leaver operations define no event for the handover or the revocation signal. |
