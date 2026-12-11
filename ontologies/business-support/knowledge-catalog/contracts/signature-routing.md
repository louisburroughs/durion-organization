---
id: bss:catalog/contract/signature-routing
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/signature-routing
graph_nodes: [bss:capability/signature-routing]
sources: [bss:catalog/capability/signature-routing, bss:catalog/specification/signature-routing, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance, mgmt:catalog/contract/above-limit-contract-signature, bss:catalog/contract/contract-support-to-governance-contracts-above-delegated-limits, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 2)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 7)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 12)", "ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 12)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-013)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-017)", "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-007)"]
---

# Signature routing: capability contract

Promises a team whose final contract is ready for signature a plain answer to one question, whether the contract is within the published delegated signature limit or above it, and promises that a contract above the limit is sent to the Management Team for signature. Promises everyone that the check judges nothing else and binds nobody. It sits in Contract support. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The final contract | The contract as prepared and negotiated, ready for signature | Contract counsel (graph, "Preparation of the final contract for signature"); the team that asked | Open: yes where the counterparty or a named signatory is a person (entry, open question 9) | always |
| The contract's value and type | The facts the limit is compared with. For a customer contract the value is the total over the committed term after discounts, and terms outside the published standard terms (liability, indemnity, extra credits, termination rights) send it higher whatever its value (P-62, third open register). Within the delegated limit means within the outside-buying limit, 12 months or less, on standard terms (P-31) | Open: who states them (entry, open question 3) | no | always |
| The delegated signature limit | The limit as published in the service catalog | Service catalog & service levels (`bss:capability/delegated-limits-publication`); set in Governance (Management Team) | no | always. Open: it has no value |
| The required results on record | For each result the contract's type requires (legal obligations; Business Support's security and privacy policies; vendor security for a vendor; sanctions screening as Compliance's programme sets; trade advice where Contract support saw a trade question): that it is on record | The capabilities that produce them; the result itself is not judged here (Legal 2) | no | always. For a team's own vendor contract within its limits, the list is set (P-11, guarantee 14). Open: the list for other contract types |
| Governance's list of signatories | Who may sign for the corporation | Governance (Management Team; `mgmt:capability/signing-authority-register`) | yes: named signatories. Read, not kept | for a contract within the limit (Legal 1) |
| The signature decision | That the contract was signed for the corporation, or returned with reasons | Governance (Management Team; [Above-limit contract signature](../../../management/knowledge-catalog/contracts/above-limit-contract-signature.md), outputs) | yes: who signed. Held in Governance | for a contract that was sent on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The routing result | Whether the contract is within the delegated signature limit or above it | The team that asked; the Contract counsel | no |
| The contract for signature | The final contract, with the fact that it exceeds the delegated signature limit | Governance (Management Team); context-map row "contracts above delegated limits" | Open, as the final contract |
| The record of the routing | The result, and that the contract was or was not sent on | Contract support. Open: whether and how long it is kept (entry, open question 8) | no |
| The signature outcome | Signed, or returned with reasons | The team that asked; for a Product Team's vendor contract, Outside service contracting (`pt:capability/outside-service-contracting`, Purchasing & outside services; Finance 12) | no (who signed stays in Governance) |

## Preconditions

1. A final contract has been prepared for signature, and its value and type are stated (entry, "Starts when"; scenarios, Given "a final contract has been prepared for signature").
2. The delegated signature limit has been set by the Management Team and published in the service catalog (`bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`, point 4; `bss:capability/delegated-limits-publication`; specification, Background). Open: the limit has no value.
3. For sending a contract on: the check found it above the limit (scenario "A contract above the delegated signature limit goes to the Management Team for signature").
4. Each result the contract's type requires before signature is on record (Legal 2; scenario "The check confirms that each required result is on record and does not judge it"). Open: the list per contract type.
5. The contract is not a termination or an assignment for a product's sale; those go straight to Management Team signature (Legal 1; scenario "A sale's terminations and assignments go straight to Management Team signature").

## Guarantees

1. A contract found above the delegated signature limit is sent to the Management Team for signature, and the team that asked is told (scenario "A contract above the delegated signature limit goes to the Management Team for signature").
2. A contract found within the limit is not sent to the Management Team, and the team that asked is told that it is signed under the delegated authority, by a person holding a Contract support role on Governance's list of signatories (Legal 1; scenarios "A contract within the delegated signature limit is not sent to the Management Team" and "Within the limit a Contract support role on Governance's list of signatories signs").
3. The result says only whether the contract is within the limit or above it. The check gives no legal advice and decides nothing about the deal (scenario "The check compares the contract with the published limit and judges nothing else").
4. The check and the sending sign nothing and bind nobody (scenario "The check and the sending bind nobody").
5. No limit is assumed: where no value is published for the limit, no result is given (entry, "How it is done"; no scenario, because the case is undecided).
6. What comes back from Governance for a contract that was sent on, signed or returned with reasons, is recorded and made known to the team that asked (entry, "Ends when"; rests on the Management contract's guarantee 1; no scenario of its own).
7. There is one check against the delegated signature limit: Sales & customer contracts and Purchasing & outside services call this one and keep none of their own (Legal 1; scenario "A Product Team's contract is checked by the one check in Contract support").
8. A contract with a required result missing is neither signed nor sent on, and the team that asked is told which result is missing; the check never judges a result (Legal 2; scenario "A contract with a required result missing is not routed for signature").
9. Sending a contract above the limit to Management Team signature is routing, not an approval: the check reads the one limit Governance sets and Service catalog & service levels publishes, and approves or refuses no contract (Service Management 7; scenario "Routing above the limit is not an approval").
10. For a Product Team's vendor contract, the signature outcome, signed or returned with reasons, goes to Outside service contracting in Purchasing & outside services (Finance 12; scenario "A vendor contract's signature outcome returns to Outside service contracting").
11. For the Management Team's own purchases the vendor security, privacy and sanctions checks run during vendor assessment and are conditions of signature, so their results are on record before routing (guarantee 8); a failed check or an unsigned contract returns the purchase to selection, which this capability does not do (Shared Operations 6, Management Team; no scenario of its own). For a vendor contract, supplier risk is among the results Procurement records, and the check confirms only that it is on record, never judging it (conflict 12; scenario "Supplier risk is checked only for being on record"). The condition covers the corporation's own purchases and the vendors every product depends on, and Procurement (`mgmt:capability/supplier-risk-and-exit-planning`) produces the result. A Product Team's own vendor contract within the team's limits needs no Procurement result: the check confirms only that the results that apply to that route are on record, neither asks for a supplier risk result nor stops for the lack of one, and does not judge a result the team made and keeps itself (open point 2; scenario "A Product Team's own vendor contract within its limits needs no Procurement supplier risk result").
12. A contract signed within the limit is signed by a Contract support role on Governance's list, and Sales & customer contracts receives the signed result (conflict 10; scenario "Sales receives the signed result of a contract signed within the limit"). The signing and the hand-over of the signed result are the work of the separate capability `bss:capability/delegated-contract-signing`, which requires this capability's result; this capability only routes and signs nothing (bss-013, 9 December 2026).
13. No contract above the limit is signed in Business Support: it goes to Governance, and the Product Team's own row to Governance for such a contract stays (bss-017, 9 December 2026).
14. For a team's own vendor contract within its limits, the check confirms that four results are on record, and judges none: Compliance's screening of the vendor, always; the vendor security check, where the vendor will receive personal or restricted data; the privacy check, where the contract involves personal data; and any legal obligation the obligations register lists for that kind of contract. Trade advice is checked only where Contract support raised a trade question; no supplier-risk result is asked for (The Board, P-11, bss3-058, third open register, 10 December 2026; draft; marked "needs evidence"; scenario "A team's own vendor contract within its limits needs four results on record").
15. A contract is within the delegated signature limit only if it is within the outside-buying limit (one purchase up to 10% of the team's approved yearly budget), runs 12 months or less and is on standard terms; for a customer contract the value compared is the total over the committed term after discounts, and non-standard terms send it higher whatever its value (The Board, P-31 and P-62, third open register; draft). The upper dollar cap is set by the Management Team at the first operating budget; until a figure can be computed, guarantee 5 applies. Applies to purchases only (The Board, K-17, 10 December 2026): a customer contract follows Sales & customer contracts' own approval, not this limit. How that fits the one check kept here (Legal 1) and the way P-62 measures a customer contract is not yet reconciled.

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The contract cannot be tested because the delegated signature limit has no value | `bss.undecided.delegated-limit-values` | No result is given and nothing is assumed about the limit (guarantee 5) | Stops and raises the open question |
| No final contract has been prepared, or its value and type are not stated | `bss.not-ready.contract-not-ready-for-signature-routing` (*new*) | Nothing is checked or sent on. *Proposed shape:* no scenario covers it | Has the final contract prepared and its value and type stated, then asks again |
| A contract found within the limit is to be sent to the Management Team | `bss.declined.within-limit-contract-not-sent-for-management-signature` (*new*) | Nothing is sent on (guarantee 2). The Management Team's own contract answers the same case with `mgmt.declined.contract-within-delegated-limit` | Has it signed under the delegated authority |
| A contract found within the limit is to be signed by a person not on Governance's list of signatories, or not holding a Contract support role | `bss.not-permitted.signing-outside-signature-authority` | Nothing is signed (guarantee 2; Legal 1) | Takes the contract to a Contract support role holder on the list |
| A result the contract's type requires is not on record | `bss.not-ready.required-signature-result-not-on-record` | Nothing is signed or sent on (guarantee 8) | Has the required result put on record, then asks again |
| The contract is a renewal, an amendment, a notice, a termination or an assignment, and no source says whether the same limits apply | `bss.undecided.signature-limit-for-contract-change-or-ending` (*new*) | Nothing is assumed | Stops and raises the open question (entry, open question 4) |
| The result of the check is to be treated as a signature, or this capability is asked to bind the corporation | `bss.not-permitted.signing-outside-signature-authority` | Nobody is bound (guarantee 4) | Takes the contract to a person who may sign it |
| A routing result is asked for and none is recorded for the contract | `bss.not-found.no-signature-routing-result` (*new*) | Nothing is returned | Checks whether the contract was put forward for routing |
| The contract comes from, or the result is to pass to, a subdomain no context-map row links to Contract support for it | `bss.undecided.contract-support-handover-message` | Open | Stops and raises the open question (open question 3) |

What follows in Governance (who signs, a return with reasons, a withdrawn counterparty) is the Management contract's and carries its codes.

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: precondition 2 (point 4), guarantees 1 and 2 (points 2 and 3), guarantee 4 (point 1) and the not-permitted error.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`: guarantee 1 (point 2) and the destination of the contract.
- Context map, design principles ("Product Teams are customers"; "Enable, don't gate"): guarantee 3. Not a catalog rule.
- Guarantee 5 rests on the graph's mode reason ("once the limits are defined"), not on a catalog rule.

## Related capabilities

Edges to capabilities of `bss:journey/contract-request-to-signature`, and the Product Team's two callers of the one check.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/signature-routing` | requires | `bss:capability/delegated-limits-publication` | Precondition 2 holds only because the limit has been published in the service catalog |
| `bss:capability/contract-negotiation-support` | precedes | `bss:capability/signature-routing` | Stage 5, "Negotiation of terms with the counterparty", before stage 6. Order only: a contract may reach routing with no negotiation support |
| `bss:capability/signature-routing` | triggers | `mgmt:capability/above-limit-contract-signature` | A contract found above the limit is sent to the Management Team for signature (guarantee 1). The Management contract reports no `requires` the other way, because a contract also reaches it from a Product Team |
| `bss:capability/signature-routing` | precedes | `pt:capability/customer-contract-register` | Stages 6 and 7 before stage 8, "Filing of the signed contract". Order only |
| `bss:capability/signature-routing` | precedes | `pt:capability/team-vendor-management` | As above |
| `bss:capability/signature-routing` | precedes | `mgmt:capability/shared-vendor-contract-ownership` | As above |
| `bss:capability/signature-routing` | precedes | `mgmt:capability/corporate-records-keeping` | As above |
| `bss:capability/delegated-contract-signing` | requires | `bss:capability/signature-routing` | A contract is signed within the limit only on the result of the check (bss-013) |
| `pt:capability/contract-signature-routing` | requires | `bss:capability/signature-routing` | The Product Team's routing calls the one check and has none of its own (Legal 1; conflict 10) |
| `pt:capability/outside-service-contracting` | requires | `bss:capability/signature-routing` | As above, for a team's vendor contract (conflict 10) |

After bss-013, the requirement on `mgmt:capability/signing-authority-register` (the signer within the limit must be on Governance's list) sits with `bss:capability/delegated-contract-signing`, which `requires` both this capability and the register; this capability keeps no edge to the register. The older `pt:capability/contract-signature-routing` `parallel_with` this capability (stage 6, "which does what for a customer contract is open") is superseded by the `requires` edge of conflict 10 and is removed from the Product Team graph (open register 2, pt2-007, 10 December 2026; listed in `open-register-2/apply/bss-legal.md`).

## Links

- Capability entry: [`../capabilities/signature-routing.md`](../capabilities/signature-routing.md)
- Specification: [`../specifications/signature-routing.feature`](../specifications/signature-routing.feature)
- Rules: [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md); [`../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md`](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md)
- Decisions: Business Support domain map, Scope decisions, "Contract signature"; Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?"
- Cross-domain contracts it relies on: [`contract-support-to-governance-contracts-above-delegated-limits.md`](contract-support-to-governance-contracts-above-delegated-limits.md) (written with this contract). Not written: the published limit reaching Contract support from Service catalog & service levels (both in Business Support; no context-map row in section 1).

## Open questions

1. *Closed by Legal 1 and bss-013:* within the limits a Contract support role on Governance's list of signatories signs, in the separate human-only capability `bss:capability/delegated-contract-signing`; no operation of this capability signs (it is deterministic).
2. *Closed by Legal 1 and bss-017:* one check, here; the Product Team's routing calls it. The Product Team's own Governance row for a contract above the limit stays.
3. Requests arrive from subdomains with no row to Contract support for them: the Product Team's Purchasing & outside services, the Management Team's Procurement (its row names drafting only), other Business Support domains (People Enablement, Marketing & Analytics Enablement) and the Technical Team.
4. *Narrowed (third open register, P-31 and P-62):* the limit's form and how a customer contract's value is measured are set (guarantee 15); the dollar cap waits for the first operating budget, and how a vendor or partner contract's value is measured is not stated (entry, open question 3).
5. Whether renewals, amendments and endings follow the same limits (entry, open question 4).
6. No context-map row in section 1 carries the published limit from Service catalog & service levels to Contract support; the `requires` edge rests on the graph's `relates_to` edge and the policy.
7. Guarantees 5 and 6 have no scenario; guarantee 6 rests on another team's contract.
8. Personal data in a final contract, and whether the routing record is kept (entry, open questions 8 and 9).
9. *Partly closed (P-11, third open register):* for a team's own vendor contract within its limits, four results (guarantee 14). Still open: the list for customer, partner and other contract types (Legal 2 names the kinds, not the list per type).
10. Whether a supplier-risk check is a condition of signature: Shared Operations 6 (Management Team) says it is, Legal 2 lists only legal obligations, Business Support's security and privacy policies, vendor security, sanctions screening and trade advice. *Closed by conflict 12 and open point 2 (9 December 2026):* it is one more required result for the corporation's own purchases and the vendors every product depends on, checked only for being on record; Procurement produces it. It is not required for a Product Team's own vendor contract within the team's limits.
