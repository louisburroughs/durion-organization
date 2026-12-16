---
id: mgmt:catalog/contract/provision-and-liability-accounting
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/provision-and-liability-accounting
graph_nodes: [mgmt:capability/provision-and-liability-accounting]
sources:
  - mgmt:catalog/capability/provision-and-liability-accounting
  - mgmt:catalog/specification/provision-and-liability-accounting
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-031)
---

# Provision and liability accounting: capability contract

Promises everyone who relies on the books that a provision, a penalty or a contingent liability is in them only once a role holder has approved it, and promises the subdomains where the matter arises that recording it decides, settles and pays nothing. Written for `mgmt:journey/product-financial-wind-down`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The obligation | That a claim, an assessment, a penalty, an exposure or a customer commitment may give rise to a provision, and the facts needed to estimate it. An input fact, not a request that is approved | Disputes & claims, Compliance, Enterprise risk (Risk & Compliance); Tax & statutory filings (same domain); for a customer commitment, Open (graph edges). Open: no context-map row carries any of them (entry, open question 3) | no by kind; yes where a claim is by or against a person (held in Disputes & claims) | always |
| The established loss amount of an outside fraud investigation | The loss an outside investigator established, for booking at stage 6 ("Correction of controls and booking of the loss") of `mgmt:journey/suspected-financial-fraud` on the branch `controller-implicated`; only the amount, never the findings in full (second open register, mgmt2-031) | Compliance (Risk & Compliance; `mgmt:capability/controller-fraud-outside-investigation`) | no | when an outside investigation has established a loss |
| The remaining obligations of a product | What is still owed for a product that is retired, sold or spun off (journey, stage 4). Open: who states them (entry, open question 2) | Open | no | in a wind-down |
| The rule in force | The accounting policy on recognising and measuring provisions. Open: none is recorded (entry, open question 1) | Accounting & financial reporting (accounting policy maintenance) | no | always |
| The approval or (*Proposed:* the decline) of a proposed provision | A role holder's decision on the proposal | Financial controller (`mgmt:role/financial-controller`). Open: who may approve (entry, open question 4) | no | before a provision is in the books |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed provision, awaiting approval | The estimate drafted for the obligation | Financial controller | follows the obligation |
| The provision in the books | The provision, penalty or contingent liability as recorded | Accounting & financial reporting (the books; the period close; financial statement preparation) | no: the kind of obligation and its amount |
| *Proposed.* That the proposal was declined | That nothing was recorded | Whoever made the obligation known. *Proposed:* shape only; no row carries it back | no |

## Preconditions

1. The obligation has been made known to Accounting & financial reporting ("A provision is recorded in the books once a role holder has approved it", first Given). Open: by what message (entry, open question 3).
2. For a provision to be in the books: it has been proposed (same scenario, second Given).
3. For a provision to be in the books: a role holder has approved the proposal (same scenario, When; rests on the capability's candidate mode).
4. A rule is in force on recognising and measuring provisions. Open: no accounting policy is recorded (entry, open question 1).

## Guarantees

1. A provision, penalty or contingent liability is recorded in the books only once a role holder has approved it ("A provision is recorded in the books once a role holder has approved it").
2. *Proposed.* A proposed provision that no role holder has approved changes nothing in the books ("A proposed provision that is not approved changes nothing in the books").
3. *Proposed.* A declined proposal does not stand and the books are unchanged ("A declined provision does not stand").
4. Recording decides and settles no claim, agrees no penalty and makes no payment ("Recording a provision settles nothing and pays nobody").
5. Nothing is recognised or measured on an assumed policy: where no rule is in force the proposal stops (entry, open question 1; no scenario).
6. The facts of a claim stay where they are held; the books carry the kind of obligation and its amount (entry, Personal data; no scenario).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` and `not-found` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A provision is to be proposed and no obligation has been made known | `mgmt.not-ready.obligation-not-made-known` (*new*) | Nothing is proposed | The subdomain where the matter arises makes it known, then starts again |
| *Proposed.* A provision is to be in the books, or is asked for as recorded, and no role holder has approved it | `mgmt.not-ready.provision-not-approved` (*new*) | The books are unchanged (guarantee 2) | Takes the proposal to approval |
| *Proposed.* The role holder declines a proposed provision | `mgmt.declined.provision-not-accepted` (*new*) | The proposal does not stand; the books are unchanged (guarantee 3) | Changes the estimate, or leaves the obligation unrecorded |
| *Proposed.* A provision is asked about, approved or declined and none has been proposed | `mgmt.not-found.provision-not-found` (*new*) | Nothing is returned or changed | Checks whether the obligation was made known |
| *Proposed.* A proposal needs the policy on recognising or measuring provisions and none is recorded | `mgmt.undecided.provision-recognition-policy-not-defined` (*new*) | Nothing is recognised on an assumed policy (guarantee 5) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The obligations that remain for a product in a wind-down are needed and it is not recorded which remain or who states them | `mgmt.undecided.remaining-obligations-at-wind-down` (*new*) | Nothing is provided for by assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* An obligation is needed from another subdomain and no agreed message carries it | `mgmt.undecided.obligation-handover-not-agreed` (*new*) | Nothing is taken over an unrecorded link | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It must be settled how a provision is released or used when the matter ends | `mgmt.undecided.provision-release-not-defined` (*new*) | The provision stays as recorded | Stops and raises the open question (entry, open question 7) |
| *Proposed.* The entry belongs to a period that is closed | `mgmt.undecided.entry-for-closed-period` | The closed period's actuals are unchanged | Stops and raises the open question (entry, open question 6) |
| The capability is asked to settle a claim, agree a penalty or make a payment | `mgmt.not-permitted.not-part-of-provision-accounting` (*new*) | Nothing is settled, agreed or paid (guarantee 4) | Takes it to Disputes & claims, Compliance or Payables, where each sits |

## Rules enforced

- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantee 1 (the entry is in the books).
- Management domain map, Decisions from review, "Where do card chargebacks end and disputes begin, and does Disputes & claims cover claims against parties other than suppliers?" (Disputes & claims covers every claim by or against the company): guarantee 4.
- The capability's candidate mode (graph: "recognising and measuring it is a judgement a role holder approves"): guarantees 2 and 3. A candidate, not a rule. Precondition 3 and guarantee 1 rest on the decided scenario "A provision is recorded in the books once a role holder has approved it".

## Related capabilities

Edges to other capabilities of the journey *Financial wind-down of a retired, sold or transferred product* (`mgmt:journey/product-financial-wind-down`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team vendor exit planning (`pt:capability/team-vendor-exit-planning`) | precedes | Provision and liability accounting | Order only: stage 3 before stage 4. No row carries what is still owed to a supplier, so no `requires` is reported |
| Refund and credit issuance (`mgmt:capability/refund-and-credit-issuance`) | precedes | Provision and liability accounting | Order only: stage 2 before stage 4 |
| Provision and liability accounting | precedes | Period close (`mgmt:capability/period-close`) | Order only: stage 4 before stage 5. The close contract does not state the provisions as a precondition, so no `requires` is reported |
| Provision and liability accounting | requires | Accounting policy maintenance (`mgmt:capability/accounting-policy-maintenance`) | An entry requires a policy in force (precondition 4; Finance & Investor Relations 10) |

The pair with fixed-asset accounting (same stage) is reported from that contract.

## Links

- Capability entry: [`../capabilities/provision-and-liability-accounting.md`](../capabilities/provision-and-liability-accounting.md)
- Specification: [`../specifications/provision-and-liability-accounting.feature`](../specifications/provision-and-liability-accounting.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md)
- Decisions: Management domain map, Decisions from review, "Where do card chargebacks end and disputes begin, and does Disputes & claims cover claims against parties other than suppliers?"
- Cross-domain contracts it relies on: none written; no context-map row carries an obligation to this capability.

## Open questions

1. The policy on provisions and contingent liabilities (entry, open question 1). Precondition 4 cannot be met until it is recorded; guarantee 5 holds meanwhile. Confirmed: entries require a policy in force (Finance & Investor Relations 10).
2. The remaining obligations of a product at a wind-down (entry, open question 2).
3. The missing rows from Disputes & claims, Compliance, Enterprise risk and the Product Teams (entry, open question 3).
4. Who approves, and whether a large provision goes further (entry, open question 4).
5. What of a claim the books may show (entry, open question 5). Guarantee 6 is the cautious reading.
6. Release and use of a provision (entry, open question 7).
7. The output "That the proposal was declined" is *Proposed* shape with no row behind it.
