---
id: tech:catalog/contract/observability-pattern-adoption
status: accepted
steward: tech:role/observability-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/observability-pattern-adoption
graph_nodes: [tech:capability/observability-pattern-adoption]
sources:
  - tech:catalog/capability/observability-pattern-adoption
  - tech:catalog/specification/observability-pattern-adoption
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - pt:catalog/contract/reliability-monitoring
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-077)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-028, tech3-035, P-14)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-061)
  - tech:catalog/policy/engineering-principles-delivery
---

# Observability pattern adoption: capability contract

Promises every Product Team's SRE that an observability practice offered by the Technical Team was drafted from an observability pattern of a reference architecture and approved by the Observability tooling engineer; and promises that the Technical Team installs, operates and monitors nothing in a product and that an offered practice binds no team. Written for `pt:journey/production-environment-establishment`, stage 3 ("Set-up of monitoring"). The grouping of inputs and outputs and the name "observability practice" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| An observability pattern | How a team can observe a reference architecture once it is running | Reference architectures & patterns, Architecture & Standards (context-map row "observability patterns"; graph `relates_to`, "source of the observability patterns") | no | always |
| *Proposed.* The fit with reliability practices | Whether the drafted practice fits the reliability practices on offer | Reliability practice engineer (`tech:role/reliability-practice-engineer`; graph, contributing role) | no | Open: whether it is needed before approval (open question 3) |
| A drafted observability practice | The practice drafted from the pattern, *Proposed:* with AI | Reliability & observability practices, same subdomain | no | always |
| *Proposed.* The approval or the decline of the practice | The Observability tooling engineer's decision on the drafted practice | Observability tooling engineer (`tech:role/observability-tooling-engineer`) | no | always, before a practice is offered |
| Notice that a pattern is revised or withdrawn | That a retired reference architecture's observability pattern has been revised or withdrawn | Reference architectures & patterns (Reference architecture publication; decision, Architecture & Standards 12; row "observability patterns") | no | when a reference architecture is retired |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The drafted practice, awaiting approval | The draft | Observability tooling engineer | no |
| An offered observability practice | A practice Product Teams can use to observe their running products | SRE, Product Teams (context-map row "observability practices & tooling", out to the team); read in Reliability monitoring (`pt:catalog/contract/reliability-monitoring`, Inputs, "Observability practices and tooling") | no |
| *Proposed.* That a practice is offered to no team | That the draft was declined or is not approved | Whoever drafted or asked for it | no |
| A pointer to the version in Monitoring tooling provision | Where an offered practice needs tooling, the released version of the monitoring tooling it uses (or, for agent trails, the offered tooling of Agent action observability); this capability supplies no tooling itself (fourth open register, tech4-061) | SRE, Product Teams, with the offered practice (context-map row "reliability and observability practices & tooling") | no |
| The Observability tooling engineer's view on a pattern | The view given when consulted on an observability pattern before a reference architecture is published; the Reference architect role approves the pattern (decision, Architecture & Standards 11) | Reference architectures & patterns; Reference architect (`tech:role/reference-architect`). The existing row "observability patterns" between the two subdomains is made two-way (open register, tech-077, 9 December 2026): the return flow is "consultation on a pattern by the Observability tooling engineer role, before it is approved", added to the existing direction (observability patterns and notice of withdrawal); decided jointly with `tech-architecture-standards`. The cartographer redraws the row | no |

## Preconditions

1. An observability pattern for a reference architecture has been made available from Reference architectures & patterns (specification, first scenario, Given; context-map row "observability patterns"; made true by `tech:capability/observability-pattern-design`, no entry yet).
2. An observability practice has been drafted from the pattern (first scenario, Given).
3. *Proposed.* For a practice to be offered: the Observability tooling engineer has approved it (first scenario; rests on the capability's candidate mode).

## Guarantees

1. *Proposed.* A practice is offered only once the Observability tooling engineer has approved it ("An observability practice is offered only once the Observability tooling engineer has approved it").
2. *Proposed.* A drafted practice that is not approved, or is declined, is offered to no team, and the practices already offered are unchanged ("A drafted practice that is not approved, or is declined, is offered to no team").
3. An approved practice is offered to every Product Team's SRE, as a service published once (first scenario; context-map row "observability practices & tooling"; domain coupling, open host service).
4. Provided, not run: the Technical Team installs, operates and monitors nothing in a product, sets no product's reliability targets and handles no incident ("Observability practices are provided to Product Teams and run by them"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations").
5. An offered practice binds no team: a team uses it by its own choice, and only a standard approved in Standards binds ("An offered practice binds no team"; Technical domain map, purpose and Decisions from review, "Who approves technical standards?").
6. This capability turns patterns into practices only. Where a practice needs tooling, it points to a released version in Monitoring tooling provision (or to Agent action observability for agent trails) and supplies no tooling of its own; so it sends no security-relevant finding about tooling, which goes once from the capability that supplies the tooling (fourth open register, tech4-061; third open register, tech3-028 and tech3-035; scenario "A practice that needs tooling points to a released version and supplies none").

It promises nothing about what was checked before approval, about help to one product's set-up, or about what data a practice tells a team to capture (open questions 1, 3 and 5).

## Error behaviour

All codes are new and are proposed in this run's notes. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A practice is to be drafted and no observability pattern has been made available for the reference architecture (precondition 1) | `tech.not-found.no-observability-pattern-described` | Nothing is drafted from an assumed pattern | Asks Reference architectures & patterns for the pattern (Observability pattern design) |
| *Proposed.* A practice is to be offered, or is asked for as offered, and the Observability tooling engineer has not approved it (precondition 3) | `tech.not-ready.observability-practice-not-approved` | The practice is offered to no team (guarantee 2) | Takes the draft to the Observability tooling engineer |
| *Proposed.* The Observability tooling engineer declines a drafted practice | `tech.declined.observability-practice-not-accepted` | The practice is offered to no team; practices already offered are unchanged (guarantee 2) | Changes the draft and proposes it again |
| *Proposed.* A drafted practice is asked about, approved or declined and none exists | `tech.not-found.observability-practice-draft-not-found` | Nothing is changed | Has the practice drafted |
| *Proposed.* Offered practices are asked for and none has been offered | `tech.not-found.no-observability-practice-offered` | Nothing is returned as offered; a draft is not returned in its place | Waits for, or asks for, a practice |
| The capability is asked to install, operate or monitor in a product, to set a product's reliability targets or to handle an incident | `tech.declined.observability-is-provided-not-run` | None of it is done here (guarantee 4) | The Product Team's SRE does it (Reliability monitoring; Incident response) |
| The capability is asked to require a team to use a practice, or to treat one as binding | `tech.declined.observability-practice-is-not-a-requirement` | No team is required to use it (guarantee 5) | A requirement on every team comes only from a standard approved in Standards, proposed through Technical standards |
| *Proposed.* A practice is to be approved and it is needed what "faithful and practical" is checked against, or whether the Reliability practice engineer's view is needed first | `tech.undecided.observability-practice-checks-before-approval` | Nothing is treated as checked by assumption | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It is needed what this capability does for one product's set-up beyond offering its practices | `tech.undecided.observability-help-to-one-product` | The offered practices stay available; nothing is done in the product (guarantee 4) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It is needed which personal data a practice may tell a team to capture, or which security and privacy policy applies | `tech.undecided.telemetry-personal-data-handling` | Nothing is assumed about the data | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 4 and `tech.declined.observability-is-provided-not-run`.
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; no catalog rule entry): guarantee 5 and `tech.declined.observability-practice-is-not-a-requirement`.
- [tech:catalog/policy/engineering-principles-delivery](../policies/engineering-principles-delivery.md) (EP-OPS-05, EP-OPS-09): which term it enforces is open.
- The capability's candidate mode (graph: "a role checks each result is faithful and practical"): precondition 3, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `pt:journey/production-environment-establishment`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Observability pattern adoption | parallel_with | Reliability monitoring (`pt:capability/reliability-monitoring`) | Both in stage 3. Reliability monitoring takes "Observability practices and tooling" as an input whose need is Open in its contract, so no `requires` is shown |

Not reported: `requires` on Observability pattern design (precondition 1), which is not in this journey's stages. No edge to the stage 2 or stage 4 capabilities: no source shows this capability giving them anything or taking anything from them.

## Links

- Capability entry: [`../capabilities/observability-pattern-adoption.md`](../capabilities/observability-pattern-adoption.md)
- Specification: [`../specifications/observability-pattern-adoption.feature`](../specifications/observability-pattern-adoption.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical standards?"
- Cross-domain contracts it relies on: [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](reliability-observability-practices-to-sre-observability-practices-tooling.md) (draft, written with this contract). On the Product Team side: [`reliability-monitoring`](../../../product-team/knowledge-catalog/contracts/reliability-monitoring.md). The link "Reference architectures & patterns | Reliability & observability practices | observability patterns" exposes Architecture & Standards' patterns; its contract is [`reference-architectures-patterns-to-reliability-observability-practices-observability-patterns`](reference-architectures-patterns-to-reliability-observability-practices-observability-patterns.md), provided by Architecture & Standards.

## Open questions

1. What this capability does in one product's set-up (entry, open question 1; for the steward).
2. *Closed* (fourth open register, tech4-061, 11 December 2026): practices only; Monitoring tooling provision supplies all observability and monitoring tooling, and a practice that needs tooling points to a released version there (guarantee 6). `tech.undecided.observability-tooling-split` is retired, with no replacement.
3. What is checked before approval, and the Reliability practice engineer's part (entry, open question 3).
4. A team's monitoring need where no pattern has been described (entry, open question 4).
5. Personal data in telemetry and which policy applies (entry, open question 5). No law is stated: what US law (federal and the states involved, not listed) and Canadian law allow telemetry to capture has no source in the RAG.
6. Withdrawing a superseded practice (entry, open question 6).
