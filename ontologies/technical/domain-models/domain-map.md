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

- **Practices and tooling, not execution.** The Technical Team runs nothing in production. Product Teams build, deploy and run their own products with what the Technical Team provides. Both keep their own sandboxes: Product Teams for product development, the Technical Team for tools development.
- **Demonstrate, don't police.** It shows what is technically possible rather than policing architectural choices. Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding.

"Innovation begins anywhere; the Technical Team helps make it reusable."

<a href="diagrams/domain-map.svg"><img src="diagrams/domain-map.svg" alt="Technical Team domain map: 24 subdomains grouped into six domains" width="100%"></a>

## Domains and subdomains

### Experimentation & Innovation
The innovation lifecycle from the operating model: discover, share, experiment, generalize, validate, package and disseminate. Discovery usually happens in a Product Team.

| Subdomain | Responsibility |
| --- | --- |
| Technology research & experiments | Investigating new technologies, tools and methods through practical experiments, including innovations Product Teams discover |
| Generalization & validation | Turning a team-specific innovation into something general, and testing that it works beyond its origin |
| Packaging & dissemination | Packaging validated innovations, documenting them and helping other teams adopt them |
| Technology portability & migration methods | Ways to transfer applications between technologies without losing their ontology |
| Tools-development sandboxes | The non-production environments where the Technical Team develops and tests tools. Product Teams keep their own sandboxes for product development. |

### Knowledge Engineering
Methods and tooling for building product ontologies. Each Product Team remains accountable for its own ontology.

| Subdomain | Responsibility |
| --- | --- |
| Ontology engineering methods | The domain-first lifecycle: strategic domain modeling, decomposition and context mapping, the knowledge graph and the authoritative catalog |
| Shared semantic model registry | A registry of semantic models and domain knowledge that can be reused where products' domains and meanings are compatible, with the methods for reusing them. **The team that built a model governs it**; the Technical Team keeps the registry and helps others adopt it. |
| Practitioner research methods | Methods and safeguards for AI-assisted interviews and observation of domain practitioners |
| Specification & contract methods | User stories into capabilities, Gherkin acceptance criteria, capability and cross-domain contracts, ADR and DDR practice |
| Ontology quality & validation tooling | Tooling that measures product ontologies' coverage, freshness and consistency |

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
| Technical standards | Proposing architectural and coding standards. The Management Team's Standards subdomain approves them; only approved standards bind teams. |
| Reusable frameworks & components | Maintained shared frameworks and components that products embed |
| Component sourcing (build or buy) | Deciding whether to source or build components. Billing stays **standardized** across products, most likely as a third-party service so that card data (PCI compliance) and sales-tax handling stay with the provider. |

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
| Advancement & transfer pathways | Clear criteria and paths to advance. Moving to another team needs that team to select the member: a Product Team, or the Business Support Team. |

## Scope decisions

| Area | Decision |
| --- | --- |
| Architecture & platform services | Practices and tooling only. Product Teams carry out the work for their own products. |
| DevOps, CI/CD & reliability | Practices and tooling only. Product Teams build, deploy and run their own products. |
| Billing | One standard billing service for every product, most likely a third party to keep PCI compliance and sales-tax handling out of Durion. The Technical Team sources it and provides the integration each product embeds. Business Support Finance collects revenue centrally. |
| Security, identity & compliance | Moved to the Business Support Team (Data Management & Security). The Technical Team applies its policies in standards and tooling. |
| Production operations | None. The Technical Team runs only its own tools-development sandboxes. |

## Decisions from review

| Question | Decision |
| --- | --- |
| Who approves technical standards? | The Management Team's **Standards** subdomain. Only approved standards are binding. |
| Lab environments | Both keep sandboxes: Product Teams for product development, the Technical Team for tools development. |
| Who governs shared semantic models? | **The team that built the model.** The Technical Team keeps the registry. |
| Who decides a transfer? | The member must be **selected** by a Product Team or the Business Support Team. |
| Billing component | **Standardized**, most likely a third-party service, to avoid PCI compliance and sales-tax handling. |
| Tooling for this repository | Not the Technical Team. The organization ontology repository belongs to the **Management Team**. |

There are no open questions left from review.

## Connections and coupling

How the subdomains connect, the coupling between domains, and the interfaces with external parties and the other Durion teams are in [`context-map.md`](context-map.md).
