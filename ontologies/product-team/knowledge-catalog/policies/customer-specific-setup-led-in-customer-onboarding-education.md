---
id: pt:catalog/policy/customer-specific-setup-led-in-customer-onboarding-education
status: accepted
steward: pt:role/onboarding-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/customer-onboarding, pt:subdomain/customer-onboarding-education, pt:subdomain/product-engineering, pt:subdomain/devops]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Customer-specific setup is led in Customer onboarding & education, with the integrations in Product engineering and the data migration and environment in DevOps

When a customer starts, the setup that customer needs is led in one place in the team, and two parts of it are done in another domain.

## Statement

1. Customer-specific setup (configuration, data migration, integration and customer acceptance) sits in Customer onboarding & education, which leads it.
2. The integrations a customer-specific setup calls for are done in Product engineering.
3. The data migration, the environment and the user accounts a customer-specific setup calls for are done in DevOps.
4. An account expansion goes through customer-specific setup only when it needs new configuration, migration or integration. Customer success & accounts asks for it, and Customer onboarding & education confirms the scope. Training follows acceptance, as it does for a new customer.

## Where it comes from

- Product Team domain map, Decisions from review: "Where does customer-specific setup sit when a new customer starts (configuration, data migration, integration, customer acceptance)? In **Customer onboarding & education**, with the integrations in **Product engineering** and the data migration and environment in **DevOps**." (`ontologies/product-team/domain-models/domain-map.md`).
- Domain map, Customer Experience, Customer onboarding & education: "Also leading customer-specific setup (configuration, data migration, integration, customer acceptance), for new customers and for expansions that need it, with Product engineering and DevOps."
- Point 3's user accounts: domain map, DevOps ("setting up a new customer's environment, data migration and user accounts").
- Point 4: Product Team steward survey decisions, row "Customer Experience 2" (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Context map, section 1: "Customer onboarding & education | Product engineering | Integration work for a new customer's setup | Customer onboarding & education leads customer-specific setup; Product engineering does the integrations" and "Customer onboarding & education | DevOps | Data migration and the environment for a new customer's setup | DevOps does the data migration and the environment".
- The graph places it as the candidate capability `pt:capability/customer-onboarding` (`props.basis: map`), with relations to Product engineering ("the integrations of a customer-specific setup") and DevOps ("the data migration and the environment of a customer-specific setup").

## Standing of this entry

A policy, not an invariant: a choice about where a responsibility sits, which a recorded decision could change. The domain map cited is itself `status: draft`.

## What this entry does not say

- What customer acceptance requires, or what follows when a customer does not accept (gap at stage 6 of `pt:journey/customer-onboarding`).
- When onboarding ends and the relationship passes to Customer success & accounts (gap at stage 8 of the same journey).
- Which rules govern a customer's data while it is migrated (classification, privacy), or any law on it (US or Canada): none is linked or in the RAG.

## Governs

- [`../capabilities/customer-onboarding.md`](../capabilities/customer-onboarding.md)
