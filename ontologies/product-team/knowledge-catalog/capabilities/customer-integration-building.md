---
id: pt:catalog/capability/customer-integration-building
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/customer-integration-building]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/customer-environment-and-data-migration
  - pt:catalog/contract/customer-environment-and-data-migration
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 10)
---

# Customer integration building

Building the integrations that a new customer's customer-specific setup calls for.

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product engineering**, in the Product Team's **Product Development** domain (`pt:subdomain/product-engineering`). The decision: "Where does customer-specific setup sit when a new customer starts (configuration, data migration, integration, customer acceptance)? In **Customer onboarding & education**, with the integrations in **Product engineering** and the data migration and environment in **DevOps**" (domain map, Decisions from review).

The graph relates the capability to two other subdomains:

- **Customer onboarding & education** (Product Team, Customer Experience): "lead of the customer-specific setup; statement of which integrations it needs". The context-map row is "Customer onboarding & education | Product engineering | Integration work for a new customer's setup | Customer onboarding & education leads customer-specific setup; Product engineering does the integrations".
- **DevOps** (Product Team, same domain): "provision of the customer's environment the integrations run in".

Product engineering builds "to the approved catalog and contracts" (domain map, Product engineering), and what it builds is deployed in DevOps (context map, "Product engineering | DevOps | releases | The team deploys what it builds").

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Product engineer (`pt:role/product-engineer`).
- **Contributing:** Onboarding specialist (`pt:role/onboarding-specialist`): statement of the integrations the customer-specific setup needs. Delivery engineer (`pt:role/delivery-engineer`): the customer environment the integrations run in.

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with AI-assisted as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "AI builds the integration to the contract; a role approves it and deals with the customer's technical people where needed."

## Starts when

- Customer onboarding has stated which integrations the customer-specific setup needs (graph edge to Customer onboarding & education; `pt:journey/customer-environment-setup`, stage 1 and stage 4; `pt:journey/customer-onboarding`, stages 2 and 5), and
- the customer's environment the integrations run in has been provided in DevOps (graph edge to DevOps; output "The environment the integrations run in" of `pt:catalog/contract/customer-environment-and-data-migration`).

## Ends when

- The integrations are built, the Product engineer has approved them, DevOps has deployed them through Release deployment (decided 7 December 2026, Product Development 9), and they are handed back to Customer onboarding as part of the setup for the customer's acceptance (`pt:journey/customer-environment-setup`, stage 4 and stage 6, "Hand-back for customer acceptance").
- An integration the Product engineer declined is not handed back.

The customer's acceptance itself is led in Customer onboarding & education, not here.

## Exceptions

Settled by a recorded decision, a context-map row or a catalog rule:

- **The setup is not led here, and the customer does not accept here.** Customer onboarding & education leads customer-specific setup and the customer's acceptance (Decisions from review, above).
- **The environment and data migration are not done here.** They sit in DevOps (same decision; `pt:capability/customer-environment-and-data-migration`).
- **Nothing is deployed to production here.** Deploying what the team builds sits in DevOps (context-map row "Product engineering | DevOps | releases").
- **Access is not granted here.** Access to the customer's environment is granted in Identity & access management ([access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md)).
- **The retention schedule and legal holds reach customer data inside a product** ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)), so they reach data an integration carries or holds.
- **Release and running.** An integration is deployed through Release deployment before the hand-back; DevOps then runs it and SRE supports it like the rest of the product (Product Development 9; needs agreement from `pt-customer-experience`).
- **The customer's people and systems.** Customer onboarding & education leads and arranges contact with a new customer's people; Product engineering connects to the customer's systems on its own external-party row through an anti-corruption layer (Product Development 10; the row is not yet in the context map).

- **An integration that cannot be built, or that the customer does not accept** (for example, because the customer's system offers nothing to connect to): nothing is released or changed in production; Customer onboarding & education decides with the customer what follows (third open register, pt3-047, 10 December 2026; contract guarantee 8).

Not settled; each is an open question:

- The data handling rules for customer data an integration carries (classification, privacy).

## Rules it depends on

- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (`bss`).
- [The retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss`).

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- The decision on where customer-specific setup sits (quoted above). No policy entry holds it; it belongs with Customer onboarding & education, which leads the setup.
- Business Support's security and privacy policies and Management-approved standards are constraints the team accepts as they are (context-map design principles). Which of them bear on an integration is not linked (open questions 2 and 6).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/customer-environment-setup`, Preparing a new customer's environment | 4, Building of the customer's integrations |
| `pt:journey/customer-onboarding`, Onboarding a new customer | 5, Building of customer integrations |

## Specification

[`../specifications/customer-integration-building.feature`](../specifications/customer-integration-building.feature)

## Contract

[`../contracts/customer-integration-building.md`](../contracts/customer-integration-building.md) (draft)

## Open questions

1. **How Product engineering reaches the customer's technical people and systems.** The graph's mode reason says the approving role "deals with the customer's technical people where needed", but the context map has no external-party row between customers and Product engineering, and every external interface goes through an anti-corruption layer. Settled on 7 December 2026 (Product Development 10): people through Customer onboarding & education, systems on Product engineering's own external-party row with an anti-corruption layer; the row is still to be added to the context map.
2. **Data handling rules for customer data an integration carries** (classification, privacy): not linked. No law is stated here: US federal and state law (states not listed), Canadian federal and provincial law and the customer contracts would bear on it, and no source is in the RAG. Needs agreement from `bss-data-management-security`.
3. **What the integration request must hold**, and the cross-domain contract for the row "Customer onboarding & education | Product engineering": none is written. Existing contracts take the row's "From" side as the owner of what is exposed, which makes it Customer onboarding & education's to write.
4. **An integration that cannot be built, or that the customer does not accept.** Settled (third open register, pt3-047, 10 December 2026, with `pt-customer-experience`'s consent): nothing is released or changed in production; whether it is redone, dropped or the setup changed is decided with the customer in Customer onboarding & education. `pt.undecided.integration-unbuildable-or-unaccepted` is retired; the stage 6 gap of `pt:journey/customer-onboarding` that cites it is for the steward.
5. **Release and running.** Settled on 7 December 2026 (Product Development 9): deployed through Release deployment before the hand-back; run in DevOps, supported in SRE.
6. **Which approved standards bind an integration.** No approved standard is written (`pt.undecided.approved-standards-not-written`).
7. **What the Product engineer approves**, and whether the Onboarding specialist's or the Delivery engineer's view is a condition.
