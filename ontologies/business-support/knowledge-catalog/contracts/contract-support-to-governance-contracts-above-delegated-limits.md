---
id: bss:catalog/contract/contract-support-to-governance-contracts-above-delegated-limits
status: accepted
steward: bss:role/delegated-contract-signatory
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/contract-support
  to: mgmt:subdomain/governance
  carries: contracts above delegated limits
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/contract-support, mgmt:subdomain/governance]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/capability/signature-routing, bss:catalog/specification/signature-routing, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance, mgmt:catalog/contract/above-limit-contract-signature]
---

# Contract support to Governance, contracts above delegated limits: cross-domain contract

Promises the Management Team's Governance that a contract Business Support sends for signature is a final contract found above the published delegated signature limit, and that sending it binds nobody.

## Context-map link realized

- Business Support context map, section 4, Management Team: "Contract support | contracts above delegated limits | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map: "Business Support Team | Governance | Contracts above delegated limits, and a sale's terminations and assignments, for signature | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses differently: the Management map adds "for signature" and a sale's terminations and assignments. The front matter copies the Business Support row; the difference is listed under Open questions and no wording is chosen here. Both maps show the link one way.

## Owner

Contract support (Business Support Team, Legal) owns the meaning of what is exposed: the prepared contract and the fact that it exceeds the limit. Governance (Management Team) owns the signature decision and the list of who may sign; its side is in its own contract ([Above-limit contract signature](../../../management/knowledge-catalog/contracts/above-limit-contract-signature.md), whose open question 1 leaves this contract to the side that owns what is exposed). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| *Proposed.* The contract for signature | The final contract, as prepared and negotiated | Open: yes where the counterparty or a named signatory is a person | Once signature routing has found it above the limit |
| *Proposed.* That the contract exceeds the delegated signature limit | A fact about the contract and the published limit | no | With the contract |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* The signature decision | That the contract was signed for the corporation, or returned with reasons | yes: who signed; held in Governance | After the decision. Open: both rows run one way, into the Management Team, and name nothing coming back (open question 2) |
| The delegated signature limit | The limit Governance sets | no | Before any contract can be tested. It reaches Business Support on another row ("limits: outside buying, signature, pricing", into Service catalog & service levels). Its form is set (P-31); the dollar cap waits for the first operating budget |

## Permitted interactions

This is a **hand-over for a reserved decision**: signing contracts above delegated limits is reserved to the Management Team (Management domain map, Governance; `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`, point 2). It is not a routine approval gate on a team's deal: within the limit nothing crosses.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Contract support | Send a final contract found above the limit, with that fact; learn the outcome and tell the team that asked | Send a contract found within the limit; sign for the corporation; treat the sending as a signature |
| Governance (Management Team) | Have the contract reviewed; sign it by a person on the list of who may sign, or return it with reasons | Treat the routing result as a decision to sign |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Delegated signature limit | Management | No value is defined |
| Delegated limits | Management | |
| Authorized signatory | Management | |
| Final contract | Business Support | |
| Routing result | Business Support | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The limit has no value, so no contract can be found above it | `bss.undecided.delegated-limit-values` | Stops and raises the open question |
| A contract within the limit is put forward for the Management Team's signature | `bss.declined.within-limit-contract-not-sent-for-management-signature` (Governance answers the same case with `mgmt.declined.contract-within-delegated-limit`) | The team has it signed under the delegated authority |
| No final contract has been prepared | `bss.not-ready.contract-not-ready-for-signature-routing` (Governance: `mgmt.not-ready.contract-not-passed-on-for-signature`) | Waits for the contract to be prepared and routed |
| The sending is to be treated as a signature | `bss.not-permitted.signing-outside-signature-authority` | Takes the contract to a listed signatory |

## Links

- Capability contracts on each side: [`signature-routing.md`](signature-routing.md); Management side: [`above-limit-contract-signature.md`](../../../management/knowledge-catalog/contracts/above-limit-contract-signature.md).
- Specifications: [`../specifications/signature-routing.feature`](../specifications/signature-routing.feature)
- Rules: [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md); [`../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md`](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md)
- Decisions: Business Support domain map, Scope decisions, "Contract signature"; Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?"

## Open questions

1. The two maps word the row differently ("contracts above delegated limits"; "Contracts above delegated limits, and a sale's terminations and assignments, for signature"). Governance consents to the Business Support wording for this contract's scope (both say the same of contracts above limits); the sale half of the Management row is a separate message.
2. Both rows run one way. The signed contract or the return with reasons comes back by the Management contract's outputs, with no row naming it.
3. *Closed by bss-017 (9 December 2026):* the Product Team's row from Sales & customer contracts to Governance for a customer contract with any term outside the published standard terms, whatever its value, stays (C-01 A, K-17).
4. Whether a review of technical commitments, or risk or trade-compliance input, is asked of Contract support before signature (Management contract, `mgmt.undecided.above-limit-review-criteria`).
5. Whether the transaction contracts of a sale or spin-off cross on this link; the Management contract uses its own capability for them. Open: the Management row carries a sale's terminations and assignments for signature, not the transaction contracts, which are signed under Product sale and spin-off (Strategy & Governance 9).
