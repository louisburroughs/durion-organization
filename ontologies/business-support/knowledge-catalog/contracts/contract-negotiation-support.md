---
id: bss:catalog/contract/contract-negotiation-support
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/contract-negotiation-support
graph_nodes: [bss:capability/contract-negotiation-support]
sources: [bss:catalog/capability/contract-negotiation-support, bss:catalog/specification/contract-negotiation-support, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 5)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-119)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 14)"]
---

# Contract negotiation support: capability contract

Promises a team that is negotiating contract terms with a customer, partner or vendor a position on the terms in question, from the third-party expert service and worked through with the Contract counsel; and promises the team that it keeps the relationship and the decision, and that agreed terms bind nobody until the contract is signed. It sits in Contract support. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The terms in question | Which terms are being negotiated, what the counterparty proposes and what the team wants | The team that negotiates: Sales & customer contracts or Purchasing & outside services (Product Team; graph). In `mgmt:journey/product-sale-or-spin-off`: Open (open questions 1 and 2) | Open: yes where the counterparty is a person (entry, open question 7) | always |
| The contract or draft under negotiation | The current wording | The team that negotiates, or Contract support where it drafted it | Open, as above | always |
| The vendor relationship context | What is known of the relationship with the vendor | Vendor management advice, Vendor relationship advisor (graph, contributing role). Open: no row to Contract support names it | no | for a vendor negotiation |
| The outside service's position | Its position on each term in question and why, in the service's own terms | External party: the third-party expert service | Open, as above | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The question as put to the outside service | The terms in question, as needed for the position | External party: the third-party expert service | Open (entry, open question 7) |
| The position on the terms in question | The position on each term, why, and an alternative where a term runs against a legal constraint | The team that negotiates | no |

## Preconditions

1. A team that is negotiating a contract has asked for support and has said which terms are in question (entry, "Starts when"; scenario "A team negotiating a contract is given a position on the terms in question"). The request is the team's; nothing obliges a team to ask.
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.

## Guarantees

1. The team knows the position on each term in question and why (scenario "A team negotiating a contract is given a position on the terms in question").
2. The position is the third-party expert service's, worked through with the team by the Contract counsel; none is given in the service's place (same scenario; policy).
3. The decision on every term, and the relationship with the counterparty, stay with the team: this capability never accepts or refuses a term for it (scenario "The team leads the relationship and decides the terms").
4. A position that a term runs against a legal constraint says why and offers an alternative the team could put to the counterparty (scenario "A term that meets a legal constraint comes with a way forward").
5. Agreed terms bind nobody, and this capability never signs: a contract is signed only under delegated authority within the limits or by the Management Team above them (scenario "Agreed terms bind nobody until the contract is signed").
6. Negotiation works from a first draft, and agreed terms go back to contract drafting for the final draft; nothing goes from negotiation straight to signature routing (Legal 5; scenario "Negotiation starts from a first draft and agreed terms go back for the final draft").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The team has not said which terms are in question | `bss.not-ready.negotiation-terms-not-stated` | Nothing is put to the outside service. *Proposed shape:* no scenario covers it | States the terms in question, then asks again |
| This capability is asked to accept or refuse a term, or to lead the relationship | `bss.declined.negotiation-decision-stays-with-team` | No term is accepted or refused for the team (guarantee 3) | Decides itself, with the position it was given |
| Agreed terms are to be treated as signed, or this capability is asked to sign | `bss.not-permitted.signing-outside-signature-authority` | Nobody is bound (guarantee 5) | Brings the agreed terms back to contract drafting; the final contract goes to Signature routing (checked against the delegated signature limit for a purchase only; K-17, C-01, C-02) |
| *Proposed.* The outside service does not deliver its position | `bss.provider-unavailable.legal-expert-service-not-delivered` | No position is given in its place (guarantee 2). Open: what happens next | Open (entry, open question 8) |
| The negotiation is of financing documents | `bss.declined.financing-documents-not-handled-in-contract-support` (renamed on 10 December 2026 from `bss.declined.financing-documents-not-drafted-in-contract-support` so that the name covers drafting and negotiation support, second open register confirmation 14; that code replaced `bss.undecided.transaction-contract-support-scope`, retired by bss-119) | Nothing is put to the outside service | Takes the need to the named instructing subdomain of Finance & Investor Relations; advice is given in Legal on request |
| *Proposed.* The support is asked for by a subdomain no context-map row links to Contract support for it | `bss.undecided.contract-support-handover-message` | Open | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The support is to end and no source says on what | `bss.undecided.negotiation-support-ending` | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The question would carry a person's identity to the outside service | `bss.undecided.personal-data-to-legal-expert-service` | Nothing that identifies a person is handed over on an assumption | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2, guarantee 2 and the provider-unavailable error.
- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantee 5 and the not-permitted error.
- Context map, design principles ("Enable, don't gate"; Product Teams are customers) and the domain map's stance ("help find a viable path forward"): guarantees 3 and 4. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `mgmt:journey/product-sale-or-spin-off`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/ip-assignment-preparation` | precedes | `bss:capability/contract-negotiation-support` | Stage 2 before stage 3. Order only |
| `bss:capability/contract-negotiation-support` | precedes | `mgmt:capability/above-limit-contract-signature` | Stage 3 before stage 4, "Board approval and signature" |
| `bss:capability/contract-negotiation-support` | precedes | `bss:capability/contract-drafting` | Steward survey Legal 5: drafting and negotiation alternate (first draft before negotiation, final draft after it); guarantee 6 |

No edge is reported to `bss:capability/contract-ending-and-transfer-support`, which shares stage 3. With `bss:capability/contract-drafting`, Legal 5 settles that the two alternate (guarantee 6); the graph holds negotiation `precedes` drafting (row 3 above).

## Links

- Capability entry: [`../capabilities/contract-negotiation-support.md`](../capabilities/contract-negotiation-support.md)
- Specification: [`../specifications/contract-negotiation-support.feature`](../specifications/contract-negotiation-support.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Decisions: Business Support domain map, Scope decisions, "Contract signature"; Decisions from review, "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: none. No context-map row names negotiation support, so none was written (entry, open question 2).

## Open questions

1. Whether this capability covers the negotiation of a product's sale or spin-off (entry, open question 1).
2. No context-map row carries the request in or the position out, for any team (entry, open question 2).
3. What ends the support and what is handed over then (entry, open question 4). No guarantee states an end.
4. Whether the Contract counsel or the outside service may deal with the counterparty directly (entry, open question 5).
5. Personal data and what may go to the outside service (entry, open question 7).
6. What happens when the service cannot deliver in time.
