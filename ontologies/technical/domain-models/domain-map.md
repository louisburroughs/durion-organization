---
id: tech:model/domain-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Technical Team domain map

## Purpose

The Technical Team is Durion's **experimentation laboratory and talent development environment**. It researches and builds what helps the autonomous Product Teams succeed (ontology and knowledge-engineering methods, AI and agent tooling, architecture practices, delivery tooling and reusable components), and it develops people, including new hires whose capabilities are still being assessed.

Two rules shape every subdomain:

- **Practices and tooling, not execution.** The Technical Team runs nothing in production. Product Teams build, deploy and run their own products with what the Technical Team provides.
- **Demonstrate, don't police.** It shows what is technically possible rather than policing architectural choices. Adoption is driven by demonstrated value. Only standards approved by the Management Team are binding.

"Innovation begins anywhere; the Technical Team helps make it reusable."

<a href="diagrams/domain-map.svg"><img src="diagrams/domain-map.svg" alt="Technical Team domain map: 23 subdomains grouped into six domains" width="100%"></a>

## Domains and subdomains

### Experimentation & Innovation
The innovation lifecycle from the operating model: discover, share, experiment, generalize, validate, package and disseminate. Discovery usually happens in a Product Team.

| Subdomain | Responsibility |
| --- | --- |
| Technology research & experiments | Investigating new technologies, tools and methods through practical experiments, including innovations Product Teams discover |
| Generalization & validation | Turning a team-specific innovation into something general, and testing that it works beyond its origin |
| Packaging & dissemination | Packaging validated innovations, documenting them and helping other teams adopt them |
| Technology portability & migration methods | Ways to transfer applications between technologies without losing their ontology |

### Knowledge Engineering
Methods and tooling for building product ontologies. Each Product Team remains accountable for its own ontology.

| Subdomain | Responsibility |
| --- | --- |
| Ontology engineering methods | The domain-first lifecycle: strategic domain modeling, decomposition and context mapping, the knowledge graph and the authoritative catalog |
| Common semantic models | Reusable domain knowledge and semantic models shared where products' domains and meanings are compatible |
| Practitioner research methods | Methods and safeguards for AI-assisted interviews and observation of domain practitioners |
| Specification & contract methods | User stories into capabilities, Gherkin acceptance criteria, capability and cross-domain contracts, ADR and DDR practice |
| Ontology quality & validation tooling | Measuring coverage, freshness and consistency; validators such as the knowledge-graph checks |

### AI & Agent Engineering

| Subdomain | Responsibility |
| --- | --- |
| Domain agent methods | How domain agents research, find ambiguities and propose rules, with human stewards deciding meaning |
| MCP tool generation | Portable generators that turn OpenAPI and `permissions.yaml` into the MCP tool catalog, and validation of generators for other languages |
| Automation & agent tooling | Agent frameworks, automation tools and their integration with models |

### Architecture & Standards

| Subdomain | Responsibility |
| --- | --- |
| Reference architectures & patterns | Proven architectures and patterns teams can adopt, including how to observe them |
| Architecture decision practice (ADRs) | How architecture decisions are recorded and linked to the business decisions they implement |
| Technical standards | Proposing architectural and coding standards. The Management Team approves them; only approved standards bind teams. |
| Reusable frameworks & components | Maintained shared frameworks and components that products embed |
| Component sourcing (build or buy) | Deciding whether to source or build components, including the billing component embedded in each product |

### Delivery Practices & Tooling
Product Teams run their own pipelines and operations. The Technical Team provides the practices and the tooling.

| Subdomain | Responsibility |
| --- | --- |
| CI/CD practices & pipeline tooling | Pipeline tooling and practices, including checks that reject missing or stale documentation and permissions and that refresh the MCP catalog |
| Reliability & observability practices | Reliability practices and monitoring tooling that teams operate themselves |
| API documentation & contract tooling | Swagger/OpenAPI documentation standards, generation of `OpenAPI.yaml`, and contract compatibility checks |

### Talent Development
The operating model's safeguard: enough experienced mentors, and clear advancement and transfer criteria, so the Technical Team is neither a second-class team nor a permanent holding area.

| Subdomain | Responsibility |
| --- | --- |
| Onboarding & capability assessment | Welcoming new hires and developing employees, and assessing their capabilities |
| Mentoring & skill growth | Mentoring and learning, much of it through real experiments |
| Advancement & transfer pathways | Clear criteria and paths to advance or move into a Product Team |

## Scope decisions

| Area | Decision |
| --- | --- |
| Architecture & platform services | Practices and tooling only. Product Teams carry out the work for their own products. |
| DevOps, CI/CD & reliability | Practices and tooling only. Product Teams build, deploy and run their own products. |
| Billing component | Sourced or built by the Technical Team, embedded in each product. Each product runs its own billing; Business Support Finance collects revenue centrally. |
| Security, identity & compliance | Moved to the Business Support Team (Data Management & Security). The Technical Team applies its policies in standards and tooling. |
| Production operations | None. The Technical Team runs nothing in production. |

## Open questions

1. **Are technical standards binding?** The operating model says the Technical Team demonstrates rather than polices, but also that architectural and coding standards govern implementation. This model assumes standards bind only once the Management Team approves them. Is that right, and is approval with Governance or with Standards?
2. **Lab environments.** Running nothing in production still leaves sandboxes and experiment environments. Does the Technical Team run those, or do Product Teams host experiments?
3. **Who stewards common semantic models?** Each Product Team owns its ontology. When a model is shared by several products, does the Technical Team steward it, or the team that first built it?
4. **Transfer decisions.** When a Technical Team member is ready to move, who decides: the receiving Product Team (which hires its own members), the Management Team, or both?
5. **Billing component variants.** One shared billing component for every product, or a sourced option per product?
6. **Tooling for this repository.** Should the Technical Team own the tooling for the organization ontologies themselves (for example the graph validator), as part of ontology quality and validation tooling?

## Connections and coupling

How the subdomains connect, the coupling between domains, and the interfaces with external parties and the other Durion teams are in [`context-map.md`](context-map.md).
