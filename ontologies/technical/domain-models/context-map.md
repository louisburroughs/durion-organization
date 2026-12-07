---
id: tech:model/context-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Technical Team context map

How the Technical Team's subdomains depend on each other, how its domains couple, and how it connects to external parties and the other Durion teams. The domains and subdomains are defined in [`domain-map.md`](domain-map.md).

## Design principles

1. **Practices and tooling, not execution.** Every interface with a Product Team carries methods, tooling, templates, reusable assets or people. Nothing the Technical Team provides needs it to run anything in production; it runs only its own tools-development sandboxes.
2. **Demonstrate, don't police.** Product Teams adopt Technical Team assets because they work (open host service). The only binding constraints are standards the Management Team's Standards subdomain has approved, and Business Support's security and privacy policies.
3. **Generalize at the boundary.** An innovation from a Product Team arrives in that team's terms. The Technical Team translates it into a general, reusable asset (an anti-corruption layer), so no product's internal model leaks into what other teams reuse.
4. **Tight inside, loose between.** Subdomains inside one domain share a model. Between domains, only agreed messages cross.

## 1. Subdomain connections

<a href="diagrams/subdomain-connections.svg"><img src="diagrams/subdomain-connections.svg" alt="Technical Team subdomain connections: 28 links between 30 subdomains in seven domains" width="100%"></a>

Click the diagram to open it full size.

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Technology research & experiments | Generalization & validation | promising results | Only results that hold up are generalized |
| Generalization & validation | Packaging & dissemination | validated innovations | Validated innovations are packaged for others |
| Packaging & dissemination | Reusable frameworks & components | reusable components | Packaged assets become maintained components |
| Technology research & experiments | Technology portability & migration methods | transfer experiments | Experiments test moving applications between technologies |
| Technology portability & migration methods | Reference architectures & patterns | portability patterns | Portability lessons shape reference architectures |
| Ontology engineering methods | Shared semantic model registry | modeling method | Shared models are built and registered with the same method |
| Practitioner research methods | Ontology engineering methods | practitioner evidence | Research methods feed the modeling lifecycle |
| Ontology engineering methods | Specification & contract methods | specification practice | Specifications follow from the domain model |
| Specification & contract methods | API documentation & contract tooling | capability & cross-domain contracts | Contracts become documented APIs |
| Ontology engineering methods | Ontology quality & validation tooling | quality criteria | Quality checks test what the method requires |
| Shared semantic model registry | Packaging & dissemination | shared models for reuse | Registered models are packaged for reuse across products |
| Ontology engineering methods | Domain agent methods | knowledge-engineering method | Domain agents follow the knowledge-engineering lifecycle |
| Practitioner research methods | Domain agent methods | interview & observation agents | Agents conduct structured interviews and observation |
| API documentation & contract tooling | MCP tool generation | OpenAPI.yaml, permissions.yaml | OpenAPI and permission files are the inputs to MCP generation |
| Domain agent methods | Automation & agent tooling | agent tooling | Agent methods become tooling |
| Reference architectures & patterns | Technical standards | proven patterns | Proven patterns become proposed standards |
| Architecture decision practice (ADRs) | Technical standards | decisions | Decisions inform standards |
| Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components | Bought or built components join the reusable set |
| Technical standards | API documentation & contract tooling | API documentation standards | Standards set how APIs are documented |
| Reference architectures & patterns | Reliability & observability practices | observability patterns | Architectures include how to observe them |
| Ontology quality & validation tooling | CI/CD practices & pipeline tooling | ontology checks | Ontology checks run in pipelines |
| MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh | The tool catalog is refreshed on every delivery |
| Technical standards | CI/CD practices & pipeline tooling | standards checks | Pipelines reject missing or stale documentation and permissions |
| Automation & agent tooling | CI/CD practices & pipeline tooling | automation | Automation runs in the pipelines teams operate |
| Onboarding & capability assessment | Mentoring & skill growth | development plans | Assessment sets each person's development plan |
| Mentoring & skill growth | Advancement & transfer pathways | readiness | Growth leads to advancement or transfer |
| Technology research & experiments | Mentoring & skill growth (both ways) | learning through experiments | Members learn by doing experiments, and experiments gain from their learning |
| Tools-development sandboxes | Technology research & experiments | sandboxes for experiments | Tools are developed and tested in the Technical Team's own sandboxes, not in production |

Design systems & UX practices and the five Team Management subdomains have no recorded links inside the team yet.

## 2. Domain coupling

<a href="diagrams/domain-coupling.svg"><img src="diagrams/domain-coupling.svg" alt="Technical Team domain coupling: integration pattern between domains and with Product Teams and the Management Team" width="100%"></a>

Click the diagram to open it full size.

### Inside each domain

| Domain | Coupling | Shared model |
| --- | --- | --- |
| Experimentation & Innovation | Shared kernel | Experiment, innovation, reusable asset, adoption |
| Knowledge Engineering | Shared kernel | Ontology component (RAG, graph, catalog, tools), specification, contract, registered model |
| AI & Agent Engineering | Shared kernel | Agent, tool, generator, permission mapping |
| Architecture & Standards | Shared kernel | Pattern, decision, standard, component |
| Delivery Practices & Tooling | Partnership | Pipeline, check, contract, signal |
| Talent Development | Partnership | Member, capability, development plan, pathway |
| Team Management | Partnership | Member, responsibility, commitment, work item, decision (as in a Product Team's Management domain) |

### Between domains

| Upstream → downstream | Pattern | Why |
| --- | --- | --- |
| Product Teams → Experimentation & Innovation | **ACL in Experimentation & Innovation** | Innovations arrive in a team's own terms and are generalized before anyone else reuses them. |
| Experimentation & Innovation → Product Teams | **Open host service** | Packaged assets are published once. Teams adopt them because they help, not because they must. |
| Knowledge Engineering → Product Teams | **Open host service** | Methods, templates and coaching. Each team stays accountable for its own ontology. |
| Delivery Practices & Tooling → Product Teams | **Open host service** | Tooling the teams run themselves. |
| Knowledge Engineering ↔ AI & Agent Engineering | Partnership | Domain agents apply the knowledge-engineering methods. |
| Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling | Customer–supplier | Ontology checks, contracts, MCP generation and standards all end up as pipeline tooling. |
| Experimentation & Innovation → Architecture & Standards | Customer–supplier | Packaged components join the reusable frameworks. |
| Talent Development ↔ Experimentation & Innovation | Partnership | People learn through experiments, and experiments gain from their learning. |
| Architecture & Standards → Management Team | Customer–supplier | The Technical Team proposes standards; the Management Team's Standards subdomain approves them. |
| Management Team → Product Teams | **Conformist**, approved standards only | Approved standards bind every team. Proposals that aren't approved stay advice. |

## 3. External parties

Every external interface goes through an anti-corruption layer. A vendor's product model or a specification's own vocabulary is translated into Durion's reusable assets and standards at the edge.

<a href="diagrams/context-map-external.svg"><img src="diagrams/context-map-external.svg" alt="Technical Team external parties: seven external parties and the subdomains they deal with" width="100%"></a>

Click the diagram to open it full size.

| External party | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Technology vendors & open-source communities | Component sourcing (build or buy) | components, licences | Two-way |
| Technology vendors & open-source communities | Technology research & experiments | tools to evaluate | Two-way |
| Billing service providers | Component sourcing (build or buy) | standard billing service | Two-way |
| AI model providers | Domain agent methods | models, APIs | Two-way |
| AI model providers | Automation & agent tooling | models, APIs | Two-way |
| Specification bodies OpenAPI · MCP · OKF | API documentation & contract tooling | OpenAPI specification | Into the Technical Team |
| Specification bodies OpenAPI · MCP · OKF | MCP tool generation | MCP specification | Into the Technical Team |
| Specification bodies OpenAPI · MCP · OKF | Shared semantic model registry | knowledge formats | Into the Technical Team |
| Universities & research community | Technology research & experiments | research partnerships | Two-way |
| Universities & research community | Onboarding & capability assessment | graduate hires | Into the Technical Team |
| Domain practitioners | Practitioner research methods | method pilots | Two-way |
| Training providers | Mentoring & skill growth | courses, certifications | Two-way |

## 4. Other Durion teams

<a href="diagrams/context-map-teams.svg"><img src="diagrams/context-map-teams.svg" alt="Technical Team interfaces with the Product Teams, the Business Support Team and the Management Team" width="100%"></a>

Click the diagram to open it full size.

### Product Teams

Product Teams are where innovation is discovered and where everything the Technical Team provides is used. They run their own products, pipelines and billing.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Technology research & experiments | innovations discovered locally | Into the Technical Team |
| Packaging & dissemination | packaged reusable assets | Out to the team |
| Technology portability & migration methods | technology transfer support | Two-way |
| Ontology engineering methods | ontology methods, coaching | Out to the team |
| Practitioner research methods | practitioner research methods | Out to the team |
| Specification & contract methods | specification & contract templates | Out to the team |
| Ontology quality & validation tooling | ontology validation tooling | Out to the team |
| Domain agent methods | domain agent methods | Out to the team |
| MCP tool generation | MCP generators | Out to the team |
| Reference architectures & patterns | reference architectures | Out to the team |
| Technical standards | technical standards | Out to the team |
| Reusable frameworks & components | frameworks, standard billing integration | Out to the team |
| Design systems & UX practices | design methods & systems | Out to the team |
| Shared semantic model registry | shared model registry; originating team governs | Two-way |
| CI/CD practices & pipeline tooling | pipeline tooling, CI checks | Out to the team |
| Reliability & observability practices | observability practices & tooling | Out to the team |
| Advancement & transfer pathways | members available for selection | Out to the team |
| Automation & agent tooling | Tools that automate customer off-boarding | Out to the team |
| Automation & agent tooling | Notice when an AI model provider changes a model or ends support | Out to the team |
| Ontology quality & validation tooling | The method for checking that a rule is right | Out to the team |

### Business Support Team

Business Support sets the security and privacy policies the Technical Team builds into its standards and tooling. The Technical Team is also a customer of Business Support's services.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Advancement & transfer pathways | members available for selection | Out to the team |
| Technical standards | security policies | Into the Technical Team |
| Shared semantic model registry | data catalog, stewardship | Two-way |
| Automation & agent tooling | access requests | Two-way |
| Mentoring & skill growth | coaching | Into the Technical Team |
| Packaging & dissemination | service catalog | Two-way |
| Automation & agent tooling | The customer off-boarding process the tools automate | Into the Technical Team |
| Project management | Kaizen and gemba walks for sharing process improvements between teams | Two-way |
| Consensus decisions & escalation | Consensus facilitation when the team's own hiring consensus fails | Two-way |

### Management Team

The Management Team approves standards, receives technical priorities and risk, and, because it runs revenue collection, sets the billing requirements the standard billing service must meet.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Component sourcing (build or buy) | billing requirements ⇄ standard billing service | Two-way |
| Packaging & dissemination | service agreements: research, tools, methods | Two-way |
| Technical standards | proposed ⇄ approved standards (Standards) | Two-way |
| Technology research & experiments | technical priorities | Into the Technical Team |
| Architecture decision practice (ADRs) | technical risk; risk insight back | Two-way |
| Onboarding & capability assessment | new hires placed | Into the Technical Team |
| Advancement & transfer pathways | advancement & transfer outcomes | Out to the team |
| Technical standards | AI agent and backup-and-recovery requirements proposed for approval | Out to the team |
| Component sourcing (build or buy) | Selection of vendors every product depends on | Out to the team |
| Consensus decisions & escalation | Emergency referrals to the Management Team; its emergency declaration and coordination back | Two-way |
| Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into the Technical Team |
| Team budget & profit-share allocation | Expense and company-card spend reported against the team's budget | Into the Technical Team |
| Membership & hiring | A team member's resignation, passed on for the employment side | Out to the team |
| Technical standards | Proposals to retire a standard, and advice on a team's request for an exception | Out to the team |
| Technology portability & migration methods | The method for a mandatory change every team must make by a fixed date | Out to the team |
| CI/CD practices & pipeline tooling | The tooling for a mandatory change every team must make by a fixed date | Out to the team |
| Consensus decisions & escalation | Hiring decisions escalated when consensus is still not reached after facilitation | Out to the team |

## Editing the diagrams

The diagrams are generated from the Graphviz sources in [`diagrams/`](diagrams/). Edit a `.dot` file, then regenerate its SVG from this folder:

```sh
dot -Tsvg diagrams/context-map-teams.dot -o diagrams/context-map-teams.svg
```

Keep the tables in this file in step with the `.dot` files.

## Next steps

When this map is agreed:
1. Add the connections above to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml), which already holds the domains and subdomains.
2. Record the innovation lifecycle, the transfer criteria and the standards-approval route as knowledge-catalog entries.
