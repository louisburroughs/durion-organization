---
id: tech:catalog/capability/pipeline-tooling-provision
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/pipeline-tooling-provision]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, basis "map"; mode, secondary mode, mode reason, owner role, contributing roles and relation to pt:subdomain/devops)
  - "ontologies/technical/domain-models/domain-map.md (purpose, \"Practices and tooling, not execution\" and \"Demonstrate, don't police\"; Delivery Practices & Tooling, CI/CD practices & pipeline tooling; Scope decisions, \"DevOps, CI/CD & reliability\" and \"Production operations\"; Decisions from review, \"Lab environments\")"
  - "ontologies/technical/domain-models/context-map.md (section 1, rows into CI/CD practices & pipeline tooling and \"Tools-development sandboxes | Technology research & experiments\"; section 2, Delivery Practices & Tooling partnership and open host service to Product Teams; section 4, \"CI/CD practices & pipeline tooling | pipeline tooling, CI checks | Out to the team\")"
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "DevOps | pipeline tooling, CI checks | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Developing and releasing pipeline tooling; Adopting pipeline tooling in a Product Team; Providing automation for a Product Team's pipeline; Providing and evolving contract compatibility checks; Responding to a fault in delivery tooling)
  - ontologies/product-team/domain-models/journey-map.md (Establishing and evolving the delivery pipeline, stage 1)
  - ontologies/management/domain-models/journey-map.md (Approving a technical standard, stage 6)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/non-production-isolation
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)
---

# Pipeline tooling provision

Providing pipeline tooling, templates and practices that Product Teams adopt and run in their own pipelines (graph description).

## Where it sits

Subdomain **CI/CD practices & pipeline tooling**, in the Technical Team's **Delivery Practices & Tooling** domain: "Pipeline tooling and practices, including checks that reject missing or stale documentation and permissions and that refresh the MCP catalog" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

What sits elsewhere:

- **Running the pipelines:** each Product Team's **DevOps** (graph relation "adoption and running of the pipelines"; Technical domain map, Scope decisions, "DevOps, CI/CD & reliability": "Practices and tooling only. Product Teams build, deploy and run their own products").
- **Where tooling is developed and tested:** the Technical Team's **Tools-development sandboxes** (Experimentation & Innovation), never production ([policy](../policies/tools-development-sandboxes-are-non-production.md)).
- **Release:** this subdomain releases pipeline tooling directly to the Product Teams on the row "pipeline tooling, CI checks"; a release does not wait for validation beyond the originating team in Generalization & validation or for packaging in Packaging & dissemination (decision, Delivery Practices & Tooling 4).
- **What crosses into the subdomain from other Technical domains**, as the context map records it: ontology checks (Ontology quality & validation tooling), the tool-catalog refresh (MCP tool generation), standards checks (Technical standards) and automation (Automation & agent tooling). Inside Delivery Practices & Tooling the subdomains work as a partnership with a shared model ("Pipeline, check, contract, signal"), so contract steps from API documentation & contract tooling and monitoring hooks from Reliability & observability practices reach the tooling without a cross-domain contract.

## Roles

- **Accountable:** Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`).
- **Contributing:** API contract steward (`tech:role/api-contract-steward`), "Wiring of contract and documentation steps into the pipeline templates"; Observability tooling engineer (`tech:role/observability-tooling-engineer`), "Deployment-monitoring hooks in the pipeline templates".
- Named beside it in the journeys: the Product Team's Delivery engineer (`pt:role/delivery-engineer`), who takes the tooling into the team's pipeline; the Innovation disseminator (`tech:role/innovation-disseminator`) in *Adopting pipeline tooling in a Product Team*, stage 2.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "AI builds and maintains templates and tooling; a role approves each release because every Product Team's pipeline inherits it." Each release is approved by a Pipeline tooling engineer other than the one who built it, and is versioned with Semantic Versioning (decision, Delivery Practices & Tooling 4). What the deterministic secondary mode covers is not recorded.

## Starts when

- In `tech:journey/pipeline-tooling-development`, stage 3, "Building of the tooling and its practice": after needs are gathered (stage 1) and a practice is tried in a tools-development sandbox (stage 2). The journey's trigger: "Product Teams report a delivery need, or a Technical Team experiment shows a better pipeline practice".
- In other journeys: a check or automation built elsewhere in the Technical Team is to be hosted in the pipeline tooling (*Providing automation for a Product Team's pipeline*, stage 3; *Providing and evolving contract compatibility checks*, stage 3), a corrected version is needed after a fault (*Responding to a fault in delivery tooling*, stage 4), or a team asks to see the tooling on its own case (*Adopting pipeline tooling in a Product Team*, stage 2).

## Ends when

A release of the tooling and its practice, with a Semantic Versioning version number, has been approved by a Pipeline tooling engineer other than its builder and is available, directly from this subdomain on the row "pipeline tooling, CI checks", for Product Teams to take into the pipelines they run themselves (decision, Delivery Practices & Tooling 4). It does not wait for validation beyond the originating team or for packaging. Recording a recommendation (stage 6) is another capability.

## Exceptions

Settled by a domain or context map, or a catalog rule:

- **Built and tested only in a tools-development sandbox.** Nothing is built, tested or run in production or in a product ([policy](../policies/tools-development-sandboxes-are-non-production.md), points 1 and 2; Technical context map, "Tools are developed and tested in the Technical Team's own sandboxes, not in production").
- **Provided, not run.** The Technical Team runs no team's pipeline and deploys nothing for a team; DevOps runs the tooling (Technical domain map, Scope decisions, "DevOps, CI/CD & reliability" and "Production operations").
- **Binds no team.** Adoption is driven by demonstrated value; only standards approved by the Management Team's Standards subdomain bind (Technical domain map, purpose, "Demonstrate, don't police"; context map, open host service "Tooling the teams run themselves"). The graph's mode reason says every Product Team's pipeline "inherits" a release; that is read here as the reason for approval, not as an obligation (Open questions 4).
- **A release is not a recommendation.** Recommendations are recorded only in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).

- **Released directly, versioned and approved by a second person.** This subdomain releases directly on the row "pipeline tooling, CI checks", with Semantic Versioning, approved by a Pipeline tooling engineer other than the builder; no validation or packaging stage is a gate (decision, Delivery Practices & Tooling 4). Tooling is released by the domain that builds it, not through Component maintenance and release, which handles shared components products embed (decision, Architecture & Standards 10).
- **An adopted check is an optional input the team's pipeline enforces.** A team fits the tooling to its own choices, with help on request; once it adopts a check, the check is one of Delivery pipeline operation's checks in DevOps and a failure returns the change. Only Management-approved standards bind (decisions, Product Development 3 and 8).
- **Faults are warned about from here.** A fault in tooling supplied here that is not a packaged innovation is handled by this subdomain, which warns its adopters using the one register, not through Adopter fault notification; a team's failed change caused by the tooling is reported here as a tooling fault, with help through Technology transfer support (decision, Experimentation & Innovation 4).

Following from the candidate mode (not a decision):

- Tooling drafted with AI help is available to no team until a person has approved it; a declined draft is available to no team.

Not settled; each is an open question:

- How a stated need or an experiment's result reaches this subdomain, and how a release reaches the register (Open questions 2).
- Whether a check that tests an approved standard may be made mandatory in Product Team pipelines (Open questions 4).
- How a corrected version reaches the adopters after a fault (the journey *Responding to a fault in delivery tooling*, stage 4).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft): points 1 and 2.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): a release records no recommendation by itself.
- "Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates" (context-map design rules). Recorded; no catalog entry.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-04, EP-OPS-07, EP-OPS-08 and EP-OPS-13: the checks and tooling this capability provides.
- No law is stated.

## Used by

- `tech:journey/pipeline-tooling-development` (*Developing and releasing pipeline tooling*), stage 3, "Building of the tooling and its practice"; the release sits in this stage (decision, Delivery Practices & Tooling 4). The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/pipeline-tooling-adoption` (stage 2, "Demonstration of the tooling on the team's case"), `tech:journey/pipeline-automation-request` (stage 3, "Hosting in pipeline tooling"), `tech:journey/contract-compatibility-check-lifecycle` (stage 3, "Integration of the check into pipeline tooling"), `tech:journey/delivery-tooling-fault-response` (stage 3, "Warning of adopters"; stage 4, "Release of the corrected tooling"), `pt:journey/delivery-pipeline-lifecycle` (stage 1, "Adoption of pipeline tooling") and `mgmt:journey/technical-standard-approval` (stage 6, "Help to meet the standard and automated checks").

## Specification

[`../specifications/pipeline-tooling-provision.feature`](../specifications/pipeline-tooling-provision.feature)

## Contract

[`../contracts/pipeline-tooling-provision.md`](../contracts/pipeline-tooling-provision.md) (draft). The release reaches the Product Teams' DevOps over the row "pipeline tooling, CI checks", whose cross-domain contract already exists: [`../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md`](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (draft; it holds only the dependency watch tooling so far, and says other capabilities may add to it).

## Personal data

None. A release of pipeline tooling and its practice names no member and holds no product's data.

## Open questions

1. *Closed* (Delivery Practices & Tooling 4): released directly on the row "pipeline tooling, CI checks", with Semantic Versioning; no validation or packaging gate.
2. **Hand-overs inside the Technical Team with no context-map row.** A stated tooling need from Packaging & dissemination, an experiment's result from Technology research & experiments, a sandbox from Tools-development sandboxes, and the release to Reusable frameworks & components (the register) cross from or to another domain, and no row carries them (`tech.undecided.pipeline-tooling-route-not-agreed`). With decision 4, the release no longer goes to Generalization & validation or Packaging & dissemination.
3. *Closed* (Delivery Practices & Tooling 4): a Pipeline tooling engineer other than the builder approves each release.
4. **Binding.** *Partly closed* (Product Development 3 and 8): an adopted check is an optional input the team's own pipeline enforces; only Management-approved standards bind. The graph's mode reason ("every Product Team's pipeline inherits it") is to be reworded. Whether a check for an approved standard may be made mandatory in team pipelines is still a recorded gap of *Turning an approved standard into a documentation and permissions check*, stage 4.
5. **Register.** Whether pipeline tooling belongs in the one recommendation register is a recorded gap (stage 6); it is the register's question, not this capability's.
6. **Secondary mode.** What the deterministic secondary mode covers (for example template generation with no AI) is not recorded.
7. **Role question, parked:** who holds the Pipeline tooling engineer role belongs in the Management domain map's open questions.
