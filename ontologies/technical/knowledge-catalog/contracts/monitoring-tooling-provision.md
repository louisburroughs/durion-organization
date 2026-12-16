---
id: tech:catalog/contract/monitoring-tooling-provision
status: accepted
steward: tech:role/observability-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/monitoring-tooling-provision
graph_nodes: [tech:capability/monitoring-tooling-provision]
sources:
  - tech:catalog/capability/monitoring-tooling-provision
  - tech:catalog/specification/monitoring-tooling-provision
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
  - tech:catalog/contract/observability-pattern-adoption
  - tech:catalog/contract/agent-action-observability
  - tech:catalog/contract/agent-action-trail-tooling
  - pt:catalog/contract/reliability-monitoring
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-085)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-012, tech3-028, tech3-035, P-14)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-061)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-062)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)
  - tech:catalog/policy/engineering-principles-delivery
---

# Monitoring tooling provision: capability contract

Promises every Product Team's SRE that a version of the monitoring tooling offered by the Technical Team was approved by the Observability tooling engineer before it was offered; and promises that the Technical Team installs, operates and monitors nothing in a product, sets no retention period and binds no team with what it offers. Written for `tech:journey/agent-action-trail-tooling-release`, stage 4 ("Fitting to the monitoring tooling"). The grouping of inputs and outputs and the names "monitoring tooling" and "version of the monitoring tooling" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The call for a version | An observability pattern gained by a reference architecture, a team's monitoring need, agent action trail tooling to be fitted, release health to be linked, practice to be revised after incidents, or a fault to be corrected (journey triggers and stages; entry, Starts when) | Patterns: Reference architectures & patterns (context-map row "observability patterns"). *Proposed:* A team's need: Open, no row carries it (entry, open question 3). The others: the Technical Team journeys that name them | no | always |
| The agent action trail tooling | Tooling that records what a product's agent did, to be fitted to the monitoring tooling | Agent action trail tooling, Automation & agent tooling (`tech:journey/agent-action-trail-tooling-release`, stage 2 to stage 3). *Proposed:* Open: no subdomain row carries it (entry, open question 7) | no | when the trail is to be fitted, and only once it has been demonstrated in a sandbox and released (decision, AI & Agent Engineering 6) |
| *Proposed.* Alerting needs | Alerting needs derived from the service-level targets | Reliability practice engineer (`tech:role/reliability-practice-engineer`; graph, contributing role) | no | Open: whether needed before approval (entry, open question 4) |
| A built version | The version of the tooling, *Proposed:* assembled with AI | Reliability & observability practices, same subdomain | no | always |
| *Proposed.* The approval or the decline of the version | The Observability tooling engineer's decision on the built version | Observability tooling engineer (`tech:role/observability-tooling-engineer`) | no | always, before a version is offered |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The built version, awaiting approval | The build | Observability tooling engineer | no |
| An offered version of the monitoring tooling | Monitoring and observability tooling a Product Team installs and operates itself | SRE, Product Teams (context-map row "observability practices & tooling", out to the team); read in Reliability monitoring (`pt:catalog/contract/reliability-monitoring`, Inputs, "Observability practices and tooling") | no |
| *Proposed.* That a version is offered to no team | That the build was declined or is not approved | Whoever built or asked for it | no |
| *Proposed.* The monitoring tooling the trail fits into | The offered tooling, as Agent action trail tooling reads it (`tech:catalog/contract/agent-action-trail-tooling`, Inputs) | Automation & agent tooling. Open: no subdomain row (entry, open question 7) | no |
| A security-relevant finding about recommended observability or monitoring tooling | That a fault in offered tooling has a security effect, what it is and which version it affects | Security operations & incident response (Business Support Team), once, for vulnerability tracking, which tells the owning team; on the finding row Reliability & observability practices to Security operations & incident response (open register 2, Q-085; Experimentation & Innovation 5); shown in the graph as a `relates_to` edge to `bss:subdomain/security-operations-incident-response` (third open register, tech3-028) | no |

## Preconditions

1. A call for a version exists (entry, Starts when; scenario 1, Given). For this journey it is made true by Agent action trail tooling (stage 2), which built the trail tooling to be fitted; for a pattern, by Observability pattern design through the row "observability patterns".
2. A version of the tooling has been built, *Proposed:* with AI (scenarios 1 and 2, Given; graph mode reason).
3. *Proposed.* For a version to be offered: the Observability tooling engineer has approved it (scenario 1; rests on the capability's candidate mode, "a role approves each version").
4. For the agent action trail to be fitted: Agent action trail tooling has demonstrated the trail component in a sandbox and released it (decision, AI & Agent Engineering 6; no scenario states it).

## Guarantees

1. *Proposed.* A version is offered only once the Observability tooling engineer has approved it ("A version of the monitoring tooling is offered only once the Observability tooling engineer has approved it").
2. *Proposed.* A built version that is not approved, or is declined, is offered to no team, and the versions already offered are unchanged ("A built version that is not approved, or is declined, is offered to no team").
3. An approved version is offered to every Product Team's SRE, as a service published once (scenario 1; context-map row "observability practices & tooling"; domain coupling, open host service).
4. Provided, not run: the Technical Team installs, operates and monitors nothing in a product, sets no product's targets and handles no incident; the Product Team's Site reliability engineer installs and operates the tooling ("The Product Team installs and operates the tooling; the Technical Team runs nothing"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations").
5. Where the tooling carries an agent's action trail, the Product Team holding the logs carries out the retention schedule and legal holds that Records management & retention sets; the Technical Team sets no retention period and disposes of no agent log ("The team holding an agent's logs carries out the retention schedule and legal holds"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`; Technical domain map, Decisions from review).
6. Offered tooling binds no team; only a standard approved in Standards binds ("Offered monitoring tooling binds no team"; Technical domain map, purpose and Decisions from review, "Who approves technical standards?").
7. No agent action trail is built here; the trail component built in Automation & agent tooling is fitted only after its sandbox demonstration and release (precondition 4; decision, AI & Agent Engineering 6).
8. A fault in tooling offered here that is not a packaged innovation is handled in this subdomain, which warns its adopters using the one register; it does not go through Adopter fault notification (decision, Experimentation & Innovation 4; no scenario states it).

9. Agent observability is not part of this capability: Agent action observability (same subdomain) adds the practices, dashboards and alerts for an agent's actions on top of the trail component; what is fitted here for an agent's trail is the released trail component itself (decisions, Delivery Practices & Tooling 7 and AI & Agent Engineering 6; no scenario states it).
10. A security-relevant finding about the observability or monitoring tooling offered here goes once, from this subdomain, to Business Support's Security operations & incident response for vulnerability tracking, which tells the owning team; the warning to adopters covers everything else and does not repeat the security notice. It is a finding about the tooling, never run-time security events, which this subdomain does not forward (decision, Experimentation & Innovation 5; open register 2, Q-085, consented in round 2 and confirmed by The Board on 10 December 2026; open register tech-076; scenarios "A security-relevant finding about offered tooling goes once to Security operations" and "A doubtful finding is sent", added by the third open register, tech3-012). What counts as security-relevant is Business Support's policy content P-14 (third open register, bss3-061, accepted by The Board on 10 December 2026, draft): a fault that exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE); when in doubt, it is sent. The finding carries no personal data (tech3-035, the shape of tech3-039).

11. All observability and monitoring tooling the Technical Team offers is supplied here; Observability pattern adoption turns patterns into practices only and, where a practice needs tooling, points to a released version here (fourth open register, tech4-061). So a finding about that tooling is sent once, from here (guarantee 10). This includes the load and usage metrics tooling a capacity planning practice points to (fifth open register, tech5-062).

It promises nothing about a team's monitoring need, about what the approval checks, about what personal data the tooling captures or about retiring a version (entry, open questions 3 to 6).

## Error behaviour

All codes but four are new and are proposed in this run's notes. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A version is to be built and nothing calls for it (precondition 1) | `tech.not-ready.no-monitoring-tooling-call-stated` | Nothing is built on an assumed need | States the pattern, the trail tooling to be fitted, or the other call |
| *Proposed.* A version is to be offered, or is asked for as offered, and the Observability tooling engineer has not approved it (precondition 3) | `tech.not-ready.monitoring-tooling-version-not-approved` | The version is offered to no team (guarantee 2) | Takes the build to the Observability tooling engineer |
| *Proposed.* The Observability tooling engineer declines a built version | `tech.declined.monitoring-tooling-version-not-accepted` | The version is offered to no team; versions already offered are unchanged (guarantee 2) | Changes the build and proposes it again |
| *Proposed.* A built version is asked about, approved or declined and none exists | `tech.not-found.monitoring-tooling-version-not-found` | Nothing is changed | Has the version built |
| *Proposed.* Offered monitoring tooling is asked for and none has been offered | `tech.not-found.no-monitoring-tooling-offered` | Nothing is returned as offered; a build is not returned in its place | Waits for, or asks for, tooling; the team's own monitoring is unaffected |
| The capability is asked to install, operate or monitor in a product, set a product's targets or handle an incident | `tech.declined.observability-is-provided-not-run` (existing) | None of it is done here (guarantee 4) | The Product Team's SRE does it (Reliability monitoring) |
| The capability is asked to set a retention period for agent logs, or to dispose of or hold them | `tech.declined.agent-log-retention-not-set-here` (existing) | No period is set and nothing is disposed of here (guarantee 5) | Records management & retention sets the rules; the Product Team holding the logs carries them out |
| The capability is asked to require a team to use the tooling, or to treat it as binding | `tech.declined.monitoring-tooling-is-not-a-requirement` | No team is required to use it (guarantee 6) | A requirement on every team comes only from a standard approved in Standards, proposed through Technical standards |
| *Proposed.* A team's monitoring need is to be taken in here and no row carries it | `tech.undecided.monitoring-need-from-product-team-no-link` | Nothing is promised to the team on this contract | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A version is to be approved and it is needed what it is checked against, or whether the Reliability practice engineer's alerting needs must be met first | `tech.undecided.monitoring-tooling-approval-checks` | Nothing is treated as checked by assumption | Stops and raises the open question (entry, open question 4) |
| *Proposed.* It is needed which personal data the tooling may capture, or which security and privacy policy applies | `tech.undecided.telemetry-personal-data-handling` (existing) | Nothing is assumed about the data | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 4 and `tech.declined.observability-is-provided-not-run`.
- [bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md): guarantee 5 and `tech.declined.agent-log-retention-not-set-here`.
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review; no catalog rule entry): guarantee 6 and `tech.declined.monitoring-tooling-is-not-a-requirement`.
- The capability's candidate mode (graph: "a role approves each version because teams rely on it in production"): precondition 3, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-action-trail-tooling-release`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent action trail tooling (`tech:capability/agent-action-trail-tooling`) | precedes | Monitoring tooling provision | Stage 2 builds the trail tooling and stage 3 demonstrates it in a sandbox; stage 4 fits it to the monitoring tooling, only after its sandbox demonstration and release (precondition 4; decision, AI & Agent Engineering 6). Not `requires`: fitting the trail is one call among several (precondition 1), and no row carries either side (entry, open question 7) |
| Monitoring tooling provision | parallel_with | Agent action observability (`tech:capability/agent-action-observability`) | Both in stage 4, same subdomain; neither contract names an input from the other; Agent action observability adds practices, dashboards and alerts on top of the fitted trail component (guarantee 9; decision, Delivery Practices & Tooling 7) |
| Monitoring tooling provision | precedes | Reliability monitoring (`pt:capability/reliability-monitoring`) | Stage 4 before stage 5; Reliability monitoring lists "Observability practices and tooling" as an input whose need is Open, so not `requires` |

Not reported: edges with Retention schedule management and Legal hold handling (stage 1), whose rules reach this capability by no row and are carried out by the holder (guarantee 5); with Sandbox provisioning and Component maintenance and release (stage 4), whose contracts name no input from this capability; with Production AI agent oversight (stage 5), whose contract names no input from it.

## Links

- Capability entry: [`../capabilities/monitoring-tooling-provision.md`](../capabilities/monitoring-tooling-provision.md)
- Specification: [`../specifications/monitoring-tooling-provision.feature`](../specifications/monitoring-tooling-provision.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, purpose; scope decisions "DevOps, CI/CD & reliability", "Security, identity & compliance" and "Production operations"; Decisions from review, "Who approves technical standards?" and "How far do legal holds and the retention schedule reach?"
- Cross-domain contract it relies on: [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](reliability-observability-practices-to-sre-observability-practices-tooling.md) (existing draft; its tooling half is open, its open question 1, and names this capability). On the Product Team side: [`reliability-monitoring`](../../../product-team/knowledge-catalog/contracts/reliability-monitoring.md). No row links this subdomain with Automation & agent tooling or with Records management & retention, so no cross-domain contract is written for either.

## Open questions

1. *Closed* (fourth open register, tech4-061, 11 December 2026): the line with Observability pattern adoption is guarantee 11; `tech.undecided.observability-tooling-split` is retired, with no replacement.
2. The line with Agent action observability. *Closed* (AI & Agent Engineering 6 and Delivery Practices & Tooling 7): the trail is built in Automation & agent tooling and fitted here after release (guarantee 7); agent observability is Agent action observability's, on top of it (guarantee 9). The `undecided` row for this line was removed (confirm-apply of 10 December 2026, point 16).
3. A team's monitoring need, with no row (entry, open question 3).
4. What the approval of a version checks, and the Reliability practice engineer's part (entry, open question 4).
5. Personal data in what the tooling captures and which policy applies (entry, open question 5). No law is stated: what US law (federal and the states involved, not listed) and Canadian law allow monitoring to capture has no source in the RAG.
6. Retiring a version and moving adopters off it (entry, open question 6).
7. How the trail tooling and the monitoring tooling reach each other, with no subdomain row (entry, open question 7).
