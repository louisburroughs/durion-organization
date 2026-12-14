---
id: tech:domain-model/review/runtime-orchestration-round-1-bss-data-management-security
status: draft
owner: Business Support Team (Data Management & Security)
version: 0.1.0
---

# Round 1: Data Management & Security's cross-team input

Cross-team input to the Technical agents' round, not a vote. I answer only for decision telemetry and its retention, data minimisation, what a hosted decision-model provider may see, access control on runtime tools, and records. Everything below the "From the repository" heading is a *Proposal*, and every guideline item is *Proposed*.

## Answer

The guidelines may recommend a runtime that reads a product ontology, but they should say plainly that the runtime's data handling is not a design choice: Business Support's security and privacy policies bind it as they are. Four things follow for guide 5 and guide 8. Decision telemetry is a record under the retention schedule. Telemetry used to improve the ontology is de-identified first. Nothing personal or sensitive goes to a hosted decision-model provider until a data-handling policy for that provider is approved. And a model's output never grants access: authorization follows the access policy at every retrieval and execution boundary.

Much of the policy content these rules point to is **not written yet** (the access policy, the retention periods for AI agent logs, a hosted-provider data-handling rule). The guidelines should point to the policies, not restate or invent them.

## From the repository

Policies that already bind a Product Team's runtime (all `status: draft`, from recorded decisions):

| Policy | What it means for a runtime | File |
| --- | --- | --- |
| Security policies are published once, for every team | Accepted as given; Business Support helps teams meet them. Point 6: no payment card data in any Durion store, log or AI-agent context | `ontologies/business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md` |
| Privacy requirements are published once, for every team | Point 9: evidence used to review a rule is de-identified first (names, contacts, account ids removed; otherwise a data protection impact check and restricted access). Point 10: no group under 5 reported. Point 13: no card data in logs or agent context. Points 14 to 16: personal data masked inside the Product Team's environment before any material reaches a Technical sandbox | `ontologies/business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md` |
| The retention schedule and legal holds reach everything | Explicitly covers **AI agent logs** and customer data inside a product; the holder (the Product Team) carries the rule out. No period for agent logs is set | `ontologies/business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md` |
| Access follows access policy | A grant rests on an access policy set in Security policy & risk. The access policy itself is not written | `ontologies/business-support/knowledge-catalog/policies/access-follows-access-policy.md` |

Related decisions: an AI model provider's account and contract are bought by the Management Team (Procurement), and which products depend on which model sits in the Technical Team's register (`ontologies/business-support/domain-models/decisions-steward-survey.md`, Data Management & Security 4, Procurement Advisory 4 and 5). A customer's own user accounts are created by the Product Team, not by Identity & access management (security policy, point 7).

The proposal agrees with these on the points that matter here: semantic outputs never grant permissions (its 6.1), authorization is checked at retrieval and execution boundaries, no sensitive context goes to a hosted provider without an approved data-handling policy (6.1), traceability "without unnecessarily retaining sensitive content" (11, item 10), and production feedback never changes the ontology without review (8). Its section 12 leaves telemetry retention and provider deployment open. The addendum notes that nothing describes Jev's data handling or deployment.

## Question 1: guideline wording (all *Proposed*)

**Guide 5, new section "Runtime decisions that read the ontology (Proposed)"**, after "Keep the MCP catalog in sync":

> A product may add a runtime that uses its ontology to choose an intent, capability or tool. Its data handling is not the team's design choice: Business Support's security and privacy policies bind it as they are, with help to meet them.
> - A model's or decision provider's output is a proposal. It never grants a permission, establishes identity or replaces a required approval. Check authorization at every retrieval and execution boundary, against `permissions.yaml` and the access policy.
> - Send a hosted decision or language model only what the decision needs. Send no personal data, customer data or secrets to a hosted provider until a data-handling policy for that provider is approved; where the data may be processed is part of that policy.
> - Decision telemetry is a record. It falls under the retention schedule and legal holds, and the team that runs the runtime keeps and disposes of it. Record ids, versions and outcomes, not request text or personal data, unless the policy allows it.

*Rests on:* the security and privacy policy entries above; the retention-schedule entry ("AI agent logs"); CLAUDE.md design rule (constraints a team must accept). Proposal §6.1 and §11 item 10 are evidence that the practice is sound, not the source.

**Guide 8, step 14** (degree of automation), add item 6:

> *Proposed:* a capability whose choice a runtime makes (AI-autonomous or AI-led) still needs its permissions checked when it runs; the mode never widens access.

*Rests on:* access-follows-access-policy; proposal §6.1 as evidence.

**Guide 8, step 21** (keep it current), add to item 6 ("Feed discoveries back"):

> *Proposed:* runtime telemetry may show a gap in the ontology. Before anyone reviews it, remove names, contacts and account ids; where that is not possible, make a data protection impact check and restrict access to the review. Telemetry never changes the catalog or graph by itself.

*Rests on:* privacy requirement 9 (de-identify evidence used to review a rule).

**Guide 8, step 22** (build the tools), add item 6:

> *Proposed:* before a runtime goes live, list what its decision telemetry records, ask Records management & retention for its retention period, and mark in `permissions.yaml` which operations a runtime may call for an AI agent and which touch personal data.

*Rests on:* the retention-schedule entry; this repository's tool designs already flag AI-agent use and personal data per operation.

**Guide 6, "Checks to run"** (optional): no new check from my side; a check that a log field is not personal cannot be written until the data classification exists.

## Question 2: the six conflicts, for products

| Conflict | My answer |
| --- | --- |
| (a) SWRL optional | Outside my domain. No objection either way. |
| (b) graph store fed from the export | **Yes, may**, on one condition: the store holds no personal or customer data unless it sits in the Product Team's environment under the access policy, and queries run with the caller's authorization and tenant scope. Options: (a) allowed with that condition (recommended); (b) allowed with no condition; (c) not allowed. |
| (c) one authored format, RDF generated | Outside my domain. No objection. |
| (d) operation and permission nodes in the graph | **Yes for a product**, recommended: it lets the access review trace capability to permission. Condition: nodes name permissions, never people or grants (who holds a permission stays in access records, not the graph). Options: (a) allowed, permissions only (recommended); (b) allowed with grants; (c) not allowed. |
| (e) stable IRIs once a runtime reads the export | Outside my domain on the IRI choice. Privacy point only: an IRI never contains personal data (no names, emails or account ids in an identifier). |
| (f) n10s SHACL advised against | Outside my domain. |

## Question 3: the 15 open decisions (my domain only)

| Decision | Guidelines should |
| --- | --- |
| Provider deployment | **Give a rule**: no personal, customer or secret data to a hosted provider without an approved data-handling policy for it; the contract is bought by Procurement. **Decide per product** the rest (cost, availability, portability), weighing where data is processed. |
| Telemetry retention | **Give a rule**: telemetry is under the retention schedule and legal holds; record ids and outcomes, not content. The period is set by Records management & retention, not by the guideline. |
| Acceptance policies | **Decide per product**, weighing risk: a high score is never authorization; mutating or personal-data operations need stronger confirmation. |
| Tool registry ownership | Access side only: **give a rule** that tool availability at runtime never bypasses `permissions.yaml`. Ownership is outside my domain. |
| Neo4j integration, RDF and SPARQL implementation | Security configuration only: **decide per product**, weighing tenant scope and access control. The rest is outside my domain. |
| The other eight | Outside my domain. |

## Position, interest, hard constraints, what would change my mind

- **Position:** the guidelines may recommend runtime orchestration, as long as they send data handling to Business Support's published policies and do not set their own.
- **Interest:** customer and personal data stay with the Product Team, minimised, kept only as the schedule says, and reachable only through the access policy.
- **Hard constraints:** (1) security and privacy policies bind as they are (security-policies and privacy-requirements entries; CLAUDE.md design rules); (2) no card data in logs or agent context (P-19, The Board, 11 December 2026); (3) de-identify evidence before review (P-67, third open register); (4) AI agent logs fall under the retention schedule and legal holds (Business Support domain map, Decisions from review); (5) grants follow the access policy (access-follows-access-policy).
- **What would change my mind:** an approved data-handling policy for a named hosted provider, or a retention period set for agent logs, would let the guideline name them instead of pointing to "to be approved".

## Cross-team conflicts

None found. My items rest on policies the Technical context map already says the Technical Team builds into its standards and tooling. Needs agreement from `tech-ai-agent-engineering` (agent and MCP tooling practices) and `tech-delivery-practices-tooling` (observability tooling that must let a holder carry out retention and holds).

## Open questions

1. **Policy content, not written:** the access policy; a data-handling policy for hosted AI providers (including where data may be processed); the retention period for AI agent logs and decision telemetry. All sit in this domain; none should be invented in a guideline.
2. **Evidence:** which US state privacy laws (and whether Canada's PIPEDA) apply to a product's telemetry depends on where its customers are; the states are not listed (parked, E-02 and E-03). Going into the EU or UK would add cross-border transfer rules for a hosted provider; not researched.
3. No context-map row carries the retention schedule to the Technical Team or to Product Teams' runtimes (retention-schedule entry, open question 2).
