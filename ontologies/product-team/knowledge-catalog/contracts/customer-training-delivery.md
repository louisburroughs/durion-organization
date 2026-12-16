---
id: pt:catalog/contract/customer-training-delivery
status: accepted
steward: pt:role/education-content-author
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-training-delivery
graph_nodes: [pt:capability/customer-training-delivery]
sources:
  - pt:catalog/capability/customer-training-delivery
  - pt:catalog/specification/customer-training-delivery
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge
  - pt:catalog/contract/approved-knowledge-publishing
  - pt:catalog/contract/user-guide-and-help-content-authoring
  - pt:catalog/contract/help-content-currency
  - pt:catalog/contract/customer-onboarding
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-108)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-079)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-046)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-063)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
---

# Customer training delivery: capability contract

Promises customers' users, and the capabilities that ask for training (Customer onboarding, account reviews, Customer support), that training is designed for a stated need, taught only in the published language of the approved catalog, given from course material the Education content author approved, and led by a person. It sits in **Customer onboarding & education** (Product Team, Customer Experience). Written for `pt:journey/account-expansion`, stage 6, and to hold for `pt:journey/customer-training-programme` and `pt:journey/customer-onboarding`. The grouping of inputs and outputs, and the terms "training need" and "course material", are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The training need | What the training is for, which customers' users, and on what occasion | Onboarding specialist (Customer onboarding, same subdomain; `pt:catalog/contract/customer-onboarding`, guarantee 5); Education content author; Customer success partner and Support specialist (Customer Experience shared kernel; `pt:journey/at-risk-account-recovery`, stage 3; `pt:journey/customer-training-programme`, stage 1). Product launch coordination, Marketing, on the row "Marketing → Customer onboarding & education: Launch readiness request" (Go-to-Market 10; open register 3, pt3-046 code 71) | no | always |
| The published language | The approved catalog, as the product's language | Catalog stewardship & change control ([cross-domain contract](catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md)) | no | always, for anything taught as what the product does |
| The approved help content | Guides and help content the training draws on | User guide and help content authoring (same subdomain) | no | when the training uses it |
| Accessibility guidance for training | How training a customer uses is made accessible | Technical Team, accessibility practice guidance (`tech:capability/accessibility-practice-guidance`), on the context-map row "Accessibility practice guidance for help content and training" (steward survey, Customer Experience 11). The check is made at the approval of the course material (open register, pt-108); which standard binds in law is open (entry, open question 1) | no | at the approval of the course material |
| The approval of the course material | That the Education content author, having checked it, approves or declines the material | Education content author | no | always, before use |
| Who is to be trained | Which of the customer's users attend | External party: customers, on the row "training arranged with and delivered to customers" (open register 3, pt3-046 code 90) | *Proposed:* yes; held in Customer onboarding & education. Open: whether it is recorded (entry, open question 2) | when training is delivered |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The draft course material | Course material awaiting the Education content author's check | Education content author | *Proposed:* no, as *Proposed* |
| The approved course material | Course material the Education content author approved for use | Customer onboarding & education (Education content author, Onboarding specialist) | *Proposed:* no, as *Proposed* |
| That training was delivered | That training for a need was given to a customer's users, and by which role | Customer onboarding & education; Customer success & accounts (shared kernel). Open: whether attendees are named (entry, open question 2) | *Proposed:* Open |
| What delivering the training showed | What customers found hard or missing | Help content currency (same subdomain; `pt:journey/customer-training-programme`, stage 4) | *Proposed:* no, as *Proposed* |

## Preconditions

1. A training need has been stated (scenario "Training for a stated need describes the product only in the published language", first Given; entry, Starts when).
2. What the training teaches the product does is in the published language, that is, approved and published by Approved knowledge publishing (same scenario; cross-domain contract, Exposed).
3. *Proposed.* Before course material is used: the Education content author has checked and approved it (scenarios "Course material is used only once the Education content author approves it" and "Training is delivered by a person from approved course material"; rests on the candidate mode).
4. Before training on a customer's setup, for a new customer or an expansion: the customer has accepted the setup (scenario "Training on a setup follows the customer's acceptance"; steward survey, Customer Experience 2; `pt:catalog/contract/customer-onboarding`, guarantee 5).
5. At the approval of the course material, before launch readiness and before any release to customers: the accessibility check has passed with the Technical Team's accessibility practice guidance (scenario "Course material is approved only after the accessibility check"; open register, pt-108).

## Guarantees

1. Training is designed for a stated need and teaches only meaning from the approved catalog; evidence, proposals and drafts are not taught as the product's behaviour, and the training changes the meaning of no entry ("Training for a stated need describes the product only in the published language"; cross-domain contract, Permitted interactions).
2. *Proposed.* Course material that has not been approved is never used to train customers ("Course material is used only once the Education content author approves it").
3. *Proposed.* Declined course material does not stand; material approved earlier for the same need stays as it was ("Declined course material does not stand").
4. *Proposed.* Training is delivered by a person, the Education content author or the Onboarding specialist, from approved course material ("Training is delivered by a person from approved course material"; graph mode reason and contributing role).
5. No training on a customer's setup is given before the customer has accepted that setup, in an expansion as for a new customer ("Training on a setup follows the customer's acceptance"; Customer Experience 2).
6. The accessibility check of training is made at the approval of the course material, before launch readiness; training is not released to customers until that check has passed with the Technical Team's accessibility practice guidance, at the same point and with the same guidance as help content ("Course material is approved only after the accessibility check"; open register, pt-108; Customer Experience 11).

It promises nothing about which accessibility standard binds in law, a record of who was trained, how training reaches customers, the disclosure gate, or training beyond a customer's agreed terms (entry, open questions 1 to 5).

## Error behaviour

`pt.not-found.published-language-entry-not-found`, `pt.not-ready.entry-not-approved-for-publishing` and `pt.undecided.publication-outside-the-team` exist; the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows. Retired from this contract (open register 3, pt3-046 code 71, 10 December 2026): `pt.undecided.launch-readiness-handover-not-agreed`, with no replacement: the context-map row "Marketing → Customer onboarding & education: Launch readiness request; the area's explicit confirmation back" (Go-to-Market 10) carries a launch request. Retired from this contract (open register 3, pt3-046 code 90): `pt.undecided.training-route-to-customers`; the row "Customers ⇄ Customer onboarding & education: training arranged with and delivered to customers" is drawn.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Training is to be designed and no training need has been stated (precondition 1) | `pt.not-ready.training-need-not-stated` | Nothing is drafted | States what the training is for and for which customers' users |
| *Proposed.* Course material is to be used and has not been approved (precondition 3) | `pt.not-ready.course-material-not-approved` | It is not used (guarantee 2) | Takes the draft to the Education content author's check |
| *Proposed.* The course material is declined at the check | `pt.declined.course-material-not-accepted` | The draft does not stand (guarantee 3) | Changes the material and proposes it again |
| *Proposed.* Training or course material is looked for and none is recorded for the need | `pt.not-found.customer-training-not-found` | Nothing is returned | States the training need |
| A term or rule the training would use is not in the published language | `pt.not-found.published-language-entry-not-found` | The product is not taught with it (guarantee 1) | Checks whether the entry is approved |
| The training would rest on an entry not yet approved | `pt.not-ready.entry-not-approved-for-publishing` | The entry is treated as evidence or a proposal (guarantee 1) | Waits for approval, or trains without it |
| *Proposed.* Course material would hand catalog content itself to customers, and it is not decided where describing the product ends and publishing catalog content begins (narrowed to that boundary, open register 4, pt4-063; a publication of catalog content itself is the team's consensus decision, not this capability's) | `pt.undecided.publication-outside-the-team` | Nothing is handed over on a guess | Stops and raises the open question (entry, open question 4) |
| Training on a customer's setup is to be given and the customer has not accepted the setup (precondition 4) | `pt.not-ready.setup-not-accepted` | No training on the setup is given (guarantee 5) | Waits for the customer's sign-off in Customer onboarding |
| Course material is to be approved and has not passed the accessibility check (precondition 5) | `pt.not-ready.help-content-accessibility-not-checked` | It is not approved and not released to customers (guarantee 6) | Checks it against Accessibility design and the Technical Team's accessibility practice guidance (open register, pt-108; the code, defined for help content, is widened in meaning to training material). `pt.undecided.training-accessibility-check` is no longer used here |
| *Proposed.* The customer's users who attend are to be recorded | `pt.undecided.training-attendance-record` | No attendee is recorded on an assumed rule | Stops and raises the open question (entry, open question 2) |
## Rules enforced

- Guarantee 1 rests on `pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge` and guidelines rule 2 (Established).
- Guarantees 2 to 4 rest on the graph's mode, secondary mode and mode reason (candidate), not on a catalog rule.
- Guidelines rule 15 (Established) is not applied beyond the error `pt.undecided.publication-outside-the-team`.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company` is not applied: whether it reaches a Product Team's own training for its customers is open.

## Related capabilities

Edges within `pt:journey/account-expansion` only. Report only; proposed, not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/subscription-order-handling` | precedes | `pt:capability/customer-training-delivery` | Stage 5 (change of the subscription) before stage 6 (training) of `pt:journey/account-expansion`, after the reorder of open register pt-079. Mere order; no source makes the changed subscription a condition of training |
| `pt:capability/customer-onboarding` | precedes | `pt:capability/customer-training-delivery` | Training follows acceptance in an expansion as for a new customer (steward survey, Customer Experience 2); replaces the earlier `parallel_with`; reported once, from Customer onboarding's contract |

## Links

- Capability entry: [`../capabilities/customer-training-delivery.md`](../capabilities/customer-training-delivery.md)
- Specification: [`../specifications/customer-training-delivery.feature`](../specifications/customer-training-delivery.feature)
- Rules: none in a catalog applied. [`disclosure-gate-for-what-leaves-the-company`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (not applied; open); guidelines rules 2 and 15 (Established).
- Decisions: Product Team domain map, Decisions from review, "Who onboards customers and writes user guides and help content?" (a new subdomain, Customer onboarding & education).
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md`](catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) (receiving side). It writes none: the rows with Marketing (launch readiness) and Customers (training) carry no cross-domain contract yet.

## Open questions

1. Settled as to when (open register, pt-108): the check is made at the approval of the course material, before launch readiness, with the Technical Team's accessibility practice guidance (Customer Experience 11). Still open: the binding legal standard (US federal and state first, then Canada), not in the RAG (evidence question, E).
2. Whether the customer's users who attend are recorded, where and for how long.
3. Settled (open register 3, pt3-046 code 90): training reaches customers on the row "training arranged with and delivered to customers".
4. Where course material becomes publishing catalog content outside the team, and whether it passes Governance's disclosure gate. Needs agreement from `mgmt-strategy-governance` on the gate.
5. Whether training must be covered by the customer's agreed terms.
6. The boundary with Help content currency for revising training.
7. Settled (Customer Experience 2; open register, pt-079): training follows acceptance; in `pt:journey/account-expansion` setup is stage 4, the change of the subscription stage 5 and training stage 6.
8. Settled (open register 3, pt3-046 code 71): a launch request reaches Customer onboarding & education on the row "Marketing → Customer onboarding & education" (Go-to-Market 10), with the confirmation back. No cross-domain contract or event is written for that row.
