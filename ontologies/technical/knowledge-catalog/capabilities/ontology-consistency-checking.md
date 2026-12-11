---
id: tech:catalog/capability/ontology-consistency-checking
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/ontology-consistency-checking]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode, secondary mode, mode reason, roles and relation to tech:subdomain/ontology-engineering-methods; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, "Each Product Team remains accountable for its own ontology"; Ontology quality & validation tooling; scope decision "Production operations"; Decisions from review "Where does the method for checking that an ontology rule is right, not only consistent, come from?" and "Tooling for this repository")
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 1, "Ontology engineering methods | Ontology quality & validation tooling | quality criteria" and "Ontology quality & validation tooling | CI/CD practices & pipeline tooling | ontology checks"; section 2, "Knowledge Engineering → Product Teams, Open host service"; section 4, Product Teams row "Ontology quality & validation tooling | ontology validation tooling | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team row "Catalog stewardship & change control | ontology validation tooling | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Supporting a Product Team's technology transfer, stage 5; Developing a technology migration method, stage 4 and its gap; Assessing ontology practice across Product Teams, stage 1 and its gap)
  - ontologies/product-team/domain-models/journey-map.md (stages using the capability; gap on the node and edge types for product graphs)
  - guidelines/product-ontology/06-quality.md (Measures, "Consistency"; "The Technical Team provides tooling for these measures ...; the Product Team runs it"; Checks to run)
  - guidelines/product-ontology/03-knowledge-authority.md (change control)
  - guidelines/product-ontology/README.md (rules 2 and 5)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/capability/ontology-coverage-measurement
  - tech:catalog/capability/technology-transfer-support
  - tech:catalog/capability/portability-pattern-capture
  - pt:catalog/capability/change-impact-tracing
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2, 4, 9 and 12; Experimentation & Innovation 4 and 9)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-010)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-83, tech3-066)
---

# Ontology consistency checking

Provides tooling that checks an ontology's layers and entries for contradictions and broken references (graph description).

## Where it sits

Subdomain **Ontology quality & validation tooling**, in the Technical Team's **Knowledge Engineering** domain: "Tooling that measures product ontologies' coverage, freshness and consistency. Also the method for checking that a rule is right" (Technical domain map). Knowledge Engineering provides "methods and tooling for building product ontologies. Each Product Team remains accountable for its own ontology." The subdomain says where the responsibility sits; it does not act.

Inside Knowledge Engineering the subdomains share a model (shared kernel: "Ontology component (RAG, graph, catalog, tools), specification, contract, registered model"; Technical context map, section 2). The quality criteria the checks test come from **Ontology engineering methods** (section 1, "quality criteria": "Quality checks test what the method requires"; graph relation "source of the quality criteria"). The checks are also packaged for pipelines by Pipeline ontology checks (same subdomain), whose row to CI/CD practices & pipeline tooling is "ontology checks".

What leaves the team is the row "Ontology quality & validation tooling | ontology validation tooling | Out to the team" (Technical context map, section 4), which the Product Team map receives in **Catalog stewardship & change control** ("ontology validation tooling | Into the Product Team"). The coupling is an **open host service**: "Methods, templates and coaching. Each team stays accountable for its own ontology" (section 2). A cross-domain contract for the row is written with this entry.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Quality criteria from the ontology engineering method".
- Named with it at stage 5 of `tech:journey/product-technology-transfer-support`: the Catalog steward (`pt:role/catalog-steward`, Product Team), with Change impact tracing.

## How it is done

Candidate, from the graph: mode **deterministic**, with **AI-autonomous** as a secondary mode; provider **in-house**. Reason given there: "Broken references and schema faults are found by code; AI flags contradictions in meaning that rules cannot detect." So the check has two parts: findings made by rule, and flags raised by an AI agent. A flag is not a decision of meaning (Exceptions). The limits within which an AI agent flags with no person present are not set (open question 4).

## Starts when

- In `tech:journey/product-technology-transfer-support` (stage 5, "Check of the product ontology after the transfer"): a Product Team has carried out its move to another technology (stage 3), with support (stage 4), and the product's ontology is to be checked. The journey's outcome is that "the Product Team has completed its transfer with its ontology intact".
- More generally, when a release of the consistency checks is ready to be made available to Product Teams, or when a team runs the checks on its own ontology (guide 6, "Checks to run": "Coverage, freshness and consistency report | Regularly, and before a release").

## Ends when

*Proposed* boundary, drawn from the graph and guide 6, not from a decision: the checks have been run on the named ontology and a **consistency report** (proposed name) is available to the team that ran them. It lists the **findings** made by rule (broken references, schema faults) and the **contradiction flags** an AI agent raised, each with where it is. What follows is not this capability: deciding what a finding or a flag means, and correcting an entry, sit in the Product Team's Catalog stewardship & change control (guide 3; Catalog change control); tracing a change to what it affects sits in Change impact tracing (same stage); checking that a rule is right uses the rule correctness review method.

## Exceptions

Settled by a domain map, a context map, a recorded decision, the guidelines or a catalog rule:

- **The Product Team runs the checks on its own ontology.** "The Technical Team provides tooling for these measures (ontology quality and validation tooling); the Product Team runs it" (guide 6). The Technical Team runs nothing in production and holds no team's ontology (Technical domain map, scope decision "Production operations"; context map, design principle 1; [policy](../policies/tools-development-sandboxes-are-non-production.md)).
- **A flag is not a decision of meaning.** "Domain agents propose; human stewards decide meaning" (guidelines, rule 5, Established). A contradiction an AI agent flags is shown as a flag for the Catalog steward to judge; neither entry is changed or marked wrong by it.
- **Checking changes nothing.** Entries change only through the team's change control, catalog first (guidelines, rule 3; guide 3). The check corrects nothing it finds.
- **A report is not a gate.** Interfaces to Product Teams are "services or published constraints with help to meet them, never routine approval gates" (context-map design rules); Knowledge Engineering is an open host service. No finding or flag approves, stops or requires anything of a team.
- **Consistent is not right.** Recorded decision: the method for checking that an ontology rule is right, "not only consistent", is supplied from this subdomain, and "the review itself sits in the Product Team's Catalog stewardship & change control" (Technical domain map, Decisions from review). A clean consistency report does not show a rule as right.
- **After a transfer, with coverage, once released.** Journeys that build or move an ontology check consistency together with coverage after a release; the check after a product's technology transfer uses both and waits for the transfer to be released (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 12).
- **Results come back only by the team's choice.** A Product Team's check results feed the Technical Team's practice assessment only when the team chooses to share them, on the row "ontology validation tooling" (Knowledge Engineering 9).
- **Not a gate, not a non-conformance by itself.** A failed check is a finding the team weighs, and the team sets whether it blocks its own pipeline; it is a non-conformance only where an approved standard requires the check (Knowledge Engineering 2).
- **In the one register.** Consistency tooling is a component in the one register in Reusable frameworks & components; a team's adoption is shown by its own dependency record (Knowledge Engineering 4).
- **A fault in the tooling is warned about here.** A fault in consistency tooling goes to Ontology quality & validation tooling, the subdomain that supplied it, which warns its adopters using the one register; a team's failed change caused by the tooling is reported here as a tooling fault, with help through Technology transfer support (decided 7 December 2026, Technical survey decisions, Experimentation & Innovation 4). No capability of this subdomain yet carries the warning; the graph's stage 3 of `tech:journey/ontology-quality-tool-fault` still uses Adopter fault notification.
- **What a transfer is measured against.** "Without losing its ontology" is measured against the product's catalog and graph before the transfer: the same concepts, rules and contracts, with their specifications still passing; the Product Team runs the check, and Technology portability & migration methods supplies tooling and helps on request (decided 7 December 2026, Experimentation & Innovation 9).
- **What a transfer must preserve, and how it is checked** (policy content, draft: The Board, P-83 A, third open register, 10 December 2026, tech3-066). After a product's transfer is released, the transfer has preserved the ontology when coverage measurement finds nothing covered before that is uncovered after, this check finds no new inconsistency, and every specification scenario that passed before still passes. Any loss is listed as a gap for the team's steward; the check blocks nothing.

Not settled; each is an open question:

- What the checks test: the quality criteria (open question 1).
- Whether check results reach Technology portability & migration methods (open question 3).
- The limits of unattended flagging (open question 4).
- The node and edge types of a product graph (open question 5).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft), points 1 to 3: the checks change nothing in a team's ontology and bind no team.
- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the tooling is developed and tested in the Technical Team's sandboxes and run by the teams.
- Guidelines rules 2, 3 and 5 (Established) and guide 6, Measures and Checks to run (Proposed unless marked). Recorded in `guidelines/product-ontology/`; no catalog entry.
- Context-map design rules (`CLAUDE.md`) and the Technical context map's design principles 1 and 2. Recorded; no catalog entry.
- No law is stated here; none is known to bear on checking an ontology for consistency.

## Used by

- `tech:journey/product-technology-transfer-support`, "Supporting a Product Team's technology transfer", stage 5, Check of the product ontology after the transfer. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/innovation-generalization-and-validation` (stage 3), `tech:journey/migration-method-development` (4), `tech:journey/new-product-ontology-start` (7), `tech:journey/ontology-coaching-engagement` (2), `tech:journey/agent-evaluation-tooling-release` (2), and further Technical Team journeys; `pt:journey/meaning-approval` (3), `pt:journey/catalog-first-behavior-change` (4), `pt:journey/shared-asset-change-response` (5), `pt:journey/existing-product-ontology-build` (17), `pt:journey/initial-ontology-establishment` (15), `pt:journey/pre-release-ontology-check` (2); `mgmt:journey/product-ontology-guideline-approval` (2) and `mgmt:journey/organization-ontology-change` (5).

## Specification

[`../specifications/ontology-consistency-checking.feature`](../specifications/ontology-consistency-checking.feature)

## Contract

[`../contracts/ontology-consistency-checking.md`](../contracts/ontology-consistency-checking.md) (draft), and the cross-domain contract for the row "ontology validation tooling", written with this entry: [`../contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md`](../contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) (draft).

## Personal data

None intended. A product ontology's catalog and graph "hold knowledge, not people's data" (guide 4, Safeguards, Proposed). Whether the checks read RAG documents that hold attributed practitioner evidence is not recorded (open question 6).

## Open questions

1. **The quality criteria.** The checks "test what the method requires" (Technical context map, section 1), but Ontology engineering methods has written no criteria. Guide 6 lists the questions a consistency measure asks (graph, catalog and contracts agree; no conflicting rules or orphaned ids; one subdomain and one accountable role per capability; no domain or subdomain that acts), and this repository's `validate_graphs.py` and `validate_catalog.py` are named "as in" examples. Whether that list is the set of criteria is not decided. *Proposed:* treat guide 6's consistency questions as the first criteria until Ontology engineering methods sets them. Until then a check asked to test something no criterion covers stops on `tech.undecided.consistency-criteria-not-defined`.
2. **"With its ontology intact."** The transfer journey's outcome is a transfer "with its ontology intact", and the subdomain Technology portability & migration methods transfers applications "without losing their ontology"; "what 'without losing its ontology' is measured against is not defined" (gap, `tech:journey/migration-method-development`, stage 4). A consistency report shows whether the ontology is consistent after the transfer; it does not show that the ontology was preserved (a trial on a sample application is marked "ontology check missing", code `tech.not-ready.ontology-check-missing`; open register 2, tech2-010). Decided 7 December 2026 (Knowledge Engineering 12): the transfer check uses coverage with consistency and waits for the transfer to be released. Decided the same day (Experimentation & Innovation 9): it is measured against the product's catalog and graph before the transfer, the same concepts, rules and contracts with their specifications still passing, and the Product Team runs the check (Exceptions). Decided 9 December 2026 (`FINAL-SET.md` tech-053) and 10 December 2026 (open register 2, tech2-041): where a catalog exists, this capability and Ontology coverage measurement run the check in a Technical Team trial or pattern, as at stage 4 of `tech:journey/migration-method-development`; a trial or pattern on a sample application with no product catalog is marked "ontology check missing". Which role runs it is a role question, parked. Decided 10 December 2026 (third open register, P-83 A, policy content, draft): what the check must show, with losses listed as gaps and nothing blocked (Exceptions).
3. **Results back to the Technical Team.** For the practice assessment, decided 7 December 2026 (Knowledge Engineering 9): only when the team chooses to share them, on "ontology validation tooling". Still open: stage 6 of the transfer journey draws lessons in Portability pattern capture, and that entry's open question 4 asks how ontology check results reach Technology portability & migration methods; no context-map row carries them (existing code `tech.undecided.migration-method-input-not-agreed`).
4. **Limits of unattended flagging.** The secondary mode is AI-autonomous; no limits are set (what an AI agent may read, how often, and what it does with a flag it is unsure of).
5. **Product graph schema.** "The node and edge types guide 8 proposes for product graphs are not yet agreed with the Technical Team or added to the schema" (gap, `pt:journey/existing-product-ontology-build` stage 17 and `pt:journey/initial-ontology-establishment` stage 15). Schema faults in a product graph cannot be found by rule against types not agreed (`tech.undecided.product-graph-schema-not-agreed`).
6. **What the checks read.** Whether the checks read RAG documents (which may hold attributed practitioner evidence) or only the manifest, the graph, the catalog and the contracts is not recorded.
7. **The Ontology quality toolsmith at stage 5.** The journey names the toolsmith with the team's Catalog steward; guide 6 has the Product Team run the tooling. Whether the toolsmith's part is only the tooling, or also running or interpreting a check at the team's request, is not recorded.
8. **The organization ontology.** Two Management journeys use this capability on this repository (`mgmt:journey/organization-ontology-change`, `mgmt:journey/product-ontology-guideline-approval`), while the Technical domain map records "Tooling for this repository: Not the Technical Team." Reported as a cross-team conflict; not resolved here.
9. **Role question, parked:** who holds the Ontology quality toolsmith role belongs in the Management domain map's open questions.
