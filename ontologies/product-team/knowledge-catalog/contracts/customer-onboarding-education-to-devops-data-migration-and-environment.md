---
id: pt:catalog/contract/customer-onboarding-education-to-devops-data-migration-and-environment
status: accepted
steward: pt:role/onboarding-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/customer-onboarding-education
  to: pt:subdomain/devops
  carries: "Data migration and the environment for a new customer's setup"
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/customer-onboarding-education, pt:subdomain/devops, pt:capability/customer-onboarding, pt:capability/customer-environment-and-data-migration]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/customer-specific-setup-led-in-customer-onboarding-education
  - pt:catalog/contract/customer-onboarding
  - pt:catalog/contract/customer-environment-and-data-migration
  - bss:catalog/policy/access-follows-access-policy
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-18, P-53)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-021)
---

# Customer onboarding & education to DevOps, data migration and the environment: cross-domain contract

Promises DevOps (Product Team, Product Development domain) that a setup request it receives from Customer onboarding & education (Customer Experience domain) states the environment and the data migration a customer's setup calls for, recorded by the Onboarding specialist, and that Customer onboarding & education keeps leading the setup and its acceptance. The link is inside one team but between two of its domains, so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Customer onboarding & education | DevOps | Data migration and the environment for a new customer's setup | DevOps does the data migration and the environment" (`ontologies/product-team/domain-models/context-map.md`).

The graph gives the same link as the capability's relation to DevOps: "the data migration and the environment of a customer-specific setup" (`pt:capability/customer-onboarding` relates_to `pt:subdomain/devops`). The context map's section 2 names no between-domains pattern for Customer Experience and Product Development (open question 4).

## Owner

Customer onboarding & education (Product Team, Customer Experience) owns the meaning of the setup request: what the customer needs set up, on its agreed terms. It is the row's "From" side and leads customer-specific setup ([policy](../policies/customer-specific-setup-led-in-customer-onboarding-education.md)). DevOps is its customer and owns the environment, the migration and its result. The providing ("From") side stewards this contract, and a change needs the consent of DevOps's agent (The Board, approval round 6, 16 December 2026). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The setup request | The customer-specific setup a customer needs from DevOps: its environment and the data to be migrated | *Proposed:* Open: yes where the customer is a person or a contact person is named; held in Customer onboarding & education | Once the Onboarding specialist has recorded the onboarding plan and setup requirements (`pt:catalog/contract/customer-onboarding`, precondition 2 and guarantee 1) |
| *Proposed.* The customer's data to be migrated | The data the customer brings | Open: yes where it holds personal data, not known in advance | Open: how it arrives from the customer (open question 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The migration result, approved | The customer's environment with its data migrated, and what was and was not migrated, approved by the Delivery engineer | *Proposed:* Open, as the customer's data; held in DevOps | Before the setup is put to the customer for acceptance (`pt:catalog/contract/customer-onboarding`, precondition 3; `pt:catalog/contract/customer-environment-and-data-migration`, guarantees 1 and 2) |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team. It is not an approval gate: DevOps does not ask Customer onboarding & education's leave to run its environment, and Customer onboarding & education does not approve DevOps's work; the Delivery engineer approves the migration result in DevOps.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Customer onboarding & education (Onboarding specialist) | State the setup request; receive the approved migration result; put the setup to the customer for acceptance | Set up the environment or migrate the data itself; put the setup to the customer before the approved result is handed back; grant access to the environment (`bss:catalog/policy/access-follows-access-policy`) |
| DevOps (Delivery engineer) | Set up the environment and migrate the data; approve or decline the migration result; hand the approved result back | Lead the setup or record the customer's acceptance (`pt:catalog/contract/customer-environment-and-data-migration`, guarantee 3); set up or migrate with no setup stated |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Setup request | pt | Already in the Product Team glossary (proposed name) |
| *Proposed.* Migration result | pt | Already in the Product Team glossary (proposed name) |
| *Proposed.* Customer environment | pt | Already in the Product Team glossary (candidate term) |
| Customer-specific setup | pt | In the Product Team glossary (domain-map wording) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| DevOps is asked to set up or migrate and no setup has been stated | `pt.not-ready.customer-setup-not-stated` | Has the Onboarding specialist state the setup |
| Customer onboarding & education is to put the setup for acceptance and the Delivery engineer has not approved the migration result | `pt.not-ready.migration-result-not-approved` | Customer onboarding & education waits for the approval |
| DevOps is asked to lead the setup or record the customer's acceptance | `pt.not-permitted.customer-setup-step-done-where-it-sits` | Takes it to Customer onboarding & education |
| Customer onboarding & education is asked to set up the environment or migrate the data itself | `pt.not-permitted.setup-part-done-in-devops-or-product-engineering` | Asks it of DevOps over this contract |
| *Proposed.* The customer's data is to pass and its handling rules must be known | `pt.undecided.migrated-customer-data-handling-rules` | Both sides stop and raise the open question |
| A failed or unaccepted customer environment is to be disposed of before 30 days have passed since the failure or decline was recorded, or while a retry the customer asked for in writing is pending (90 days at most in all) | `pt.not-ready.unaccepted-environment-period-not-passed` | DevOps keeps the environment and disposes of it only once the period has passed, with the P-53 method and a fresh legal-hold check (P-18, fourth open register, draft, needs evidence; open register 5, pt5-021). A first non-acceptance returns the setup with a defect list, and a second refusal goes to Customer success & accounts for a remedy (steward survey, Customer Experience 1; `pt:catalog/contract/customer-onboarding`, guarantee 8). `pt.undecided.failed-migration-or-unaccepted-setup` is no longer raised here and is for the steward to retire |

## Links

- Capability contracts on each side: Customer onboarding & education: [`customer-onboarding.md`](customer-onboarding.md). DevOps: [`customer-environment-and-data-migration.md`](customer-environment-and-data-migration.md).
- Specifications: [`../specifications/customer-onboarding.feature`](../specifications/customer-onboarding.feature), [`../specifications/customer-environment-and-data-migration.feature`](../specifications/customer-environment-and-data-migration.feature)
- Rules: [`../policies/customer-specific-setup-led-in-customer-onboarding-education.md`](../policies/customer-specific-setup-led-in-customer-onboarding-education.md), [`access-follows-access-policy`](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md)
- Decisions: Product Team domain map, Decisions from review, "Where does customer-specific setup sit when a new customer starts (configuration, data migration, integration, customer acceptance)?"

## Open questions

1. *Settled (The Board, 16 December 2026, approval round 6):* the providing side, Customer onboarding & education, stewards it; a change still needs DevOps's consent.
2. How the customer's data reaches DevOps (through Customer onboarding & education, or straight from the customer), and which classification and privacy rules govern it. No law is stated; none is in the RAG (US federal and state first, then Canada).
3. What the setup request must hold.
4. The context map's section 2 names no between-domains pattern for Customer Experience and Product Development; this contract treats the row as an agreed message.
5. The row speaks of "a new customer's setup"; whether it also carries the additional setup of an expanded account (`pt:journey/account-expansion`, stage 4) is not recorded. An expansion goes through setup only when it needs it, and the setup is agreed before the subscription changes (steward survey, Customer Experience 2 and Go-to-Market 15).
