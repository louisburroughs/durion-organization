---
id: mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/procurement
  to: mgmt:subdomain/disputes-claims
  carries: "Contract facts for a vendor claim"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/procurement
  - mgmt:subdomain/disputes-claims
  - mgmt:capability/corporate-vendor-management
  - mgmt:capability/shared-vendor-contract-ownership
  - mgmt:capability/lawsuit-and-claim-intake
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Procurement to Disputes & claims)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-19)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-018, mgmt3-033, mgmt3-039, mgmt3-044)
  - mgmt:catalog/contract/corporate-vendor-management
  - mgmt:catalog/contract/shared-vendor-contract-ownership
  - mgmt:catalog/contract/lawsuit-and-claim-intake
---

# Contract facts for a vendor claim: cross-domain contract

When an issue with a vendor of the corporation, or with a vendor every product depends on, has become a claim, Procurement hands Disputes & claims the contract, its terms and the record of the issue. Procurement decides nothing about the claim. It promises nothing about whether or how the claim is pursued. Written in the third open register (work item mgmt3-018, 10 December 2026).

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Procurement | Disputes & claims | Contract facts for a vendor claim | When a vendor issue becomes a claim, the contract facts are handed to Disputes & claims (The Board, C-19) |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. `mgmt-risk-compliance` agreed to C-19 (third open register, mgmt3-039). In the graph, both source capabilities `relates_to` Disputes & claims; whether their role texts are reworded to mgmt3-033's is a graph change for the steward.

## Owner

Procurement subdomain, Shared Operations domain, Management Team: it holds the contracts and owns the meaning of what it hands over. Disputes & claims (Risk & Compliance domain) owns the claim and every decision on it. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capabilities: `mgmt:capability/corporate-vendor-management` and `mgmt:capability/shared-vendor-contract-ownership` (operation `hand-over-contract-facts` in each). Receiving capability: `mgmt:capability/lawsuit-and-claim-intake` (operation `propose-claim-record`, as its tool design names it). `mgmt:capability/supplier-claim-pursuit` also names the input.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Contract facts for a vendor claim | The contract, its terms and the record of the issue (escalation and outcome) | No for a corporate vendor; *Proposed:* for a vendor every product depends on, flagged yes while the contract may name a signatory who is a person (shared vendor contract ownership, open question) | Once the issue has become a claim (capability contracts, guarantee 8 and guarantee 15) |

Events: `mgmt:event/corporate-vendor-management/contract-facts-handed-over`, emitted by `mgmt:operation/corporate-vendor-management/hand-over-contract-facts`; `mgmt:event/shared-vendor-contract-ownership/contract-facts-handed-over`, emitted by `mgmt:operation/shared-vendor-contract-ownership/hand-over-contract-facts`.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as needed from Disputes & claims on this link | The row runs one way | no | – |

No fact about an employee crosses this link.

## Permitted interactions

Kind of interface: an agreed message between two domains of the Management Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Procurement | Hand over the contract facts once an issue is a claim | Decide whether or how the claim is pursued; pass any fact about an employee |
| Disputes & claims | Take the claim over and decide it | Change the vendor contract or the vendor relationship on this link |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Vendor / supplier | Management (draft) | Used for the same parties (corporate vendor management, open question 10) |
| *Proposed.* Claim | none | When a vendor issue becomes a claim is not defined (`mgmt.undecided.vendor-issue-to-claim-handover`, narrowed, raised by `lawsuit-and-claim-intake` and `supplier-claim-pursuit`; mgmt3-044) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The vendor is not one Procurement manages | `mgmt.not-found.vendor-not-managed` | Checks which vendor is meant |
| The shared vendor's contract is not held in Procurement | `mgmt.not-found.shared-vendor-contract-not-held` | Checks which contract is meant |
| A fact about an employee would cross | `mgmt.not-permitted.personal-data-in-vendor-management` | Nothing; it does not cross |

## Links

- Capability contracts on each side: Procurement: [`corporate-vendor-management`](corporate-vendor-management.md), [`shared-vendor-contract-ownership`](shared-vendor-contract-ownership.md). Disputes & claims: [`lawsuit-and-claim-intake`](lawsuit-and-claim-intake.md) (consumer confirmed by `mgmt-risk-compliance`, round 6).
- Specifications: [`../specifications/corporate-vendor-management.feature`](../specifications/corporate-vendor-management.feature) ("Contract facts for a vendor claim go to Disputes & claims"), [`../specifications/shared-vendor-contract-ownership.feature`](../specifications/shared-vendor-contract-ownership.feature).
- Decisions: The Board, C-19; third open register, mgmt3-018, mgmt3-033, mgmt3-039 and mgmt3-044.

## Open questions

1. When a vendor issue, or a finding that a supplier owes the corporation, becomes a claim is not defined (mgmt3-044); it stays a policy point.
2. Whether a shared vendor's contract names a signatory who is a person, and so whether the facts carry personal data.
