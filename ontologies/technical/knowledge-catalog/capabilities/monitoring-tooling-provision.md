---
id: tech:catalog/capability/monitoring-tooling-provision
status: accepted
steward: tech:role/observability-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/monitoring-tooling-provision]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; Reliability & observability practices; purpose "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability", "Security, identity & compliance" and "Production operations"; Decisions from review "Who approves technical standards?" and "How far do legal holds and the retention schedule reach?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Reliability & observability practices | observability practices & tooling | Out to the team"; domain coupling "Delivery Practices & Tooling → Product Teams", open host service; "AI & Agent Engineering → Delivery Practices & Tooling", customer–supplier)
  - ontologies/technical/domain-models/journey-map.md (Providing agent action trail tooling, stage 4; Providing monitoring and observability tooling, stage 2 and the gap on stage 4; Adopting release and roll-back practice, stage 3; Improving practice from reliability incidents, stage 4; Responding to a fault in delivery tooling, stage 4)
  - ontologies/product-team/domain-models/journey-map.md (Reviewing the product's reliability, stage 3)
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "SRE | observability practices & tooling | Into the Product Team")
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, roles, relations and journeys)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
  - tech:catalog/capability/observability-pattern-adoption
  - tech:catalog/capability/agent-action-observability
  - tech:catalog/capability/agent-action-trail-tooling
  - pt:catalog/contract/reliability-monitoring
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-085)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-061)
---

# Monitoring tooling provision

Provides monitoring and observability tooling that teams install and operate themselves (graph description, unchanged in meaning). It builds and offers versions of the tooling; it installs nothing in a product, operates nothing, monitors no product and binds no team with what it offers.

## Where it sits

Subdomain **Reliability & observability practices** (`tech:subdomain/reliability-observability-practices`), in the Technical Team's **Delivery Practices & Tooling** domain: "Reliability practices and monitoring tooling that teams operate themselves" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **SRE** (Product Team), "operation of the tooling". What is offered reaches the Product Team on the two-way row "reliability and observability practices & tooling" (Technical and Product Team context maps). The interface is an **open host service**, "Tooling the teams run themselves" (Technical context map, domain coupling). The row's cross-domain contract exists ([`reliability-observability-practices-to-sre-observability-practices-tooling`](../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md)); it names this capability as the tooling half and leaves that half open (its open question 1).

Two other capabilities in the same subdomain border it: Observability pattern adoption (practices drafted from a reference architecture's patterns) and Agent action observability (tooling to observe a product AI agent's actions). Both lines are settled (open questions 1 and 2).

## Roles

- **Accountable:** Observability tooling engineer (`tech:role/observability-tooling-engineer`); approves each version of the tooling (graph mode reason).
- **Contributing:** Reliability practice engineer (`tech:role/reliability-practice-engineer`): "Alerting needs derived from the service-level targets".
- **Named on the journeys that use it:** Agent tooling engineer (`tech:role/agent-tooling-engineer`) in stage 4 of *Providing agent action trail tooling*; Site reliability engineer (`pt:role/site-reliability-engineer`, Product Team), who installs and operates the tooling (*Providing monitoring and observability tooling*, stage 3; *Reviewing the product's reliability*, stage 3); Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`) alongside it in *Responding to a fault in delivery tooling*, stage 4.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with deterministic as the secondary mode; provider **in-house**. Reason given there: "AI assembles and maintains the tooling teams install; a role approves each version because teams rely on it in production."

## Starts when

- A reference architecture gains an observability pattern, or teams report a monitoring need (trigger of `tech:journey/monitoring-tooling-lifecycle`; stage 2 builds the tooling). No context-map row brings a team's monitoring need to this subdomain (open question 3).
- Agent action trail tooling has been built and is to be fitted to the monitoring tooling (`tech:journey/agent-action-trail-tooling-release`, stage 4).
- Release health is to be linked to monitoring (`tech:journey/release-and-rollback-practice-adoption`, stage 3); practice or tooling is to be revised after reliability incidents (`tech:journey/incident-practice-learning`, stage 4); or corrected tooling is to be released after a fault (`tech:journey/delivery-tooling-fault-response`, stage 4).

## Ends when

A built version of the tooling has been approved by the Observability tooling engineer and is offered to every Product Team's SRE; or it has been declined and is offered to no team, with versions already offered unchanged. Installing and operating the tooling, and measuring a product with it, is the Product Team's work, in Reliability monitoring (`pt:capability/reliability-monitoring`, SRE).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Provided, not run.** The Technical Team runs nothing in production; Product Teams build, deploy and run their own products (Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). So this capability installs, operates and monitors nothing in a product, sets no product's targets and handles no incident.
- **Offered, not required.** "Demonstrate, don't police"; only standards approved by the Management Team's Standards subdomain bind a team (Technical domain map, purpose and Decisions from review, "Who approves technical standards?"). The tooling offered here binds no team.
- **Each version is approved before it is offered.** A role approves each version because teams rely on it in production (graph mode reason; candidate).
- **The trail is fitted, not built.** Agent action trail tooling (Automation & agent tooling) builds the trail and its reader; this capability fits it into the monitoring tooling only after it has been demonstrated in a sandbox and released, and builds no trail of its own (decision, AI & Agent Engineering 6).
- **Agent observability sits next door.** Agent action observability (same subdomain) adds practices, dashboards and alerts for an agent's actions on top of the trail component and can export to Security monitoring; it is not part of this capability (decision, Delivery Practices & Tooling 7).
- **Released by this domain.** The tooling is released by the domain that builds it, here: the owning capability approves the build and the release; it does not pass through Component maintenance and release, which handles shared components products embed (decision, Architecture & Standards 10).
- **Faults are warned about from here.** A fault in tooling supplied here that is not a packaged innovation is handled by this subdomain, which warns its adopters using the one register, not through Adopter fault notification; a team's failed change caused by the tooling is reported here as a tooling fault, with help through Technology transfer support (decision, Experimentation & Innovation 4).
- **A security-relevant finding goes once, to Security operations & incident response.** A security-relevant finding about the observability or monitoring tooling offered here goes once to Business Support's vulnerability tracking, on the finding row Reliability & observability practices to Security operations & incident response; it is a finding about tooling, not run-time security events, which the Technical Team does not forward (decision, Experimentation & Innovation 5; open register 2, Q-085, confirmed by The Board on 10 December 2026; open register tech-076).
- **Retention is carried out by the holder.** Where the tooling carries an agent's action trail (stage 4 of *Providing agent action trail tooling*), legal holds and the retention schedule reach AI agent logs; Records management & retention sets the rules and whoever holds the record carries them out (Technical domain map, Decisions from review; [Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)). The Product Team holding the logs carries them out; this capability sets no retention period and disposes of nothing.

- **All observability and monitoring tooling is supplied here.** Observability pattern adoption turns patterns into practices only and points to a released version here (fourth open register, tech4-061), so a finding about the tooling is sent once, from here. This includes the load and usage metrics tooling a capacity planning practice points to (fifth open register, tech5-062).

Not settled; each is an open question:

- How a team's monitoring need reaches this subdomain (open question 3).
- What the approval of a version checks, and the Reliability practice engineer's part (open question 4).
- What personal data the tooling may capture, and which security and privacy policy applies (open question 5).
- Retiring or replacing tooling and moving adopters off it (open question 6).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): AI agent logs are reached; the holder carries the rules out.
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review; no Technical Team catalog rule entry).
- Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (Technical domain map, scope decision "Security, identity & compliance"). None specific to monitoring data is written.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-05, EP-OPS-09, EP-OPS-10 and EP-OPS-12.
- No law is stated here. The RAG holds no source on what monitoring or telemetry may capture about customers or users (see the notes' evidence needed).

## Used by

| Journey | Stage |
| --- | --- |
| `tech:journey/agent-action-trail-tooling-release`, Providing agent action trail tooling | 4, Fitting to the monitoring tooling |
| `tech:journey/monitoring-tooling-lifecycle`, Providing monitoring and observability tooling | 2, Building of the monitoring tooling |
| `tech:journey/release-and-rollback-practice-adoption`, Adopting release and roll-back practice | 3, Linking of release health to monitoring |
| `tech:journey/incident-practice-learning`, Improving practice from reliability incidents | 4, Revision of practice or tooling |
| `tech:journey/delivery-tooling-fault-response`, Responding to a fault in delivery tooling | 3, Warning of adopters |
| `tech:journey/delivery-tooling-fault-response`, Responding to a fault in delivery tooling | 4, Release of the corrected tooling |
| `pt:journey/reliability-review`, Reviewing the product's reliability | 3, Measurement against targets and promises |

The specification and contract are written for the first; the others were read for triggers and roles.

## Specification

[`../specifications/monitoring-tooling-provision.feature`](../specifications/monitoring-tooling-provision.feature)

## Contract

[`../contracts/monitoring-tooling-provision.md`](../contracts/monitoring-tooling-provision.md) (draft). Cross-domain: [`../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md`](../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md) (existing draft; its tooling half is open and names this capability).

## Personal data

None is held here. The capability builds and offers tooling and runs nothing, so no product's signals or logs pass through anything the Technical Team operates. What a Product Team captures with the tooling may hold personal data (an agent's action trail, for instance); it is held in the product, in the Product Team's SRE, never in this repository.

## Open questions

1. **The line with Observability pattern adoption.** *Closed* (fourth open register, tech4-061, 11 December 2026): this capability supplies all observability and monitoring tooling; Observability pattern adoption turns patterns into practices only and points to a released version here (or to Agent action observability for agent trails). `tech.undecided.observability-tooling-split` is retired, with no replacement.
2. **The line with Agent action observability.** *Closed* (AI & Agent Engineering 6 and Delivery Practices & Tooling 7): the trail component is built in Automation & agent tooling and fitted here only after sandbox demonstration and release; this capability builds no trail; Agent action observability adds practices, dashboards and alerts on top and is not part of this capability. The `undecided` code for this line is no longer raised (10 December 2026). This entry still writes no scenario on fitting the trail beyond offering an approved version.
3. **A team's monitoring need.** The trigger of `tech:journey/monitoring-tooling-lifecycle` includes "teams report a monitoring need"; the row is two-way but brings back only lessons from incidents (cross-domain contract, open question 3), so no row brings that need here.
4. **What the approval checks.** What a version is checked against before approval, and whether the Reliability practice engineer's alerting needs must be met first, is not recorded.
5. **Personal data in what the tooling captures.** Which facts the tooling may capture, and which security and privacy policy applies. Needs agreement from `bss-data-management-security`. No source is in the RAG; no law is stated (US federal and the states involved, not listed; Canada).
6. **Retirement.** No capability covers retiring monitoring tooling and moving adopters off it (gap on `tech:journey/monitoring-tooling-lifecycle`, stage 4), so no withdrawal is promised here.
7. **How the trail tooling reaches this subdomain.** Agent action trail tooling (Automation & agent tooling) is fitted to this tooling; no subdomain row links Automation & agent tooling with Reliability & observability practices, only the domain coupling "AI & Agent Engineering → Delivery Practices & Tooling" (customer–supplier).
8. **Role question, parked:** who holds the Observability tooling engineer role is a role question for the Management domain map's open questions.
