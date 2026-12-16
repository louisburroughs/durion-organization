---
id: bss:catalog/contract/records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/records-management-retention
  to: pt:subdomain/customer-success-accounts
  carries: Data rules for customer off-boarding (what is returned, kept or deleted)
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/records-management-retention, pt:subdomain/customer-success-accounts]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/subscription-end-data-handling, bss:catalog/specification/subscription-end-data-handling, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, bss:catalog/policy/privacy-requirements-published-once-for-every-team]
---

# Records management & retention to Customer success & accounts, data rules for customer off-boarding: cross-domain contract

Promises a Product Team that off-boards a customer the approved data rules: what customer data is returned to the customer, what is kept as a company record and what is deleted. The team carries the off-boarding out; the rules are a constraint with help to meet it, not an approval.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Records management & retention | Data rules for customer off-boarding (what is returned, kept or deleted) | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Customer success & accounts | Data rules for customer off-boarding (what is returned, kept or deleted) | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word it the same. Both give one direction only (out of Business Support); neither says how the kinds of customer data a product holds reach Records management & retention, or how evidence comes back (open question 1).

## Owner

Records management & retention (Business Support Team, Data Management & Security) owns the meaning of the data rules that are exposed. Customer success & accounts (Product Team) is its customer and carries out the off-boarding (Decisions from review, "Which subdomains hold customer off-boarding in each team?"). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved data rules | For each identified kind of customer data: returned to the customer, kept as a company record or deleted | no: kinds of data, never the data | *Proposed:* Once the Records manager has approved them. None is written yet |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* The customer data in scope | Which kinds of customer data the product holds | no: kinds, never the data | Before rules are drafted. Open: the row is one-way and does not carry it (open question 1) |

## Permitted interactions

This is a **published constraint with help to meet it**: retention rules and privacy requirements are among the constraints a team accepts as they are (context-map design rules). It is never a routine approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Customer success & accounts (Product Team) | Read the approved data rules; ask for help to meet them; carry out the off-boarding, returning, keeping or deleting the data its product holds | Treat the rules as an approval or a refusal of an off-boarding; delete data a legal hold covers or a published retention period keeps |
| Records management & retention | Supply the approved data rules and explain them | Return, keep or delete customer data; approve or refuse an off-boarding or a retirement; make its sign-off a step of the team's off-boarding |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Data rules (for customer off-boarding) | Business Support | The Product Team glossary holds "Data rules (for off-boarding)" |
| Legal hold | Business Support | |
| Retention schedule; Retention period | Business Support | |
| Holder (of a record) | Business Support | The Product Team is the holder of the customer data inside its product |
| *Proposed.* Company record | Business Support | Defined as an open question (open question 3) |
| Customer off-boarding | Product Team | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Data rules are asked for and none is approved for the product | `bss.not-found.no-off-boarding-data-rules-published` | Asks Records management & retention for the rules; returns and deletes nothing on an assumed rule |
| *Proposed.* Drafted rules are relied on before approval | `bss.not-ready.off-boarding-data-rules-not-approved` | Waits for the approval |
| The team asks for customer data to be returned, kept or deleted for it | `bss.declined.customer-data-handled-by-its-holder` | Carries the rules out itself |
| The team asks for its off-boarding to be approved | `bss.declined.data-rules-approve-nothing` | Decides and carries out the off-boarding itself |
| *Proposed.* The customer contract and a data rule differ | `bss.undecided.data-rule-against-contract-term` | Stops and raises the open question |
| *Proposed.* Evidence is to be returned | `bss.undecided.off-boarding-data-evidence` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`subscription-end-data-handling.md`](subscription-end-data-handling.md); Product Team side: `pt:capability/customer-off-boarding` (its contract is written in the same run by its own agent; not checked here).
- Specifications: [`../specifications/subscription-end-data-handling.feature`](../specifications/subscription-end-data-handling.feature)
- Rules: [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support domain map, Decisions from review, "Who owns the end of a customer subscription (off-boarding)?" and "Which subdomains hold customer off-boarding in each team?"

## Open questions

1. The row is one-way. How the kinds of customer data a product holds reach Records management & retention, and how evidence of return, keeping and deletion comes back, are not carried by a row.
2. The row ends in Customer success & accounts. For a product's retirement the graph names Product succession & continuity as carrying out the return or deletion, and the decision names DevOps for closing the customer's environment; no row carries the data rules to either. Needs agreement from `pt-product-evolution` and `pt-product-development`.
3. "Company record" is not defined, so what "kept as a company record" obliges the team to do, and where the data is held afterwards, is open.
4. Whether a team may ask for an exception to a data rule is not recorded (compare the privacy requirements policy, open question 1).
5. What the law requires on return and deletion (US federal and the states involved, not listed; Canada after) is not in the RAG.
