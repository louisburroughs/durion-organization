---
id: pt:catalog/capability/customer-onboarding
status: draft
steward: TBD
version: 0.1.0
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
---

# Customer onboarding

Taking a new customer from a signed account to first productive use of the product, including leading the customer-specific setup (configuration, data migration, integration and customer acceptance). (Graph description; candidate capability, `props.basis: map`.)

This entry is written for *Expanding an existing customer account* (`pt:journey/account-expansion`, stage 5, "Additional setup and training"), where the same capability does the additional setup an expanded subscription calls for. Its home journey, *Onboarding a new customer* (`pt:journey/customer-onboarding`), was read for its general shape.

## Where it sits

Customer onboarding & education subdomain, Customer Experience domain, Product Team (domain map; Decisions from review, "Who onboards customers and writes user guides and help content?"). (A subdomain says where the responsibility lives; it does not act.) Customer-specific setup is led here, with the integrations in Product engineering and the data migration and environment in DevOps ([policy](../policies/customer-specific-setup-led-in-customer-onboarding-education.md)); both are in the Product Development domain, so what passes to them crosses a domain boundary over the context-map rows "Integration work for a new customer's setup" and "Data migration and the environment for a new customer's setup" ([cross-domain contracts](../contracts/customer-onboarding-education-to-devops-data-migration-and-environment.md), [and](../contracts/customer-onboarding-education-to-product-engineering-integration-work.md)).

It shares one model of customer, account, request and feedback with Customer success & accounts and the rest of Customer Experience (context map, section 2, "Customer Experience | Shared kernel"). The graph relates it to Sales & customer contracts ("hand-over of new accounts to be onboarded"), but no context-map row carries anything from Sales & customer contracts or Pricing & subscriptions to this subdomain (open question 4).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Onboarding specialist (`pt:role/onboarding-specialist`).
- Contributing: Account executive (`pt:role/account-executive`): "Handover of newly signed customers and their agreed terms"; Customer success partner (`pt:role/customer-success-partner`): "Take-over of the ongoing relationship after onboarding"; Education content author (`pt:role/education-content-author`): "Onboarding guides and training material".
- At stage 5 of `pt:journey/account-expansion` the journey map names the Onboarding specialist and the Education content author.

## How it is done

Candidate, from the graph. Mode: AI-assisted. Provider: in-house. Reason: "Customer-specific setup, migration and acceptance need a person coordinating with the customer and other subdomains; AI handles routine steps."

## Starts when

A customer has agreed terms that call for customer-specific setup:

- a won customer and its agreed terms are handed over from sales (`pt:journey/customer-onboarding`, trigger and stage 1); or
- an existing customer's subscription has been changed on expanded terms (`pt:journey/account-expansion`, stage 4, Subscription order handling) and the expansion calls for additional setup (stage 5). The journey's outcome is "any extra setup is done": not every expansion calls for setup, and no source says who decides that one does (open question 2).

## Ends when

The customer has accepted its setup and the ongoing relationship sits with Customer success & accounts (`pt:journey/customer-onboarding`, outcome). Both halves are open: what acceptance requires and what follows a customer that does not accept (gap at stage 6), and when onboarding ends (gap at stage 8) (open questions 1 and 3). For an expansion, the additional setup is done (`pt:journey/account-expansion`, outcome).

## Exceptions

Settled by a recorded decision, the maps or a catalog contract:

- The customer's environment and data migration are done in DevOps and its integrations in Product engineering, not here; this capability states what they must do and receives what they hand back ([policy](../policies/customer-specific-setup-led-in-customer-onboarding-education.md)).
- A setup is not offered for the customer's acceptance while a migration result the Delivery engineer has not approved is outstanding (`pt:catalog/contract/customer-environment-and-data-migration`, guarantee 2).
- Onboarding agrees no terms and changes no subscription: terms are agreed in Customer terms negotiation and the subscription changed in Subscription order handling (`pt:journey/account-expansion`, stages 3 and 4; `pt:catalog/contract/account-expansion`, guarantee 4). Something the customer asks for that its agreed terms do not cover is brought to the Customer success partner, where an expansion opportunity may start (`pt:journey/account-expansion`, trigger: "a customer request").
- Access to the customer's environment is not granted here ([access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md)).

Not settled; each is an open question:

- What customer acceptance requires, and what follows when the customer does not accept (open question 1).
- Whether every expansion passes through this capability, and who decides that one calls for additional setup (open question 2).
- When onboarding ends and passes to Customer success & accounts (open question 3).
- How the agreed terms reach this subdomain (open question 4).
- Which rules govern the customer's data on its way to migration (open question 5).

## Rules it depends on

- [Customer-specific setup is led in Customer onboarding & education](../policies/customer-specific-setup-led-in-customer-onboarding-education.md) (draft; from the domain map's Decisions from review).
- [Access follows the access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (Business Support Team, draft).
- [Retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): reaches the customer's data and the onboarding record; no period is stated.
- That a person leads the setup and puts it to the customer rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: a customer's data moved into its environment may be personal data. Any privacy rule on it (US federal and the law of the customers' states, which are not listed; then Canada, federal and provincial) is not stated here: the RAG holds no source for it.

## Used by

- `pt:journey/account-expansion` (*Expanding an existing customer account*), stage 5, "Additional setup and training", beside Customer training delivery. This entry is written for it.
- Also, per the graph and not covered in depth: `pt:journey/customer-onboarding` (stages 2, 3, 6 and 8), `pt:journey/customer-environment-setup` (stages 1 and 6), `pt:journey/customer-experience-design` (stage 5).

## Specification

[`../specifications/customer-onboarding.feature`](../specifications/customer-onboarding.feature)

## Contract

[`../contracts/customer-onboarding.md`](../contracts/customer-onboarding.md) (draft). Cross-domain contracts it owns: [data migration and the environment](../contracts/customer-onboarding-education-to-devops-data-migration-and-environment.md), [integration work](../contracts/customer-onboarding-education-to-product-engineering-integration-work.md).

## Open questions

1. **Customer acceptance.** What the customer accepts, against what criteria, and what follows when it does not (gap at stage 6 of `pt:journey/customer-onboarding`; `pt.undecided.failed-migration-or-unaccepted-setup` on the DevOps side).
2. **Additional setup on an expansion.** Whether every expansion passes through stage 5 of `pt:journey/account-expansion` or only one that calls for setup, and whether the Customer success partner or the Onboarding specialist decides that it does. The domain-map decision is worded for "a new customer".
3. **End of onboarding.** When it ends and the relationship passes to Customer success & accounts (gap at stage 8 of `pt:journey/customer-onboarding`); for an existing customer the relationship never left it.
4. **How the agreed terms arrive.** No context-map row from Sales & customer contracts or Pricing & subscriptions to Customer onboarding & education (`pt.undecided.handover-to-onboarding-not-agreed`, already raised by New account handover). Through Customer success & accounts (shared kernel) is possible but not recorded.
5. **The customer's data on its way to migration.** How it arrives from the customer and which classification and privacy rules apply (journey gap at stage 3 of `pt:journey/customer-environment-setup`).
6. **Order of setup and training.** In `pt:journey/customer-onboarding` training (stage 7) follows acceptance (stage 6); in `pt:journey/account-expansion` both are at stage 5 with no order.
7. **What comes back from Product engineering.** Customer integration building has no catalog contract; whether an integration is approved before it is handed back is stated only in the graph's mode reason.
8. **The customer's users' access** to the environment: Identity & access management or the Product Team alone (`pt.undecided.customer-access-on-environment-setup`).
9. **No context-map row runs from Customer onboarding & education to Customers**: the setup is put to the customer for acceptance on no recorded link.
