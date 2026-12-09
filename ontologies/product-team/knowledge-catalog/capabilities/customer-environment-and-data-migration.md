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
---

# Customer environment and data migration

Setting up a new customer's environment in the product and migrating the customer's data into it as part of customer-specific setup. The journey "Exiting or replacing a team vendor" also names it at stage 4 ("Return of data and closure of the contract"); what it does there is not recorded (open question 1).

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
- **Named on a journey stage, without a graph edge to the capability:** Team purchasing coordinator (`pt:role/team-purchasing-coordinator`) and Contract counsel (Business Support Team), in "Exiting or replacing a team vendor", stage 4; Access administrator (`bss:role/access-administrator`), in "Preparing a new customer's environment", stage 2.

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Environment setup is scripted and AI maps and migrates the data; a role approves the result because each customer's data differs."

## Starts when

- Customer onboarding states the customer-specific setup a new customer needs (`pt:journey/customer-environment-setup`, trigger and stage 1; `pt:journey/customer-onboarding`, stages 2 and 4).
- In "Exiting or replacing a team vendor": the replacement is contracted and data is to be returned from the leaving vendor (`pt:journey/team-vendor-exit`, stages 3 and 4). Open: what starts it there (open question 1).

## Ends when

- The customer's environment is in place and its data migrated, the Delivery engineer has approved the result, and the environment is handed back to Customer onboarding for the customer's acceptance (`pt:journey/customer-environment-setup`, outcome and stage 6).
- A result the Delivery engineer declined is not handed back.

The customer's acceptance itself is led in Customer onboarding & education, not here.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **The setup is not led here, and the customer does not accept here.** Customer onboarding & education leads customer-specific setup and the customer's acceptance (Decisions from review, above).
- **Integrations are not built here.** They sit in Product engineering (same decision; `pt:capability/customer-integration-building`).
- **Access is not granted here.** Access to the environment is asked for and granted in Identity & access management ([access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md); "Preparing a new customer's environment", stage 2, Access provisioning).
- **The retention schedule and legal holds reach customer data inside a product** ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)), so they reach migrated data.

Not settled; each is an open question:

- The data handling rules for migrated customer data (classification, privacy): the journey records the gap.
- The customer does not accept the setup: settled (Customer Experience 1). The setup returns here with a defect list; after correction and the Delivery engineer's approval it goes back for acceptance, and a second refusal goes to Customer success & accounts for a remedy.
- A migration fails part-way, or the customer's source data cannot be read.
- What the capability does when a team vendor is exited.

## Rules it depends on

- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (`bss`).
- [The retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss`).

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- The decision on where customer-specific setup sits (quoted above). No policy entry holds it; it belongs with Customer onboarding & education, which leads the setup.
- Business Support's security and privacy policies are constraints the team accepts as they are (context-map design principle 3). Which of them bear on a migration is not linked (open question 2).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/team-vendor-exit`, Exiting or replacing a team vendor | 4, Return of data and closure of the contract |
| `pt:journey/customer-environment-setup`, Preparing a new customer's environment | 2, Provision of the customer's environment and access; 3, Migration of the customer's data |
| `pt:journey/customer-onboarding`, Onboarding a new customer | 4, Provision of the customer environment and data migration |

## Specification

[`../specifications/customer-environment-and-data-migration.feature`](../specifications/customer-environment-and-data-migration.feature)

## Contract

[`../contracts/customer-environment-and-data-migration.md`](../contracts/customer-environment-and-data-migration.md) (draft)

## Open questions

1. **What the capability does at a vendor exit.** The graph describes it as setting up a *new customer's* environment and migrating *the customer's* data in. Stage 4 of "Exiting or replacing a team vendor" is "Return of data and closure of the contract": recovering the team's data from a leaving vendor, and presumably moving it to the replacement. *Partly settled* (open register, bss-037 and pt-046; confirmed 9 December 2026): the recovery of the team's data from a leaving vendor is [Vendor data recovery](vendor-data-recovery.md), another DevOps capability, not this one widened. Whether this capability does anything at stage 4 (moving the recovered data into the replacement vendor's service) is not decided, and the graph's `uses` edge at stage 4 is not changed by the register. No scenario is written for it.
2. **Data handling rules for migrated customer data** (classification, privacy) are not linked to the capability (journey gap, `pt:journey/customer-environment-setup`, stage 3). No law is stated here: US federal and state law (states not listed), Canadian federal and provincial law and the customer contracts would bear on it, and no source is in the RAG. Needs agreement from `bss-data-management-security`.
3. **Customer user accounts.** Whether the customer's users' access to its environment falls under Identity & access management or the Product Team alone (the same gap as in customer off-boarding, `pt:catalog/contract/customer-off-boarding`, open question 9).
4. **What the Delivery engineer approves**: the migrated result only, or also the environment before data goes in; and whether the Onboarding specialist's view is a condition.
5. **A failed or partial migration**: whether the environment is kept, redone or removed. A customer that does not accept is settled (Customer Experience 1).
6. **What the setup request must hold**, and the wording of the context-map row: it runs from Customer onboarding & education to DevOps and names what DevOps does, so which side owns what crosses is not plain. No cross-domain contract exists for the row.
7. **The line with Production infrastructure operation**, which also provides "a customer's environment" (`pt:journey/customer-environment-setup`, stage 2).
