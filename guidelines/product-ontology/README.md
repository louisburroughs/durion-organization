---
id: mgmt:standard/product-ontology-guidelines
status: draft
owner: Management Team (Standards)
proposed_by: Technical Team (Ontology engineering methods)
sources: [mgmt:rag/organizational-operating-model]
---

# Product ontology: rules and guidelines

Every Durion product is built on a **product ontology**: the integrated knowledge, relationships, standards and tools that define a product and let people and AI agents work on it. These guidelines say what a product ontology must contain, how it is built and kept current, who decides what, and how it becomes executable by AI.

> The product ontology is a living product asset, not merely documentation or a prompt library.

## Who this is for, and who decides

| Role | Responsibility |
| --- | --- |
| **Product Team** | Accountable for its product's ontology: builds it, maintains it, approves changes under its own decision rights. This is the [Product Ontology domain](../../ontologies/product-team/domain-models/domain-map.md) of every Product Team: domain modeling, practitioner research, catalog stewardship, and contracts and the MCP tool catalog. |
| **Technical Team** | Owns the methods and tooling in these guidelines and proposes changes to them, through its Knowledge Engineering and AI & Agent Engineering domains. Runs nothing; coaches teams. |
| **Management Team (Standards)** | Approves these guidelines. Only approved rules are binding: an Established rule binds only after one Standards decision, taken by Management Team consensus with the CTO's agreement and recorded with its reasons (Management decisions, Shared Operations 1; carried through by open-register item mgmt-052). The Established or Proposed tag of each rule is unchanged. |
| **Business Support Team** | Owns the security, privacy and records policies these guidelines refer to, and advises on contracts, licensing and IP |

## How to read the rules

Each rule is tagged by how settled it is, following the operating model:

- **Established:** current Durion practice. Follow it.
- **Proposed:** recommended practice that still needs ratification. Follow it unless your team has a reason not to, and record that reason.

Words like *must* and *should* are used in their ordinary sense: *must* for established rules, *should* for proposed ones.

## Contents

| Guide | What it covers |
| --- | --- |
| [1. Structure](01-structure.md) | The four components (RAG, knowledge graph, knowledge catalog, MCP tools), the repository layout and identifiers |
| [2. Building lifecycle](02-lifecycle.md) | The eight steps from strategic domain modeling to implementation, and how they iterate |
| [3. Knowledge authority and change control](03-knowledge-authority.md) | Evidence versus approved knowledge, the four kinds of rule, stewardship, decision records, and how a change in meaning flows to code |
| [4. Practitioner research](04-practitioner-research.md) | AI-assisted interviews and observation, and their safeguards |
| [5. Contracts and MCP tools](05-contracts-and-tools.md) | Capability and cross-domain contracts, API documentation, `permissions.yaml`, keeping the MCP catalog in sync, runtime decisions over the ontology and publishing it as a revision |
| [6. Quality and safeguards](06-quality.md) | Provenance, coverage, freshness, consistency and the checks to run |
| [7. Domain agents](07-domain-agents.md) | One agent per domain, who may invent, cross-referencing agents on shared topics, research sources and jurisdiction |
| [8. How to build a product ontology](08-how-to-build.md) | A step-by-step guide, from drawing the organization and what it produces to building the tools, writing it as an Open Knowledge Format (OKF) v0.3 bundle |
| [9. Capabilities, roles and journeys](09-capabilities-and-roles.md) | Where a responsibility sits versus who carries it: candidate capabilities, roles, accountable and contributing roles; journeys from trigger to outcome and the steps to build them; and the generated capability, role and journey maps |

## The rules on one page

1. A product ontology has four components: RAG, knowledge graph, knowledge catalog and MCP tools. *(Established)*
2. **The catalog is authoritative; RAG is evidence.** Research findings never become policy on their own. *(Established)*
3. **Update the catalog before changing business behavior.** *(Established)*
4. Work domain-first: model the domain and its boundaries before implementation, and treat the lifecycle as iterative, not a waterfall. *(Established)*
5. Domain agents propose; **human stewards decide meaning** and validate substantive decisions. AI-generated work stays subject to human accountability. *(Established)*
6. Don't treat a plausible AI-generated rule as an established industry fact. *(Established)*
7. APIs and events implement domain relationships; they don't define their semantics. *(Established)*
8. Every API operation carries complete OpenAPI documentation and a `permissions.yaml` entry, and the MCP catalog is regenerated from them automatically. *(Established)*
   - *Under review, with a replacement proposed:* Every API operation is defined in the ontology first. Its OpenAPI description, its `permissions.yaml` entry and its MCP tool are generated from the published ontology revision, never written by hand, and the pipeline rejects an incomplete one. *(Proposed: replaces the Established text above only when Standards approves it; until then both stand.)*
9. Enforce authorization at execution time; filtering the tool list is not access control. *(Established)*
10. Keep architecture decisions in ADRs, linked to the business decisions they implement. *(Established)*
11. Use stable identifiers, typed relationships and recorded provenance, status, owner and approval history. *(Proposed)*
12. Record material behavioral choices as Domain Decision Records (DDRs). *(Proposed: favored, not yet mandated)*
13. Practitioner research needs informed consent, minimal sensitive data, restricted access and defined retention. *(Proposed)*
14. CI rejects missing or stale API documentation and permission entries, and checks contract compatibility. *(Proposed)*
15. Treat the curated catalog as proprietary intellectual capital by default. Reuse generic knowledge only where authorized, and don't assume rights to third-party reference material. *(Established)*
16. **Only domain agents may invent,** only to answer the question put to them and only inside their own domain, and they label it as a proposal. All other agents and tooling work only from the ontology and cited sources. *(Proposed)*
17. Agents that cover the same topic, in the product or across teams, cross-reference each other and report contradictions for a human to resolve. They don't pick a winner. *(Proposed)*
18. **The US is primary, Canada secondary, global goals in the background.** Every external constraint records its jurisdiction. Apply US law first, say where Canada differs, and never present one country's rule as universal. *(Proposed)*
19. **Domains and subdomains say where a responsibility sits; they don't act.** Who does the work is a role, and a role is a named set of responsibilities, not a person or a position. *(Proposed)*
20. Every capability belongs to one subdomain and records what each other domain it spans contributes or receives. Once roles exist, it has one accountable role, and other roles may contribute. *(Proposed)*
21. **Record each steward decision where it is owned, and carry it through in the same change:** the domain map's decisions table, the context-map links it implies on both sides, the graph and the generated views. List the knock-on effects you leave for later. *(Proposed)*
22. Readable views (capability, role and journey maps, domain agents, indexes) are generated from the graph and the domain map, never edited by hand, and CI checks that they are current. *(Proposed)*
23. **Journeys show how work flows** from a trigger to an outcome through stages that use capabilities and involve roles from any team. Each journey sits in the domain that answers for its outcome, there is one journey per flow, every capability is used by at least one journey, and a stage with no fitting capability or an open question is marked as a gap. *(Proposed)*
24. **Describe a journey that several groups run once, as an abstract journey, and each group's own journey as a kind of it.** The abstract journey names shared capabilities and *slots*; each group fills a slot with its own capability. Any other difference is recorded on the group's journey with a reason and a decision, and a difference that is not recorded is treated as drift and fails the check. *(Proposed)*
25. A product ontology's graph can be exported to RDF by a published mapping, and checks that span the graph can be written in a form any stack can run (for example SHACL shapes or SPARQL queries). The Technical Team supplies the mapping, shapes and query templates as a service; a Product Team may use its own tooling. *(Proposed)*
26. A product that chooses tools or decisions at run time reads the ontology only from a published, validated, generated revision, through read-only views and one decision interface that works with any provider, and never writes to it. A model's choice is a proposal until checked and authorized: it grants no permission and never raises a capability above its mode (guide 5). *(Proposed)*
27. **A product's stack is a binding, not a rule.** Technology choices live in a versioned binding and its ADRs, generated from the approved ontology and contracts. A binding never changes meaning, generated code is never hand-edited, and each library has a build-or-buy record. Approved standards and rules stay technology-neutral, and the business, data and UI layers name no technology. The Technical Team's Go and Angular bindings are a reference architecture: a product adopts one by its own ADR, or chooses another, and pins its OpenAPI dialect in that ADR. *(Proposed)*

## Status

Draft, drawn from the [Organizational and Operating Model (Rev 9)](../../ontologies/management/rag/sources/Durion_Organizational_Operating_Model_Rev9.md), sections 03 to 08. The operating model lists these as decisions to ratify before scaling: ontology stewardship, approval and publication boundaries; practitioner research safeguards; DDR adoption; and language-portable API documentation and tool catalog validation practices. The first Product Team's ontology is meant to pilot them.

Rules 16 to 18 don't come from the operating model. They come from decisions made in December 2026 for this repository's own domain agents ([`.claude/README.md`](../../.claude/README.md)), and are proposed here so that product ontologies work the same way.

Rules 19 to 23 don't come from the operating model either. They come from how this repository's own ontology was built in December 2026: the candidate capabilities, roles and journeys in the team graphs, the decisions recorded in the team domain maps (including the Management Team's "Does a subdomain say who does the work?"), and the working agreements in [`CLAUDE.md`](../../CLAUDE.md). Guides [3](03-knowledge-authority.md), [7](07-domain-agents.md) and [9](09-capabilities-and-roles.md) describe them.

Rule 24 comes from the Management Team's decisions of 4 and 5 December 2026 (one hiring journey shape for all four teams; abstract shapes held in the Management Team's graph) and the method the Technical Team's Knowledge Engineering domain proposed for them. [Guide 9](09-capabilities-and-roles.md) describes it.

Rule 25 comes from The Board's decision of 11 December 2026 on the Technical Team's semantic-tooling proposal (Technical domain map, Decisions from review), in the wording the reviewers suggested. It names no tool a Product Team must use. Guides [3](03-knowledge-authority.md), [6](06-quality.md) and [8](08-how-to-build.md) describe it. Like every proposed rule, it waits for the Standards subdomain's approval.

Rule 26 comes from The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review), which confirmed the Technical Team's consensus wording. Guides [5](05-contracts-and-tools.md) and [8](08-how-to-build.md) describe it, with smaller additions in guides [1](01-structure.md), [3](03-knowledge-authority.md) and [6](06-quality.md). It applies only to a product that chooses tools or decisions at run time, and names no product or provider. It rests on one piece of evidence (`tech:rag/ontology-driven-ai-orchestration-v2`), and no product has run it yet. This repository's own decisions on its tooling stay as they are. Like every proposed rule, it waits for the Standards subdomain's approval.

Rule 8's proposed replacement comes from The Board's decisions of 17 December 2026 on the backend and frontend ontology specifications (Technical domain map, Decisions from review): contracts are written first, everywhere, and every product generates its OpenAPI from its ontology. The *Established* text stays until the Standards subdomain approves the replacement. Two approved engineering principles still say the API description (EP-OPS-06) and the permissions (EP-SEC-06) are generated from the code; a version 2 of each, in which only the source moves, is proposed to Standards in the same change ([`EP-V2-PROPOSAL.md`](../../ontologies/technical/domain-models/reviews/tool-implementation-spec/EP-V2-PROPOSAL.md)). Guides [5](05-contracts-and-tools.md) and [8](08-how-to-build.md) describe it. *(Proposed)*

Rule 27 comes from the same decisions of 17 December 2026: technology names may appear in the guides, the Go and Angular bindings are a reference architecture that SilverGraph and the rewrite adopt by their own ADRs while other products may choose, and each product pins its OpenAPI dialect in an ADR from a Technical reference profile. It also rests on the engineering principles' own technology neutrality (approved as standards by The Board on 15 December 2026). A binding version stays *trial* until it has been generated and measured on SilverGraph and one pilot. Guides [5](05-contracts-and-tools.md), [6](06-quality.md) and [8](08-how-to-build.md) describe it. Like every proposed rule, it waits for the Standards subdomain's approval. *(Proposed)*
