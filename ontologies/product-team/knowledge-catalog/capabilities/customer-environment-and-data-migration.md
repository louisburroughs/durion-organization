---
id: pt:catalog/capability/customer-environment-and-data-migration
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/customer-environment-and-data-migration]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 1)
  - pt:catalog/contract/production-infrastructure-operation
  - pt:catalog/contract/team-vendor-exit-planning
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-037)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 11)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-051)
---

# Customer environment and data migration

Setting up a new customer's environment in the product and migrating the customer's data into it as part of customer-specific setup. It does nothing at a vendor exit: stage 4 of "Exiting or replacing a team vendor" uses Vendor data recovery instead (Product Development 11; open register 2, pt2-051; open question 1).

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **DevOps**, in the Product Team's **Product Development** domain (`pt:subdomain/devops`). The decision: "Where does customer-specific setup sit when a new customer starts (configuration, data migration, integration, customer acceptance)? In **Customer onboarding & education**, with the integrations in **Product engineering** and the data migration and environment in **DevOps**" (domain map, Decisions from review).

The graph relates the capability to two other subdomains:

- **Customer onboarding & education** (Product Team, Customer Experience): lead of the customer-specific setup and of the customer's acceptance of it. The context-map row is "Customer onboarding & education | DevOps | Data migration and the environment for a new customer's setup".
- **Product engineering** (Product Team, same domain): building of the integrations for the setup.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Delivery engineer (`pt:role/delivery-engineer`).
- **Contributing:** Onboarding specialist (`pt:role/onboarding-specialist`): coordination of the customer-specific setup and the customer's acceptance. Product engineer (`pt:role/product-engineer`): integrations and migration tooling for the setup.
- **Named on a journey stage, without a graph edge to the capability:** Access administrator (`bss:role/access-administrator`), in "Preparing a new customer's environment", stage 2.

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Environment setup is scripted and AI maps and migrates the data; a role approves the result because each customer's data differs."

## Starts when

- Customer onboarding states the customer-specific setup a new customer needs (`pt:journey/customer-environment-setup`, trigger and stage 1; `pt:journey/customer-onboarding`, stages 2 and 4).

## Ends when

- The customer's environment is in place and its data migrated, the Delivery engineer has approved the result, and the environment is handed back to Customer onboarding for the customer's acceptance (`pt:journey/customer-environment-setup`, outcome and stage 6).
- A result the Delivery engineer declined is not handed back.

The customer's acceptance itself is led in Customer onboarding & education, not here.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **The setup is not led here, and the customer does not accept here.** Customer onboarding & education leads customer-specific setup and the customer's acceptance (Decisions from review, above).
- **Integrations are not built here.** They sit in Product engineering (same decision; `pt:capability/customer-integration-building`).
- **Durion people's access is not granted here.** Their access to the environment is asked for and granted in Identity & access management ([access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md); "Preparing a new customer's environment", stage 2, Access provisioning).
- **The customer's own user accounts are created here at setup**, under Business Support's security policy; Identity & access management covers only Durion people's access. This mirrors the closure (fourth open register, pt4-060, 11 December 2026; contract guarantee 9).
- **A failed or declined migration is rolled back and nothing goes live**; the next step with the customer stays in Customer onboarding & education (third open register, pt3-047; contract guarantee 8).
- **An unaccepted environment is disposed of 30 days after the failure or decline is recorded**, by P-53's method and after a fresh legal-hold check; if the customer asks in writing to retry, it may be kept until the retry, for no more than 90 days in all (P-18, The Board, 11 December 2026; draft, needs evidence; contract guarantee 10).
- **The retention schedule and legal holds reach customer data inside a product** ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)), so they reach migrated data.
- **Data held with a leaving vendor is not recovered or moved here.** That is [Vendor data recovery](vendor-data-recovery.md), in DevOps (Product Development 11; open register 2, pt2-051).

Not settled; each is an open question:

- The data handling rules for migrated customer data (classification, privacy): the journey records the gap.
- The customer does not accept the setup: settled (Customer Experience 1). The setup returns here with a defect list; after correction and the Delivery engineer's approval it goes back for acceptance, and a second refusal goes to Customer success & accounts for a remedy.
- The customer's source data cannot be read (a migration that fails part-way is settled above).

## Rules it depends on

- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (`bss`).
- [The retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss`).

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- The decision on where customer-specific setup sits (quoted above). No policy entry holds it; it belongs with Customer onboarding & education, which leads the setup.
- Business Support's security and privacy policies are constraints the team accepts as they are (context-map design principle 3). Which of them bear on a migration is not linked (open question 2).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/customer-environment-setup`, Preparing a new customer's environment | 2, Provision of the customer's environment and access; 3, Migration of the customer's data |
| `pt:journey/customer-onboarding`, Onboarding a new customer | 4, Provision of the customer environment and data migration |

## Specification

[`../specifications/customer-environment-and-data-migration.feature`](../specifications/customer-environment-and-data-migration.feature)

## Contract

[`../contracts/customer-environment-and-data-migration.md`](../contracts/customer-environment-and-data-migration.md) (draft)

## Open questions

1. **What the capability does at a vendor exit.** The graph describes it as setting up a *new customer's* environment and migrating *the customer's* data in. Stage 4 of "Exiting or replacing a team vendor" is "Return of data and closure of the contract": recovering the team's data from a leaving vendor, and presumably moving it to the replacement. *Settled* (Product Development 11; open register, bss-037 and pt-046; open register 2, pt2-051 and confirmation 16): the recovery of the team's data from a leaving vendor, and its transfer to where the team keeps it, is [Vendor data recovery](vendor-data-recovery.md), another DevOps capability, not this one widened; stage 4 uses it in place of this capability (the graph's `uses` edge was moved on 10 December 2026). Of the three typed edges that tied this capability to stages 3 to 5 of that journey, the second confirmation cycle (10 December 2026) redraws `outside-service-contracting` `precedes` it onto Vendor data recovery (Q-063) and removes it `precedes` `supplier-risk-and-exit-planning` (C-26 item 2); its `parallel_with` `contract-ending-and-transfer-support` is removed and redrawn as `vendor-data-recovery` `requires` it (C-26 item 3; `bss-legal` agreed on 10 December 2026).
2. **Data handling rules for migrated customer data** (classification, privacy) are not linked to the capability (journey gap, `pt:journey/customer-environment-setup`, stage 3). No law is stated here: US federal and state law (states not listed), Canadian federal and provincial law and the customer contracts would bear on it, and no source is in the RAG. Needs agreement from `bss-data-management-security`.
3. **Customer user accounts.** Settled (fourth open register, pt4-060, 11 December 2026): created here at setup, under Business Support's security policy; Identity & access management covers Durion people's access only. Customer off-boarding's open question 9 (`pt:catalog/contract/customer-off-boarding`) is `pt-customer-experience`'s to update.
4. **What the Delivery engineer approves**: the migrated result only, or also the environment before data goes in; and whether the Onboarding specialist's view is a condition.
5. **A failed or partial migration.** Settled: rolled back, nothing goes live (third open register, pt3-047); the unaccepted environment is kept 30 days, or until a written retry within 90 days in all, then disposed of (P-18). A customer that does not accept is settled (Customer Experience 1).
6. **What the setup request must hold.** The row's cross-domain contract is now written by Customer onboarding & education (`pt:catalog/contract/customer-onboarding-education-to-devops-data-migration-and-environment`), and the tool design consumes its setup-request event.
7. **The line with Production infrastructure operation**, which also provides "a customer's environment" (`pt:journey/customer-environment-setup`, stage 2).
