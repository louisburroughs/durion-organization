---
id: tech:catalog/capability/adr-method-and-templates
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/adr-method-and-templates]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its mode, mode reason, roles and relations to tech:subdomain/architecture-decision-practice-adrs, tech:subdomain/specification-contract-methods and pt:subdomain/product-engineering)
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Architecture decision practice (ADRs); Knowledge Engineering, Specification & contract methods; scope decision "Architecture & platform services"; Decisions from review, "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (design principles 1, 2 and 4; section 1, row "Architecture decision practice (ADRs) | Technical standards | decisions"; section 2, Architecture & Standards shared kernel; section 4, Product Teams rows)
  - ontologies/technical/domain-models/journey-map.md (Releasing specification and contract methods, stage 3 and its gap; Recording an architecture decision, stages 1 to 3 and their gaps)
  - "guidelines/product-ontology/03-knowledge-authority.md (Decision records: ADRs Established, DDRs Proposed)"
  - guidelines/product-ontology/README.md (rule 10)
  - mgmt:rag/organizational-operating-model
  - tech:catalog/capability/adr-and-ddr-practice
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-057)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 16)
---

# ADR method and templates

Defining how architecture decisions are recorded, with the templates and guidance teams use to record them (graph description).

## Where it sits

Subdomain **Architecture decision practice (ADRs)**, in the Technical Team's **Architecture & Standards** domain: "How architecture decisions are recorded and linked to the business decisions they implement" (Technical domain map). The subdomain says where the responsibility sits; it does not act. Inside Architecture & Standards the subdomains share one model ("Pattern, decision, standard, component"; Technical context map, section 2).

The graph relates the capability to two subdomains outside its domain:

- **Specification & contract methods** (Knowledge Engineering). It was decided that ADR practice sits here, in Architecture decision practice (ADRs), and DDR practice in Specification & contract methods, with an agreed link between them (Technical steward-survey decisions, Knowledge Engineering 10); the capability there is *ADR and DDR practice* ([entry](adr-and-ddr-practice.md)). The link carries identifiers only, in both directions (decided 9 December 2026, tech-057; open question 1).
- **Product engineering** (Product Team): "recording of its own architecture decisions with the method". No context-map row carries the ADR method to Product Teams; the only Product Teams row for Architecture decision practice (ADRs) carries decision records a team chooses to share into the Technical Team, not the method out (open question 2).

## Roles

- **Accountable:** Reference architect (`tech:role/reference-architect`): "the ADR method that records and links architecture decisions to the business decisions they implement".
- **Contributing:** Specification practice coach (`tech:role/specification-practice-coach`): "Alignment of the ADR templates with the DDR practice".
- Users named in the journeys: the Product engineer (Product Team) records a team's decision (`tech:journey/architecture-decision-recording`, stage 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Choosing how teams record decisions is infrequent judgement about working habits; AI helps draft the templates and guidance." A person holding the Reference architect role decides what the method is; an AI agent helps draft in a session that person drives.

## Starts when

- In `tech:journey/specification-method-release` (stage 3, "Alignment of DDR practice with ADR practice"): a need to add or change a decision-record template has been found (the journey's trigger; stage 1).
- In `tech:journey/architecture-decision-recording` (stage 1, "Supply of the ADR method and templates"): a team is about to record an architecture decision.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the Reference architect has adopted or set aside a drafted method, and an adopted method can be read. Recording a team's own architecture decision is not this capability (stage 2 of `tech:journey/architecture-decision-recording`, in the team); nor is linking a recorded decision to its business decision (*Business decision traceability*, stage 3), nor passing recurring decisions to standards (*Decision input to standards*, stage 4).

## Exceptions

Settled by the guidelines, a domain map, a context map or a catalog rule:

- **Each architecture decision is linked to the business decision it implements.** The subdomain's responsibility (Technical domain map) and guide 3, *Established*: "keep technical architecture decisions in ADRs, with links to the business decisions they implement" (rule 10).
- **A team's consensus record is the business decision.** In a Product Team, choices that change cost, vendors or the whole product (hosting and providers included) need the team's consensus, and that consensus record is the business decision the ADR links to; engineers decide choices inside the product (Product Team steward-survey decisions, Product Development 16).
- **ADR practice sits here.** DDR practice sits in Specification & contract methods, with an agreed link (Knowledge Engineering 10).
- **A draft is not the method.** A drafted method is offered only once the Reference architect has adopted it; AI helps draft and decides nothing (graph mode and mode reason; candidate).
- **Practices, not execution.** The method records, approves or rejects no team's architecture decision: "Practices and tooling only. Product Teams carry out the work for their own products" (Technical domain map, scope decision "Architecture & platform services"); a team stays accountable for its own work ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 and 2, written for Knowledge Engineering and applied here by analogy; see open question 5).
- **The ADR template has a non-goals section,** as domain decision records do (The Board, 15 December 2026; Technical domain map, Decisions from review, "What do the engineering principles leave for The Board? (15 December 2026)", point 7).
- **Demonstrate, don't police.** What the method adds binds a team only where a standard approved in the Management Team's **Standards** subdomain says so (Technical context map, design principle 2; Decisions from review, "Who approves technical standards?").

Not settled; each is an open question:

- How the method reaches Product Teams (open question 2).
- How teams learn that the method changed (open question 3).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft): by analogy only, since it is written for Knowledge Engineering (open question 5).
- [Engineering principles: architecture](../policies/engineering-principles-architecture.md) (accepted), EP-ARC-17.

## Used by

- `tech:journey/specification-method-release`, "Releasing specification and contract methods", stage 3, Alignment of DDR practice with ADR practice. The specification and contract are written for this journey.
- Also, in the graph: `tech:journey/architecture-decision-recording` (stage 1).

## Specification

[`../specifications/adr-method-and-templates.feature`](../specifications/adr-method-and-templates.feature)

## Contract

[`../contracts/adr-method-and-templates.md`](../contracts/adr-method-and-templates.md) (draft). No cross-domain contract: no context-map row carries the method out of Architecture & Standards.

## Personal data

None in the method or its templates. An ADR a team records may name who decided; whether it names a role or a person is for the team's own record and is not settled here.

## Jurisdiction

No legal point arises: the method is internal practice. Whether architecture decision records must be kept for a period is a records question for Business Support's Records management & retention, not stated here, for the US, Canada or elsewhere.

## Open questions

1. **Where ADR practice sits.** Settled: ADR practice sits in Architecture decision practice (ADRs) and DDR practice in Specification & contract methods, with an agreed link (Knowledge Engineering 10). Decided 9 December 2026 (tech-057): the ADR-DDR link carries identifiers only, in both directions (the id and status of the ADR or DDR, and for a DDR the ADR it should be read with), and no text; the ADR's link to its business decision stays in `business-decision-traceability`; neither practice changes or approves the other's records.2. **How the method reaches Product Teams.** The graph relates the capability to the Product Team's Product engineering, but no context-map row in either team carries the ADR method to a Product Team; `tech.undecided.adr-method-route-to-teams-not-agreed`.
3. **Notice of a changed method.** No capability tells teams that the ADR method changed; `tech.undecided.adr-method-change-notice-not-defined`.
4. **Which Product Team capability records ADRs.** "pt:capability/model-decision-record may concern model (DDR) decisions rather than architecture decisions; no Product Team capability explicitly records ADRs" (gap, `tech:journey/architecture-decision-recording`, stage 2). Needs agreement from `pt-product-development`. What the ADR links to is settled: the team's consensus record (Product Development 16).
5. **A rule for Architecture & Standards.** The policy on accountability is written for Knowledge Engineering; no catalog rule states the same for Architecture & Standards, although the domain map's purpose and scope decisions say it.
6. **Role question, parked:** who holds the Reference architect role belongs in the Management domain map's open questions.
