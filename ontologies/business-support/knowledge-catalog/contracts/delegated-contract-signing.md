---
id: bss:catalog/contract/delegated-contract-signing
status: accepted
steward: bss:role/delegated-contract-signatory
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/delegated-contract-signing
graph_nodes: [bss:capability/delegated-contract-signing]
sources: [bss:catalog/capability/delegated-contract-signing, bss:catalog/specification/delegated-contract-signing, bss:catalog/contract/signature-routing, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-013)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-017)", "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-026)", "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)", "ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-028)", bss:catalog/contract/contract-support-to-sales-customer-contracts-signed-contract-within-limit]
---

# Delegated contract signing: capability contract

Promises a team whose final contract the check found within the delegated authority (a purchase within the delegated signature limit, or a customer contract on the standard terms) that a person on Governance's list of signatories, holding a Contract support role, signs it for the corporation and that the team receives the signed result, or the contract back with the reason if no listed signer signs it; and promises everyone that nobody else signs, that no AI agent signs, and that nothing above the limit is signed in Business Support. It sits in Contract support. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The routing result | That the final contract is within the delegated authority (a purchase within the delegated signature limit, or a customer contract on the standard terms) and each result its type requires is on record | Contract support (`bss:capability/signature-routing`) | no | always |
| The final contract | The contract as prepared and negotiated, ready for signature | Contract counsel; the team that asked | Open: yes where the counterparty or a named signatory is a person | always |
| Governance's list of signatories | Who may sign for the corporation | Governance (Management Team's Governance subdomain; `mgmt:capability/signing-authority-register`) | yes: named signatories. Read, not kept | always |
| The signer's decline | That a listed signer declines to sign on the merits, with the reason | The listed signer (`bss:role/delegated-contract-signatory`) | yes: who declined | when a listed signer declines (bss2-026) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The signed contract | The final contract, signed under the delegated authority | The team that asked: Sales & customer contracts for a customer contract, whose register keeps the contract and the fact that it was signed and under which authority (conflict 10; bss2-027) | Open, as the final contract |
| The record of the signing | Who signed, when, under which entry of `mgmt:capability/signing-authority-register` and which limit | Contract support, where it is kept (bss2-027). How long it is kept is set by Records management & retention | yes: who signed |
| The contract passed on | The final contract, passed to another holder of the Contract support signing role on Governance's list, because the first is unavailable | The other listed holder (`bss:role/delegated-contract-signatory`) | Open, as the final contract |
| The contract returned with the reason | The final contract, unsigned, with the reason: a listed signer declined it on the merits, or no listed holder can sign | The team that asked: Sales & customer contracts for a customer contract (bss2-026) | Open, as the final contract |

## Preconditions

1. The check has recorded a result for the contract and found it within the limit (scenario "Signing waits for the result of the check").
2. Each result the contract's type requires before signature is on record (Signature routing, guarantee 8).
3. The person who signs is on Governance's list of signatories and holds a Contract support role (scenario "A person not on the list cannot sign").
4. The contract is not one the check sent to the Management Team (above the limit, not on standard terms, or with no purchase; C-02 A), and not a sale's termination or assignment (scenario "A contract above the limit is not signed in Business Support").

## Guarantees

1. A contract within the limit is signed only by a person holding a Contract support role on Governance's list of signatories (Legal 1; scenario "A contract within the limit is signed by a person on Governance's list").
2. No AI agent signs (human-only mode; scenario "No AI agent signs").
3. Nothing found above the limit is signed in Business Support; it goes to Governance, and the Product Team's own row to Governance for it stays (bss-017; scenario "A contract above the limit is not signed in Business Support").
4. The team that asked receives the signed result; for a customer contract that is Sales & customer contracts (conflict 10; scenario "Sales receives the signed result").
5. The check is not repeated here: the routing result is read, never made (entry, Exceptions; no scenario of its own).
6. If the listed person cannot sign because they are unavailable, the contract passes to another holder of the Contract support signing role on Governance's list (bss2-026; scenario "An unavailable signer's contract passes to another person on the list").
7. If a listed signer declines on the merits, or no listed holder can sign, the contract returns to the team that asked with the reason, and the team may revise it and ask again; a contract within the limit never goes to Governance as above the limit (bss2-026; conflict 10; scenarios "A signer who declines on the merits returns the contract to the team" and "A contract nobody on the list can sign returns to the team").
8. The record of a within-limit signing (who signed, when, under which entry of Governance's signing authority register and which limit) is kept here, in Contract support; it is kept for as long as Records management & retention sets (bss2-027; scenario "The record of the signing is kept in Contract support").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Signing is asked for and no routing result is recorded for the contract | `bss.not-found.no-signature-routing-result` | Nothing is signed (guarantee 1) | Has the check run, then asks again |
| A required result is not on record | `bss.not-ready.required-signature-result-not-on-record` | Nothing is signed (precondition 2) | Has the result put on record, then asks again |
| A person not on Governance's list, or an AI agent, is to sign | `bss.not-permitted.signing-outside-signature-authority` | Nothing is signed (guarantees 1 and 2) | Takes the contract to a person on the list |
| A contract found above the limit is to be signed here | `bss.declined.above-limit-contract-not-signed-in-contract-support` | Nothing is signed here (guarantee 3) | Sends it to Governance through the check |
| A listed signer declines on the merits, or no listed holder can sign | `bss.declined.within-limit-signature-declined` (bss2-026) | Nothing is signed; the contract is returned with the reason and is not sent to Governance (guarantee 7) | Revises the contract and asks again, or decides by its own consensus what to do next |
| *Proposed.* The limit has no value, for a purchase (a customer contract is not measured against it; K-17, C-01 A) | `bss.undecided.delegated-limit-values` | Nothing is signed | Stops and raises the open question |
| *Proposed.* The signed result is to pass to a subdomain no context-map row links to Contract support for it | `bss.undecided.contract-support-handover-message` | Open | Stops and raises the open question |

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantees 1 and 3.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`: guarantee 3.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/delegated-contract-signing` | requires | `bss:capability/signature-routing` | Signing within the limit rests on the check's result (precondition 1) |
| `bss:capability/delegated-contract-signing` | requires | `mgmt:capability/signing-authority-register` | The signer must be on Governance's list (precondition 3) |
| `bss:capability/delegated-contract-signing` | precedes | `pt:capability/customer-contract-register` | Signing before the filing of the signed contract (stages 7 and 8). Order only |

## Links

- Capability entry: [`../capabilities/delegated-contract-signing.md`](../capabilities/delegated-contract-signing.md)
- Specification: [`../specifications/delegated-contract-signing.feature`](../specifications/delegated-contract-signing.feature)
- Rules: [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Cross-domain contracts it relies on: [`contract-support-to-sales-customer-contracts-signed-contract-within-limit.md`](contract-support-to-sales-customer-contracts-signed-contract-within-limit.md) (the signed result, or the contract returned with the reason, to Sales & customer contracts; open register 2, bss2-028).

## Open questions

1. *Which role signs: answered by The Board (R-02, bss3-070, third open register, 10 December 2026):* the Delegated contract signatory. Who is on the list stays Governance's register.
2. *Closed by bss2-026 (10 December 2026):* guarantees 6 and 7.
3. *Closed by bss2-027 (10 December 2026):* the record is kept here (guarantee 8); how long is Records management & retention's to set, and it has not set a period yet.
4. *Closed by bss2-028:* the cross-domain contract is written, on the existing two-way row "Contract support | Sales and vendor contracts for the signature-limit check and signature within the limit ... the signature result back" (Business Support context map) and "Sales & customer contracts | Contracts for the signature-limit check; signature within the limit ..." (Product Team context map). The signed result of a vendor contract for Purchasing & outside services has no cross-domain contract.
5. The limit's form is set (P-31) but not its dollar cap, so nothing can be signed under it today.
