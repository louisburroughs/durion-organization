---
id: tech:catalog/capability/observability-pattern-adoption
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/observability-pattern-adoption]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; Reliability & observability practices; Reference architectures & patterns; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (subdomain link Reference architectures & patterns to Reliability & observability practices, "observability patterns"; domain coupling "Delivery Practices & Tooling → Product Teams", open host service; Product Teams, "Reliability & observability practices | observability practices & tooling | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Reference architecture from proven pattern to retirement, stage 3; Providing monitoring and observability tooling, stage 1)
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "SRE | observability practices & tooling | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Establishing the product's production environment, stage 3; Reviewing the product's reliability, stage 3)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and journeys; none agreed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - pt:catalog/capability/reliability-monitoring
  - pt:catalog/contract/reliability-monitoring
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-077)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-061)
---

# Observability pattern adoption

Turns the observability patterns in the reference architectures into practices and tooling Product Teams can use (graph description, unchanged in meaning). It offers what it adopts; it installs, operates and monitors nothing in any product, and what it offers binds no team.

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Reliability & observability practices** (`tech:subdomain/reliability-observability-practices`), in the Technical Team's **Delivery Practices & Tooling** domain. The domain map gives the subdomain "Reliability practices and monitoring tooling that teams operate themselves". The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Reference architectures & patterns** (Architecture & Standards), "source of the observability patterns". The context-map row is "Reference architectures & patterns | Reliability & observability practices | observability patterns | Architectures include how to observe them". The patterns themselves are described in Observability pattern design (`tech:capability/observability-pattern-design`), which sits in Reference architectures & patterns and has no catalog entry yet.

What it offers reaches Product Teams on the row "Reliability & observability practices | observability practices & tooling | Out to the team" (Technical context map); on the Product Team side "SRE | observability practices & tooling | Into the Product Team" (Product Team context map). The two maps word it identically. The interface is an **open host service**: "Tooling the teams run themselves" (Technical context map, domain coupling).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Observability tooling engineer (`tech:role/observability-tooling-engineer`), "responsibility for ... turning the reference architectures' observability patterns into usable practice"; checks each result (graph mode reason).
- **Contributing:** Reliability practice engineer (`tech:role/reliability-practice-engineer`): "Fit of the adopted patterns with reliability practices".
- **Named on the journeys that use it:** Reference architect (`tech:role/reference-architect`) on the Technical Team's journeys; Site reliability engineer (`pt:role/site-reliability-engineer`, Product Team) on the Product Team's journeys, where monitoring is set up and run.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI turns the reference-architecture patterns into usable practices and tooling; a role checks each result is faithful and practical."

## Starts when

- A reference architecture gains an observability pattern (`tech:journey/monitoring-tooling-lifecycle`, trigger and stage 1; `tech:journey/reference-architecture-lifecycle`, stage 3).
- A Product Team sets up monitoring for a product about to go live, or measures its product against targets and promises, and looks for the practices on offer (`pt:journey/production-environment-establishment`, stage 3; `pt:journey/reliability-review`, stage 3). Whether this capability does anything for one product in these journeys, beyond what it already offers, is not recorded (open question 1).

## Ends when

A drafted observability practice has been approved by the Observability tooling engineer and is offered to every Product Team; or it has been declined and is offered to no team. Setting up and running monitoring in a product is the Product Team's work, in Reliability monitoring (`pt:capability/reliability-monitoring`, SRE).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Provided, not run.** The Technical Team runs nothing in production; Product Teams build, deploy and run their own products (Technical domain map, purpose and scope decisions "DevOps, CI/CD & reliability" and "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). "The Technical Team runs nothing for the team" (Product Team context map, section 4). So it installs, operates and monitors nothing in a product, sets no product's reliability targets and handles no incident.
- **Offered, not required.** "Demonstrate, don't police ... Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; Decisions from review, "Who approves technical standards?"). An offered practice binds no team.
- **A drafted practice is not an offered one.** Each result is checked by a role before it is offered (graph mode reason; candidate).
- **Consulted on patterns before publication.** A reference architecture is published only with an approved observability pattern and a confirmed demonstration; the Observability tooling engineer role is consulted on the pattern, and the Reference architect role approves it (decision, Architecture & Standards 11). The consultation is this domain's part; the approval is Reference architectures & patterns'. The consultation runs on the row "observability patterns", which is two-way (open register, tech-077): "consultation on a pattern by the Observability tooling engineer role, before it is approved" is its return flow.
- **Practices only; tooling comes from Monitoring tooling provision** (fourth open register, tech4-061, 11 December 2026). Monitoring tooling provision supplies all observability and monitoring tooling. This capability turns patterns into practices and, where a practice needs tooling, points to a released version in Monitoring tooling provision (or to Agent action observability for agent trails). It sends no security-relevant finding about tooling: a finding is sent once, by the capability that supplies the tooling (third open register, tech3-028 and tech3-035). `tech.undecided.observability-tooling-split` is retired.
- **Told when a pattern is revised or withdrawn.** When a reference architecture is retired, Reference architecture publication withdraws it, tells adopters from the register, and revises or withdraws its observability pattern; Reliability & observability practices is told (decision, Architecture & Standards 12). What this capability then does with a practice built on that pattern is not recorded (open question 6).

Not settled; each is an open question:

- What the capability does in a single product's set-up (open question 1).
- What "faithful and practical" is checked against, and whether the Reliability practice engineer's view is needed before approval (open question 3).
- What a team's monitoring need leads to where no observability pattern has been described (open question 4).
- What personal data observation may capture, and which policy applies (open question 5).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production.
- Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (repository context-map rule; Technical context map, Business Support, "Technical standards | security policies | Into the Technical Team"). Which of them bear on observability practices is not recorded (open question 5).
- No law is stated here. The RAG holds no source on what telemetry from a running product may capture about customers or users (see the notes' evidence needed).

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules: "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/production-environment-establishment`, Establishing the product's production environment | 3, Set-up of monitoring |
| `pt:journey/reliability-review`, Reviewing the product's reliability | 3, Measurement against targets and promises |
| `tech:journey/reference-architecture-lifecycle`, Reference architecture from proven pattern to retirement | 3, Design of how to observe the architecture |
| `tech:journey/monitoring-tooling-lifecycle`, Providing monitoring and observability tooling | 1, Intake of observability patterns |

The specification and contract are written for the first; the others were read for triggers.

## Specification

[`../specifications/observability-pattern-adoption.feature`](../specifications/observability-pattern-adoption.feature)

## Contract

[`../contracts/observability-pattern-adoption.md`](../contracts/observability-pattern-adoption.md) (draft). Cross-domain: [`../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md`](../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md) (draft, written with this entry).

## Personal data

None is held here. The capability works from reference architectures and their patterns and runs nothing, so no customer's or user's data passes through anything the Technical Team operates. What data a practice tells a team to capture once the team runs it in its product is open (open question 5); it would be held in the product, in the Product Team's SRE, never in this repository.

## Open questions

1. **For the steward: what this capability does in one product's set-up.** The Product Team's journey puts it in stage 3, "Set-up of monitoring", with the Site reliability engineer as the only role. Whether it only offers practices already adopted (the team reads them) or also helps a team fit them to its product is not recorded. The answer would change stage 3 (and whether the Observability tooling engineer is a role there, as in `pt:journey/reliability-review`, stage 3).
2. *Closed* (fourth open register, tech4-061, 11 December 2026): **practices only.** Monitoring tooling provision supplies all observability and monitoring tooling; this capability points to a released version there (contract guarantee 6; specification, last scenario). The graph description still says "practices and tooling"; rewording it is a graph change listed in the apply notes.
3. **What is checked before approval.** "Faithful and practical" (graph mode reason) is not defined, and whether the Reliability practice engineer's view on fit is needed before approval is not recorded.
4. **A team's need with no pattern.** `tech:journey/monitoring-tooling-lifecycle` is also triggered when "teams report a monitoring need"; no context-map row brings such a need to this subdomain, and what follows where no pattern has been described is not recorded.
5. **Personal data in telemetry.** Which facts a practice may tell a team to capture, and which security and privacy policy applies. Needs agreement from `bss-data-management-security`. No source is in the RAG.
6. **Retirement.** No capability covers retiring monitoring tooling and moving adopters off it (`tech:journey/monitoring-tooling-lifecycle`, stage 4, gap); how a superseded practice is withdrawn is not written. *Partly settled* (Architecture & Standards 12): this subdomain is told when a pattern is revised or withdrawn; what it does with the practice then is still open.
7. **Binding observability requirements.** Whether any observability requirement is ever proposed as a standard (as backup and recovery requirements are: Technical domain map, Decisions from review) is not recorded. Until one is approved, nothing here binds a team.
8. **Role question, parked:** who holds the Observability tooling engineer role is a role question for the Management domain map's open questions.
