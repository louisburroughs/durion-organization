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

<a href="diagrams/domain-map.svg"><img src="diagrams/domain-map.svg" alt="Technical Team domain map: 30 subdomains grouped into seven domains" width="100%"></a>

## Domains and subdomains

### Experimentation & Innovation
The innovation lifecycle from the operating model: discover, share, experiment, generalize, validate, package and disseminate. Discovery usually happens in a Product Team.

| Subdomain | Responsibility |
| --- | --- |
| Technology research & experiments | Investigating new technologies, tools and methods through practical experiments, including innovations Product Teams discover |
| Generalization & validation | Turning a team-specific innovation into something general, and testing that it works beyond its origin |
| Packaging & dissemination | Packaging validated innovations, documenting them and helping other teams adopt them |
| Technology portability & migration methods | Ways to transfer applications between technologies without losing their ontology. Also the method for a mandatory change that every team must make by a fixed date: the method is offered, and only the change by the fixed date binds a team. |
| Tools-development sandboxes | The non-production environments where the Technical Team develops and tests tools. Product Teams keep their own sandboxes for product development. |

### Knowledge Engineering
Methods and tooling for building product ontologies. Each Product Team remains accountable for its own ontology.

| Subdomain | Responsibility |
| --- | --- |
| Ontology engineering methods | The domain-first lifecycle: strategic domain modeling, decomposition and context mapping, the knowledge graph and the authoritative catalog |
| Shared semantic model registry | A registry of semantic models and domain knowledge that can be reused where products' domains and meanings are compatible, with the methods for reusing them. **The team that built a model governs it**; the Technical Team keeps the registry and helps others adopt it. |
| Practitioner research methods | Methods and safeguards for AI-assisted interviews and observation of domain practitioners |
| Specification & contract methods | User stories into capabilities, Gherkin acceptance criteria, capability and cross-domain contracts, DDR practice (ADR practice sits in Architecture decision practice (ADRs)) |
| Ontology quality & validation tooling | Tooling that measures product ontologies' coverage, freshness and consistency. Also the method for checking that a rule is right. |

### AI & Agent Engineering

| Subdomain | Responsibility |
| --- | --- |
| Domain agent methods | How domain agents research, find ambiguities and propose rules, with human stewards deciding meaning |
| MCP tool generation | Portable generators that turn OpenAPI and `permissions.yaml` into the MCP tool catalog, and validation of generators for other languages |
| Automation & agent tooling | Agent frameworks, automation tools and their integration with models. Also the tools that automate customer off-boarding, and watching AI model providers for model changes and end of support. |

### Architecture & Standards

| Subdomain | Responsibility |
| --- | --- |
| Reference architectures & patterns | Proven architectures and patterns teams can adopt, including how to observe them |
| Architecture decision practice (ADRs) | How architecture decisions are recorded and linked to the business decisions they implement |
| Technical standards | Proposing architectural and coding standards. The Management Team's Standards subdomain approves them; only approved standards bind teams. The Technical Team also proposes the retirement of a standard and advises on exceptions. |
| Reusable frameworks & components | Maintained shared frameworks and components that products embed. Also the one register of what the Technical Team has recommended (components, packaged innovations, the standard billing integration and every released version of an MCP generator, agent framework, automation tool or model integration) and who adopted it. |
| Component sourcing (build or buy) | Deciding whether to source or build components. Billing stays **standardized** across products, most likely as a third-party service so that card data (PCI compliance) and sales-tax handling stay with the provider. |
| Design systems & UX practices | Design methods, reusable design systems and accessibility practice that teams can adopt. Each Product Team designs its own product. |

### Delivery Practices & Tooling
Product Teams run their own pipelines and operations. The Technical Team provides the practices and the tooling.

| Subdomain | Responsibility |
| --- | --- |
| CI/CD practices & pipeline tooling | Pipeline tooling and practices, including checks that reject missing or stale documentation and permissions and that refresh the MCP catalog. Also the tooling for a mandatory change that every team must make by a fixed date. |
| Reliability & observability practices | Reliability practices and monitoring tooling that teams operate themselves |
| API documentation & contract tooling | Swagger/OpenAPI documentation standards, generation of `OpenAPI.yaml`, and contract compatibility checks |

### Talent Development
The operating model's safeguard: enough experienced mentors, and clear advancement and transfer criteria, so the Technical Team is neither a second-class team nor a permanent holding area.

| Subdomain | Responsibility |
| --- | --- |
| Onboarding & capability assessment | Welcoming new hires and developing employees, and assessing their capabilities |
| Mentoring & skill growth | Mentoring and learning, much of it through real experiments |
| Advancement & transfer pathways | Clear criteria and paths to advance. Moving to another team needs that team to select the member: a Product Team, or the Business Support Team. |

### Team Management
How the Technical Team runs itself. The same TMLU framework applies to every team. This is the team's own self-management; it mirrors the Management and Finance domains of a Product Team.

| Subdomain | Responsibility |
| --- | --- |
| Consensus decisions & escalation | Making the team's own collective decisions by consensus. A matter the team cannot settle by consensus goes to Business Support's consensus facilitation (a Coaching & Advice member, outside the debate, helps the team reach consensus), then to the Management Team for a decision. The team's Consensus facilitator sends the matter and records the decision. The decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed to reach consensus; on a hiring decision it is input, the matter goes back to the team, which must still reach consensus, and with no consensus no vacancy is opened and nobody is handed over (the team may withdraw the need). A Management decision cannot set a member's TMLU: the TMLU is not agreed until the member agrees (The Board, K-03 to K-05, 10 December 2026). The team sends nothing to the board of directors: the board of directors weighs in only when the Management Team cannot reach consensus (The Board, 10 December 2026; [`open-register-3/REVISIT.md`](../../management/domain-models/reviews/open-register-3/REVISIT.md), E-0 to E-3). |
| Membership & hiring | Selecting and hiring the team's own members within corporate personnel and budget procedures. Also the team's side of a member's resignation, before it passes to Employment & separation. |
| Responsibilities & TMLUs | Allocating responsibilities and negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records. Also reallocating responsibilities and planning cover in a member's long absence. |
| Project management | Planning and coordinating the team's own work, matching it to members' commitments and tracking progress |
| Team budget & profit-share allocation | The team's operating budget, and allocating its agreed percentage of total company profits |

## Scope decisions

| Area | Decision |
| --- | --- |
| Architecture & platform services | Practices and tooling only. Product Teams carry out the work for their own products. |
| DevOps, CI/CD & reliability | Practices and tooling only. Product Teams build, deploy and run their own products. |
| Billing | One standard billing service for every product, most likely a third party to keep PCI compliance and sales-tax handling out of Durion. The Technical Team sources it and provides the integration each product embeds. The Management Team collects revenue centrally. |
| Security, identity & compliance | Moved to the Business Support Team (Data Management & Security). The Technical Team applies its policies in standards and tooling. |
| Production operations | None. The Technical Team runs only its own tools-development sandboxes. |

## Decisions from review

| Question | Decision |
| --- | --- |
| Who approves technical standards? | The Management Team's **Standards** subdomain. Only approved standards are binding. Standards decides every proposal in its one decision; the AI agent and backup and recovery approvals are review steps before it (steward survey, conflict 21). |
| Lab environments | Both keep sandboxes: Product Teams for product development, the Technical Team for tools development. |
| Who governs shared semantic models? | **The team that built the model.** The Technical Team keeps the registry. |
| Who decides a transfer? | The member must be **selected** by a Product Team or the Business Support Team. |
| Billing component | **Standardized**, most likely a third-party service, to avoid PCI compliance and sales-tax handling. |
| Tooling for this repository | Not the Technical Team. The organization ontology repository belongs to the **Management Team**. |
| Who covers design and user experience? | Both teams. The Technical Team adds **Design systems & UX practices** (methods, reusable design systems, accessibility practice); each Product Team designs its own product in **Product design & UX**. |
| How does the Technical Team run itself? | A **Team Management** domain, mirroring the Product Team's self-management, as in the Management and Business Support Teams. |
| Who owns AI governance for product AI agents? | The standards path: the **Technical Team proposes** the requirements for agent behaviour, autonomy and checks, and the Management Team's Standards subdomain approves them. Each Product Team owns and oversees its own agent. |
| Who sets the backup and recovery requirements every product must meet? | The standards path again: the **Technical Team proposes**, Standards approves, and each Product Team meets them. |
| Who records the third-party and open-source components products ship? | Each Product Team, for its own product, using **tooling the Technical Team provides**. The Technical Team keeps a **register of what it has recommended and who adopted it**. |
| Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot? | No. The Management Team tracks the change (Shared services management), holds the contract (Procurement) and arranges cover. The Technical Team supplies the method and tooling and recommends the vendor, its choice binding on technical fit (steward survey, conflict 22); Procurement confirms that the vendor checks (supplier risk assessment and exit plan) are met, contracts with the vendor, holds the contract and signs, and a vendor that fails the checks returns to the Technical Team (open points from the conflicts, point 4, 9 December 2026); it still runs nothing in production. |
| Who owns the end of a customer subscription (off-boarding)? | **Business Support develops the process, the Product Team carries it out, and the Technical Team builds the tools that automate it.** The subdomain in each team is not yet named. |
| Who measures and improves the company's own processes, and is there a company-wide quality system? | **Each team improves its own processes.** Teams share improvements with each other through kaizen and gemba walks. There is no central quality function. Who organizes the walks was settled later: Business Support's Coaching & Advice, in Team & individual coaching (next rows; fourth open register, tech4-032). |
| Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people? | **Product portfolio management.** |
| Who holds the company-wide view of key-person dependency? | Nobody centrally. **Each team manages its own**, including the Management, Business Support and Technical Teams. |
| Who organizes the kaizen and gemba walks through which teams share process improvements? | Business Support's **Coaching & Advice** domain, in **Team & individual coaching**. |
| Which subdomains hold customer off-boarding in each team? | Product Team: **Customer success & accounts** carries it out, with DevOps closing the customer's environment and Pricing & subscriptions ending the subscription. Technical Team: **Automation & agent tooling** builds the tools. Business Support: **Contract support** develops the process, with Records management & retention supplying the data rules. |
| Where is a team member's resignation handled? | It starts in **the member's own team**, in Membership & hiring, and passes to **Employment & separation** for the employment side. |
| Where does a team member's long absence sit? | **Split.** Administering the leave sits in **Payroll & benefits**. Reallocating the absent member's responsibilities and planning cover sit in **the member's own team**, in Responsibilities & TMLUs. |
| How far do legal holds and the retention schedule reach? | **Everything Durion holds**: company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself. **Records management & retention** sets the rules and whoever holds the record carries them out. |
| Who proposes retiring an approved standard, and who decides an exception to one? | Same path as approval. The **Technical Team** proposes a retirement, and any team may ask it to; **Standards** approves. A team asks **Standards** for an exception, and Standards decides after the Technical Team's advice. |
| Who watches the risk from AI agents and from the AI model providers they depend on? | **Split by ownership.** Each **Product Team** reports its own agents' risk to **Enterprise risk**, as it does other product risk. The Technical Team's **Automation & agent tooling** watches model providers and tells the teams when a model changes or is ending. |
| Where does the method for checking that an ontology rule is right, not only consistent, come from? | The method is supplied from the Technical Team's **Ontology quality & validation tooling**. The review itself sits in the Product Team's **Catalog stewardship & change control**. |
| Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date? | **Technology portability & migration methods** supplies the method and **CI/CD practices & pipeline tooling** supplies the tooling. |
| How many registers does the Technical Team keep of what it has recommended and who adopted it? | **One**, in Architecture & Standards (**Reusable frameworks & components**), covering components, packaged innovations, the standard billing integration (marked "required by policy") and every released version of an MCP generator, agent framework, automation tool or model integration (AI & Agent Engineering 1; Architecture & Standards 9 and 10). Shared semantic models stay a separate record in the **Shared semantic model registry**, because the team that built a model governs it. |
| Is there a method for building an ontology from a product that already exists (its code, decision records, stories and business-rule documents)? | **Yes, a new Technical Team capability, *Reverse engineer existing product***, in **Ontology engineering methods**: the method and tooling for turning an existing product's artifacts into ontology drafts. Product Teams use it when they inventory and model an existing product (the Workshop case for Positivity), through the existing ontology-methods link. |
| Where does a hiring decision go when the team cannot reach consensus on it? (5 December 2026) | **The same route as a Product Team:** Business Support's consensus facilitation first (Consensus facilitation & escalation support), then escalation to the Management Team (Governance). Recorded in the Management domain map for all teams. Extended on 7 December 2026 to every matter the team cannot settle by consensus, an overspend it cannot cover and a failed research-agenda consensus included; the outcome returns to the team, which must agree itself (Team Management 3; Experimentation & Innovation 12). **Escalation path superseded on 10 December 2026** (see the row below: consensus facilitation, then the Management Team's decision, which binds only on a decision that belongs to the team, and on a hiring decision is input that goes back to the team). |
| Does the team have its own capability for each slot of the common hiring shape? (5 December 2026) | **Yes: every team fills every slot.** *Vacancy definition* added as candidate capabilities in Membership & hiring. Recorded in the Management domain map for all teams. |
| Is placement in the team part of hiring a Technical Team member? (5 December 2026) | **No: hiring ends where the common shape ends.** Placement and workplace set-up are separate journeys (*Placing a person in the Technical Team*; *Onboarding and assessing a new hire placed in the Technical Team*). Recorded in the Management domain map for all teams. A person placed by the role holder needs no further selection: the Technical Team admits the person by consensus, as admission to the team, with no comparison (steward survey, conflict 7); how a declined placement returns is open. |
| Who holds an AI model provider's account and contract? (7 December 2026) | **The Management Team's Procurement holds the shared contract with an AI model provider; each team, the Technical Team included for its sandboxes, has its own account under it; the Technical Team keeps selecting the provider.** AI & Agent Engineering 7, in [Decisions from review: steward survey](decisions-steward-survey.md). |
| Which capability releases Technical Team tooling that products do not embed? (7 December 2026) | **The domain that builds it:** the owning capability approves the build and the release, and a failed validation or packaging withdraws the approval. Component maintenance and release handles only shared components that products embed and the standard billing integration. AI & Agent Engineering 8 and Architecture & Standards 10, in [Decisions from review: steward survey](decisions-steward-survey.md). |
| What are the answers to the steward survey's questions for this team? (7 December 2026) | **The agent teams' responses, as confirmed by The Board**, recorded question by question in [Decisions from review: steward survey](decisions-steward-survey.md). Each row there is a decision of this table. Their knock-on effects on catalog entries, specifications, contracts, tool designs and context maps were carried through on 9 December 2026 (`ontologies/management/domain-models/reviews/survey-knock-on/`) and, for the open registers, on 10 December 2026 (`ontologies/management/domain-models/reviews/open-register-2/`); what is still open is in those folders' notes and the open registers. |
| How are the conflicts between steward-survey decisions settled? (9 December 2026) | **The agent teams reached consensus and The Board confirmed the answers on 9 December 2026.** Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#conflicts-between-decisions-9-december-2026); where they differ from the earlier rows, they prevail. Conflicts recorded for this team: 7, 9, 14, 17, 18, 19, 20, 21, 22, 23. |
| How are the five points the conflict decisions left open settled? (9 December 2026) | **The agent teams reached consensus and The Board confirmed the answers on 9 December 2026.** Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#open-points-from-the-conflicts-9-december-2026). Points recorded for this team: 1, 4. |
| How are the points the open-point decisions left unsettled settled? (9 December 2026) | **The agent teams reached consensus and The Board confirmed the answers on 9 December 2026.** Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#what-the-open-points-left-9-december-2026). Points recorded for this team: L1, L2, L4. |
| What happens when the team cannot reach consensus? (10 December 2026) | **The Board's answer on the revisit (`ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, E-0 to E-3).** A team other than the Management Team goes to Business Support for consensus facilitation (K-01: a Coaching & Advice member, outside the debate; no messages carried between sides), then to the **Management Team for a decision**. The decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed to reach consensus; on a hiring decision it is input, the matter goes back to the team, which must still reach consensus, and with no consensus no vacancy is opened and nobody is handed over (the team may withdraw the need). A Management decision cannot set a member's TMLU: the TMLU is not agreed until the member agrees (The Board, K-03 to K-05, 10 December 2026). The Consensus facilitator sends the matter to the Management Team and records its decision (E-3; R-55). The team does not send a dispute to the board of directors itself; the board of directors weighs in only when the Management Team cannot reach consensus, and that referral is recorded on the Management side. This supersedes the earlier route through Governance and then the board of directors (open register 1 tech-066; open register 2 Strategy & Governance 6 and 7, confirmation 6, and decision C-32 as far as it makes the board's answer bind a team). The decisions of the third open register are recorded in [Decisions from review: steward survey](decisions-steward-survey.md#the-third-open-register-10-december-2026). |
| How do Pydantic, SHACL, SPARQL and SWRL fit in the ontology build? (11 December 2026) | **The Board accepted Knowledge Engineering's five recommendations** in [the semantic-tooling proposal](reviews/semantic-tooling.md): (1) Pydantic models are the source of the record format, and `knowledge-graph.schema.json` is generated from them and checked like other generated files; (2) an edge property becomes RDF as a plain triple plus a qualified edge node; (3) competency tests are SPARQL queries over the RDF export, run in CI; (4) the base IRI is a placeholder until the export is shared outside this repository; (5) SHACL takes on new rules first, as warnings; the same day The Board amended this: once that first step has been validated, a later step of the migration plan moves the existing Python checks to SHACL too. The Board also reworded the proposed rule 25 as the reviewers suggested: it says what the checks must achieve and names SHACL and SPARQL only as examples. The guideline changes are still *Proposed* and need the Standards subdomain; adding the checks to CI, and turning a warning into an error, need a Governance decision. Nothing is built yet. |
| How is the current content migrated to the new tools? (11 December 2026) | **The Board answered the migration plan's three questions** in [the semantic-tooling proposal](reviews/semantic-tooling.md#questions-for-the-steward-about-the-migration): (M1) Knowledge Engineering writes the query templates, each owning domain agent writes its own competency questions' queries and expected answers, and Knowledge Engineering reviews them; (M2) graph property keys in use that the schema README does not list are listed as they are, in the models and the README, with no change to the data; (M3) SHACL and a Python check run side by side for **at most five runs** before the Python check is retired. The plan itself stays a Proposal; nothing is built. |
| Is the migration's wave 0 baseline agreed, and which libraries does the migration use? (11 December 2026) | **The Board agreed the wave 0 baseline** recorded in [the semantic-tooling proposal](reviews/semantic-tooling.md#wave-0-result-11-december-2026) (`scripts/migration_baseline.py`: 40 of the plan's 45 figures match and the 5 differences are explained), and **accepted Component sourcing's library proposal**: Pydantic, rdflib and pySHACL (with owlrl) are adopted at pinned versions; Neo4j and neosemantics stay an optional local tool, never in CI and never bundled. Whether Neo4j's GPL licence is acceptable for local use is parked by The Board (11 December 2026); it is not put to `bss-legal` for now. The Board also had the 68 error-code rows cut off from their tables by a blank line put back into their tables. |
| Does the semantic-tooling migration apply to Product Teams? (11 December 2026) | **Using this structure is optional for a Product Team's own product ontology:** a Product Team chooses whether to adopt the models, the RDF export, the shapes and the queries, and takes them as a service if it does. **This repository's generic Product Team ontology** (`ontologies/product-team/`, prefix `pt`), the default and example a Product Team starts from, **is still migrated** with the other three teams' content. Recorded as "Scope" in the migration plan of [the semantic-tooling proposal](reviews/semantic-tooling.md). |
| Under what conditions may the migration export the tool designs' facts for the group F checks? (12 December 2026) | **The Board confirmed AI & Agent Engineering's four conditions, with Knowledge Engineering's three changes (P1 to P3), which AI & Agent Engineering then agreed.** Recorded in [the semantic-tooling proposal](reviews/semantic-tooling.md#wave-8-result-the-graph-checks-groups-a-to-d-12-december-2026). (1) The export carries only the facts the tool checks read. Per file: id, status, capability, mode, provider and contract. Per operation: id, its own mode, kind, permission, error codes, the ids its inputs come from and its outputs go to, roles, whether an AI agent calls it, whether it has an approval, whether approval is required, the approval's moment, the approver's role, whether the approver is named only in words, and whether it is open. Per event: id, direction, counterpart, cross-domain contract and operation. From the assembled files: each permission's id, and each access capability's id, roles, permissions and basis. No prose. (2) No vocabulary that looks like an interface (no MCP or OpenAPI terms, JSON types or descriptions). (3) The facts are private to the checks: in memory or under `build/`, never committed or published, and not read by the competency queries or the Neo4j loader. (4) No operation becomes a node in any `graph.yaml`; resources in the private tools graph are allowed. When wave 9 retires a group F check, Governance decides and AI & Agent Engineering is consulted; only the checks that test the graph move to shapes, and the format, prose, contract-number and error-code checks stay in `validate_tools.py`. Group F may now start. |
| Must the migration's local graph tool be Neo4j? (12 December 2026) | **The Board: no. Neo4j was named only for reference.** If an open-source tool with simpler licensing than Neo4j's GPL does the same job, Durion may use it instead. The job is unchanged: a local copy for looking at the graph and trying out queries, never in CI and never a gate ([the semantic-tooling proposal](reviews/semantic-tooling.md#neo4js-place)). Which tool to use is Component sourcing's proposal, still to be confirmed. The parked question of whether Neo4j's GPL is acceptable for local use matters only if Neo4j is kept. |
| Which open-source tool replaces Neo4j as the local graph tool? (12 December 2026) | **The Board chose Oxigraph**, as Component sourcing proposed (licence Apache-2.0 or MIT, read from its GitHub repository). It loads the RDF export that `scripts/export_rdf.py` already writes, so no `graph.yaml` loader is needed, and queries are tried in SPARQL, not Cypher. It stays local only, never in CI and never a gate, and it loads only the knowledge-graph export (`build/rdf/knowledge-graph.ttl`): the group F condition 3 that kept the tool designs' facts out of the Neo4j loader now applies to it. Results show as tables rather than as a picture. Neo4j is no longer used, so its parked GPL question is closed. Whether Oxigraph's licence suits Durion in law has not been reviewed by `bss-legal`. `tech-delivery-practices-tooling` documents the setup. |
| May the graph tool run in CI? (12 December 2026) | **The Board: yes. Local use is not a requirement.** Oxigraph may run in CI as well as on a local machine. This replaces "local only, never in CI" in the row above and in the semantic-tooling plan. A check that runs on it joins CI by Governance's rules for new checks (Management domain map, Decisions from review, 11 December 2026): it starts as a report that does not fail CI. It still loads only `build/rdf/knowledge-graph.ttl`. |

Open (9 December 2026, from the leftover decisions L1 and L2, `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md`; not decided):

- Answered on 10 December 2026 (P-73, third open register; carried here on 11 December 2026, tech4-032): there is no waiting period before a further ask to place a person the Technical Team has declined; the ask must state what changed. For a person declined at placement, a readiness finding cannot exist, so the change is a new assessment of the person made outside the Technical Team, or any other change measured against what the decline record says would have to change (tech4-068, fourth open register). The wording is a draft.
- Answered on 10 December 2026 (P-74, third open register) and 11 December 2026 (P-29, fourth open register): a decline record is kept 2 years from the decline, or until 1 year after employment ends if that is later; a legal hold overrides disposal, and the record is then kept, unchanged, until the hold is lifted and disposed of at the later of the hold's end and that date. The evidence for the figure is still needed.
- Parked (11 December 2026, C51, with tech4-069 and tech4-070): the Management side of the hand-over of a Technical member who moves to another team (the row of the Management context map and its contract) is not yet written.

Open (10 December 2026, third open register, `ontologies/management/domain-models/reviews/open-register-3/apply-3/`; not decided):

- Closed on 10 December 2026 (K-04): when a hiring decision still has no consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need. (This point was open before.)
- Guide 8 (`guidelines/product-ontology/08-how-to-build.md`) still names a person as `human:<id>` in steps 20 and 21 and in the front-matter table. Parked under Knowledge Engineering, Ontology engineering methods (R2-4.3); it needs the Management Team's Standards subdomain.
- Closed (fourth open register, tech4-041, option a): an escalated matter is received in Governance, whose Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`) stands for the Management Team's decision; Technical files word it "the Management Team's decision, taken in Escalated deadlock resolution". The Management Team's Consensus facilitator receives and records it (R-12).

Open (11 December 2026, fourth open register, `ontologies/management/domain-models/reviews/open-register-4/`; not decided):

- Asking Business Support for candidate screening or hiring-practice training from Membership & hiring (tech4-023, with bss4-014): parked here (C11). Each team names its own request events (bss3-028). Member selection is a slot filler with a binding entry only, so no Technical operation or contract is written for the ask until the shape or the team's own files say where it sits. Settled (fifth open register, 11 December 2026, tech5-044): the requests are written in `tools/operations/member-selection.yaml` (`candidate-screening-requested`, `hiring-practice-training-requested`).
- The member count Membership & hiring gives for a Business Support report: a number only, no names; only yes/no ("fewer than 5") enters the report (bss4-056, all four teams). No Technical operation gives it yet, and which role gives it is a role question (`bss-team-management`). Answered on 11 December 2026 (R-01, fifth open register, tech5-074): the Technical Team's `tech:role/membership-coordinator` gives the count, as each team's membership role does; no Technical operation gives it yet.

Recorded from the open register (9 December 2026, `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`):

- The Technical Team's proposals to Standards (mgmt-098): the 11 node types and 11 edge types listed in `ontologies/_schemas/README.md` are the same lists as in `ontologies/_schemas/knowledge-graph.schema.json` (checked), so the graph types can go to Standards after that check. The `props` conventions are not checked, because the schema leaves them open.
- Vocabulary rule for retired error codes (mgmt-099): an error code is retired when no contract or tool design uses it. A mention in `competency-questions.md` or a review note is historical and does not block retiring. A retired code keeps its row in `knowledge-catalog/contracts/errors.md`, marked retired, with the deciding record and the code that replaces it, and the competency question that cites it is flagged for retest. The same rule holds for all four teams.

## Connections and coupling

How the subdomains connect, the coupling between domains, and the interfaces with external parties and the other Durion teams are in [`context-map.md`](context-map.md).
