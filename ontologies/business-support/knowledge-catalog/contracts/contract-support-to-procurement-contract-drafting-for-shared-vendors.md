---
id: bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/contract-support
  to: mgmt:subdomain/procurement
  carries: Contract drafting for vendors every product depends on
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/contract-support, mgmt:subdomain/procurement]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/capability/contract-drafting, bss:catalog/specification/contract-drafting, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, mgmt:catalog/policy/corporate-buying-sits-in-procurement, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 19)"]
---

# Contract support to Procurement, contract drafting for vendors every product depends on: cross-domain contract

Promises the Management Team's Procurement a draft of the contract with a vendor every product depends on, with the contract and the vendor relationship staying in Procurement.

## Context-map link realized

- Business Support context map, section 4, Management Team: "Contract support | Contract drafting for vendors every product depends on | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map: "Business Support Team | Procurement | Contract drafting for vendors every product depends on | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses the same, and both show it one way.

## Owner

Contract support (Business Support Team, Legal) owns the meaning of the draft that is exposed. Procurement (Management Team) holds the contract and the relationship with the vendor (graph, `bss:capability/contract-drafting` to `mgmt:subdomain/procurement`: "the contract and the relationship with a vendor every product depends on; drafting sits in Legal"). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved draft contract | A draft of the contract with the vendor, not signed, drafted by the third-party expert service and approved by the Contract counsel | Open: yes where a named signatory is a person | Once the Contract counsel has approved the draft, after a request |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The contract request and the deal facts | Which vendor, for what, and the commercial terms Procurement wants | Open, as above | To start. Open: the row is one-way and names no request coming in (open question 1) |

## Permitted interactions

This is a **service** Business Support provides to the Management Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Procurement (Management Team) | Ask for a draft; decide the purchase and its commercial terms; confirm the vendor checks before signature; hold the contract and the relationship | Treat a draft as a signed contract |
| Contract support | Draft, through the third-party expert service, and hand the approved draft over | Choose the vendor, decide the purchase, hold the vendor relationship, or sign |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Draft contract | Business Support | |
| Deal facts | Business Support | |
| Delegated limits | Management | |
| Third-party expert service (legal) | Business Support | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The deal facts are not given | `bss.not-ready.contract-deal-facts-not-given` | Gives the deal facts, then asks again |
| A draft is asked for and none is approved | `bss.not-ready.contract-draft-not-approved` | Waits; asks the Contract counsel |
| A draft is to be treated as signed | `bss.not-permitted.signing-outside-signature-authority` | Takes the final contract to signature under the signature rule |
| *Proposed.* The outside service does not deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | Open |

## Links

- Capability contracts on each side: [`contract-drafting.md`](contract-drafting.md); Management side: [`shared-vendor-contract-ownership.md`](../../../management/knowledge-catalog/contracts/shared-vendor-contract-ownership.md) (not checked for a matching input row).
- Specifications: [`../specifications/contract-drafting.feature`](../specifications/contract-drafting.feature)
- Rules: [`../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md); [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Decisions: Business Support `decisions-steward-survey.md`, Legal 19.

## Open questions

1. How the request and the deal facts reach Contract support: the row runs one way, out.
2. Whether the row also covers Procurement's other corporate purchases (`mgmt:journey/corporate-purchase` uses contract drafting) or only vendors every product depends on, as worded.
3. Who signs a contract Procurement holds, and whether the delegated limits apply to it (Management error vocabulary, `mgmt.undecided.purchase-contract-and-signature`).
4. Whether negotiation support and contract ending for these vendors cross on this link; the row names drafting only.
5. *Closed by Legal 19 (7 December 2026):* Procurement holds and files the one contract for a vendor every product depends on, Governance keeps no copy, and Contract support drafts. A provider counts as shared once it is on Procurement's published list of shared vendors, added when a second team uses it or asks to use it for the same kind of service (The Board, P-16); until then the first team's contract is its own, and its draft goes to that team, not over this link.
