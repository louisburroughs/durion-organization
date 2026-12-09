---
id: bss:catalog/contract/delegated-contract-signing
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/delegated-contract-signing
graph_nodes: [bss:capability/delegated-contract-signing]
sources: [bss:catalog/capability/delegated-contract-signing, bss:catalog/specification/delegated-contract-signing, bss:catalog/contract/signature-routing, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-013)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-017)"]
---

# Delegated contract signing: capability contract

Promises a team whose final contract the check found within the delegated signature limit that a person on Governance's list of signatories, holding a Contract support role, signs it for the corporation and that the team receives the signed result; and promises everyone that nobody else signs, that no AI agent signs, and that nothing above the limit is signed in Business Support. It sits in Contract support. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The routing result | That the final contract is within the delegated signature limit and each result its type requires is on record | Contract support (`bss:capability/signature-routing`) | no | always |
| The final contract | The contract as prepared and negotiated, ready for signature | Contract counsel; the team that asked | Open: yes where the counterparty or a named signatory is a person | always |
| Governance's list of signatories | Who may sign for the corporation | Governance (Management Team; `mgmt:capability/signing-authority-register`) | yes: named signatories. Read, not kept | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The signed contract | The final contract, signed under the delegated authority | The team that asked: Sales & customer contracts for a customer contract (conflict 10) | Open, as the final contract |
| The record of the signing | That the contract was signed within the limit, and when | Contract support. Open: whether and how long it is kept | no (who signed is read from the list, not kept here) |

## Preconditions

1. The check has recorded a result for the contract and found it within the limit (scenario "Signing waits for the result of the check").
2. Each result the contract's type requires before signature is on record (Signature routing, guarantee 8).
3. The person who signs is on Governance's list of signatories and holds a Contract support role (scenario "A person not on the list cannot sign").
4. The contract is not one found above the limit, and not a sale's termination or assignment (scenario "A contract above the limit is not signed in Business Support").

## Guarantees

1. A contract within the limit is signed only by a person holding a Contract support role on Governance's list of signatories (Legal 1; scenario "A contract within the limit is signed by a person on Governance's list").
2. No AI agent signs (human-only mode; scenario "No AI agent signs").
3. Nothing found above the limit is signed in Business Support; it goes to Governance, and the Product Team's own row to Governance for it stays (bss-017; scenario "A contract above the limit is not signed in Business Support").
4. The team that asked receives the signed result; for a customer contract that is Sales & customer contracts (conflict 10; scenario "Sales receives the signed result").
5. The check is not repeated here: the routing result is read, never made (entry, Exceptions; no scenario of its own).

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Signing is asked for and no routing result is recorded for the contract | `bss.not-found.no-signature-routing-result` | Nothing is signed (guarantee 1) | Has the check run, then asks again |
| A required result is not on record | `bss.not-ready.required-signature-result-not-on-record` | Nothing is signed (precondition 2) | Has the result put on record, then asks again |
| A person not on Governance's list, or an AI agent, is to sign | `bss.not-permitted.signing-outside-signature-authority` | Nothing is signed (guarantees 1 and 2) | Takes the contract to a person on the list |
| A contract found above the limit is to be signed here | `bss.declined.above-limit-contract-not-signed-in-contract-support` (*new*) | Nothing is signed here (guarantee 3) | Sends it to Governance through the check |
| The limit has no value | `bss.undecided.delegated-limit-values` | Nothing is signed | Stops and raises the open question |
| The signed result is to pass to a subdomain no context-map row links to Contract support for it | `bss.undecided.contract-support-handover-message` | Open | Stops and raises the open question |

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantees 1 and 3.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`: guarantee 3.

## Related capabilities

Edges the graph does not yet hold (listed in `apply/bss-legal.md`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/delegated-contract-signing` | requires | `bss:capability/signature-routing` | Signing within the limit rests on the check's result (precondition 1) |
| `bss:capability/delegated-contract-signing` | requires | `mgmt:capability/signing-authority-register` | The signer must be on Governance's list (precondition 3) |
| `bss:capability/delegated-contract-signing` | precedes | `pt:capability/customer-contract-register` | Signing before the filing of the signed contract (stages 7 and 8). Order only |

## Links

- Capability entry: [`../capabilities/delegated-contract-signing.md`](../capabilities/delegated-contract-signing.md)
- Specification: [`../specifications/delegated-contract-signing.feature`](../specifications/delegated-contract-signing.feature)
- Rules: [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Cross-domain contracts it relies on: none written. No cross-domain contract carries the signed result to Sales & customer contracts.

## Open questions

1. Which role signs (bss-014, parked).
2. What follows if the person on the list does not sign.
3. Whether the record of the signing is kept here and for how long.
4. Whether a cross-domain contract is needed for the signed result to Sales & customer contracts (no row is named in the notes for it).
5. The limit has no value, so nothing can be signed under it today.
