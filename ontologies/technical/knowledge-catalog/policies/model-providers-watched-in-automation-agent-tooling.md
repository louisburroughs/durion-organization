---
id: tech:catalog/policy/model-providers-watched-in-automation-agent-tooling
status: accepted
steward: tech:role/model-provider-watcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [tech:capability/model-provider-watch, tech:subdomain/automation-agent-tooling]
rule_kind: application-policy
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
---

# AI model providers are watched in Automation & agent tooling, which tells the teams; each Product Team reports its own agents' risk

Watching AI model providers for model changes and end of support sits in the Technical Team, and the teams are told. The risk of a product's own AI agents stays the Product Team's to report.

## Statement

1. Watching AI model providers sits in the Technical Team's Automation & agent tooling. The teams are told from there when a model changes or is ending.
2. Each Product Team reports its own agents' risk to Enterprise risk (Management Team), as it does other product risk. The watch does not replace that report.

## Where it comes from

- Technical Team domain map, Decisions from review: "Who watches the risk from AI agents and from the AI model providers they depend on? **Split by ownership.** Each **Product Team** reports its own agents' risk to **Enterprise risk**, as it does other product risk. The Technical Team's **Automation & agent tooling** watches model providers and tells the teams when a model changes or is ending." (`ontologies/technical/domain-models/domain-map.md`). The Product Team and Management domain maps record the same row.
- Technical Team domain map, AI & Agent Engineering, Automation & agent tooling: "... and watching AI model providers for model changes and end of support."
- Technical Team context map, section 4, Product Teams: "Automation & agent tooling | Notice when an AI model provider changes a model or ends support | Out to the team". Product Team context map: "Product engineering | Notice when an AI model provider changes a model or ends support | Into the Product Team".
- The graph places statement 1 as the candidate capability `tech:capability/model-provider-watch` (`props.basis: map`).
- Which product depends on which model is read from each product's shipped-component record (Technical decisions, Architecture & Standards 9).
- Procurement (Management Team) holds the shared contract with an AI model provider and each team gets its own account under it; the first team holds the account until Procurement lists the vendor as shared; the Technical Team keeps selecting the provider (Technical decisions, AI & Agent Engineering 7; Management decisions, Shared Operations 7).

## Standing of this entry

A policy, not an invariant: a choice about where a responsibility sits, which a recorded decision could change. The domain maps cited are themselves `status: draft`. Statement 2 is the Product Teams' and the Management Team's side of the same decision; it is restated here only to mark where the watch stops, and no entry for it exists in their catalogs yet.

## What this entry does not say

- Which AI model providers and which models are watched.
- How far ahead of a change or an ending a team is told, or whether migration guidance is part of what it is told.
- Whether what the watch sees is also reported to Enterprise risk by the Technical Team (open question 10 of `tech:catalog/capability/technical-risk-reporting`).
- Any law on AI systems or on notice of changes to them (US, Canada or elsewhere): none is in the RAG.

## Governs

- [`../capabilities/model-provider-watch.md`](../capabilities/model-provider-watch.md)
