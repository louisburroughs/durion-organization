---
id: bss:catalog/contract/contract-support-to-sales-customer-contracts-signed-contract-within-limit
status: accepted
steward: bss:role/delegated-contract-signatory
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/contract-support
  to: pt:subdomain/sales-customer-contracts
  carries: signature within the limit, and the signature result back
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/contract-support, pt:subdomain/sales-customer-contracts]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, bss:catalog/capability/delegated-contract-signing, bss:catalog/contract/delegated-contract-signing, bss:catalog/specification/delegated-contract-signing, bss:catalog/contract/signature-routing, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-013)", "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-026)", "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)", "ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-028)"]
---

# Contract support to Sales & customer contracts, signed contract within the limit: cross-domain contract

Promises a Product Team whose customer contract the check found within the delegated authority (its own approval on record and on the standard terms; K-17, C-01 A) that it receives the contract signed under the delegated authority, or the contract back unsigned with the reason, and never a contract sent to Governance as above the limit on a signer's refusal. It states no law. The grouping is *Proposed*; the facts come from the cited decisions.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Contract support | Sales and vendor contracts for the signature-limit check and signature within the limit; ... the signature result back | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Sales & customer contracts | Contracts for the signature-limit check; signature within the limit, or routing above it to the Management Team | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

This contract covers only the part of the row after the check: the within-limit signing and its result back (conflict 10: Sales receives the signed result). The check itself is [Signature routing](signature-routing.md); a contract above the limit goes to Governance by [`contract-support-to-governance-contracts-above-delegated-limits.md`](contract-support-to-governance-contracts-above-delegated-limits.md). The Product Team map does not word "the signature result back"; the cartographer may wish to align it.

## Owner

Contract support (Business Support Team, Legal) owns the meaning of the signed result, the return with the reason, and the record of the signing (`bss:capability/delegated-contract-signing`). Sales & customer contracts (Product Team) is its customer and owns the deal and its register of signed customer contracts (`pt:capability/customer-contract-register`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The signed contract | The final contract, signed for the corporation under the delegated authority by the Delegated contract signatory, a Contract support role on Governance's list (R-02) | Open: yes where the counterparty or a named signatory is a person | Once the signing is recorded |
| The fact of the signing and its authority | That the contract was signed within the limit, and under which entry of Governance's signing authority register, for the team's register to keep with the contract (bss2-027) | yes: who signed | With the signed contract |
| The contract returned with the reason | The final contract, unsigned, with the reason: a listed signer declined it on the merits, or no listed holder can sign (bss2-026) | Open, as the final contract | When a decline is recorded |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The final contract, with the check's result on record | The customer contract the check found on the published standard terms, with the team's own approval on record (K-17; fourth open register C-01, P-41) | Open, as above | To start; no routing result, no signing |

## Permitted interactions

This is a **service the team requests**. It is never a routine approval gate (context-map design rules): the signature is the corporation's act under delegated authority, which the signature rule requires.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Sales & customer contracts (Product Team) | Receive the signed contract and keep it, with the fact that it was signed and under which authority, in its register; revise a returned contract and ask again; decide by its own consensus what to do next | Treat a returned contract as signed; send a returned within-limit contract to Governance as above the limit |
| Contract support | Sign within the limit through a holder on Governance's list; pass the contract to another listed holder when the first is unavailable; return it with the reason; keep the record of the signing | Sign above the limit; send a within-limit contract to Governance on a decline; decide the deal or its terms |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Delegated limits | Management | |
| Governance's list of signatories | Management | `mgmt:capability/signing-authority-register`; not checked against a glossary term in this run |
| Signed contract within the limit | Business Support | Proposed in this run; not in a glossary yet |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Signing is asked for and no routing result is recorded | `bss.not-found.no-signature-routing-result` | Has the check run, then asks again |
| A required result is not on record | `bss.not-ready.required-signature-result-not-on-record` | Has the result put on record, then asks again |
| A listed signer declines on the merits, or no listed holder can sign | `bss.declined.within-limit-signature-declined` (bss2-026) | Revises the contract and asks again, or decides by its own consensus what to do next |

## Links

- Capability contracts on each side: [`delegated-contract-signing.md`](delegated-contract-signing.md); Product Team side: `pt:catalog/contract/customer-contract-register` (its Inputs name the signed contract).
- Specification: [`../specifications/delegated-contract-signing.feature`](../specifications/delegated-contract-signing.feature)
- Rules: [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Decisions: conflict 10 (Sales receives the signed result); open register 2, bss2-026 and bss2-027 (Business Support `decisions-steward-survey.md`, "The second open register").

## Open questions

1. The Product Team map's row does not name "the signature result back"; whether to align its wording is the cartographer's (no new row is implied).
2. A vendor contract signed within the limit for Purchasing & outside services travels on its own row (Product Team map, "Purchasing & outside services ... signature within the limit, and the signature result back"); no cross-domain contract is written for it.
3. How long the record of the signing is kept is set by Records management & retention, which has not set a period.
4. *Which role signs: answered by The Board (R-02, bss3-070, third open register):* the Delegated contract signatory. Who is on the list is Governance's register.
