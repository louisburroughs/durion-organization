DURION / FOUNDATIONAL DESIGN

Organizational and  
Operating Model

Ontology-centric software. Autonomous teams. Shared enablement.

Working draft • 6 December 2026

| Durion builds AI-native applications around product ontologies. Its teams have the freedom to create value and the responsibility to sustain it. |
|--------------------------------------------------------------------------------------------------------------------------------------------------|

## Purpose and scope

Durion Software Solutions (Durion) is an industry-agnostic software company organized around entrepreneurial Product Teams. Each team develops, operates, markets, sells and supports its application using AI and a persistent product ontology. Every team has an ontology at its core, preserving its knowledge independently of implementation.

Durion decentralizes operational and commercial decisions without decentralizing ultimate corporate responsibility. Teams make collective decisions by consensus, never by voting. Business Support and Technical Teams serve as enablers; the Management Team holds reserved authority and resolves escalated decisions. Individual accountability rests on negotiated commitments.

## Four complementary mechanisms

| Mechanism                           | What it governs                                                                    |
|-------------------------------------|------------------------------------------------------------------------------------|
| Product ontology                    | What the application knows, does and can evolve into within its product scope.     |
| Team ontologies                     | How each team preserves and applies its own domain knowledge, processes and tools. |
| Team constitution (proposed)        | What each team may decide, and the boundaries of that authority.                   |
| Team Member Letter of Understanding | What each individual commits to contribute to the team.                            |

## Reading guide

Organization and ontology (pp. 2–7) · Product Teams and decision rights (p. 8) · Transverse enablement (pp. 9–11) · TMLU and template (pp. 12–13) · Economics and governance (pp. 14–15) · Benchmarks and decisions (p. 16).

Status: synthesis of the founder’s notes and subsequent discussions. Implementation proposals are identified separately; this is not yet a ratified corporate policy. Rev 9 adopts the company’s name, Durion Software Solutions (short name Durion), uses the updated poster as Figure 1, describes Business Support’s coaching as coaching and advice rather than mediation, and notes that founder-level and executive decisions may have a tie-breaker. Like Rev 8, it follows the decisions recorded in the team domain maps of the organization ontology.

OPERATING MODEL / 02

# Organization at a glance

![Durion Organization & Product Ontology poster: the product ontology’s four capabilities (RAG, knowledge graph, knowledge catalog and MCP tools), the Management, Product, Business Support and Technical Teams, and the team principles.](../../../../poster/v2-vector/durion-organization-ontology-v2.png)

Figure 1. Durion Organization & Product Ontology poster (printed at 27 × 40 in). Every team has its own ontology. The Management Team holds reserved corporate authority; it is not a line-management layer.

OPERATING MODEL / 03

# The product ontology

A persistent knowledge foundation for AI-native applications.

A product ontology is Durion’s umbrella term for the integrated knowledge, relationships, standards and tools that define a product and enable people and AI agents to work on it. It is broader than a formal semantic ontology alone: the semantic model defines meaning, while reference evidence, specifications, tools and implementation support its use.

| Component                            | Content and purpose                                                                                                                                                                      |
|--------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RAG (retrieval-augmented generation) | Industry processes, user guides, manuals, certification materials, best practices, standards and regulations. Retrieves evidence; does not by itself establish approved product policy.  |
| Knowledge graph                      | Typed relationships among concepts, entities, capabilities, rules and specifications. Supports semantic navigation, dependency analysis and reasoning.                                   |
| Knowledge catalog                    | Authoritative business-domain knowledge in Markdown / Open Knowledge Format (OKF), with structured metadata. Linked architectural and coding standards govern implementation separately. |
| Tools (MCP)                          | Model Context Protocol capabilities derived from OpenAPI documentation and permission mappings, giving authorized agents current descriptions of executable operations.                  |

## One foundation, multiple uses

Development uses the ontology to interpret business rules and generate or validate changes. DevOps uses it for deployment, monitoring, troubleshooting and maintenance. Sales and marketing use product knowledge to develop accurate positioning and materials. Support uses it to interpret customer questions and guide resolution.

## Stewardship and continuity

The Product Team maintains its ontology as a product responsibility. Domain agents research and document knowledge; human stewards validate definitions, decisions and exceptions. Practicing domain experts contribute through AI-assisted interviews and observation. Update the catalog before changing business behavior.

Proposed safeguards: version authoritative knowledge; retain provenance and approval status; validate changes and tool permissions; measure coverage, freshness and consistency. AI-generated work remains subject to human accountability.

| The product ontology is a living product asset, not merely documentation or a prompt library. |
|-----------------------------------------------------------------------------------------------|

OPERATING MODEL / 04

# Building the product ontology

A domain-first, iterative knowledge engineering lifecycle.

**1. Strategic domain modeling.** Define business scope and distinguish core differentiators from supporting and generic domains. In Positivity, Work Order and Shop Management are core; Location, Accounting and People are candidates for shared or replaceable implementations. Strategic importance does not determine the rigor of the knowledge captured.

**2. Domain decomposition and context mapping.** Define subdomains, bounded contexts, ownership and permitted dependencies. Use DDD relationships such as shared kernel, customer-supplier, published language and anti-corruption layer. APIs and events implement these relationships; they do not define their semantics.

**3. Structured specifications.** Organize user stories into capabilities with actors, goals, preconditions, exceptions and Gherkin acceptance criteria. Define capability-level backend contracts and cross-domain contracts. Build the ubiquitous-language glossary continuously.

**4. Knowledge acquisition.** Use specification gaps to identify industry manuals, certification guides, standards, regulations and operational examples. Index references in RAG with provenance. Use AI interviews and observation to elicit tacit knowledge from practitioners; distinguish evidence from approved decisions.

**5. Knowledge graph.** Capture how capabilities require, enable, precede or trigger one another, including parallel and loosely coupled activities. Extend the graph to actors, concepts, rules, states and sources so agents can navigate dependencies and assess change impact.

**6. Agent-assisted domain engineering.** Give domain agents scoped knowledge, RAG and specifications. Let them research alternatives, identify ambiguities and propose application rules and permitted configuration choices. Human stewards resolve meaning and validate substantive decisions.

**7. Authoritative catalog.** Record accepted definitions, invariants, policies, relationships and decisions in structured Markdown / OKF documents. Link to sources, specifications and tests. Preserve distinct architectural decisions in ADRs.

**8. Implementation and refinement. Use approved knowledge and backend contracts to guide coding and validation. Keep API annotations and permission mappings current to regenerate the MCP tool catalog. Resolve inconsistent business rules in the catalog first, then revise affected specifications, contracts, code and tests. Feed discoveries back into the ontology.**

The steps describe a discovery sequence, not a waterfall. Glossary, graph, specifications, research and rules evolve together as the product matures.

OPERATING MODEL / 05

# Discovering and contracting knowledge

Capture business intent, then make software obligations explicit.

## AI-assisted practitioner research

Internal ontology expertise and industry expertise are complementary. Product Teams use AI to interview domain practitioners and observe their work, following structured knowledge needs identified in the domain model, capabilities and specifications. Practitioners often describe screens, clicks and existing procedures; the interviewer probes beyond those implementation details to discover the business goal, value, decisions, inputs, outcomes, exceptions and constraints.

For each task, ask what outcome is sought, why it matters, what triggers it, who is involved, what information is needed, and how success is measured. Explore whether the task can be automated, assisted, accelerated or enriched with information that improves business decisions. Compare stated practices with observed workflows; investigate differences rather than assuming current software defines the future process.

## From evidence to approved knowledge

Capture interview findings and observations as attributed evidence; synthesize candidate concepts, rules, capabilities, exceptions and improvement opportunities. Domain agents compare practitioner accounts with references and other interviews. Human stewards and practitioners validate interpretations before they become approved catalog knowledge. Proposed safeguards: obtain informed consent and authorization, minimize sensitive data, restrict access and define retention for recordings and transcripts.

## Backend contracts and domain boundaries

Maintain backend contracts normally at the capability level: define what a software module must deliver, its inputs and outputs, preconditions, guarantees and error behavior. Cross-domain contracts specify what information is exposed and required, the owning domain, permitted interactions and shared semantics. APIs and event contracts realize these agreements without imposing one domain’s internal model on another.

Link contracts to capabilities, Gherkin scenarios, catalog rules and relevant ADRs or potential DDRs. Use contract validation to preserve behavior across module replacement and detect incompatible changes. Business meaning remains authoritative in the catalog; contracts make that meaning enforceable at software boundaries.

Research findings are evidence, not automatically policy. Contract details and interview safeguards are proposed guidance where not already established.

OPERATING MODEL / 06

# Knowledge authority and governance

Preserve business meaning independently of software implementation.

## Domain rules and agent authority

The domain agent is a knowledge engineer: it researches what is possible and proposes how the application will behave. Distinguish external constraints (regulations or standards), domain invariants, application policies (a selected behavior among valid alternatives), and configurable policies (explicitly permitted choices, defaults and consequences). Do not treat plausible AI-generated rules as established industry facts.

## The authoritative knowledge catalog

Keep domain-specific definitions, rules, state transitions, relationships and rationale in version-controlled Markdown / OKF. Reuse knowledge across products where the underlying domain and semantics are compatible. Keep technical architecture decisions in ADRs, with links to the business decisions they implement. The RAG corpus is reference evidence; the catalog is the accepted product interpretation.

## Human semantic stewardship

The Product Team is accountable for the product ontology. Internal stewards challenge assumptions, distinguish concepts and write precise definitions; they need not be practicing experts in the target industry. AI-assisted interviews and observation connect them with practitioners. Substantive changes require approval under the team’s agreed decision rights.

## Proposed operational safeguards

Use stable identifiers and typed relationships; record provenance, status, scope, owner and approval history. Domain Decision Records (DDRs) are a favored option, not yet mandated, for material behavioral choices. Use competency questions (e.g., why is a work order blocked?) and machine-interpretable constraints where useful.

## Change control and intellectual capital

When behavior is inconsistent, consult the catalog, resolve and approve the rule, update the catalog, trace impacted capabilities through the graph, and then update specifications, backend contracts, tests, code and affected tool metadata. Treat the curated catalog as proprietary business intellectual capital by default, subject to rights, licensing and explicit publication decisions. Reuse or share generic knowledge where authorized; do not assume rights to third-party reference material.

Proposed safeguards and stewardship practices require ratification. Knowledge-first change control applies to changes in business meaning; ordinary implementation fixes need not invent a new domain rule.

OPERATING MODEL / 07

# Contract-driven tool management

The API contract is the backbone of the MCP tool catalog.

## Document at the point of implementation

In the Java implementation, every API controller operation and its request and response DTOs must carry comprehensive Swagger/OpenAPI documentation. Define the operation’s purpose, when it should be used, inputs, outputs, request and response schemas, return codes and error conditions. Use detailed operation descriptions (up to eight sentences) to communicate business intent, selection criteria and relevant limitations to both humans and models. Keep annotations aligned with the actual capability and cross-domain contracts.

## Generate the human and machine interfaces

Generate interactive Swagger UI documentation for humans to explore and test the API, and a machine-readable OpenAPI.yaml file from the same implementation metadata. Maintain permissions.yaml to identify the permissions required for each API operation. Together these files provide the source inputs for generating the tool catalog and recalibrating the MCP server. The capability contract defines the intended obligation; OpenAPI describes its exposed interface.

## Keep the MCP catalog synchronized

Changes to an operation’s behavior, contract, schema, permissions or suitability for a task must be reflected in its documentation and permission mapping. Regenerate the artifacts and refresh the MCP catalog automatically through the software delivery lifecycle. The model uses the refreshed descriptions and schemas to select suitable tools and rank candidate operations for a user inquiry. Clear guidance on overlapping tools helps the model choose the best available operation; metadata improves selection but does not guarantee accuracy.

## Language independence and proposed controls

Java annotations are the current implementation mechanism, not a requirement for every technology. Other languages may use native annotations, schema generation or specification-first workflows, provided they produce equivalent OpenAPI and permission artifacts. The Technical Team can validate portable generators and mappings. Proposed controls: reject missing or stale documentation and permission entries in CI, verify contract compatibility, and refresh the catalog against the deployed API version. Enforce authorization at execution time; tool filtering is not a substitute for access control.

Established practice: detailed Swagger documentation, OpenAPI.yaml and permissions.yaml as tool-catalog inputs, and automatic refresh. Cross-language implementation and validation controls remain to be designed and ratified.

OPERATING MODEL / 08

# Product Teams

Entrepreneurial teams with end-to-end responsibility.

Each Product Team owns the operational and commercial lifecycle of a particular application: design, development and DevOps, sales and marketing, and customer support and onboarding. There are no traditional managers within the team. Members collectively organize the work and use AI across these functions. Each team approximates an autonomous enterprise and runs seven domains: Product Development, Go-to-Market, Customer Experience, Product Ontology, Management (its own self-management), Finance and Product Evolution.

| Delegated to the Product Team                                                                                       | Reserved outside the Product Team                                                               |
|---------------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|
| Select and hire team members within corporate personnel and budget procedures.                                      | Terminate employment; sign external contracts above delegated limits or assign intellectual property.                  |
| Remove a member from the team (not the company); recruit available members or arrange exchanges.                    | Unilaterally decide matters outside the team or exercise corporate/C-suite signature authority. |
| Allocate responsibilities; decide marketing, pricing and its own purchases and vendors within limits.                             | Replace the existing product mandate with an entirely new product; declare a team failing.      |
| Allocate its profit participation to marketing, bonuses and R&D; decide its bonus structure within corporate rules. | Abandon a product or materially change corporate obligations without approval.                  |

## Product evolution and succession

A team may improve its ontology within the scope of the existing product and propose a new ontology or application. A successful product must remain supported. The Management Team decides whether to authorize a new venture, split the team, recruit successors or transfer the product to another team. It also determines whether a team is failing and whether to continue supporting its product.

## Consensus, not voting

Teams must reach consensus on collective decisions; majority votes and internal tie-breakers are not permitted. Founder-level and executive decisions may have a tie-breaker; a team’s own decisions never do. Individuals act independently within agreed delegated authority. When consensus cannot be reached, the Business Support Team can facilitate and coach the people involved; an unresolved issue must be escalated to the Management Team. The Management Team first asks Business Support which earlier steps have been taken; only that process history is shared, not the content of coaching. In certain circumstances, the Management Team will take actions to maintain each Team’s autonomy and performance.

To define: escalation procedure, criteria for persistent deadlock, the values of the pricing, spending, outside-buying and delegated-signature limits (the Management Team sets them; Business Support publishes them in its service catalog), and hiring and transfer procedures. Team removal does not terminate employment.

OPERATING MODEL / 09

# Transverse Teams: enablement

Shared expertise is a service to teams, not an additional management layer.

| If a path is blocked, help find a viable path forward. Do not simply say no. |
|------------------------------------------------------------------------------|

## Business Support Team

The Business Support Team is the back office that Product Teams use as customers. Its service catalog brings together financial advice, legal support, coaching and advice, people enablement, marketing and analytics methods, procurement advice, and data management and security. Its role is to help Product Teams achieve their objectives in financially sound and legally compliant ways, not to restrict or review them by default. It advises and the Product Team decides: finance transactions, payroll and benefits belong to the Management Team, hiring decisions stay with the Product Teams and the Management Team, each team produces its own marketing and analytics, and each Product Team places its own orders and manages its own vendors within its limits. Its ontology captures reusable financial, legal, coaching and organizational knowledge. Creative problem-solving is central to its mission.

| Instead of…                               | Enablement means…                                                                  |
|-------------------------------------------|------------------------------------------------------------------------------------|
| Legal: “No, that is not allowed.”         | Explain the constraint, explore alternatives, and help design a compliant path.    |
| Finance: “The budget will not allow it.”  | Explore funding, phasing, pricing or cost alternatives.                            |
| Coaching: “This is how you must operate.” | Help colleagues resolve disagreements and develop their own sustainable solutions. |

OPERATING MODEL / 10

# Transverse Teams: practices and tooling

The Technical Team demonstrates what is possible. It does not police, and it runs nothing in production.

## Technical Team

The Technical Team is Durion’s experimentation laboratory and talent development environment. It welcomes new hires and developing employees whose capabilities are still being assessed. Members learn to work with ontologies through practical experiments, research and develop tools, AI-assisted practitioner research and knowledge engineering methods, and support product architecture and design, including design systems, UX practices and portable OpenAPI-to-MCP generation. The team owns practices and tooling, not execution: it runs nothing in production, and Product Teams build, deploy and run their own products.

Rather than policing architectural choices, the team demonstrates technical possibilities. Adoption is driven by demonstrated value; only standards approved by the Management Team are binding. It investigates reusable domain knowledge, common semantic models and methods, and ways to transfer applications between technologies. Its ontology captures reusable technical, AI and knowledge-engineering practices. Innovation begins anywhere; the Technical Team helps make it reusable.

Non-negotiable legal, security, financial and contractual constraints still apply. Enablers explain the reasons, help teams meet requirements and escalate reserved decisions when necessary. They do not acquire routine veto authority by providing expertise. Security, privacy and data policies come from the Business Support Team and apply to every team, including the Technical Team.

Proposed safeguard: maintain sufficient experienced mentors in the Technical Team, with clear advancement and transfer criteria, to prevent it becoming a second-class team or a permanent holding area. A member moves to another team when a Product Team or the Business Support Team selects them.

OPERATING MODEL / 11

# Innovation across teams

![Enablement poster showing management guardrails, autonomous product teams, reciprocal support from Business Support and Technical Teams, innovation flow and shared TMLU.](operating-model-fig2-enablement.png)

Figure 2. Transverse enablement and knowledge transfer. Proposed lifecycle: discover, share, experiment, generalize, validate, package and disseminate. Adoption is driven by demonstrated value within corporate guardrails.

OPERATING MODEL / 12

# Accountability through the TMLU

The Team Member Letter of Understanding is a commitment to the team, not a job description.

The TMLU adapts Morning Star’s Colleague Letter of Understanding to Durion. The same framework applies to Product and Transverse Teams; it is also proposed for Management Team members. The Management, Business Support and Technical Teams each run themselves through a Team Management domain that mirrors a Product Team’s self-management: consensus decisions, membership and hiring, responsibilities and TMLUs, project management and the team’s budget. Professional specialization describes capabilities, while the TMLU describes how those capabilities contribute to the collective mission.

| Process                             | Purpose                                                                                      |
|-------------------------------------|----------------------------------------------------------------------------------------------|
| 1\. Identify team needs             | The team defines its desired outcomes, necessary responsibilities and dependencies.          |
| 2\. Negotiate commitments           | Members propose what they will contribute and agree expectations with affected colleagues.   |
| 3\. Validate coverage and authority | Identify gaps, overlaps, dependencies, measures and decision rights.                         |
| 4\. Record and execute              | Maintain the agreement in a controlled record; act independently within delegated authority. |
| 5\. Review and revise               | Use outcomes and peer feedback to improve commitments; revise when circumstances change.     |

## Shared accountability examples

A legal specialist commits to enabling sound commercial relationships, a technical researcher commits to validating transferable improvements, and a developer commits to a reliable commercially successful product. All commitments are tied to team outcomes, not exclusively individual tasks or functional metrics.

## When a commitment is not fulfilled

The proposed progression is direct discussion, renegotiation where justified, conflict coaching from Business Support, corrective commitments and, if necessary, a consensus-based membership decision. Unresolved collective decisions go to Management. Management retains employment termination authority. Peer evaluation should be evidence-based and allow a fair response.

Proposed implementation: quarterly reviews, amendments as needed, confidential personnel records, and restricted AI access for gap/dependency analysis. AI must not make consequential personnel decisions. Each team keeps its own TMLU records; the Management Team holds the originals for cases that lead to termination. The TMLU supplements employment agreements and company policies.

OPERATING MODEL / 13

# TMLU template

Common to all teams; focus on the team mission and contribution.

| Identification                   | Record |
|----------------------------------|--------|
| Member / Team / version          |        |
| Effective date / review date     |        |
| Team mission and objectives      |        |
| Capabilities brought to the team |        |

## Commitments and outcomes

| Team outcome | My commitment | Evidence / measure |
|--------------|---------------|--------------------|
|              |               |                    |
|              |               |                    |
|              |               |                    |

## Authority and mutual dependencies

| Decision / dependency | Agreed authority or commitment | Limits / colleague |
|-----------------------|--------------------------------|--------------------|
|                       |                                |                    |
|                       |                                |                    |

## Knowledge, learning and continuity

| Area                            | Commitment |
|---------------------------------|------------|
| Ontology and AI stewardship     |            |
| Collaboration and development   |            |
| Continuity / knowledge transfer |            |
| Resources and support needed    |            |

## Acceptance

We agree that these commitments contribute to the team’s shared mission. They operate within Durion’s delegated authority, corporate policies and employment agreements.

Member: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ Affected colleagues: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

Date: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ Next review: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

Working template; review cadence and acceptance procedures to be ratified.

OPERATING MODEL / 14

# Economics

Autonomy operates within a common financial and legal framework.

## Profit participation and compensation

Product Teams receive an agreed percentage of the net subscription profits of their product, supplementing their normal operating budget. They may allocate this fund to supplemental marketing materials, team bonuses or research and development. Roles have published pay rates. Membership in a Product Team is required to participate in defining its bonus structure.

The handwritten model allocates a percentage of total company profits to each Transverse Team. This aligns their incentives with the company as a whole rather than a single product. Base salary, team profit participation and shareholder equity are distinct.

| Allocation               | Basis / purpose                                                            |
|--------------------------|----------------------------------------------------------------------------|
| Product Team             | X% of its net subscription profits: marketing, bonuses or R&D.             |
| Business Support Team    | Agreed percentage of total profits; transverse enablement.                 |
| Technical Team           | Agreed percentage of total profits; experimentation and shared capability. |
| Management Team          | Share of total profits; any use the team decides, with board approval.     |
| Corporate retained funds | Proposed: fund corporate obligations, reserves and new-product incubation. |

Proposed: transparent product-level accounting with consistent cost allocation, payout timing and rules preventing double counting. Define distributable profit, treatment of losses, reserves, shared expenses, and funding for pre-profit products before setting percentages.

## Billing and revenue collection

Billing is automated and embedded in each product through one standard billing service. The Technical Team sources it, most likely from a third party so that card payments (PCI compliance) and sales tax stay with the provider. All revenue is reported and collected centrally by the Management Team, which keeps the books. Business Support explains each team’s numbers and calculates its profit participation under the Management Team’s rules.

OPERATING MODEL / 15

# Corporate governance

The Management Team holds reserved authority. It is not a line-management layer.

## Management Team

Ownership/executive stewardship retains corporate strategy, governance, product portfolio management, investor relations, capital allocation, new-product and retirement approvals, failure determination, employment agreements and termination, external contracts above delegated limits, and the ownership and assignment of intellectual property. It owns the corporate brand and corporate communications, and runs the corporation’s own operations: workplace technology and corporate procurement. Activities for the corporation belong to the Management Team; advice and guidance for Product Teams belong to Business Support. It handles finance transactions (revenue collection, accounting, payables, tax and cash flow), payroll and benefits, enterprise risk and insurance, and compliance. It owns the profit participation rules that Business Support applies. It approves the technical standards the Technical Team proposes and sets the limits for pricing, outside buying and delegated contract signature. It resolves issues escalated when teams cannot reach consensus. In certain circumstances, the Management Team will take actions to maintain each Team’s autonomy and performance. Corporate board and officer approvals continue to apply.

## Management ontology and corporate constitution

The Management Team’s ontology maintains corporate strategy, investor relations, governance, delegated/reserved authority, operating rules, role and pay frameworks, TMLU procedures and product succession. The proposed constitution formalizes authority. The organization ontology (the Management, Business Support, Technical and generic Product Team ontologies) belongs to the Management Team. It holds no personal data: each team keeps its own TMLU records, and the Management Team holds the originals for cases that lead to termination.

OPERATING MODEL / 16

# Benchmarks, risks and next decisions

Use proven mechanisms selectively; validate Durion’s model through practice.

| Reference model             | Mechanism to evaluate                                                                     |
|-----------------------------|-------------------------------------------------------------------------------------------|
| Haier / RenDanHeYi          | Entrepreneurial units, product economics, shared services.                                |
| Morning Star                | Negotiated individual accountability (CLOU → TMLU).                                       |
| Buurtzorg                   | Coaching and administrative support without line managers.                                |
| Valve / Semco               | Talent mobility; workplace participation, transparent economics and informal-power risks. |
| Holacracy / Team Topologies | Explicit authority boundaries; enabling and platform team interactions.                   |

## Principal risks and design responses

| Risk                                | Proposed response                                                                                 |
|-------------------------------------|---------------------------------------------------------------------------------------------------|
| Informal hierarchies or exclusion   | Transparent criteria, peer commitments, fair appeals and conflict coaching.                               |
| Short-term profit focus             | Track customer outcomes, reliability and ontology stewardship.                                    |
| Technical Team loses talent         | Mentors, rotation pathways, valued specialist careers.                                            |
| Cross-team friction / fragmentation | Shared methods, explicit dependencies, tested reusable assets.                                    |
| Profit disputes / repeated deadlock | Transparent accounting, consensus escalation and action to protect team autonomy and performance. |

## Decisions to ratify before scaling

Escalation procedure and persistent-deadlock criteria; hiring and transfer process; price and budget limits; profit definitions and percentages; pay and bonus rules; product incubation and failure criteria; TMLU review and privacy; corporate legal and IP authority; ontology stewardship, approval and publication boundaries; practitioner research safeguards; DDR adoption; language-portable API documentation and tool catalog validation practices. Pilot these mechanisms with the first Product Team before scaling.

Further reading from the earlier comparison (not independently reverified for this synthesis): Hamel & Zanini, “The End of Bureaucracy” (HBR, 2018); Hamel, “First, Let’s Fire All the Managers” (HBR, 2011); Martela, “What makes self-managing organizations novel?” (Journal of Organization Design, 2019); Holacracy Constitution v5.0; Skelton & Pais, Team Topologies. These are design precedents, not proof of Durion’s future performance.
