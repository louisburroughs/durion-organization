---
id: tech:catalog/contract/observability-pattern-design
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/observability-pattern-design
graph_nodes: [tech:capability/observability-pattern-design]
sources:
  - tech:catalog/capability/observability-pattern-design
  - tech:catalog/specification/observability-pattern-design
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/engineering-principles-security
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/contract/observability-pattern-adoption
  - tech:catalog/contract/architecture-demonstration
  - tech:catalog/contract/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 12)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-50)
---

# Observability pattern design: capability contract

Promises Reliability & observability practices, and Reference architecture publication, that an observability pattern is made available for a reference architecture only once the Reference architect has approved it as workable for a team that runs it; and promises that a pattern runs nothing and binds no team. Written for `tech:journey/reference-architecture-lifecycle`, stage 3. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The reference architecture being prepared | The architecture, drawn from a proven pattern and demonstrated, that the pattern is to describe | Reference architectures & patterns, same subdomain (Pattern catalog curation; Architecture demonstration) | no | always |
| *Proposed.* The confirmed demonstration | That the architecture's demonstration honestly shows its value | Reference architectures & patterns (Architecture demonstration) | no | Open: whether it is needed before a pattern is drafted (entry, open question 4) |
| The fit with observability tooling | The Observability tooling engineer's view of the drafted pattern | Observability tooling engineer (`tech:role/observability-tooling-engineer`; journey stage 3; graph, contributing role) | no | always, before the Reference architect approves (steward survey, Architecture & Standards 11) |
| That the reference architecture is withdrawn | Which architecture was withdrawn as retired | Reference architectures & patterns, same subdomain (Reference architecture publication) | no | when the architecture is retired (Architecture & Standards 12) |
| The Reference architect's decision | Approval of the drafted pattern as workable for a team that runs the architecture, or a decline | Reference architect (`tech:role/reference-architect`) | no | always, before a pattern is made available |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted observability pattern, awaiting approval | How a team could observe the architecture once running, drafted with AI | Reference architect | no |
| An observability pattern | The approved pattern, recorded with the reference architecture it describes | Reliability & observability practices (context-map row "observability patterns"; cross-domain contract, Exposed); Reference architectures & patterns (Reference architecture publication) | no |
| That no pattern is made available | That the draft was declined or is not approved | Reference architect; *Proposed:* recorded in Reference architectures & patterns | no |
| That a pattern is revised or withdrawn | That the pattern of a retired architecture was revised or withdrawn | Reliability & observability practices (*Proposed:* context-map row "observability patterns"; whether the row carries it is open, entry, open question 6) | no |

## Preconditions

1. There is a reference architecture being prepared for which a pattern is to be described (journey, stage 3; graph description "for each reference architecture"; first scenario, Given).
2. A drafted observability pattern exists for it (first and second scenarios, Given).
3. For a pattern to be made available: the Reference architect has approved it as workable for a team that runs the architecture (first scenario; graph mode reason). *Proposed:* Open: what "workable" is checked against (entry, open question 2).
4. For a pattern to be read as made available: it has been approved (guarantee 1).
5. For a pattern to be approved: the Observability tooling engineer has been consulted on it ("The Observability tooling engineer is consulted before the Reference architect approves"; steward survey, Architecture & Standards 11).

## Guarantees

1. An approved pattern is made available to Reliability & observability practices and recorded with the reference architecture it describes ("An observability pattern is made available once the Reference architect approves it").
2. A drafted pattern that is not approved, or is declined, is made available to no one, and the patterns already made available are unchanged ("A drafted pattern that is not approved, or is declined, is made available to no one").
3. Described, not run: the Technical Team installs, operates and monitors nothing in a product ("An observability pattern describes how to observe, and the Technical Team runs nothing"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; Technical domain map, scope decisions).
4. A pattern binds no team; only a standard approved in Standards binds ("An observability pattern binds no team"; Technical domain map, purpose and Decisions from review, "Who approves technical standards?").
5. No pattern is approved before the Observability tooling engineer has been consulted, and the Reference architect is the one who approves (same scenario; Architecture & Standards 11). An approved pattern is what Reference architecture publication requires before publishing (same decision).
6. When the reference architecture is withdrawn as retired, its pattern is revised or withdrawn, and Reliability & observability practices is told ("The pattern is revised or withdrawn when its reference architecture is retired"; Architecture & Standards 12).

Not promised, because nothing recorded supports it: what a pattern contains (entry, open question 1); which data it tells a team to capture (entry, open question 5); what else starts a revision (entry, open question 6). Who decides between revising and withdrawing is settled: the Reference architect, with the Observability tooling engineer and the Component maintainer contributing (The Board, R-50, third open register).

## Error behaviour

`tech.not-found.no-observability-pattern-described`, `tech.declined.observability-is-provided-not-run` and `tech.undecided.telemetry-personal-data-handling` exist in the Technical `errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A pattern is to be drafted for a reference architecture that is not recorded as being prepared or published | `tech.not-found.reference-architecture-not-found` | Nothing is drafted | Checks which reference architecture is meant |
| A pattern is to be made available, or is read as made available, and the Reference architect has not approved it (precondition 3) | `tech.not-ready.observability-pattern-not-approved` | Nothing is made available (guarantee 2) | Puts the draft to the Reference architect |
| The Reference architect declines a drafted pattern | `tech.declined.observability-pattern-not-accepted` | Nothing is made available; patterns already made available are unchanged (guarantee 2) | Redrafts, or leaves it |
| *Proposed.* A drafted pattern is approved, declined or read and none exists | `tech.not-found.observability-pattern-draft-not-found` | Nothing changes | Has the pattern drafted first |
| *Proposed.* An approved pattern is asked for and none has been made available for the reference architecture | `tech.not-found.no-observability-pattern-described` (existing) | Nothing is returned; no draft is returned in its place | Asks for a pattern to be designed |
| The capability is asked to install, operate or monitor in a product | `tech.declined.observability-is-provided-not-run` (existing) | Nothing is done in the product (guarantee 3) | The Product Team's SRE does it |
| The capability is asked to require a team to use a pattern, or to treat one as binding | `tech.declined.observability-pattern-is-not-a-requirement` | No team is required to use it (guarantee 4) | A requirement on every team comes only from a standard approved in Standards, proposed through Technical standards |
| *Proposed.* It is needed what a pattern must contain | `tech.undecided.observability-pattern-content-not-defined` | Nothing is treated as complete by assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A pattern is to be approved and it is needed what "workable" is checked against | `tech.undecided.observability-pattern-workability-criteria` | The draft stays a draft | Stops and raises the open question (entry, open question 2). The Observability tooling engineer's part is decided (precondition 5); no code yet names a pattern put for approval before that consultation (see the notes) |
| *Proposed.* It is needed which personal data a pattern may tell a team to capture, or which security and privacy policy applies | `tech.undecided.telemetry-personal-data-handling` (existing) | Nothing is assumed about the data | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 3 and `tech.declined.observability-is-provided-not-run`.
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map; no catalog entry): guarantee 4 and `tech.declined.observability-pattern-is-not-a-requirement`.
- "Between domains, only agreed messages cross" (Technical context map, design principle 4; no catalog entry): guarantee 1 is delivered only on the cross-domain contract.
- The accepted specification, its first two scenarios: preconditions 3 and 4, guarantees 1 and 2.
- [`tech:catalog/policy/engineering-principles-security`](../policies/engineering-principles-security.md), EP-SEC-10 and EP-SEC-14, and [`tech:catalog/policy/engineering-principles-delivery`](../policies/engineering-principles-delivery.md), EP-OPS-05 and EP-OPS-09 (accepted, The Board, 15 December 2026). Which guarantee each backs is open.

## Related capabilities

Edges to other capabilities of `tech:journey/reference-architecture-lifecycle`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* Architecture demonstration (`tech:capability/architecture-demonstration`) | precedes | Observability pattern design | Order only: stage 2 before stage 3. Not `requires`: whether a confirmed demonstration is needed first is open (entry, open question 4) |
| Observability pattern adoption (`tech:capability/observability-pattern-adoption`) | requires | Observability pattern design | Its precondition 1 holds only because this capability made a pattern available ("made true by `tech:capability/observability-pattern-design`"); same stage (3) |
| Reference architecture publication (`tech:capability/reference-architecture-publication`) | requires | Observability pattern design | Its precondition 2: a reference architecture is published with its observability pattern (decided, steward survey, Architecture & Standards 11). Reported in that contract too |
| Reference architecture publication | triggers | Observability pattern design | A withdrawal of a retired architecture starts the revision or withdrawal of its pattern (guarantee 6; Architecture & Standards 12). Reported in that contract too |

No edge to Sandbox provisioning, Portability pattern capture, Pattern catalog curation, Architecture and framework selection or the Recommendation and adoption register: no source shows them giving this capability anything directly or taking anything from it.

## Links

- Capability entry: [`../capabilities/observability-pattern-design.md`](../capabilities/observability-pattern-design.md)
- Specification: [`../specifications/observability-pattern-design.feature`](../specifications/observability-pattern-design.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review "Who approves technical standards?"
- Cross-domain contracts it relies on: [`reference-architectures-patterns-to-reliability-observability-practices-observability-patterns`](reference-architectures-patterns-to-reliability-observability-practices-observability-patterns.md) (owning side; written with this contract).

## Open questions

1. What a pattern contains (entry, open question 1).
2. What "workable" is checked against (entry, open question 2): precondition 3.
3. Decided: the Observability tooling engineer is consulted and the Reference architect approves (Architecture & Standards 11; precondition 5, guarantee 5).
4. Whether a confirmed demonstration is needed first (entry, open question 4): the second input.
5. Personal data in telemetry, and which policy applies (entry, open question 5). No law is stated: what US law (federal and the states involved, not listed) and Canadian law allow product telemetry to capture has no source in the RAG.
6. At retirement the pattern is revised or withdrawn (Architecture & Standards 12; guarantee 6). Settled (R-50, third open register, 10 December 2026): the Reference architect decides between revising and withdrawing, with the Observability tooling engineer and the Component maintainer contributing. Open: what else starts a revision, and whether the row "observability patterns" carries the notice (entry, open question 6).
