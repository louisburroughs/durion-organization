---
id: bss:catalog/contract/contract-ending-and-transfer-support
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/contract-ending-and-transfer-support
graph_nodes: [bss:capability/contract-ending-and-transfer-support]
sources: [bss:catalog/capability/contract-ending-and-transfer-support, bss:catalog/specification/contract-ending-and-transfer-support, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, mgmt:catalog/policy/product-level-and-company-level-moves, mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team, mgmt:catalog/contract/product-sale-and-spin-off, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 11)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 12)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-037)", "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-051)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 12)", "ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-045)"]
---

# Contract ending and transfer support: capability contract

Promises the Product Team and the Management Team that, for any contract ending they ask support for (a product's retirement, sale or spin-off, a single team vendor's exit, or another ending; Legal 11), every customer and vendor contract listed as affected has a prepared notice, termination or assignment, prepared by the third-party expert service and handed over only after the Contract counsel has approved it; and promises them that preparing a document gives no notice, ends or transfers no contract and signs nothing. It sits in Contract support. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The portfolio decision | That a product is to be retired, sold or spun off, and which | Product portfolio management (Management Team), Portfolio steward. Open: no context-map row carries it (open question 1) | no | for a product's ending |
| The request for an ending | That a team, or the Management Team, has decided to end a contract and asks support for it (for example a team vendor's exit, Legal 11; a customer non-renewal where the contract requires a written notice, Legal 9) | The team that decided: Purchasing & outside services or Sales & customer contracts (Product Team), or the Management Team. Open: no row | Open, as below | for an ending that is not a product's |
| The affected customer contracts | Which signed customer contracts the decision affects | Sales & customer contracts (Product Team; graph: "the register of signed customer contracts affected"). Open: no row | Open: yes where a customer is a person or a contact is named (entry, open question 6) | when customer contracts are affected |
| The affected vendor contracts | Which of the team's vendor contracts the decision affects | Purchasing & outside services (Product Team; graph). Open: no row | Open, as above | when vendor contracts are affected |
| *Proposed.* The terms of the transfer | For a sale or spin-off: which contracts pass, and to whom | Product portfolio management. Open: how a buyer or spin-off entity is identified (entry, open question 5) | Open | for a sale or spin-off |
| The outside service's prepared documents | The analysis of notice, termination and assignment terms, and the notice, termination or assignment prepared for each contract | External party: the third-party expert service | Open, as above | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The instruction to the outside service | The affected contracts and what is to happen to each | External party: the third-party expert service | Open (entry, open question 6) |
| The prepared notices, terminations and assignments | One prepared document for each affected contract, not signed and not carried out | Product succession & continuity (Product Team) or the Management Team, whichever carries it out; terminations and assignments first to signature routing (`bss:capability/signature-routing`), except a sale's, which go straight to Management Team signature (Legal 1). Open: no row for the hand-over to either team | Open, as above |
| The need for an IP assignment | That the sale or spin-off needs the product's intellectual property to pass | Intellectual property support (inside Legal) | no |
| What a vendor contract obliges on data return | What the ending vendor contract requires the vendor to return or give up of Durion's data | `pt:capability/vendor-data-recovery` in Product Team DevOps (Legal 11; open register, bss-037). The row from Contract ending and transfer support to Product Team DevOps carries it | Open |
| The record of the Contract counsel's approval | That the Contract counsel approved each document before it was handed over | Contract support | no |

## Preconditions

1. For a product's ending, the Management Team has decided to retire, sell or spin off the product (journey trigger; scenario "Every affected contract has a prepared notice, termination or assignment"); for any other ending, a team or the Management Team has decided to end the contract and asked for support (Legal 11; scenario "A single team vendor's exit is supported"). Open: whether, for a sale, preparation may start before the transaction is approved and signed (entry, open question 2).
2. The customer and vendor contracts the decision affects have been listed by the team that holds them (journey stage 2; same scenario).
3. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.
4. Before a prepared document is handed over: the Contract counsel has approved it (scenario "A prepared document is handed over only after the Contract counsel has approved it").

## Guarantees

1. Every contract listed as affected has a prepared notice, termination or assignment, ready for the Product Team or the Management Team to carry out (scenario "Every affected contract has a prepared notice, termination or assignment").
2. Each document is the one the third-party expert service prepared, and none is handed over until the Contract counsel has approved it (scenario "A prepared document is handed over only after the Contract counsel has approved it").
3. Preparing carries nothing out: no customer or vendor is given notice, and no contract ends or passes to anyone else by it (scenario "Preparing a notice ends no contract").
4. Nothing is signed here: a prepared termination or assignment goes to Signature routing and is routed as the contract it ends or transfers was routed (bss5-045), except a sale's terminations and assignments, which go straight to Management Team signature (Legal 1; scenarios "A prepared termination or assignment is not signed here" and "A sale's terminations and assignments go straight to Management Team signature").
5. The product's intellectual property is never passed by an assignment of a contract: the need is handed to Intellectual property support, and the assignment is approved by the Management Team (scenario "The product's intellectual property does not pass by an assignment of a contract").
6. *Proposed.* It promises nothing about contracts that were not listed as affected, and nothing about whether a contract can be ended or assigned in law (entry, Exceptions and Evidence; no scenario).
7. For a vendor contract that ends, what it obliges on the return of Durion's data is passed to the capability that recovers the data (Legal 11; scenario "A single team vendor's exit is supported").
8. For a customer non-renewal, a notice is prepared only where the contract requires a written one; otherwise nothing is prepared here and the non-renewal goes from Sales & customer contracts' register to off-boarding (Legal 9; scenario "A customer non-renewal needs a prepared notice only where the contract requires one").
9. A prepared notice reaches the Product Team's Product retirement execution only after the Contract counsel approved it and it was signed; the retirement ends a contract only on such a notice, and nothing here ends one (Product Evolution 12; scenario "A retirement ends a contract only on a prepared, approved and signed notice").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Preparation is asked for a product and no decision to retire, sell or spin it off has been received | `bss.not-ready.portfolio-decision-not-received` | Nothing is prepared as a product's ending or transfer | Takes the matter to the Management Team's decision in Product portfolio management |
| The affected contracts have not been listed | `bss.not-ready.affected-contracts-not-listed` | Nothing is handed to the outside service; no contract is assumed affected | The team that holds the contracts lists them, then asks again |
| A prepared document is asked for and the Contract counsel has approved none | `bss.not-ready.contract-ending-document-not-approved` | Nothing has been handed over (guarantee 2) | Waits; asks the Contract counsel |
| *Proposed.* The Contract counsel does not accept what was prepared | `bss.declined.contract-ending-document-not-accepted` | The document does not stand and is not handed over. Open: what happens next | The Contract counsel has it prepared again or goes back to the service |
| This capability is asked to give a notice, end a contract or transfer one | `bss.not-permitted.contract-ending-carried-out-elsewhere` | No notice is given and no contract ends or passes by it (guarantee 3) | The Product Team or the Management Team carries it out |
| A prepared document is to be treated as signed, or this capability is asked to sign | `bss.not-permitted.signing-outside-signature-authority` | Nothing is signed (guarantee 4) | Takes it to Signature routing, or for a sale to Management Team signature |
| *Proposed.* The delegated signature limit is needed and has no value | `bss.undecided.delegated-limit-values` | Open | Stops and raises the open question |
| *Proposed.* The outside service does not deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | Nothing is handed over, and no document is written in its place (guarantee 2). Open: what happens next | Open (entry, open question 10) |
| *Proposed.* The decision, the list of affected contracts or the prepared documents are to cross to or from another domain and no agreed message carries them | `bss.undecided.contract-support-handover-message` | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The sale is abandoned after documents were prepared | `mgmt.withdrawn.product-sale-abandoned` | Nothing prepared has been carried out by this capability (guarantee 3). Open: what else follows | Open (entry, Exceptions) |
| *Proposed.* The instruction would carry a person's identity to the outside service | `bss.undecided.personal-data-to-legal-expert-service` | Nothing that identifies a person is handed over on an assumption | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 3, guarantee 2 and the provider-unavailable error.
- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantee 4 and the signing error.
- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team` and `mgmt:catalog/policy/product-level-and-company-level-moves`: precondition 1.
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: guarantee 5.
- No external constraint is enforced: no law on ending or assigning contracts is in the RAG.

## Related capabilities

Edges to capabilities of `mgmt:journey/product-sale-or-spin-off`, and the edge from `pt:capability/vendor-data-recovery` (second confirmation cycle, 10 December 2026; The Board, C-26 item 3, with `bss-legal`'s agreement).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/product-sale-and-spin-off` | triggers | `bss:capability/contract-ending-and-transfer-support` | The decision to sell or spin off is what starts the preparation (precondition 1; trigger of `bss:journey/contract-ending-on-product-retirement-or-sale`). Not `requires`: a decision to retire a product stands in its place |
| `bss:capability/contract-ending-and-transfer-support` | precedes | `mgmt:capability/above-limit-contract-signature` | Stage 3 before stage 4; in the Business Support journey, preparation (stage 4) before signature routing (stage 5) |
| `bss:capability/contract-ending-and-transfer-support` | precedes | `pt:capability/product-handover` | Stage 3 before stage 5; in the Business Support journey, preparation before "Carrying out of the retirement or transfer" (stage 6) |
| `pt:capability/vendor-data-recovery` | requires | `bss:capability/contract-ending-and-transfer-support` | Precondition 1 of `vendor-data-recovery` holds only because this capability passed what the vendor contract obliges on data return (guarantee 7; Legal 11; open register bss-037). Only the data-return terms of the ending vendor contract, passed after the team asked for support. This capability approves nothing about the recovery and decides nothing for the team. It replaces `pt:capability/customer-environment-and-data-migration` `parallel_with` this capability. The edge is drawn in the Product Team graph |

No edge is reported to `bss:capability/ip-assignment-preparation` (the two journeys order them differently; entry, open question 8), nor to `bss:capability/contract-drafting` and `bss:capability/contract-negotiation-support`, which share stage 3 with no recorded order.

## Links

- Capability entry: [`../capabilities/contract-ending-and-transfer-support.md`](../capabilities/contract-ending-and-transfer-support.md)
- Specification: [`../specifications/contract-ending-and-transfer-support.feature`](../specifications/contract-ending-and-transfer-support.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md); [`../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md)
- Decisions: Business Support domain map, Scope decisions, "Contract signature"; Management domain map, Product portfolio management row.
- Cross-domain contracts it relies on: none. No context-map row carries the decision in, the list of affected contracts in, or the prepared documents out, so none could be written (entry, open question 3). The row to Product Team DevOps for data-return terms (bss-037) has no cross-domain contract yet.

## Open questions

1. Three hand-overs cross a team boundary with no context-map row: the portfolio decision in, the lists of affected contracts in, and the prepared documents out. Reported, not invented.
2. Whether, for a sale, documents are prepared before the transaction is approved and signed (entry, open question 2); precondition 1 says only that a decision exists.
3. *Closed by Legal 11:* the capability covers any contract ending a team or the Management Team asks support for; the graph description is to be widened. *Closed by bss-037 (9 December 2026):* the capability that recovers a vendor's data is `pt:capability/vendor-data-recovery` in Product Team DevOps, and the row that carries the data-return terms to it runs from Contract ending and transfer support (Business Support, Legal) to Product Team DevOps. *Stage decided by pt2-051 (open register 2, 10 December 2026):* stage 4 ("Return of data and closure of the contract") of `pt:journey/team-vendor-exit` uses `pt:capability/vendor-data-recovery` alongside this capability, which passes it the data-return terms there.
4. *Closed by bss5-045 (signature policy, point 10):* a termination or assignment is routed as the contract it ends or transfers was; a sale's go straight to Management Team signature (Legal 1). Who gives a notice stays open (entry, open question 4).
5. Personal data in customer contracts and what may go to the outside service (entry, open question 6).
6. What follows an abandoned sale, a contract that cannot be assigned, or a contract found after the list was made.
7. The capability's secondary mode (AI-assisted, for a sale or spin-off) is not reflected in a separate guarantee: no source says what differs.
