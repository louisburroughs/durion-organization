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

Click a diagram to open it full size. There is one diagram per domain: its subdomains, the links among them, and its links with other domains' subdomains (grey stubs).

<!-- generated-diagrams:subdomain-links -->
**Experimentation & Innovation**

<a href="diagrams/subdomain-links-experimentation-innovation.svg"><img src="diagrams/subdomain-links-experimentation-innovation.svg" alt="Technical Team subdomain links of Experimentation & Innovation: 4 links among its 5 subdomains and 14 links with 9 subdomains of other domains" width="100%"></a>

**Knowledge Engineering**

<a href="diagrams/subdomain-links-knowledge-engineering.svg"><img src="diagrams/subdomain-links-knowledge-engineering.svg" alt="Technical Team subdomain links of Knowledge Engineering: 4 links among its 5 subdomains and 7 links with 6 subdomains of other domains" width="100%"></a>

**AI & Agent Engineering**

<a href="diagrams/subdomain-links-ai-agent-engineering.svg"><img src="diagrams/subdomain-links-ai-agent-engineering.svg" alt="Technical Team subdomain links of AI & Agent Engineering: 1 link among its 3 subdomains and 15 links with 12 subdomains of other domains" width="100%"></a>

**Architecture & Standards**

<a href="diagrams/subdomain-links-architecture-standards.svg"><img src="diagrams/subdomain-links-architecture-standards.svg" alt="Technical Team subdomain links of Architecture & Standards: 3 links among its 6 subdomains and 15 links with 10 subdomains of other domains" width="100%"></a>

**Delivery Practices & Tooling**

<a href="diagrams/subdomain-links-delivery-practices-tooling.svg"><img src="diagrams/subdomain-links-delivery-practices-tooling.svg" alt="Technical Team subdomain links of Delivery Practices & Tooling: 0 links among its 3 subdomains and 12 links with 8 subdomains of other domains" width="100%"></a>

**Talent Development**

<a href="diagrams/subdomain-links-talent-development.svg"><img src="diagrams/subdomain-links-talent-development.svg" alt="Technical Team subdomain links of Talent Development: 2 links among its 3 subdomains and 7 links with 5 subdomains of other domains" width="100%"></a>

**Team Management**

<a href="diagrams/subdomain-links-team-management.svg"><img src="diagrams/subdomain-links-team-management.svg" alt="Technical Team subdomain links of Team Management: 0 links among its 5 subdomains and 10 links with 7 subdomains of other domains" width="100%"></a>
<!-- /generated-diagrams:subdomain-links -->

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Technology research & experiments | Generalization & validation | promising results | Only results that hold up are generalized |
| Generalization & validation | Packaging & dissemination | validated innovations | Validated innovations are packaged for others |
| Packaging & dissemination | Reusable frameworks & components | reusable components | Packaged assets become maintained components |
| Technology research & experiments | Technology portability & migration methods | transfer experiments | Experiments test moving applications between technologies |
| Technology research & experiments | Component sourcing (build or buy) | findings from an experiment on a candidate to buy or build | The Board, D-11, 10 December 2026 |
| Technology research & experiments | Automation & agent tooling | experiment findings: findings from an experiment on agent tooling | The Board, D-11, 10 December 2026 |
| Technology portability & migration methods | Reference architectures & patterns | portability patterns | Portability lessons shape reference architectures |
| Ontology engineering methods | Shared semantic model registry | modeling method | Shared models are built and registered with the same method |
| Practitioner research methods | Ontology engineering methods | practitioner evidence | Research methods feed the modeling lifecycle |
| Ontology engineering methods | Specification & contract methods | specification practice | Specifications follow from the domain model |
| Specification & contract methods | API documentation & contract tooling | capability & cross-domain contracts | Contracts become documented APIs |
| Ontology engineering methods | Ontology quality & validation tooling | quality criteria | Quality checks test what the method requires |
| Shared semantic model registry | Packaging & dissemination | shared models for reuse | Registered models are packaged for reuse across products |
| Ontology engineering methods | Domain agent methods | knowledge-engineering method, ambiguity criteria; method revised | Domain agents follow the knowledge-engineering lifecycle |
| Practitioner research methods | Domain agent methods | interview & observation agents | Agents conduct structured interviews and observation |
| API documentation & contract tooling | MCP tool generation | OpenAPI.yaml, permissions.yaml | OpenAPI and permission files are the inputs to MCP generation |
| Domain agent methods | Automation & agent tooling | agent tooling | Agent methods become tooling |
| Reference architectures & patterns | Technical standards | proven patterns | Proven patterns become proposed standards |
| Architecture decision practice (ADRs) | Technical standards | decisions | Decisions inform standards |
| Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components | Bought or built components join the reusable set |
| Technical standards | API documentation & contract tooling | API documentation standards | Standards set how APIs are documented |
| Reference architectures & patterns | Reliability & observability practices (both ways) | observability patterns; notice that an architecture is withdrawn and its pattern revised or withdrawn; consultation on a pattern by the Observability tooling engineer role, before it is approved, back | Architectures include how to observe them (open register decision tech-077) |
| Ontology quality & validation tooling | CI/CD practices & pipeline tooling | ontology checks | Ontology checks run in pipelines |
| MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh | The tool catalog is refreshed on every delivery |
| Technical standards | CI/CD practices & pipeline tooling | standards checks | Pipelines reject missing or stale documentation and permissions |
| Automation & agent tooling | CI/CD practices & pipeline tooling | automation | Automation runs in the pipelines teams operate |
| Onboarding & capability assessment | Mentoring & skill growth | assessments, pairings and development plans | Assessment sets each person's development plan; the mentor is matched from the assessment and the plan made with the matched mentor (steward survey, Talent Development 8) |
| Mentoring & skill growth | Advancement & transfer pathways | readiness | Growth leads to advancement or transfer |
| Technology research & experiments | Mentoring & skill growth (both ways) | learning through experiments | Members learn by doing experiments, and experiments gain from their learning |
| Tools-development sandboxes | Technology research & experiments | sandboxes for experiments | Tools are developed and tested in the Technical Team's own sandboxes, not in production |
| MCP tool generation | Reusable frameworks & components (both ways) | released versions for the one register; adopting teams back | Steward survey, AI & Agent Engineering 1 |
| Automation & agent tooling | Reusable frameworks & components (both ways) | released versions for the one register; adopting teams back | Steward survey, AI & Agent Engineering 1 |
| Technical standards | MCP tool generation | approved permission-mapping rules | Steward survey, AI & Agent Engineering 3 |
| Automation & agent tooling | Technical standards | finished AI agent requirements draft, for submission | Steward survey, AI & Agent Engineering 5 and Architecture & Standards 4 |
| Ontology engineering methods | Technical standards | drafted product ontology guideline proposals, for submission | Steward survey, Architecture & Standards 4 (product-ontology guideline drafting sits in Ontology engineering methods in the graph) |
| Reliability & observability practices (both ways) | Technical standards | drafted backup and recovery requirements, for submission; the check definitions of the approved requirements back, sent by Standards check definition | Reliability practice drafts the requirements and Standards approves them; the check definitions come back so the practice can test against what was approved. Open register decision tech-042 (the proposal capability only submits); fourth open register, tech4-058 |
| Technology portability & migration methods | Component sourcing (build or buy) (both ways) | a request for a replacement vendor or component that a mandatory change needs; the build-or-buy result back | A mandatory change can need a new vendor or component, and build or buy is decided in one place. Fourth open register, tech4-073 link 2 (vendor checks and the contract stay with Procurement) |
| Technology portability & migration methods | CI/CD practices & pipeline tooling (both ways) | the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready | The pipeline tooling must fit the migration method, and the method's owners need to know early if the tooling will be late. Fourth open register, tech4-060 part 3 and tech4-073 link 3 |
| Automation & agent tooling | Reliability & observability practices | released trail tooling and its reader | Steward survey, AI & Agent Engineering 6 |
| Automation & agent tooling | Component sourcing (build or buy) (both ways) | candidates for the vendor, licence and security checks; checks and licence clearance back | Steward survey, AI & Agent Engineering 9 |
| Automation & agent tooling | Packaging & dissemination | recommendation for demonstration and adoption help | Steward survey, AI & Agent Engineering 9 |
| Automation & agent tooling | Generalization & validation (both ways) | approved tooling for validation beyond its origin; failure back | Steward survey, AI & Agent Engineering 11 |
| Tools-development sandboxes | Automation & agent tooling | a ready sandbox; notice of a breach that requires retesting | Steward survey, AI & Agent Engineering 11 and 12 |
| Specification & contract methods | Architecture decision practice (ADRs) (both ways) | decision-record link (DDR to ADR): identifiers only, in both directions (the id and status of the ADR or DDR, and for a DDR the ADR it should be read with), no text | Steward survey, Knowledge Engineering 10; open register decision tech-057 |
| Advancement & transfer pathways | Consensus decisions & escalation (both ways) | readiness finding for advancement; advancement decision by consensus back | Steward survey, Talent Development 1 |
| Responsibilities & TMLUs | Advancement & transfer pathways | TMLU closed on transfer | Steward survey, Talent Development 4 |
| Onboarding & capability assessment | Responsibilities & TMLUs | development plan and mentor match for the first TMLU | Steward survey, Talent Development 8 and 9 |
| Mentoring & skill growth | Responsibilities & TMLUs | development plan and mentor match for the first TMLU | Steward survey, Talent Development 8 and 9 |
| Mentoring & skill growth | Team budget & profit-share allocation | training cost checked against the agreed budget | Steward survey, Talent Development 8 |
| Membership & hiring | Onboarding & capability assessment | admission by consensus | Steward survey, Talent Development 7 |
| Project management | CI/CD practices & pipeline tooling | method or tooling for a mandatory change cannot be ready in time | Project management hears early when the tooling for a mandatory change will not be ready by its date. Fifth open register, tech5-047 (tech4-031, after mgmt3-040 B) |
| Project management | Technology portability & migration methods | method or tooling for a mandatory change cannot be ready in time | Project management hears early when the method for a mandatory change will not be ready by its date. Fifth open register, tech5-047 (tech4-031, after mgmt3-040 B) |
| Team budget & profit-share allocation | Tools-development sandboxes | The sandbox line in the monthly operating budget, and the cap on unattended AI upkeep (P-23: 10% of that line) | The sandboxes are paid from one line of the operating budget, and their unattended AI upkeep is capped at a share of it. Fifth open register, tech5-048 |
| Project management | Technology research & experiments | The planned research person-days and the scouted person-days used, from the work plan (P-25) | Research effort is planned in the work plan, and the scouted days used are counted against what was planned. Fifth open register, tech5-048 |

Design systems & UX practices has no recorded links inside the team yet.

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
| Architecture & Standards → Product Teams and the Management Team, for corporate adoption | **Open host service** | Reusable components, patterns, ADR practice and design systems are published once and adopted by choice; adoption records and standard requests coming back (pt4-061, pt4-070) are the teams' use of the service (fourth open register, tech4-074 point 1). |
| Knowledge Engineering → Product Teams | **Open host service** | Methods, templates and coaching. Each team stays accountable for its own ontology. |
| Delivery Practices & Tooling → Product Teams | **Open host service** | Tooling the teams run themselves. |
| Knowledge Engineering ↔ AI & Agent Engineering | Partnership | Domain agents apply the knowledge-engineering methods. |
| Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling | Customer–supplier | Ontology checks, contracts, MCP generation and standards all end up as pipeline tooling. Requirements drafted for submission, and consultation on an observability pattern, come back as the customer's input in the same relation (fifth open register, tech5-056 point 3). |
| Experimentation & Innovation → Architecture & Standards | Customer–supplier | Packaged components join the reusable frameworks. |
| Talent Development ↔ Experimentation & Innovation | Partnership | People learn through experiments, and experiments gain from their learning. |
| Talent Development ↔ Team Management | Partnership | Admission, first-TMLU inputs, TMLU closed on transfer, training cost against the budget; readiness findings out, advancement decided by consensus back (fifth open register, tech5-049). |
| Experimentation & Innovation ↔ AI & Agent Engineering | Partnership | Experiment findings and sandboxes into agent tooling; tooling back for validation and packaging (D-11; fifth open register, tech5-050). |
| Knowledge Engineering → Experimentation & Innovation | Customer–supplier | Registered shared models are packaged for reuse (fifth open register, tech5-051). |
| AI & Agent Engineering ↔ Architecture & Standards | Partnership | Released generator and agent-tooling versions go into the one register, and agent requirements drafts and sourcing candidates come to Standards and Component sourcing. Approved permission-mapping rules, checks and licence clearance go back. Neither side's work is complete without the other's (fifth open register, tech5-056 point 1). |
| Knowledge Engineering → Architecture & Standards | Customer–supplier | Knowledge Engineering drafts product-ontology guideline proposals (and the template and graph-type proposals) for Technical standards to submit. The DDR–ADR link carries identifiers only and shares no model (fifth open register, tech5-056 point 2). |
| Team Management → Experimentation & Innovation | Customer–supplier | The sandbox line of the operating budget, and the planned and scouted research person-days from the work plan, come from Team Management (fifth open register, tech5-048). |
| Architecture & Standards → Management Team | Customer–supplier | The Technical Team proposes standards; the Management Team's Standards subdomain approves them. |
| Team Management → Management Team | Customer–supplier | Selected hires, resignations, allocations and risk reports out; employment, payroll, TMLU procedures and the Management Team's decision on an escalated matter back (binding, except on a hiring decision, where it is input) (fifth open register, tech5-054). |
| Business Support Team → Team Management | **Open host service** | Facilitation, screening, training and financial advice, used by the team as a customer; advice only (fifth open register, tech5-055). |
| Management Team → Product Teams | **Conformist**, approved standards only | Approved standards bind every team. Proposals that aren't approved stay advice. |

## 3. External parties

Every external interface goes through an anti-corruption layer. A vendor's product model or a specification's own vocabulary is translated into Durion's reusable assets and standards at the edge.

<!-- generated-diagrams:external -->
<a href="diagrams/context-map-external.svg"><img src="diagrams/context-map-external.svg" alt="Technical Team external parties: 7 external parties with 12 interfaces to 10 subdomains" width="100%"></a>
<!-- /generated-diagrams:external -->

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
| Universities & research community | Onboarding & capability assessment | graduate hires; graduate feedback back | Two-way |
| Domain practitioners | Practitioner research methods | method pilots | Two-way |
| Training providers | Mentoring & skill growth | courses, certifications | Two-way |

## 4. Other Durion teams

Click a diagram to open it full size. There is one diagram per team.

<!-- generated-diagrams:teams -->
**Product Teams**

<a href="diagrams/context-map-team-product-teams.svg"><img src="diagrams/context-map-team-product-teams.svg" alt="Technical Team interfaces with the Product Teams: 37 interfaces with 24 subdomains" width="100%"></a>

**Business Support Team**

<a href="diagrams/context-map-team-business-support.svg"><img src="diagrams/context-map-team-business-support.svg" alt="Technical Team interfaces with the Business Support Team: 39 interfaces with 20 subdomains" width="100%"></a>

**Management Team**

<a href="diagrams/context-map-team-management.svg"><img src="diagrams/context-map-team-management.svg" alt="Technical Team interfaces with the Management Team: 46 interfaces with 17 subdomains (1 more in the table not drawn)" width="100%"></a>
<!-- /generated-diagrams:teams -->

### Product Teams

Product Teams are where innovation is discovered and where everything the Technical Team provides is used. They run their own products, pipelines and billing.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Technology research & experiments | innovations discovered locally; adoption report back to the team where the innovation started | Two-way |
| Packaging & dissemination | packaged reusable assets; for a packaged innovation outside the maintained reusable set, a warning of a fault in it, then the corrected package or notice that it is withdrawn; advice, the team decides (steward survey EI 3; open register, tech-046; The Board, R-47) | Out to the team |
| Technology portability & migration methods | technology transfer support; the method for a mandatory change, as help to meet it (fourth open register, tech4-060 and tech4-073 link 1) | Two-way |
| Ontology engineering methods | ontology methods, coaching | Out to the team |
| Practitioner research methods | practitioner research methods; method pilots run in a willing team's research, de-identified findings about the method back (the team holds recordings, transcripts and consent) | Two-way |
| Specification & contract methods | specification & contract templates | Out to the team |
| Ontology quality & validation tooling | ontology validation tooling; ontology quality results and method experience back, when the team chooses to share them | Two-way |
| Domain agent methods | domain agent methods | Out to the team |
| MCP tool generation | MCP generators | Out to the team |
| API documentation & contract tooling | A warning of a fault in delivery tooling, to DevOps; advice, DevOps decides (fourth open register, tech4-056) | Out to the team |
| Reference architectures & patterns | reference architectures; notice to adopting teams that one is withdrawn | Out to the team |
| Technical standards | technical standards; a request for a standard, a revision or a retirement, into the one intake (Q-123; open register 3, tech3-032) | Two-way |
| Reusable frameworks & components | frameworks, standard billing integration | Out to the team |
| Design systems & UX practices | design methods & systems | Out to the team |
| Shared semantic model registry | shared model registry; originating team governs; notice to the governing team of a difference between the registry and the data catalog | Two-way |
| Shared semantic model registry | The product's proposed prefix, checked against the registry by the team, and the new prefix entry the team records there; the registry approves nothing (fourth open register, pt4-064) | Two-way |
| CI/CD practices & pipeline tooling | pipeline tooling, CI checks and release practice (Q-126); lessons from release incidents back (DevOps reaches the practices through this row and the reliability row below); the tooling for a mandatory change, as help to meet it (fifth open register, mgmt5-026) | Two-way |
| Reliability & observability practices | reliability and observability practices & tooling (recovery, incident and capacity-planning practice); lessons from incidents back; the Product Team's end is SRE only, and DevOps capacity planning reaches the practices through the SRE row and the "pipeline tooling, CI checks" row | Two-way |
| Advancement & transfer pathways | members available for selection; views on advancement and transfer criteria back; for a member the team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part (C-29; fourth open register, tech4-070) | Two-way |
| Automation & agent tooling | Tools that automate customer off-boarding | Out to the team |
| Automation & agent tooling | Notice when an AI model provider changes a model or ends support | Out to the team |
| Ontology quality & validation tooling | The method for checking that a rule is right | Out to the team |
| Design systems & UX practices | Accessibility practice guidance for help content and training | Out to the team |
| Automation & agent tooling | Agent evaluation tooling | Out to the team |
| Generalization & validation | Through Product Team innovation intake, to the origin team's Local innovation: the outcome and credit of a shared innovation; the experiment's findings; the meaning query, with the origin team's answer back as advice (approval does not wait for it, and it does not bind the origin team to adopt the result) (open register 2, tech2-044 and pt2-054) | Two-way |
| Shared semantic model registry | Harvested ontology of a retired product | Into the Technical Team |
| Ontology engineering methods | Labelled draft proposals from a running product's code and stories, at the team's request | Out to the team |
| Ontology engineering methods | The method for correcting a wrong catalog entry (approved versions, including revised or withdrawn ones), offered after the team's rule correctness review, to a Product Team's Catalog stewardship & change control; using it is optional (open register 3, tech3-036) | Out to the team |
| Generalization & validation | To a willing Product Team's SRE (sandbox environment provisioning), at that team's choice: the item to validate and the checks to run; the outcome of the run back (open register 3, tech3-034) | Two-way |
| Tools-development sandboxes | Masked product material for a sandbox, with its masking statement, from SRE (C-05, P-21; fifth open register, pt5-059, bss5-041) | Into the Technical Team |
| Ontology engineering methods | Masked product material for reverse engineering, with its masking statement, from SRE; tooling reads inside the team's environment (C-05, P-69; fifth open register, pt5-059) | Into the Technical Team |
| Architecture decision practice (ADRs) | Architecture decision records the team chooses to share | Into the Technical Team |
| Reusable frameworks & components | Shipped-component records, read for adoption; component adoptions recorded in the recommendation and adoption register by the adopting team's Product engineer (R-28; fourth open register, pt4-061) | Into the Technical Team |
| Component sourcing (build or buy) | A request for a build-or-buy evaluation and a vendor and licence assessment; the evaluation and assessment back | Two-way |
| Mentoring & skill growth | A request for a mentor for a directly hired member; the mentoring service | Two-way |
| Automation & agent tooling | Verified agent confirmation and halt controls (autonomy level, confirmation before an action, halt); the team applies and operates them, and adopting them is its own choice | Out to the team |
| Shared semantic model registry | Notice to adopting teams of every new version, fault or withdrawal of an adopted shared model, through Shared model notification; each team decides when to act and records the risk, and the version it chooses comes back for the registry's record (Product Ontology 16; fourth open register, tech4-063) | Two-way |

### Business Support Team

Business Support sets the security and privacy policies the Technical Team builds into its standards and tooling. The Technical Team is also a customer of Business Support's services.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Advancement & transfer pathways | members available for selection; views on advancement and transfer criteria back; for a member the team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part (C-29; fourth open register, C50) | Two-way |
| Technical standards | security policies; a request for a standard, a revision or a retirement, into the one intake (Q-123; open register 3, tech3-032), to Security policy & risk | Two-way |
| Shared semantic model registry | data catalog, stewardship: data assets by reference to the catalog; notice that a data asset is retired | Two-way |
| Automation & agent tooling | access requests | Two-way |
| Mentoring & skill growth | coaching | Into the Technical Team |
| Membership & hiring | Member count, to Service usage & demand reporting, at the end of the reporting period, as a number only with no names, for the small-group rule; only yes or no ("fewer than 5") enters the usage report (fourth open register, bss4-056) | Out to the team |
| Packaging & dissemination | service catalog | Two-way |
| Automation & agent tooling | The customer off-boarding process the tools automate | Into the Technical Team |
| Project management | Kaizen and gemba walks for sharing process improvements between teams; a request for a walk | Two-way |
| Consensus decisions & escalation | Consensus facilitation when the team cannot reach consensus, on any matter; notice that help has ended, back | Two-way |
| Membership & hiring | A screening request, to Candidate screening support; the screened candidates back (open register 3, bss3-028) | Two-way |
| Membership & hiring | A request for hiring-practice training, to People-practice training & materials; the training and materials back (open register 3, bss3-028) | Two-way |
| CI/CD practices & pipeline tooling | Dependency-watch findings, for vulnerability tracking | Out to the team |
| Packaging & dissemination | Security-relevant findings from adopters' fault reports, once, for vulnerability tracking | Out to the team |
| MCP tool generation | Referral of a security-relevant generator fault (P-14), an over-granting mapping among them, to Security operations & incident response (fourth open register, tech4-052) | Out to the team |
| MCP tool generation | `permissions.yaml` and the access capabilities, to Identity & access management | Out to the team |
| Component sourcing (build or buy) | Licence advice, and a pointer to the licence clearance record | Into the Technical Team |
| Team budget & profit-share allocation | The effect of a profit-rule or pricing-limit change, explained before the effective date | Into the Technical Team |
| Advancement & transfer pathways | A transfer reported with the first TMLU marked pending | Into the Technical Team |
| Onboarding & capability assessment | Lab access granted to an existing sandbox | Into the Technical Team |
| Responsibilities & TMLUs | TMLU facilitation when negotiation or review stalls | Into the Technical Team |
| Responsibilities & TMLUs | TMLU facilitation (needs identification, procedure guidance, commitment-negotiation support, quarterly review facilitation), from TMLU facilitation; advice only and no approval | Into the Technical Team |
| Reusable frameworks & components | A single vulnerability notice, through component advisory and withdrawal; passed on inside the team | Into the Technical Team |
| Membership & hiring | The single-holder flag from the privileged access register, for the team's side of a departure and its handover | Into the Technical Team |
| Tools-development sandboxes | Notice to suspend disposal and the hold check at disposal (one list of holders per team) | Into the Technical Team |
| Automation & agent tooling | Notice to suspend disposal and the hold check at disposal (one list of holders per team) | Into the Technical Team |
| Mentoring & skill growth | Notice to suspend disposal and the hold check at disposal (one list of holders per team); marked as personal data where the notice names a member; consumed by `record-feedback-legal-hold` (fifth open register, bss5-056) | Into the Technical Team |
| Reliability & observability practices | The security-event format, a published constraint from Security operations & incident response (content owned with Security policy & risk), and a practice naming where a security cause passes to Security operations; Technical tooling forwards no security events at run time | Into the Technical Team |
| Onboarding & capability assessment | Privacy referral for the restricted stores of assessments, development plans (Mentoring & skill growth) and readiness findings (Advancement & transfer pathways); runs alongside the assessment and does not stop it | Out to the team |
| Mentoring & skill growth | Feedback on Business Support's people-practice materials and training, from Learning effectiveness review, to People-practice training & materials, aggregated with no member names and no assessment, development-plan or coaching content; feedback on a member's own development stays in the team; feedback, not a gate (open register 2, bss2-042) | Out to the team |
| Automation & agent tooling | A security-relevant finding about recommended agent tooling, once, to Security operations & incident response for vulnerability tracking (Experimentation & Innovation 5; agreed by Data Management & Security, Q-082) | Out to the team |
| API documentation & contract tooling | A security-relevant fault in, or finding about, the contract compatibility check or the OpenAPI generation tooling, once, to Security operations & incident response for vulnerability tracking (Experimentation & Innovation 5; fifth open register, tech5-064) | Out to the team |
| Team budget & profit-share allocation | Usage reports, counted per team and per service only (no named individuals), from Service usage & demand reporting (Team Management other 17; receiving subdomain confirmed by Board answer C-11) | Into the Technical Team |
| Reliability & observability practices | A security-relevant finding about recommended observability or monitoring tooling, once, to Security operations & incident response for vulnerability tracking (Experimentation & Innovation 5; Q-085) | Out to the team |
| Technology research & experiments | Request for a research agreement with a named partner, to Contract support; the signed agreement, or that none was made, back (Q-084) | Two-way |
| Automation & agent tooling | Unclear licence terms for an evaluation trial, to Contract support; Contract counsel's answer back (fourth open register, tech4-046) | Two-way |
| Technology research & experiments | Unclear licence terms for an evaluation trial, to Contract support; Contract counsel's answer back (fourth open register, tech4-046) | Two-way |
| Team budget & profit-share allocation | The team's calculated share of company profits for a period, from Profit participation calculation (Q-054) | Into the Technical Team |
| Team budget & profit-share allocation | A profit participation query (a question about the team's own share of company profits, not a product results explanation), to Business Support's Product economics & profit participation; the answer back (The Board, K-29, 10 December 2026; open register 3, bss3-035 B) | Two-way |

### Management Team

The Management Team approves standards, receives technical priorities and risk, and, because it runs revenue collection, sets the billing requirements the standard billing service must meet.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Component sourcing (build or buy) | billing requirements ⇄ standard billing service | Two-way |
| Packaging & dissemination | service agreements: research, tools, methods, with Packaging & dissemination (Technical service offering) as the single contact point; the agreement names the subdomain that provides each service | Two-way |
| Packaging & dissemination | Service review reports and proposed improvements in, naming the subdomain that provides the reviewed service; adoption or decline back, recorded for follow-up | Two-way |
| Technical standards | proposed ⇄ approved standards (Standards); a proposal returned with the reason; a request for a standard, a revision or a retirement, into the one intake (Q-123; open register 3, tech3-032) | Two-way |
| Technology research & experiments | technical priorities | Into the Technical Team |
| Architecture decision practice (ADRs) | technical risk; risk insight back | Two-way |
| Onboarding & capability assessment | new hires placed | Into the Technical Team |
| Advancement & transfer pathways | advancement & transfer outcomes, including a persistent mentor shortfall | Out to the team |
| Technical standards | AI agent and backup-and-recovery requirements proposed for approval | Out to the team |
| Component sourcing (build or buy) | Recommendation of vendors every product depends on: the Technical Team's choice binds on technical fit; Procurement confirms the vendor checks and contracts with the vendor (decided 9 December 2026, open point 4) | Out to the team |
| Consensus decisions & escalation | Emergency referrals to the Management Team; its emergency declaration and coordination back | Two-way |
| Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into the Technical Team |
| Team budget & profit-share allocation | Expense, company-card and supplier spend reported against the team's budget | Into the Technical Team |
| Membership & hiring | A team member's resignation, passed on for the employment side | Out to the team |
| Technical standards | Proposals to retire a standard, and advice on a team's request for an exception | Out to the team |
| Membership & hiring | The hire handed over on the first day, from Talent acquisition | Into the Technical Team |
| Advancement & transfer pathways | Agreed advancement criteria (no member names), also sent to Talent acquisition's role and pay frameworks, and a request for a role missing from the published framework (Talent acquisition receives it and the Management Team decides) | Out to the team |
| Technology portability & migration methods | A declared mandatory change that starts the method; the method for a mandatory change every team must make by a fixed date | Two-way |
| CI/CD practices & pipeline tooling | The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back (fourth open register, tech4-060 part 2) | Two-way |
| Consensus decisions & escalation | Any matter the team still cannot agree after Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus, sent to Governance for the Management Team's decision (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus); the decision back, with the board of directors' answer on the Management Team's referral and notice that a matter has stalled (The Board, E-0 to E-3, 10 December 2026) | Two-way |
| Membership & hiring | Places offered to people affected by a collective measure | Out to the team |
| Membership & hiring | Exit feedback in aggregate | Into the Technical Team |
| Membership & hiring | The selected hire, by the Product Team's route; approval, decline or the selected person's withdrawal back, from Talent acquisition (open register 3, mgmt3-057, conflict A7) | Two-way |
| Membership & hiring | A request for an unpublished role | Out to the team |
| Membership & hiring | A declined placement (recorded by Placed person admission), returned to Talent acquisition as an uncompleted placement with a team-level reason, whether another ask would be considered and what would have to change, and no comparison of people (decided 9 December 2026, open point 1 and leftovers L1, L2) | Out to the team |
| Membership & hiring | End of employment of a person the Technical Team declined, from Employment & separation: the date and the person reference only, no reason (fifth open register, tech5-042 part 2) | Into the Technical Team |
| Onboarding & capability assessment | Role-changing outcomes, by name | Out to the team |
| Onboarding & capability assessment | The technical skills framework, read to check its fit | Out to the team |
| Advancement & transfer pathways | The published role and pay framework | Into the Technical Team |
| Advancement & transfer pathways | A Technical member who moves into the Management Team, through Management's own hiring like any other candidate: the request, to Membership & hiring; approval, decline or the member's withdrawal back (The Board, K-26, 10 December 2026; open register 3, tech3-037); for a selected, consenting member, the hand-over of the member's skills and remaining development needs, or only that the member declined (fifth open register, tech5-045) | Two-way |
| Team budget & profit-share allocation | Bonus allocations | Out to the team |
| Responsibilities & TMLUs | The fact of a long absence, of the return and of a non-return | Into the Technical Team |
| Responsibilities & TMLUs | TMLU procedures and their changes | Into the Technical Team |
| Responsibilities & TMLUs | Request for emergency (break-glass) access to a critical account, authorised by a holder of a different role, to Workplace technology & support; the record of the use back (open register 3, mgmt3-041) | Two-way |
| Responsibilities & TMLUs | The original TMLU when a termination case opens (the team keeps a copy) | Out to the team |
| Project management | One approved risk report per cycle ("no risk" when there is none), with residual key-person dependency and continuity input; risk insight back (fourth open register, mgmt4-041) | Two-way |
| CI/CD practices & pipeline tooling | Notice that tooling for a mandatory change cannot be ready by the fixed date, to Shared services management; what gives way back (the date, never one set by law; the scope; or teams proceeding with their own method or proof), decided by the Management Team by consensus (open register 3, mgmt3-040; Board answer C-16). A late method stays on the Technology portability & migration methods row | Two-way |
| Automation & agent tooling | An account under the shared contract with an AI model provider; the provider selection | Two-way |
| Component sourcing (build or buy) | Supplier-risk findings for the watch | Into the Technical Team |
| Component sourcing (build or buy) | Procurement's published list of shared vendors (vendor and kind of service, no personal data) (fifth open register, mgmt5-028) | Into the Technical Team |
| Component sourcing (build or buy) | A vendor that fails the supplier risk assessment, the exit plan or the vendor security and privacy check, or passes the checks but will not sign on acceptable terms ("returned: terms not agreed"), with the failed check or the reason, returned to the Technical Team; nothing is contracted meanwhile (decided 9 December 2026, leftover L4) | Into the Technical Team |
| Responsibilities & TMLUs | Notice from Employment & separation that a termination case under the TMLU procedures concerning a member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds; its own message, separate from the departure notice (Board answer C-01; Q-036, round 3) | Into the Technical Team |
| Technology research & experiments | Request for the Management Team's agreement to a research partnership, to Strategy; the agreement, or the refusal with its reason, back (Q-084) | Two-way |
| Advancement & transfer pathways | Members available for selection, from Transfer candidate availability, to Product portfolio management, only for forming a new Product Team's first members or rebuilding a team that has lost most of its people: the same counts-and-consent view a selecting team is given, never replacing a running team's own selection (Board answer C-29; Q-126) | Out to the team |
| Reliability & observability practices | The approved backup and recovery requirements in force, from Standards, for a revision (open register 2, tech2-030; Q-126) | Into the Technical Team |
| Reusable frameworks & components | Corporate adoption of a recommended item, recorded in the register of recommendations and adoptions, by Workplace technology & support (The Board, R-28; fourth open register, mgmt4-055) | Into the Technical Team |
| The subdomain that refers (named in the message) | A reserved matter the team refers itself to Compliance, after Business Support's compliant-path design named it reserved (Q-046; referred, not escalated) (fifth open register, mgmt5-015) | Out to the Management Team |

## Candidate roles by domain

The candidate roles in the knowledge graph and the domains each works in: a solid line to the role's home domain, a dashed line to each other domain it also works in. None is agreed; the roles, their responsibilities and their capabilities are listed in [`role-map.md`](role-map.md).

<!-- generated-diagrams:roles -->
<a href="diagrams/role-map.svg"><img src="diagrams/role-map.svg" alt="Technical Team roles by domain: 33 roles, 43 links to the domains they work in; all accepted" width="100%"></a>
<!-- /generated-diagrams:roles -->

## Editing the diagrams

The tables in this file are the source of the diagrams for subdomain links, external parties and other Durion teams, and [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml) is the source of the role diagram and of the subdomains' domains. These diagrams, and the image blocks above that show them, are generated: never edit them by hand. Edit the table (or the graph), then run from the repository root:

```sh
python3 scripts/generate_diagrams.py
```

It writes the `.dot` files in [`diagrams/`](diagrams/) and, where Graphviz is installed, their SVGs. Keep each table in step. Two diagrams stay hand-kept: `domain-map.dot` and `domain-coupling.dot`. After editing one, regenerate its SVG from the `diagrams/` folder:

```sh
dot -Tsvg domain-coupling.dot -o domain-coupling.svg
```

## Next steps

When this map is agreed:
1. Add the connections above to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml), which already holds the domains and subdomains.
2. Record the innovation lifecycle, the transfer criteria and the standards-approval route as knowledge-catalog entries.
