---
agent: tech-delivery-practices-tooling
date: 2026-12-14
status: draft
---

# Check of the runtime policies draft: Delivery Practices & Tooling

## Answers

**Can the observability tooling delete by age, pause for a hold and record disposal (policy 3, rules 4 and 5)?** Not as designed today. Nothing is built. The tool design for Agent action observability says outright that "No operation supports legal holds or retention" (`ontologies/technical/tools/operations/agent-action-observability.yaml:260`), because no context-map row brings the retention rules into Reliability & observability practices (`ontologies/technical/knowledge-catalog/capabilities/agent-action-observability.md:127`). The three functions can be added without changing who does what. The tooling sets no period and disposes of nothing itself. The team that holds the logs runs it (`agent-action-observability.md:74`), which matches rule 5.

**Does the publication pipeline keep its write credential apart from runtime credentials (policy 1, rule 2)?** Nothing publishes a revision yet. This repository's CI only runs checks. Product Teams run their own pipelines (`ontologies/technical/domain-models/domain-map.md:67`), so keeping the credentials apart is their job. CI/CD practices & pipeline tooling can provide a practice and a check that make it easy (see Proposals).

## Agreement with recommendations

- **A1 (a): agree.** It matches the decision of 14 December 2026 (`domain-map.md:156`): permission nodes are generated from OpenAPI and `permissions.yaml`, which is the work of API documentation & contract tooling.
- **A2 (a): no objection.** This is outside my domain.
- **B1, B2, B3: no objection.** These are outside my domain.
- **C1 (a): agree.** The tooling can keep logs for any period. Thirteen months lets teams compare one year with the last.
- **C2 (a): agree.** This needs one more class of log with its own period, which the tooling can hold.
- **C3 (a): agree.** The tooling must let each class of log have its own period. It forwards no security events at run time (`ontologies/technical/domain-models/context-map.md:272`).

## Cross-team conflicts

1. `DRAFT.md:151` says the observability tooling "must let a holder delete by date and suspend deletion for a hold". The Technical tool design says no operation supports holds or retention (`agent-action-observability.yaml:260`). **Would change:** a specification's outcome, because operations would be added. Goes to the steward.
2. `DRAFT.md:168` (open question 4) proposes a row that carries the retention schedule to the Technical Team. No such row exists in `ontologies/technical/domain-models/context-map.md`, and the Technical catalog records the same gap (`agent-action-trail-tooling.md:105`). **Would change:** none. Park it in the Technical domain map's open questions until a row is added in both teams' maps.

## Proposals

1. *Proposal.* **Retention functions in the monitoring tooling.** These are a period for each log class (decision log, allowed request text), a hold flag keyed to a hold id that stops deletion, and a disposal record (date, class, count, holder) for Records management & retention. Builds on: `DRAFT.md` policy 3 and `monitoring-tooling-provision.md`. To adopt: a context-map row from Records management & retention to Reliability & observability practices, which needs agreement from `bss-data-management-security`. The tooling is offered and binds no team.
2. *Proposal.* **Credential separation in pipelines.** This is a practice: a publish credential scoped to the pipeline's publish job, and runtime credentials that are read-only. An offered CI check fails when a runtime configuration carries write access to a published revision or its store. Builds on: `DRAFT.md` policy 1 rule 2 and the pipeline checks in `domain-map.md:71`. To adopt: Standards approval if it is to bind. Otherwise Product Teams adopt it if they choose. Needs agreement from `pt-product-development`.
