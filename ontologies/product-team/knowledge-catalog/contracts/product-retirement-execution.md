---
id: pt:catalog/contract/product-retirement-execution
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/product-retirement-execution
graph_nodes: [pt:capability/product-retirement-execution]
sources:
  - pt:catalog/capability/product-retirement-execution
  - pt:catalog/specification/product-retirement-execution
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/product-succession-and-retirement
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/contract-ending-and-transfer-support
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Product retirement execution: capability contract

Promises the Management Team that a retirement it has decided is carried out by the product's team (customers given notice, their data returned or deleted, contracts ended, the product switched off) and that nothing of the kind happens without its decision. It promises customers and Records management & retention that no data a legal hold or the retention schedule keeps is deleted, and it promises the other domains that it signs nothing above the delegated limit, assigns no intellectual property and ends nobody's employment. It sits in **Product succession & continuity** (Product Team, Product Evolution domain). It states no law. The grouping of inputs and outputs, and the name "retirement plan", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The Management Team's decision to retire the product | Which product is to be retired | Product portfolio management, Management Team (`mgmt:catalog/contract/product-succession-and-retirement`, output "The succession decision"). The context-map row that carries succession decisions ends in New product & ontology proposals (open question 1) | no | always |
| The customer contracts to be ended | Which signed customer contracts the product has, and what each promises | Sales & customer contracts (Customer contract register; graph edge). No context-map row carries it (open question 1) | Open: a register entry may name a person at the customer | always |
| The prepared notices and terminations | The documents prepared for each affected contract, approved by the Contract counsel and signed where a signature is needed | Contract support, Business Support Team (`bss:catalog/contract/contract-ending-and-transfer-support`); signature by delegated authority or the Management Team. No context-map row carries them here (open question 1) | Open | when a contract needs a prepared document |
| The data rules | What customer data is returned, kept or deleted, and whether a legal hold covers any of it | Records management & retention, Business Support Team (graph edge). The context-map row that carries the data rules ends in Customer success & accounts (open question 1) | no | before any data is returned or deleted |
| That a step has been done where it sits | That customers were off-boarded, data returned or deleted, subscriptions ended, vendor arrangements ended, the product switched off | Customer success & accounts; DevOps; Pricing & subscriptions; Team purchasing coordinator; Site reliability engineer (graph edges and contributing roles). Which steps are done here is Open (open question 2) | no | to record the retirement as complete |
| The Retirement coordinator's confirmation | That the accountable role confirms the plan, a notice, or completion | Retirement coordinator | no | for a notice to be given and for completion to be recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The retirement plan | The steps of the retirement, the contracts to be ended and the data to be returned, kept or deleted | Retirement coordinator; Work coordinator, Project management (`pt:journey/product-retirement`, stage 2) | no |
| Notice of the retirement | That the product is being retired, to each customer. Content and timing are Open (open question 3) | Customers, through the account relationship in Customer success & accounts (graph edge) | yes; the customer's contact; held in Customer success & accounts |
| That the product is switched off | A fact about the product | Product succession & continuity; DevOps | no |
| That the retirement is complete | A fact about the product | Portfolio steward, Product portfolio management (`mgmt:catalog/contract/product-succession-and-retirement`, Inputs). No context-map row carries it (open question 1) | no |

## Preconditions

1. The Management Team has decided to retire the product (specification, all four scenarios; capability entry, Starts when).
2. To give notice or end a contract: the customer contracts to be ended are listed in the customer contract register, and an accountable person gives the notice or ends the contract (scenario "A retirement the Management Team has decided is carried out").
3. To return or delete customer data: the data rules are available, and no legal hold or retention rule keeps the data that is to be deleted (scenarios "A retirement the Management Team has decided is carried out" and "Customer data under a legal hold is not deleted").
4. To record the retirement as complete: customers have been given notice, their data has been returned or deleted under the data rules, the contracts are ended and the product is switched off (scenario "A retirement the Management Team has decided is carried out"). Who confirms it is Open (open question 5).

## Guarantees

1. Nothing is carried out unless precondition 1 holds; the retirement remains a decision of the Management Team (scenario "Nothing is carried out without the Management Team's decision").
2. Customers are given notice and contracts are ended by an accountable person; no AI agent gives notice or ends a contract by itself (scenario "A retirement the Management Team has decided is carried out"; rests on the capability's candidate mode).
3. Customer data is returned or deleted only under the data rules; data a legal hold covers is kept, and the retirement is not recorded as complete on the ground that it was deleted (scenario "Customer data under a legal hold is not deleted").
4. The retirement is recorded as complete only when precondition 4 holds (scenario "A retirement the Management Team has decided is carried out").
5. It signs nothing above the delegated limit, assigns no intellectual property, moves no member and ends nobody's employment (scenario "The retirement signs nothing above the delegated limit and ends nobody's employment").
6. It decides no retirement, sale, spin-off or transfer, and hands the product to nobody (capability entry, Exceptions; no scenario).

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A retirement is asked for and the Management Team has not decided to retire the product | `pt.not-ready.product-retirement-not-decided` | Nothing is carried out (guarantee 1) | Bring a succession case to the Management Team, or wait for its decision |
| The capability is asked to decide the retirement, a sale, a spin-off or a transfer | `pt.not-permitted.matter-reserved-outside-team` (existing) | Nothing is decided here (guarantee 6) | Take it to Product portfolio management (Management Team) |
| Notice is to be given or a contract ended and the customer contracts to be ended are not listed | `pt.not-ready.contracts-to-end-not-listed` | No notice is given and no contract is ended (precondition 2) | Have the register brought up to date in Sales & customer contracts, then ask again |
| Notice is to be given or a contract ended and no accountable person has confirmed it | `pt.not-ready.retirement-notice-not-confirmed` | No notice is given and no contract is ended (guarantee 2) | Have the Retirement coordinator confirm it |
| Customer data is to be returned or deleted and the data rules are not available | `pt.not-ready.retirement-data-rules-not-available` | No data is returned or deleted (precondition 3) | Ask Records management & retention (Business Support Team) for the data rules |
| Customer data is to be deleted and a legal hold or a retention rule keeps it | `pt.declined.customer-data-under-legal-hold` | The data is kept (guarantee 3) | Wait for Records management & retention to lift the hold or for the retention period to pass |
| The retirement is to be recorded as complete and a part of it is not done | `pt.not-ready.retirement-steps-not-complete` | The retirement is not recorded as complete (guarantee 4) | Have the remaining step done where it sits, then ask again |
| A signature above the delegated limit, an assignment of intellectual property, a member's move or an ending of employment is asked of the retirement | `pt.not-permitted.not-part-of-product-retirement` | None of it is done here (guarantee 5) | Take it to the Management Team (Governance; Employment & separation) or to Membership & hiring, where each sits |
| A retirement is looked for and none exists for the product | `pt.not-found.product-retirement-not-found` | Nothing is changed | Check whether a retirement was decided |
| It must be said what a customer notice holds or when it must be given, and no rule says | `pt.undecided.customer-retirement-notice-terms` | Open: no notice is given on an assumed term | Stop and raise the open question (open question 3) |
| It must be said whether a step is done here or where the off-boarding decision puts it | `pt.undecided.retirement-step-ownership` | Open: nothing is done twice or assumed done | Stop and raise the open question (open question 2) |
| Completion is to be reported to Product portfolio management, or the end of billing to the Management Team, and no agreed message carries it | `pt.undecided.retirement-completion-report-not-agreed` | Nothing passes on an unrecorded link | Stop and raise the open question (open question 1) |
| The retirement decision is changed or withdrawn after execution has begun | `pt.undecided.retirement-decision-changed` | Open | Stop and raise the open question (open question 7) |

## Rules enforced

- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`: precondition 1 and guarantees 1 and 6.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3 and guarantee 3.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`, `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team` and `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- `pt:catalog/policy/team-keeps-its-customer-contract-register`: precondition 2 (the register is where the contracts to be ended are read).
- Guarantee 2 rests on the graph's candidate mode and its reason; no rule in a catalog states it.

## Related capabilities

Report only; proposed, not in a graph. Edges to capabilities of `bss:journey/contract-ending-on-product-retirement-or-sale` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-retirement-execution` | requires | `mgmt:capability/product-succession-and-retirement` | Precondition 1 holds only because that capability produced the retirement decision (journey stage 1; its contract, guarantee 4) |
| `pt:capability/product-retirement-execution` | requires | `pt:capability/customer-contract-register` | Precondition 2: the contracts to be ended are read from the register (graph edge "source of the signed contracts to be ended"; journey stage 2) |
| `bss:capability/contract-ending-and-transfer-support` | precedes | `pt:capability/product-retirement-execution` | Stages 3 and 4 before stage 6; the journey's outcome is documents "ready for the Product Team or Management Team to carry out". Not `requires`: no source says every contract needs a prepared document |
| `bss:capability/signature-routing` | precedes | `pt:capability/product-retirement-execution` | Stage 5 before stage 6. Mere order |
| `mgmt:capability/above-limit-contract-signature` | precedes | `pt:capability/product-retirement-execution` | Stage 5 before stage 6; guarantee 5 leaves that signature to the Management Team. Mere order |
| `pt:capability/team-vendor-management` | precedes | `pt:capability/product-retirement-execution` | Stage 2 before stage 6; the vendor arrangements to be ended at switch-off are inventoried there. Mere order |

Not reported: an edge with `pt:capability/product-handover`. Both are at stage 6, but as alternatives (a retirement, or a sale, spin-off or transfer), not in parallel.

## Links

- Capability entry: [`../capabilities/product-retirement-execution.md`](../capabilities/product-retirement-execution.md)
- Specification: [`../specifications/product-retirement-execution.feature`](../specifications/product-retirement-execution.feature)
- Rules: [`product-succession-and-retirement-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), [`contracts-above-delegated-limits-signed-in-governance`](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md), [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md)
- Decisions: Product Team domain map, Decisions from review, "Who carries out a product retirement (customer notice, data return or deletion, ending contracts, switching off)?", "Which subdomains hold customer off-boarding in each team?" and "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: none written. No context-map row ends in or leaves Product succession & continuity for a retirement, so none could be written (open question 1). The Management Team's side is `mgmt:catalog/contract/product-succession-and-retirement`; Business Support's is `bss:catalog/contract/contract-ending-and-transfer-support`.

## Open questions

1. No context-map row carries the retirement decision to Product succession & continuity, the prepared notices and terminations from Contract support, the data rules from Records management & retention, the end of billing to Revenue collection & billing operations, or completion to Product portfolio management; and no row inside the team links Product succession & continuity with Customer success & accounts, Sales & customer contracts, Pricing & subscriptions or DevOps.
2. Whether this capability does the steps of a retirement or plans them, has them done where the off-boarding decision puts them, and records them.
3. What a customer notice holds, when and how it is given. No legal point is stated; US federal and state law (states not listed), Canadian federal and provincial law and the customer contracts would bear on it and no source is in the RAG.
4. What is returned, kept or deleted, in what form and with what evidence; the data rules are not in the repository. No legal point is stated.
5. What shows the retirement is complete, who confirms it, and whether the team agrees it by consensus.
6. What happens to the team, its members and its records after the retirement.
7. A retirement decision changed or withdrawn after execution has begun.
8. Guarantee 6 has no scenario.
