---
id: tech:catalog/capability/dependency-watch-tooling
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/dependency-watch-tooling]
sources:
  - "ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, CI/CD practices & pipeline tooling; Scope decisions, \"DevOps, CI/CD & reliability\", \"Security, identity & compliance\" and \"Production operations\"; Decisions from review, \"Who records the third-party and open-source components products ship?\")"
  - "ontologies/technical/domain-models/context-map.md (Product Teams: CI/CD practices & pipeline tooling, \"pipeline tooling, CI checks\", Out to the team; Domain coupling: Delivery Practices & Tooling to Product Teams, open host service, \"Tooling the teams run themselves\")"
  - "ontologies/product-team/domain-models/context-map.md (Technical Team: DevOps, \"pipeline tooling, CI checks\", Into the Product Team)"
  - ontologies/business-support/domain-models/journey-map.md (Remediating a known vulnerability, stage 1)
  - ontologies/technical/domain-models/journey-map.md (Tracking shipped components and their risks, stage 3)
  - ontologies/product-team/domain-models/journey-map.md (Remediating a vulnerability in the product, stage 1; Keeping shipped components and dependencies current, stage 2)
  - "ontologies/technical/knowledge-graph/graph.yaml (capability, basis \"proposal\"; owner role and relations)"
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - pt:catalog/contract/shipped-component-inventory
  - pt:catalog/contract/live-product-maintenance
  - tech:catalog/capability/recommended-component-watch
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)
---

# Dependency watch tooling

Pipeline tooling that tells a Product Team when a component its product ships has a known vulnerability, a licence change or has reached end of support, and helps it upgrade. The tooling is supplied from the Technical Team; each Product Team runs it in its own pipeline, and any upgrade it drafts stands only once the Product Team approves it.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map. The domain map's decision that each Product Team records what its product ships "using tooling the Technical Team provides" is the nearest recorded basis.

## Where it sits

Subdomain **CI/CD practices & pipeline tooling**, in the Technical Team's **Delivery Practices & Tooling** domain. The subdomain says where the responsibility sits; it does not act. Product Teams run their own pipelines; the Technical Team provides the practices and the tooling (Technical domain map, Delivery Practices & Tooling; Scope decisions, "DevOps, CI/CD & reliability").

The graph relates the capability to:

- The Product Team's **Product engineering** ("patching and upgrading of the product's dependencies"). The context-map row that carries pipeline tooling to a Product Team goes to **DevOps** ("pipeline tooling, CI checks", in both teams' maps); no row carries it to Product engineering (Open questions 4).
- Business Support's **Security operations & incident response** ("tracking of vulnerabilities and threat advisories"). A security-relevant finding from the team's run of the tooling goes once to Vulnerability tracking there, which sends the owning team a single notice; no second route tells the team on the Technical side (decisions, Data Management & Security 6 and Experimentation & Innovation 5). The row "Dependency-watch findings, for vulnerability tracking" carries it (Technical context map).
- Business Support's **Intellectual property support** ("advice on open-source licence terms"). No context-map row runs between it and CI/CD practices & pipeline tooling (Open questions 3).

The coupling from Delivery Practices & Tooling to the Product Teams is an **open host service**: "Tooling the teams run themselves" (Technical context map, Domain coupling).

## Roles

- **Accountable:** Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`).
- **Contributing:** none recorded in the graph.
- **Beside it in the journey this entry is written for** (`bss:journey/vulnerability-remediation`, stage 1, "Intake of the advisory"): Security incident responder (`bss:role/security-incident-responder`, Business Support Team) and Component maintainer (`tech:role/component-maintainer`). The Product Team's journeys name the Product engineer (`pt:role/product-engineer`) as the user of the tooling's findings, and the Delivery engineer (`pt:role/delivery-engineer`) for the build that records the inventory.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**, with **AI-led and human-approved** as a secondary mode; provider **in-house**. Reason given there: "Matching shipped components against advisory, licence and support data is rule-based; AI-drafted upgrades need the Product Team's approval." Which advisory, licence and support data are read, and what counts as a finding a team is told of, are not recorded (Open questions 1).

## Starts when

- In `bss:journey/vulnerability-remediation`, stage 1, "Intake of the advisory": "A vulnerability or threat advisory is published that may affect a component Durion uses" (journey trigger). The tooling matches what each product ships against the data it reads; how a published advisory reaches that data is not recorded (Open questions 1 and 3).
- In `tech:journey/component-inventory-and-dependency-watch` (Tracking shipped components and their risks): a Product Team adopts the tooling, or a new release is built (journey trigger), after the team's inventory for the release is recorded (stage 2).

In every case it needs the product's **shipped component inventory**, which the Product Team generates at each build with the Technical Team's tooling (`pt:catalog/policy/team-records-the-components-its-product-ships`).

## Ends when

The team whose product ships an affected component has been told which component and version is affected, and by what kind of finding (vulnerability, licence change or end of support); and, where an upgrade was drafted, the draft has been handed to the team for its own decision. Fixing the product is other capabilities' work: Live product maintenance and Release deployment in the Product Team (`bss:journey/vulnerability-remediation`, stage 4; outcome of Tracking shipped components and their risks: "the team is told when a shipped component needs action").

## Exceptions

Settled by a recorded decision, a domain or context map, a catalog rule or the graph (candidate):

- **Nothing runs in production from the Technical Team.** The tooling runs in the Product Team's own pipeline; the Technical Team runs only its own tools-development sandboxes (Technical domain map, Scope decisions, "Production operations" and "DevOps, CI/CD & reliability").
- **No drafted upgrade changes the product on its own.** It stands only once the Product Team approves it (graph mode reason); in the Product Team that is a live product change the Product engineer approves (`pt:catalog/contract/live-product-maintenance`).
- **The tooling requires nothing of a team.** It is an open host service the teams run themselves (Technical context map). Whether a team must act on a finding, and by when, is not the tooling's to say; the only constraints a team must accept as they are come from approved standards, Business Support's security and privacy policies, and legal and financial obligations (repository design rule). An approved standard does: EP-OPS-13 and EP-OPS-14 set the order of a fix; the severity limits and expiry periods bind once Business Support's Security policy & risk sets them (Open questions 2).
- **The record watched is the team's own inventory.** The Technical Team's register of recommendations and adoptions is not the record of what a product ships (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 3; `pt:catalog/policy/team-records-the-components-its-product-ships`, point 3). Recommended component watch watches what the Technical Team recommended; this tooling serves what a product ships.
- **No legal opinion on a licence.** Advice on open-source licence terms is Business Support's (graph edge to Intellectual property support).
- **A security-relevant finding goes once, to Vulnerability tracking.** It triggers Vulnerability tracking in Business Support's Security operations & incident response, which sends the owning team one notice at once within its severity rules, with the rating following; the tooling sends no second security notice of its own. Findings that are not security-relevant (a licence change, an end of support) are told to the team as before (decisions, Data Management & Security 6 and Experimentation & Innovation 5; needs agreement from `bss-data-management-security`).

Not settled; each is an open question:

- Which data is read and what counts as a finding, including which findings are security-relevant (Open questions 1).
- The data cannot be read (Open questions 5).
- Advisories coming in from Security operations & incident response, and licence advice from Intellectual property support (Open questions 3).

## Rules it depends on

- [The team records the components its product ships, with the Technical Team's tooling](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md) (Product Team, draft): what the tooling watches is the team's own inventory.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 3: the register is not the shipped-component record.
- Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Technical context map, open host service "Tooling the teams run themselves": recorded; no team-wide catalog entry.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-13, EP-OPS-14 and EP-OPS-15.
- No law is stated. Whether any law (US federal, the states involved, or Canada) or a customer contract requires watching shipped software components for vulnerabilities, or acting on one within a time, has no source in the RAG.

No rule is recorded on which sources are read, what counts as a finding, or how soon a team is told.

## Used by

- `bss:journey/vulnerability-remediation`, "Remediating a known vulnerability", stage 1, Intake of the advisory. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/component-inventory-and-dependency-watch` (stage 3), `tech:journey/shared-component-lifecycle` (stage 5), `tech:journey/recommended-component-watch` (stage 1), `pt:journey/vulnerability-remediation` (stage 1) and `pt:journey/component-and-dependency-upkeep` (stage 2).

## Specification

[`../specifications/dependency-watch-tooling.feature`](../specifications/dependency-watch-tooling.feature)

## Contract

[`../contracts/dependency-watch-tooling.md`](../contracts/dependency-watch-tooling.md) (draft), and the cross-domain contract for the row that carries the tooling to the Product Teams' DevOps: [`../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md`](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (draft).

## Personal data

None is needed. A finding names a product, a component, a version and what was found. Where an open-source maintainer is named in advisory data, that is held where the work runs, in the Product Team's pipeline; never in this repository.

## Open questions

1. **The data and the limits.** Which advisory, licence and support data the tooling reads, from which outside parties (the Technical context map has no external party for CI/CD practices & pipeline tooling), and what counts as a finding a team is told of. The mode reason says matching is rule-based; no rule is recorded.
2. **Must a team act?** *Partly settled* (EP-OPS-13, EP-OPS-14): an approved standard sets how a team acts on a vulnerability finding. Still open: by when, until Business Support's Security policy & risk publishes the severity limits. The tooling itself requires nothing.
3. **Links the graph has and the context maps do not:** advisories from Business Support's Security operations & incident response into the tooling, and licence advice from Intellectual property support. *Partly closed* (Data Management & Security 6; Experimentation & Innovation 5): a security-relevant finding goes once to Vulnerability tracking, which notifies the owning team; the row for that hand-over is drawn.
4. **DevOps or Product engineering.** The row carries pipeline tooling into DevOps; the graph relates the capability to Product engineering, where upgrades are made. Whether findings reach Product engineering through DevOps inside the team is the Product Team's own arrangement (needs agreement from `pt-product-development`).
5. **Data cannot be read.** What a team is told when the tooling cannot read its advisory, licence or support data.
6. **How soon.** No period is recorded for telling a team of a finding.
7. **Role question, parked:** who holds the Pipeline tooling engineer role is a role question for the Management domain map's open questions.
