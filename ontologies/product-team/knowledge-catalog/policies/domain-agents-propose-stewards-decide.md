---
id: pt:catalog/policy/domain-agents-propose-stewards-decide
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [pt:capability/domain-agent-scoping, pt:subdomain/domain-modeling-context-mapping, pt:subdomain/catalog-stewardship-change-control]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/07-domain-agents.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Domain agents propose; human stewards decide meaning

Draft. Not agreed until the steward approves it.

The product's domain agents research, document and propose; the meaning of the product's ontology, and every substantive decision in it, is decided by a person.

## Statement

1. **Agents propose.** A domain agent researches, identifies ambiguities and proposes application rules and permitted configuration choices; what it writes is a proposal.
2. **Stewards decide meaning.** Human stewards validate definitions, decisions and exceptions, resolve meaning and validate substantive decisions. Nothing an agent writes becomes the product's approved meaning without them.
3. **AI-generated work stays subject to human accountability**, and a plausible AI-generated rule is not treated as an established industry fact.

## Where it comes from

- Operating model (a working draft, evidence and not policy), section 03, "Stewardship and continuity": "Domain agents research and document knowledge; human stewards validate definitions, decisions and exceptions." Section 04, step 6, "Agent-assisted domain engineering": "Give domain agents scoped knowledge, RAG and specifications. Let them research alternatives, identify ambiguities and propose application rules and permitted configuration choices. Human stewards resolve meaning and validate substantive decisions." Section 03: "AI-generated work remains subject to human accountability." Section 06: "Do not treat plausible AI-generated rules as established industry facts."
- Product ontology guidelines, rules 5 and 6 (*Established*): "Domain agents propose; human stewards decide meaning and validate substantive decisions. AI-generated work stays subject to human accountability." "Don't treat a plausible AI-generated rule as an established industry fact." Guide 7, "Who decides" (*Proposed*).

## Standing of this entry

Draft. A policy, not an invariant: a choice about who decides the product's meaning, which a recorded decision could change. The guidelines are themselves a draft approved by no Management Team decision recorded here. It states no law.

## What this entry does not say

- Who the steward is for each domain, or whether meaning is approved by the Catalog steward alone or by the team by consensus (gap in `pt:journey/meaning-approval`, stage 4; operating model: "Substantive changes require approval under the team's agreed decision rights").
- Whether the approved AI agent standards apply to the agents that draft the ontology, or only to the product's agent in production (gap in `pt:journey/existing-product-ontology-build`, stage 21; see [the team owns and oversees its own AI agent](team-owns-and-oversees-its-own-ai-agent.md)).
- What a domain agent may do unattended.

## Governs

- [`../capabilities/domain-agent-scoping.md`](../capabilities/domain-agent-scoping.md)
