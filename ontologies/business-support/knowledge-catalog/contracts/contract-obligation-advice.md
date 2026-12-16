---
id: bss:catalog/contract/contract-obligation-advice
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/contract-obligation-advice
graph_nodes: [bss:capability/contract-obligation-advice]
sources: [bss:catalog/capability/contract-obligation-advice, bss:catalog/specification/contract-obligation-advice, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 7)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 8)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)", "ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-042)"]
---

# Contract obligation advice: capability contract

Promises a team that asks what a signed customer or vendor contract requires written advice on what the contract obliges Durion and the other party to do, read by the third-party expert service and given to the team only after the Contract counsel has approved it; and promises the team that the advice informs its decision and never makes it, prepares no notice, ends no contract and signs nothing. It sits in Contract support. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's question | What the team, or Contract support for its own preparation (Legal 6), asks about a signed contract (for example notice, service level, credit, refund, liability or customer renewal terms, Legal 8), and why | The team that asks. For a service credit or refund: Customer success & accounts (Product Team; context-map row). For unclear licence terms offered for an evaluation trial, with those terms provided: Automation & agent tooling and Technology research & experiments (Technical Team; two-way rows, tech4-046; fifth open register, bss5-042, 11 December 2026). Open elsewhere: no row (open question 1) | Open: yes where the question names a customer who is a person or a contact (entry, open question 4) | always |
| The signed contract and its history | The signed customer or vendor contract the question is about | Sales & customer contracts or Purchasing & outside services (Product Team; graph). Open: no context-map row carries it (open question 1). For an evaluation trial, the offered licence terms come with the Technical Team's question | Open, as above | always |
| The affected contracts | Which signed customer and vendor contracts a portfolio decision affects | The Product Team subdomains that hold them (`bss:journey/contract-ending-on-product-retirement-or-sale`, stage 2). Open: no row | Open, as above | when the question arises from a product's retirement, sale or spin-off |
| The incident summary | A summary of a security incident's outcome and the notification decision, without the incident record itself | Security operations & incident response and Privacy & data protection (Business Support; Procurement Advisory 10) | no | at stage 3 of `bss:journey/vendor-failure-advice`, where the vendor's failure involved a security incident |
| The outside service's reading | What the contract obliges Durion and the other party to do, in the service's own terms | External party: the third-party expert service | Open, as above | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The question as put to the outside service | The team's question and the contract it concerns | External party: the third-party expert service | Open (entry, open question 4) |
| The approved written advice | What the signed contract obliges Durion and the other party to do on the point asked, and any point left open | The team that asked. For a service credit or refund: Customer success & accounts ([cross-domain contract](contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges.md)). For an evaluation trial's licence terms: Automation & agent tooling or Technology research & experiments, on the same two-way row (tech4-046; bss5-042; cross-domain contracts [`automation-agent-tooling-to-contract-support-unclear-licence-terms`](../../../technical/knowledge-catalog/contracts/automation-agent-tooling-to-contract-support-unclear-licence-terms.md) and [`technology-research-experiments-to-contract-support-unclear-licence-terms`](../../../technical/knowledge-catalog/contracts/technology-research-experiments-to-contract-support-unclear-licence-terms.md), Technical Team). Open elsewhere: no row | Open, as above |
| The record of the Contract counsel's approval | That the Contract counsel approved the advice before it was given | Contract support | no |

## Preconditions

1. A team has asked what a signed customer or vendor contract requires, and has said what it asks (journey `bss:journey/contract-obligation-question`, trigger; scenario "A team receives written advice on what a signed contract obliges"). The request is the team's; nothing obliges a team to ask.
2. The signed contract has been retrieved from the team that holds it (same journey, stage 2; same scenario). Where the question arises from a product's retirement, sale or spin-off: the affected contracts have been listed (`bss:journey/contract-ending-on-product-retirement-or-sale`, stage 2; scenario "Advising on a contract's notice and termination terms prepares and ends nothing").
3. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.
4. Before advice is given to the team: the Contract counsel has approved it (scenario "Advice reaches the team only after the Contract counsel has approved it").

## Guarantees

1. The team has written advice on what the signed contract obliges Durion and the other party to do, and makes its own decision with it (scenario "A team receives written advice on what a signed contract obliges").
2. The reading is the one the third-party expert service gave, and no advice is given to the team until the Contract counsel has approved it (scenario "Advice reaches the team only after the Contract counsel has approved it").
3. The advice decides nothing: a service credit or refund is neither granted nor refused by it; the decision is the Product Team's, in Customer success & accounts, within the team pricing limit; the financial effect is advised in Pricing, budgeting & expense advisory (scenario "The advice informs a decision on a service credit or refund and does not make it").
4. Advising prepares and ends nothing: no notice, termination or assignment is prepared by it, no contract ends or passes to anyone else, and nothing is signed (scenario "Advising on a contract's notice and termination terms prepares and ends nothing").
5. *Proposed.* It promises nothing about a contract that was not provided, and nothing about what a court or the other party would accept (entry, Evidence; no scenario).
6. Advice is given only on request and feeds the capability that asked; it is never a fixed step or a precondition, and what a contract obliges binds whether or not advice was asked (Legal 6; scenario "Advice is given only on request and is never a fixed step").
7. A question that becomes a dispute passes whole to the Management Team's Disputes & claims; no further advice on it is given here, and Contract support's further work is dispute case support (Legal 7; scenario "A question that becomes a dispute passes whole to Disputes & claims").
8. A team considering a customer contract's renewal can have advice on what the contract obliges on renewal; vendor renewals are advised in Vendor management advice (Legal 8; scenario "A team receives advice on a customer contract's renewal").
9. At stage 3 of vendor failure advice, where the failure involved a security incident, the advice takes the summary of the incident's outcome and the notification decision into account; the incident record itself is never taken in (Procurement Advisory 10; no scenario of its own).
10. When the Technical Team (Automation & agent tooling, or Technology research & experiments) asks what the licence terms offered for an evaluation trial require, with those terms provided, it receives written advice on the same footing, back on the same two-way row; a change of terms it then wants is a separate request, not this advice and not negotiation support (fifth open register, bss5-042, 11 December 2026; tech4-046; draft; no scenario of its own).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The team has not said what it asks about the contract clearly enough to put to the outside service | `bss.not-ready.contract-question-not-stated` | Nothing is handed to the outside service. *Proposed shape:* no scenario covers it | States the question, then asks again |
| The signed contract has not been provided, or, for a product's ending, the affected contracts have not been listed | `bss.not-ready.signed-contract-not-provided`; `bss.not-ready.affected-contracts-not-listed` | Nothing is handed to the outside service; no term is assumed | The team that holds the contract provides it, then asks again |
| Advice is asked for and the Contract counsel has approved none | `bss.not-ready.obligation-advice-not-approved` | Nothing has been given to the team (guarantee 2) | Waits; asks the Contract counsel |
| *Proposed.* The Contract counsel does not accept what the service returned | `bss.declined.obligation-advice-not-accepted` | The advice does not stand and is not given. Open: what happens next | The Contract counsel has it prepared again or goes back to the service |
| The team asks for the credit, refund or other matter to be decided, approved or refused here | `bss.declined.obligation-advice-decides-nothing` | Nothing is decided; the advice stands as advice (guarantee 3) | Decides itself, with the advice |
| This capability is asked to prepare a notice, end a contract or sign | `bss.not-permitted.contract-ending-carried-out-elsewhere`; `bss.not-permitted.signing-outside-signature-authority` | Nothing is prepared, ended or signed (guarantee 4) | Takes it to contract ending and transfer support, or to Signature routing |
| *Proposed.* The outside service does not deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | No advice is given, and none is written in its place (guarantee 2). Open: what happens next | Open (entry, open question 5) |
| *Proposed.* The question, the contract or the advice is to cross to or from a subdomain no context-map row links to Contract support for that purpose | `bss.undecided.contract-support-handover-message` | Open | Stops and raises the open question (open question 1) |
| *Proposed.* The question or the contract would carry a person's identity to the outside service | `bss.undecided.personal-data-to-legal-expert-service` | Nothing that identifies a person is handed over on an assumption | Stops and raises the open question (entry, open question 4) |
| The question has turned into a dispute | `bss.declined.obligation-question-turned-dispute` (replaces `bss.undecided.obligation-question-turned-dispute`) | No further advice is given here (guarantee 7) | Takes the matter to the Management Team's Disputes & claims |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 3, guarantee 2 and the provider-unavailable error.
- `bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog` (point 3): guarantee 3.
- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantee 4 and the signing error.
- Domain map, Decisions from review ("Where does Business Support's advice on service credits and refunds sit?"; "Which Product Team subdomain decides a service credit or refund for a customer?"): guarantee 3. Not catalog rules of this team.
- No external constraint is enforced: no law on reading contracts is in the RAG.

## Related capabilities

Only edges to capabilities of `bss:journey/contract-ending-on-product-retirement-or-sale`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/customer-contract-register` | precedes | `bss:capability/contract-obligation-advice` | Stage 2 (inventory) before stage 3 (analysis). Not `requires`: precondition 2 is met from the vendor side for a vendor contract |
| `pt:capability/team-vendor-management` | precedes | `bss:capability/contract-obligation-advice` | Stage 2 before stage 3; as above |
| `pt:capability/key-dependency-tracking` | precedes | `bss:capability/contract-obligation-advice` | Stage 2 before stage 3 |
| `bss:capability/contract-obligation-advice` | precedes | `bss:capability/ip-assignment-preparation` | Stage 3 before stage 4 |
| `bss:capability/contract-obligation-advice` | triggers | `mgmt:capability/lawsuit-and-claim-intake` | Steward survey Legal 7: when a contract-obligation question becomes a dispute it passes whole to Disputes & claims; Contract support continues only as dispute case support. Outside the journey above |

No edge is reported to `bss:capability/contract-ending-and-transfer-support`: the two share stage 3 and no source says whether they run together or in an order (entry, open question 3).

## Links

- Capability entry: [`../capabilities/contract-obligation-advice.md`](../capabilities/contract-obligation-advice.md)
- Specification: [`../specifications/contract-obligation-advice.feature`](../specifications/contract-obligation-advice.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md`](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md); [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Decisions: Business Support domain map, Decisions from review, "Where does Business Support's advice on service credits and refunds sit?"; "Which Product Team subdomain decides a service credit or refund for a customer?"; "Is there a separate delegated limit for service credits and refunds?"; "Is legal advice given in-house or by an outside expert service?"; "Does the Legal domain run disputes and litigation?"
- Cross-domain contracts it relies on: [`contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges.md`](contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges.md), written in this run. On the receiving side of the Technical Team's evaluation-trial licence rows (bss5-042): [`automation-agent-tooling-to-contract-support-unclear-licence-terms.md`](../../../technical/knowledge-catalog/contracts/automation-agent-tooling-to-contract-support-unclear-licence-terms.md) and [`technology-research-experiments-to-contract-support-unclear-licence-terms.md`](../../../technical/knowledge-catalog/contracts/technology-research-experiments-to-contract-support-unclear-licence-terms.md). For the journey this run serves (a product's retirement, sale or spin-off) no context-map row carries the affected contracts in or the advice out, so none could be written.

## Open questions

1. Hand-overs with no context-map row: the signed contract and the list of affected contracts in from Sales & customer contracts and Purchasing & outside services; the advice out to any subdomain but Customer success & accounts (entry, open questions 1 and 2). Reported, not invented.
2. Which of this capability and contract ending and transfer support analyses notice, termination and assignment terms when a product ends (entry, open question 3).
3. Personal data in a signed contract and what may go to the outside service (entry, open question 4).
4. What happens when the service cannot deliver or the result is not accepted, and whether any time limit applies.
5. What the Contract counsel's approval covers; guarantee 2 says only that it comes first.
6. *Closed by Legal 7:* the matter passes whole to Disputes & claims (guarantee 7). The context-map row "An obligation question that became a dispute, passed whole to Disputes & claims" carries the hand-over.
7. Whether the advice is kept, where and for how long.
