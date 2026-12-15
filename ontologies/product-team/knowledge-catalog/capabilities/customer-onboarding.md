---
id: pt:catalog/capability/customer-onboarding
status: accepted
steward: pt:role/onboarding-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-onboarding]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/customer-specific-setup-led-in-customer-onboarding-education
  - pt:catalog/contract/customer-environment-and-data-migration
  - pt:catalog/contract/new-account-handover
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/contract/account-expansion
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 10)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-060)
---

# Customer onboarding

Taking a new customer from a signed account to first productive use of the product, including leading the customer-specific setup (configuration, data migration, integration and customer acceptance). (Graph description; candidate capability, `props.basis: map`.)

This entry is written for *Expanding an existing customer account* (`pt:journey/account-expansion`, stage 4, "Additional setup"), where the same capability does the additional setup an expanded subscription calls for. Its home journey, *Onboarding a new customer* (`pt:journey/customer-onboarding`), was read for its general shape.

## Where it sits

Customer onboarding & education subdomain, Customer Experience domain, Product Team (domain map; Decisions from review, "Who onboards customers and writes user guides and help content?"). (A subdomain says where the responsibility lives; it does not act.) Customer-specific setup is led here, with the integrations in Product engineering and the data migration and environment in DevOps ([policy](../policies/customer-specific-setup-led-in-customer-onboarding-education.md)); both are in the Product Development domain, so what passes to them crosses a domain boundary over the context-map rows "Integration work for a new customer's setup" and "Data migration and the environment for a new customer's setup" ([cross-domain contracts](../contracts/customer-onboarding-education-to-devops-data-migration-and-environment.md), [and](../contracts/customer-onboarding-education-to-product-engineering-integration-work.md)).

It shares one model of customer, account, request and feedback with Customer success & accounts and the rest of Customer Experience (context map, section 2, "Customer Experience | Shared kernel"). The graph relates it to Sales & customer contracts ("hand-over of new accounts to be onboarded"), but no context-map row carries anything from Sales & customer contracts or Pricing & subscriptions to this subdomain (open question 4).

## Roles

- Accountable: Onboarding specialist (`pt:role/onboarding-specialist`).
- Contributing: Account executive (`pt:role/account-executive`): "Handover of newly signed customers and their agreed terms"; Customer success partner (`pt:role/customer-success-partner`): "Take-over of the ongoing relationship after onboarding"; Education content author (`pt:role/education-content-author`): "Onboarding guides and training material".
- At stage 4 of `pt:journey/account-expansion` the journey map names the Onboarding specialist.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-assisted. Provider: in-house. Reason: "Customer-specific setup, migration and acceptance need a person coordinating with the customer and other subdomains; AI handles routine steps."

## Starts when

A customer has agreed terms that call for customer-specific setup:

- a won customer and its agreed terms are handed over from sales (`pt:journey/customer-onboarding`, trigger and stage 1); or
- an existing customer's expansion calls for additional setup (`pt:journey/account-expansion`, stage 4, before Subscription order handling at stage 5; the setup is agreed before the subscription changes, steward survey, Go-to-Market 15). Only an expansion that needs new configuration, data migration or integration goes through setup: it is asked for in Customer success & accounts, and the scope is confirmed here, in Customer onboarding & education (Decisions from review, steward survey, Customer Experience 2).

## Ends when

Onboarding of a new customer ends when the customer has accepted its setup and its users have had their first training; the ongoing relationship then sits with Customer success & accounts (`pt:journey/customer-onboarding`, outcome; Decisions from review, steward survey, Customer Experience 1). Acceptance is the customer's sign-off against acceptance criteria agreed when setup starts. For an expansion, the additional setup has been accepted and the training that follows it given; the customer never left Customer success & accounts, so nothing is handed over (`pt:journey/account-expansion`, outcome; Customer Experience 1 and 2).

## Exceptions

Settled by a recorded decision, the maps or a catalog contract:

- The customer's environment and data migration are done in DevOps and its integrations in Product engineering, not here; this capability states what they must do and receives what they hand back ([policy](../policies/customer-specific-setup-led-in-customer-onboarding-education.md)).
- A setup is not offered for the customer's acceptance while a migration result the Delivery engineer has not approved is outstanding (`pt:catalog/contract/customer-environment-and-data-migration`, guarantee 2).
- Onboarding agrees no terms and changes no subscription: terms are agreed in Customer terms negotiation and the subscription changed in Subscription order handling (`pt:journey/account-expansion`, stages 3 and 5; `pt:catalog/contract/account-expansion`, guarantee 4). Something the customer asks for that its agreed terms do not cover is brought to the Customer success partner, where an expansion opportunity may start (`pt:journey/account-expansion`, trigger: "a customer request").
- Access to the customer's environment is not granted here ([access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md)).
- **Customer acceptance** is a sign-off against criteria agreed with the customer when setup starts. A first non-acceptance returns the setup with a defect list; a second refusal goes to Customer success & accounts for a remedy (Decisions from review, steward survey, Customer Experience 1). Remedies such as service credits and refunds are decided there, within the team pricing limit.
- **An expansion with no new configuration, migration or integration** does not pass through setup. One that does is asked for by Customer success & accounts, and its scope is confirmed here (Customer Experience 2).
- **Training follows acceptance**, for a new customer and for an expansion alike (Customer Experience 1 and 2).

Not settled; each is an open question:

- How the agreed terms reach this subdomain (open question 4).
- Which rules govern the customer's data on its way to migration (open question 5).

## Rules it depends on

- [Customer-specific setup is led in Customer onboarding & education](../policies/customer-specific-setup-led-in-customer-onboarding-education.md) (draft; from the domain map's Decisions from review).
- [Access follows the access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (Business Support Team, draft).
- [Retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): reaches the customer's data and the onboarding record; no period is stated.
- That a person leads the setup and puts it to the customer rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: a customer's data moved into its environment may be personal data. Any privacy rule on it (US federal and the law of the customers' states, which are not listed; then Canada, federal and provincial) is not stated here: the RAG holds no source for it.

## Used by

- `pt:journey/account-expansion` (*Expanding an existing customer account*), stage 4, "Additional setup". This entry is written for it.
- Also, per the graph and not covered in depth: `pt:journey/customer-onboarding` (stages 2, 3, 6 and 8), `pt:journey/customer-environment-setup` (stages 1 and 6), `pt:journey/customer-experience-design` (stage 5).

## Specification

[`../specifications/customer-onboarding.feature`](../specifications/customer-onboarding.feature)

## Contract

[`../contracts/customer-onboarding.md`](../contracts/customer-onboarding.md) (draft). Cross-domain contracts it owns: [data migration and the environment](../contracts/customer-onboarding-education-to-devops-data-migration-and-environment.md), [integration work](../contracts/customer-onboarding-education-to-product-engineering-integration-work.md).

## Open questions

1. **Customer acceptance.** Settled (steward survey, Customer Experience 1): a sign-off against criteria agreed when setup starts; a non-acceptance returns setup with a defect list, a second refusal goes to Customer success & accounts for a remedy. Still open: what remedies other than a service credit or refund exist.
2. **Additional setup on an expansion.** Settled (Customer Experience 2): only an expansion that needs new configuration, migration or integration goes through setup, asked for by Customer success & accounts with its scope confirmed here.
3. **End of onboarding.** Settled (Customer Experience 1): onboarding ends at acceptance plus first training; an existing customer stays with Customer success & accounts.
4. **How the agreed terms arrive.** No context-map row from Sales & customer contracts or Pricing & subscriptions to Customer onboarding & education (`pt.undecided.handover-to-onboarding-not-agreed`, already raised by New account handover). Through Customer success & accounts (shared kernel) is possible but not recorded.
5. **The customer's data on its way to migration.** How it arrives from the customer and which classification and privacy rules apply (journey gap at stage 3 of `pt:journey/customer-environment-setup`).
6. **Order of setup and training.** Settled (Customer Experience 2): training follows acceptance in an expansion as for a new customer. In `pt:journey/account-expansion` setup is stage 4 and training stage 6 (open register, pt-079).
7. **What comes back from Product engineering.** Settled (steward survey, Product Development 9): an integration is approved by the Product engineer role and deployed by DevOps through Release deployment before it is handed back. Still open: what the hand-back carries. Contact with the customer's people is led and arranged in Customer onboarding & education; the connection to the customer's systems is made in Product engineering, on its own row (Product Development 10).
8. **The customer's users' access** to the environment. Settled (open register 4, pt4-060): the customer's own user accounts at setup are created in Customer environment and data migration (DevOps), under Business Support's security policy, as part of the setup onboarding asks for; Identity & access management covers only Durion people's access. `pt.undecided.customer-access-on-environment-setup` retires.
9. **No context-map row runs from Customer onboarding & education to Customers**: the setup is put to the customer for acceptance on no recorded link.
