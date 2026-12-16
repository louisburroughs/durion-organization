---
id: pt:catalog/contract/customer-dispute-referral
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-dispute-referral
graph_nodes: [pt:capability/customer-dispute-referral]
sources:
  - pt:catalog/capability/customer-dispute-referral
  - pt:catalog/specification/customer-dispute-referral
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - pt:catalog/contract/customer-contract-register
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Customer dispute referral: capability contract

Promises Disputes & claims (Management Team) that a customer dispute or claim the Product Team recognizes is referred to it with the contract and the facts, by a person, and promises the team that the referral moves neither the customer relationship nor any decision in the dispute. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The disagreement and its signals | That a customer disagrees over its contract, or that a legal demand has arrived, and what was said | Sales & customer contracts; Customer success & accounts (account history; graph). *Proposed:* Open: no context-map row names it | yes where the customer is a person or a contact person is named; held in Sales & customer contracts | always |
| The register entry of the contract | The signed contract, what it obliges the team to do and the promised service levels | `pt:capability/customer-contract-register` (Outputs, "The register entry"; same domain) | yes, as the contract | when the dispute concerns a contract in the register |
| The judgement that it is a dispute | That the Account executive has judged the disagreement to be a dispute or claim to refer. *Proposed:* Open: no criteria (entry, open question 1) | Account executive | no | always |
| The history of the account | What has happened in the relationship that bears on the disagreement | Customer success & accounts; Customer success partner (graph, contributing role) | *Proposed:* Open, as above | when it bears on the dispute |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The prepared referral | The contract and the facts assembled for the Account executive; never a referral until the Account executive makes it | Account executive | yes, as above |
| The referral | The dispute or claim, with the register entry of the contract and the facts | Disputes & claims (Management Team; `mgmt:capability/lawsuit-and-claim-intake`, Inputs). *Proposed:* Open: no context-map row carries it | yes, as above |
| *Proposed.* The record of the referral | That the dispute was referred, when, and with what | Held in Sales & customer contracts; read by the Customer success partner | yes, as above |

## Preconditions

1. A customer disagreement over its contract cannot be settled in the account relationship, or a legal demand has arrived (entry, "Starts when"; `pt:journey/customer-dispute-referral`, trigger).
2. To supply the contract: its confirmed entry is in the customer contract register (`pt:catalog/contract/customer-contract-register`, guarantee 1; scenario "A dispute is referred to Disputes & claims with the contract and the facts", second Given).
3. To make the referral: the Account executive has judged the disagreement to be a dispute or claim (scenario "Nothing is referred until a person makes the referral"; graph, mode reason).
4. The matter is not a card chargeback still with Revenue collection & billing operations (scenario "A card chargeback is not referred"; Management domain map, Decisions from review).

## Guarantees

1. A dispute the Account executive refers is passed to Disputes & claims with the register entry of the contract and the facts ("A dispute is referred to Disputes & claims with the contract and the facts").
2. *Proposed.* Nothing is passed to Disputes & claims until the Account executive makes the referral; flagged signals and a prepared referral are not a referral ("Nothing is referred until a person makes the referral"; rests on the graph's candidate mode).
3. A card chargeback is not referred; it stays with Revenue collection & billing operations until the billing provider hands it back to Durion ("A card chargeback is not referred"; `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`, point 4).
4. The referral decides nothing in the dispute: the defence, outside counsel and any settlement remain with Disputes & claims ("The referral decides nothing in the dispute"; policy, points 1 and 2).
5. The customer's account and the relationship stay with the Product Team while the dispute is resolved ("The relationship with the customer stays with the team"; `mgmt:journey/customer-dispute-claim`, description).
6. No legal hold is requested from the team: the referral asks Records management & retention for nothing, and under any hold placed the team keeps the records it holds (`bss:catalog/policy/who-may-request-a-legal-hold`, point 1; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`). No scenario.

## Error behaviour

`pt.not-found.customer-contract-not-in-register` exists; the other codes are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A prepared referral is treated as made and the Account executive has not made it | `pt.not-ready.dispute-referral-not-made` | Nothing has gone to Disputes & claims (guarantee 2) | Takes the prepared referral to the Account executive |
| *Proposed.* A referral is looked for and none is recorded | `pt.not-found.dispute-referral-not-found` | Nothing is returned | Checks which dispute is meant, or makes the referral |
| The contract is to be supplied and the register holds no entry for it | `pt.not-found.customer-contract-not-in-register` | No contract is supplied on an assumption | Checks whether the contract was signed and entered; see the undecided case below |
| A card chargeback is brought for referral | `pt.declined.card-chargeback-not-referred` | It is not referred (guarantee 3) | Leaves it with Revenue collection & billing operations |
| The Product Team is asked to direct the defence, instruct counsel or settle the dispute | `pt.not-permitted.dispute-decided-in-disputes-claims` | Nothing is decided here (guarantee 4) | Takes it to Disputes & claims (Management Team) |
| *Proposed.* It must be known whether a disagreement is a dispute to refer | `pt.undecided.dispute-recognition-criteria` | Nothing is referred by rule alone | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The referral is to cross from Sales & customer contracts to Disputes & claims and no context-map row carries it | `pt.undecided.dispute-referral-handover-not-agreed` | Nothing that names a person leaves the team on an unrecorded link | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The progress or outcome of the dispute is asked for and no link returns it to the team | `pt.undecided.dispute-outcome-return-not-agreed` | Nothing is assumed about the dispute's state | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The dispute concerns no contract in the register (standard terms accepted in self-service, or a demand naming no contract) | `pt.undecided.dispute-without-register-entry` | No contract is supplied on an assumption | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The team needs a legal hold on records it holds | `pt.undecided.team-need-for-legal-hold` | The team requests no hold itself (guarantee 6) | Stops and raises the open question (entry, open question 5) |
| *Proposed.* It must be known which facts may be passed, or what the law requires once a dispute is foreseeable | `pt.undecided.dispute-facts-and-safeguards` | Nothing is assumed | Stops and raises the open question (entry, open questions 6 and 7) |

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantees 3 and 4, the `declined` and `not-permitted` errors.
- `bss:catalog/policy/who-may-request-a-legal-hold` and `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 6.
- `pt:catalog/policy/team-keeps-its-customer-contract-register`: precondition 2 (the contract supplied is the register's).
- Guarantee 2 rests on the graph's mode (candidate); guarantee 5 rests on a decided scenario.

## Related capabilities

Edges inside `mgmt:journey/customer-dispute-claim`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer dispute referral | requires | Customer contract register (`pt:capability/customer-contract-register`) | The contract supplied is the register's confirmed entry (precondition 2); both are used at stage 1 |
| Customer dispute referral | triggers | Lawsuit and claim intake (`mgmt:capability/lawsuit-and-claim-intake`) | The referral starts intake: that entry starts when "a Product Team refers a customer disagreement that has become a dispute or claim"; journey trigger. No context-map row carries it |

No edge is reported to Contract obligation advice or Dispute case support (Business Support): advice is asked at the team's or Disputes & claims' request and nothing ties it to the referral itself. Legal hold handling is started from intake, not from the referral (guarantee 6). Service credit and refund decisions at stage 5 follow the dispute's resolution, not the referral.

## Links

- Capability entry: [`../capabilities/customer-dispute-referral.md`](../capabilities/customer-dispute-referral.md)
- Specification: [`../specifications/customer-dispute-referral.feature`](../specifications/customer-dispute-referral.feature)
- Rules: [`disputes-and-claims-handled-in-disputes-claims`](../../../management/knowledge-catalog/policies/disputes-and-claims-handled-in-disputes-claims.md); [`who-may-request-a-legal-hold`](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md); [`team-keeps-its-customer-contract-register`](../policies/team-keeps-its-customer-contract-register.md)
- Decisions: Management domain map, Decisions from review, "Which Management subdomain holds disputes and litigation?", "Where do card chargebacks end and disputes begin ...?", "When does a card chargeback become a legal claim?", "Who may request a legal hold?"; Product Team domain map, "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: none. No context-map row carries the referral to Disputes & claims or the outcome back (open question 1).

## Open questions

1. No context-map row carries the referral or the outcome (entry, open questions 2 and 3).
2. The criteria for a dispute (entry, open question 1).
3. A dispute with no register entry (entry, open question 4).
4. The team's own need for a legal hold (entry, open question 5).
5. Which facts, personal data, and the law once a dispute is foreseeable; no law is stated (entry, open questions 6 and 7).
6. Guarantee 2 rests on a candidate mode (its scenario is @proposed).
