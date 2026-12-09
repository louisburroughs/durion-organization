---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/bss-service-management
status: draft
owner: Management Team (Governance)
---

# Conflict 10 applied: bss-service-management

## Changed

| Conflict | File | What changed |
| --- | --- | --- |
| 10 | ontologies/business-support/knowledge-catalog/capabilities/delegated-limits-publication.md | OUTCOME.md added to sources; "Ends when" states that the Product Team's Contract signature routing and Outside service contracting call the one check and publish none, no second limit check is published, and the within-limit signer is a Contract support role on Governance's list |
| 10 | ontologies/business-support/knowledge-catalog/contracts/delegated-limits-publication.md | OUTCOME.md added to sources; Related capabilities note states the edge to Signature routing is `requires` |

## Graph changes needed

| Conflict | Team graph | Change |
| --- | --- | --- |
| 10 | pt (Product Team) | Edge `pt:capability/contract-signature-routing` `requires` `bss:capability/signature-routing` (check it exists, else add) |
| 10 | pt (Product Team) | Edge `pt:capability/outside-service-contracting` `requires` `bss:capability/signature-routing` (check it exists, else add) |

## Error codes needed

None.

## Context-map links implied

None. (Bss-legal's Contract support already holds the Signature routing link; Service Management's published limits row into Contract support is still an open point in the contract.)

## Domain map

None.

## Other domains' files

| Conflict | Agent | File | What it needs |
| --- | --- | --- | --- |
| 10 | bss-legal | signature-routing entry, specification and contract | State that it holds the one limit check, routes and never approves, and that the within-limit signer is a Contract support role on Governance's list |
| 10 | pt-go-to-market | Contract signature routing entry and contract | Replace "checks the limit" with "calls the one check"; Sales receives the signed result |
| 10 | pt-finance | Outside service contracting entry and contract | Call the one check; hold no limit check of its own; the result returns to it |
| 10 | mgmt-strategy-governance | signing-authority-register entry | Governance's list names the Contract support role as delegated signatory |

## Open points

| Conflict | Why it could not be carried through |
| --- | --- |
| 10 | Whether a signing capability exists at all is Governance's call (OUTCOME "Stays open") |
| 10 | The limits still have no values; no cross-domain row carries the published limits to Contract support |
