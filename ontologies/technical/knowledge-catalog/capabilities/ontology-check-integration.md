---
id: tech:catalog/capability/ontology-check-integration
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/ontology-check-integration]
sources:
  - "ontologies/technical/domain-models/domain-map.md (purpose; Delivery Practices & Tooling, CI/CD practices & pipeline tooling; Scope decisions, \"DevOps, CI/CD & reliability\" and \"Production operations\")"
  - "ontologies/technical/domain-models/context-map.md (rows \"ontology checks\" and \"automation\" into CI/CD practices & pipeline tooling; Product Teams row \"pipeline tooling, CI checks\"; Domain coupling)"
  - "ontologies/product-team/domain-models/context-map.md (Technical Team: DevOps, \"pipeline tooling, CI checks\")"
  - "ontologies/technical/domain-models/journey-map.md (Releasing ontology quality and validation tooling, stage 4; Integrating ontology checks into pipelines, stage 2)"
  - "ontologies/technical/knowledge-graph/graph.yaml (capability, basis \"proposal\"; mode, secondary mode, provider, owner role and relations)"
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/pipeline-ontology-checks
  - tech:catalog/contract/pipeline-ontology-checks
  - tech:catalog/contract/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-033)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-021)
---

# Ontology check integration

Packages ontology quality checks and agent automation so they run as pipeline steps (graph description). The steps are offered to Product Teams, which run them in the pipelines they operate; the Technical Team runs none of them.

The graph marks this capability `basis: proposal`: it was proposed by a domain agent and is named in no domain map. The nearest recorded basis is the context-map rows that bring "ontology checks" and "automation" into CI/CD practices & pipeline tooling, and the domain coupling "Ontology checks, contracts, MCP generation and standards all end up as pipeline tooling."

## Where it sits

Subdomain **CI/CD practices & pipeline tooling**, in the Technical Team's **Delivery Practices & Tooling** domain. (A subdomain says where the responsibility lives; it does not act.) "Product Teams run their own pipelines and operations. The Technical Team provides the practices and the tooling" (Technical domain map).

The graph relates it to:

- **Ontology quality & validation tooling** (Knowledge Engineering), "source of the ontology checks". The row "ontology checks" carries a release of the pipeline ontology checks here ([cross-domain contract](../contracts/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks.md)). That subdomain owns what each check tests; this capability owns how the checks become pipeline steps (same contract, Owner).
- **Automation & agent tooling** (AI & Agent Engineering), "source of automation that runs in pipelines". The row "automation" ("Automation runs in the pipelines teams operate") carries it here; no cross-domain contract for that row exists yet (Open questions 4).

## Roles

- **Accountable:** Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`).
- **Contributing:** none recorded in the graph. Beside it in stage 4 of `tech:journey/ontology-quality-tool-release` is the Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`), with Pipeline ontology checks; in `tech:journey/pipeline-ontology-check-integration`, stage 1, the Agent tooling engineer (`tech:role/agent-tooling-engineer`) brings the automation. When a team runs the steps, its Delivery engineer and Catalog steward (`pt:role/delivery-engineer`, `pt:role/catalog-steward`; stage 5 here, stage 3 there).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "AI packages the checks and agent automation as pipeline steps; a role approves the packaging, and the steps then run as code." The graph does not name the approving role; this entry takes the accountable role, the Pipeline tooling engineer (*Proposed*; Open questions 6).

## Starts when

- A release of the pipeline ontology checks has been made available by Ontology quality & validation tooling (`tech:journey/ontology-quality-tool-release`, stage 4, "Packaging as pipeline checks"; `tech:catalog/contract/pipeline-ontology-checks`, guarantee 2).
- Ontology quality tooling or agent automation releases a check meant to run on delivery (trigger of `tech:journey/pipeline-ontology-check-integration`; stage 2, "Packaging as pipeline steps").

## Ends when

The Pipeline tooling engineer has approved or declined the packaged steps (*Proposed:* "packaged pipeline steps"); approved steps are held in CI/CD practices & pipeline tooling, ready to be offered to Product Teams' DevOps on the row "pipeline tooling, CI checks"; the ontology quality tools themselves reach Catalog stewardship & change control on the row "ontology validation tooling" (decision, Knowledge Engineering 3). Running them is the Product Team's own work (Delivery pipeline operation, `tech:journey/ontology-quality-tool-release`, stage 5).

## Exceptions

Settled by a recorded decision, a domain or context map, a catalog rule or the graph (candidate):

- **Nothing stands before approval.** Packaged steps stand only once the approving role approves them; a declined packaging stands for nothing (graph mode reason).
- **Packaging changes no check.** What each check tests is Ontology quality & validation tooling's; CI/CD practices & pipeline tooling may not change it (cross-domain contract, Permitted interactions).
- **Only what has been released is packaged.** What crosses on the row is a release of the pipeline ontology checks; checks asked for before a release exists are not packaged (cross-domain contract, Exposed and Error behaviour).
- **The Technical Team runs nothing for a team.** It runs no team's pipeline and nothing in production, only its own tools-development sandboxes (Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md)).
- **The steps bind no team.** They change nothing in a team's ontology, no team is required to adopt them, and the Technical Team approves or blocks nothing in a team's release; only a standard approved in the Management Team's Standards subdomain binds a team ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md); Technical context map, Domain coupling, "Tooling the teams run themselves").
- **Both routes.** Packaged steps reach DevOps on "pipeline tooling, CI checks"; the tools reach Catalog stewardship & change control on "ontology validation tooling" (decision, Knowledge Engineering 3).
- **A failed step is a finding; the team sets whether it blocks.** A failed packaged ontology check is a finding the Product Team weighs, and the team sets whether it blocks its own pipeline. Once the team adopts a step, it is one of Delivery pipeline operation's checks in DevOps, enforced by the team's own pipeline, and Catalog stewardship & change control reads the ontology results. A failure is a non-conformance only where an approved standard requires the check (decisions, Knowledge Engineering 2; Product Development 8).
- **Faults are warned about from here.** A fault in packaged steps supplied here, not being a packaged innovation, is handled by this subdomain, which warns its adopters using the one register (decision, Experimentation & Innovation 4). The warning is its own command, `issue-fault-warning`, modelled on Pipeline tooling provision's, approved before effect by the Pipeline tooling engineer (contract guarantee 9; open register 2, tech2-021).

Not settled; each is an open question:

- Where packaging the measurements as checks ends and packaging checks as pipeline steps begins (Open questions 3).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police") and scope decisions: recorded; no further catalog entry restates them.

No rule is recorded on what makes packaged steps ready to offer, which checks are packaged at which moment of a team's delivery, or how a team is told of a new or corrected version.

## Used by

- `tech:journey/ontology-quality-tool-release`, stage 4, "Packaging as pipeline checks". The specification and contract are written for this journey.
- Also, in the graph, not taken through phase 5 here: `tech:journey/pipeline-ontology-check-integration` (stage 2), `tech:journey/agent-evaluation-tooling-release` (stage 4) and `tech:journey/pipeline-automation-request` (stage 3).

## Specification

[`../specifications/ontology-check-integration.feature`](../specifications/ontology-check-integration.feature)

## Contract

[`../contracts/ontology-check-integration.md`](../contracts/ontology-check-integration.md) (draft). It is the CI/CD side of [`ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks`](../contracts/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks.md) (draft).

## Personal data

None is needed. Packaged steps hold checks and automation, not records of people. Whether a product ontology a team runs the steps on holds personal data is the team's own matter (`tech:catalog/capability/ontology-coverage-measurement`, open question 8).

## Open questions

1. *Closed* (Knowledge Engineering 3): both routes; the packaged steps reach DevOps on "pipeline tooling, CI checks", the tools reach Catalog stewardship & change control on "ontology validation tooling". Earlier text: This subdomain's row to the Product Teams is "pipeline tooling, CI checks" (to DevOps; [cross-domain contract](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md), whose open question 1 expects ontology checks to be added); Ontology quality & validation tooling also reaches Catalog stewardship & change control with "ontology validation tooling". Which carries the packaged steps is not recorded (`tech:catalog/capability/pipeline-ontology-checks`, open question 1). Needs agreement from `tech-knowledge-engineering` and `pt-product-ontology`.
2. *Closed* (Knowledge Engineering 2; Product Development 8): a failed step is a finding the team weighs; the team sets whether it blocks its own pipeline; it is a non-conformance only where an approved standard requires the check.
3. **The line with Pipeline ontology checks.** That capability "packages the measurements as checks"; this one packages "checks ... so they run as pipeline steps". Nothing beyond the graph descriptions draws the line (`tech:catalog/capability/pipeline-ontology-checks`, open question 3). Needs agreement from `tech-knowledge-engineering`.
4. **Agent automation.** The row "automation" from Automation & agent tooling has no cross-domain contract, and what makes automation ready to package (Pipeline automation, `tech:capability/pipeline-automation`, no entry) is not recorded. Not used in this journey.
5. **Fault and correction.** *Partly closed* (Experimentation & Innovation 4): the subdomain that supplied the faulty tooling warns its adopters using the one register; here by the command `issue-fault-warning` (contract guarantee 9; open register 2, tech2-021). How a corrected version is given (`tech:journey/ontology-quality-tool-fault`; Responding to a fault in delivery tooling) is outside this entry.
6. **The approving role.** The graph's mode reason says "a role approves the packaging" without naming it; this entry takes the owner. Role question, parked for the Management domain map's open questions.
7. **Shared register.** Whether packaged steps are listed in the register of recommendations and adoptions (stage 6 gap: needs agreement from `tech-architecture-standards`).
