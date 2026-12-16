---
id: pt:catalog/contract/customer-contract-register
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-contract-register
graph_nodes: [pt:capability/customer-contract-register]
sources:
  - pt:catalog/capability/customer-contract-register
  - pt:catalog/specification/customer-contract-register
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/contract/above-limit-contract-signature
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-057)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-023)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-034)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-019)
---

# Customer contract register: capability contract

Promises the Product Team, and those who read from it, that the register holds the team's signed customer contracts, what each obliges the team to do and the service levels promised to each customer, in entries a person has confirmed; and that nothing unsigned or unconfirmed is shown as an entry. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The signed customer contract | The contract, and that it is signed and under which authority | Sales & customer contracts (the result of signature routing). The record of a within-limit signing itself (who signed, when, under which entry of the signing authority register and which limit) stays with Contract support in `bss:capability/delegated-contract-signing` and is not kept here (open register 2 bss2-027). *Proposed:* Open: who hands it over (entry, open question 2) | yes: who signed; the customer where it is a person | always |
| The proposed entry | The obligations and the promised service levels extracted from the signed contract | Sales & customer contracts (prepared there, by AI in the candidate mode) | *Proposed:* Open, as the contract | always |
| The confirmation | That the proposed entry states what the contract says | Account executive | no | always |
| A change to a contract in the register | A signed amendment or renewal, or that the contract has ended | Account executive; Customer success partner (renewal and expansion entries); Retirement coordinator (ending on product retirement) | *Proposed:* Open, as the contract | when terms change or the contract ends |
| A customer non-renewal | That a customer contract will not be renewed, with the team's consensus to let it lapse, or a renewal not agreed or not signed returned from Renewal management; and, only where the contract requires one, the signed written notice | Customer success & accounts (Renewal management); the team by consensus (Team decision record) (steward survey, Legal 9 and 10) | *Proposed:* Open, as the contract | when a contract is not renewed |
| A request for chargeback evidence | Which customer and charge a card chargeback concerns | Revenue collection & billing operations, Management Team (`mgmt:journey/card-chargeback`, stage 2), on the existing two-way row Sales & customer contracts to the Management Team, "Requests for chargeback evidence; the evidence back" (steward survey, Go-to-Market 16; open register 2 pt2-034) | *Proposed:* Open: yes where the customer is a person | when a chargeback is raised |
| *Proposed.* The retention rule and any notice of a legal hold | How long a contract record is kept; that a hold covers records the team holds | Records management & retention (Business Support Team). Open: no context-map row carries either | no | for disposal |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The register entry | The signed contract, what it obliges the team to do and the service levels promised | Sales & customer contracts (held there) | yes, as the contract |
| The service levels promised to each customer | The promised service levels, by customer | SRE and Pricing & subscriptions (context-map rows "Service levels promised to each customer"); Customer support, which designs its support service against them (steward survey, Customer Experience 6; context-map row "Service levels promised to each customer, read from the contract register", agreed by Go-to-Market, open register 2 pt2-023) | *Proposed:* Open: no where the customer is an organization |
| The recorded non-renewal | That the contract is not renewed and ends, for off-boarding | Customer success & accounts (Customer off-boarding) (steward survey, Legal 9) | *Proposed:* Open, as the contract |
| A customer's notice contact | The notice contact recorded for each affected customer, read for the delivery of an approved breach notice in writing (open register 2 pt2-019, a **Proposal** of `pt-customer-experience` taken by consent; `pt:capability/customer-breach-notice-delivery`) | Customer success & accounts (Customer success partner) | *Proposed:* Open: yes where the contact is a named person |
| *Proposed.* What a contract obliges | The obligations in an entry | Customer success & accounts (graph: renewals and account reviews). Open: no context-map row names it | *Proposed:* Open, as the contract |
| Chargeback evidence | What the confirmed entry shows of the customer's agreement to the terms and charges in question | Revenue collection & billing operations, Management Team (stage 2 of `mgmt:journey/card-chargeback`; Go-to-Market 16), on the same two-way row (open register 2 pt2-034) | *Proposed:* Open, kept to the minimum the chargeback needs |

## Preconditions

1. The customer contract is signed, under the delegated authority or by the Management Team ("A signed customer contract is entered once the Account executive has confirmed the entry"; "A contract that is not signed is not entered").
2. *Proposed.* For an entry to stand: the Account executive has confirmed the proposed entry ("A proposed entry that is not confirmed is not the register's entry").
3. For disposal of a contract record: its retention period has passed and no legal hold covers it ("A legal hold suspends the disposal of a contract record"). *Proposed:* Open: no retention period is written.

## Guarantees

1. Every confirmed entry is a signed customer contract of the team's, with what it obliges the team to do and the service levels promised to the customer ("A signed customer contract is entered once the Account executive has confirmed the entry").
2. *Proposed.* Nothing is shown as a contract's entry, and no promised service level is read, from a proposed entry the Account executive has not confirmed ("A proposed entry that is not confirmed is not the register's entry").
3. No entry is made for a contract that is not signed, and the team is held to nothing by it ("A contract that is not signed is not entered").
4. SRE, Pricing & subscriptions and Customer support read the service levels promised to each customer from the register ("SRE, Pricing & subscriptions and Customer support read the promised service levels from the register"; Customer support: steward survey, Customer Experience 6).
5. A contract record under a legal hold is kept ("A legal hold suspends the disposal of a contract record").
6. Entering a contract moves no ownership of it: what Durion owes the customer stays with the Product Team, whoever signed (Management policy, point 5; Product Team policy, point 1). No scenario.
7. When a card chargeback is raised, chargeback evidence is supplied from confirmed entries only; supplying it refers nothing to Disputes & claims and decides nothing about the chargeback ("Chargeback evidence is supplied from the register"; steward survey, Go-to-Market 16).
8. A customer non-renewal is recorded in the register as the contract's ending and goes to off-boarding; it is recorded only on the team's consensus, or as a renewal not agreed or not signed returned from Renewal management; a written notice is drafted and signed only where the contract requires one, and an automatic renewal passes without a decision ("A customer non-renewal is recorded and goes to off-boarding"; steward survey, Legal 9 and 10).

## Error behaviour

`pt.declined.records-under-legal-hold` exists; the other codes are new with this contract. `pt.undecided.chargeback-evidence-handover-not-agreed` is no longer used here: the existing two-way row carries the request and the evidence (open register 2 pt2-034); it is retired under the first-register mgmt-099 rule once no contract or tool design uses it.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An entry is asked for a contract that is not signed (a draft, agreed terms, or a contract returned with reasons) | `pt.not-ready.customer-contract-not-signed` | No entry is made (guarantee 3) | Takes the contract to Contract signature routing |
| *Proposed.* An entry, or its promised service levels, is asked for and the proposed entry has not been confirmed | `pt.not-ready.register-entry-not-confirmed` | The proposed entry is not shown as the entry (guarantee 2) | Takes the proposed entry to the Account executive |
| *Proposed.* The Account executive does not accept the proposed entry | `pt.declined.register-entry-not-accepted` | The proposed entry does not stand | Has it corrected and proposed again |
| *Proposed.* A contract or a customer's promised service levels are looked for and the register holds no entry | `pt.not-found.customer-contract-not-in-register` | Nothing is returned | Checks whether the contract was signed and entered |
| Disposal of a contract record is asked for and a legal hold covers it | `pt.declined.records-under-legal-hold` | The record is kept (guarantee 5) | Waits for Records management & retention to lift the hold |
| *Proposed.* Disposal is asked for and the retention schedule sets no period for contract records | `pt.undecided.contract-record-retention-period` | The record is kept | Stops and raises the open question with Records management & retention |
| *Proposed.* It must be known what an entry or a promised service level must hold | `pt.undecided.register-entry-content` | Nothing is assumed | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A self-service customer's accepted standard terms are to be entered with no signed contract | `pt.undecided.self-service-terms-in-register` | No entry is made on an assumption | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A signed contract that is not a customer contract (a partner contract) is to be entered | `pt.undecided.register-for-partner-contracts` | No entry is made on an assumption | Stops and raises the open question (entry, open question 4) |
| A customer non-renewal is to be recorded with neither the team's recorded consensus nor a non-renewal returned from Renewal management | `pt.not-ready.customer-non-renewal-not-agreed` | Nothing is recorded as the contract's ending; nothing goes to off-boarding (guarantee 8) | Takes the non-renewal to the team's consensus (Consensus decision-making) |
| *Proposed.* The register is asked for by a subdomain no context-map row links to it for that | `pt.undecided.register-reading-not-agreed` | Nothing that names a person leaves the team on an unrecorded link | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `pt:catalog/policy/team-keeps-its-customer-contract-register`: guarantees 1, 4 and 6.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3, guarantee 5 and the legal-hold error.
- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: precondition 1 and guarantee 3.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`, point 5: guarantee 6.
- Guarantee 2 rests on the graph's mode (candidate).

## Related capabilities

Edges to capabilities of `bss:journey/contract-request-to-signature`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`) | precedes | Customer contract register | Stage 7 before stage 8. Not `requires`: a contract within the limit is signed under the delegation |
| Contract signature routing (`pt:capability/contract-signature-routing`) | precedes | Customer contract register | Stage 6 before stage 8 (reported in that contract) |

No edge to Corporate records keeping (`mgmt:capability/corporate-records-keeping`), Team vendor management or Shared vendor contract ownership, which share stage 8: each files a different kind of contract, and whether a customer contract is also kept in the corporation's records is open.

## Links

- Capability entry: [`../capabilities/customer-contract-register.md`](../capabilities/customer-contract-register.md)
- Specification: [`../specifications/customer-contract-register.feature`](../specifications/customer-contract-register.feature)
- Rules: [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md); [`../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md); [`../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md); [`../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md`](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md)
- Decisions: Product Team domain map, Decisions from review: "Who owns what the team owes a customer after a contract is signed ...?"; "Which Product Team subdomain keeps the record of service levels promised to customers?"; "How far do legal holds and the retention schedule reach?"; Product Team steward survey, Go-to-Market 16 and Customer Experience 6; Business Support steward survey, Legal 9 and 10; open registers pt-057, pt2-019, pt2-023, pt2-034, bss2-027; third open register R-38 (pt3-078)
- Cross-domain contracts it relies on: [`sales-customer-contracts-to-sre-service-levels-promised-to-each-customer`](sales-customer-contracts-to-sre-service-levels-promised-to-each-customer.md) (written with this contract). The same facts go to Pricing & subscriptions inside the Go-to-Market domain, which shares one model, so no cross-domain contract is written for that row.

## Open questions

1. What an entry and a promised service level hold (entry, open question 1). Guarantee 1 names the kinds of fact only.
2. Who hands the signed contract over, and whether the corporation's records also keep it (entry, open question 2).
3. No disposal can be promised: no retention period is written and no row carries the schedule or a hold notice to the team (entry, open question 5).
4. Readers with no context-map row (entry, open question 7): the output to Customer success & accounts rests on the graph alone. Settled for Customer support: its reading of the promised service levels is decided (Customer Experience 6) and rides the row Sales & customer contracts to Customer support, to which Go-to-Market agrees with no objection (open register 2 pt2-023).
5. Self-service customers and partner contracts (entry, open questions 3 and 4).
6. Guarantee 6 has no scenario; guarantee 2 rests on a candidate mode.
7. Chargeback evidence (Go-to-Market 16): decided as a step of Sales & customer contracts drawn from this register; settled as the operation `hand-over-chargeback-evidence` of this capability, with no new capability (open register pt-057, Board choice B), on the condition that stage 2 of `mgmt:journey/card-chargeback` still names the hand-over to Revenue collection & billing operations. Settled (open register 2 pt2-034): no new row; the existing two-way row Sales & customer contracts to the Management Team, "Requests for chargeback evidence; the evidence back" (Management map: Product Teams to Revenue collection & billing operations), carries the request and the evidence. Settled (third open register R-38, pt3-078, The Board, 10 December 2026): the Account executive (`pt:role/account-executive`) supplies it.
