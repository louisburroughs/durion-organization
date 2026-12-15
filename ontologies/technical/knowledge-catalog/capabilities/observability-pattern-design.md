---
id: tech:catalog/capability/observability-pattern-design
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/observability-pattern-design]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Reference architectures & patterns, "including how to observe them"; Reliability & observability practices; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Reference architectures & patterns | Reliability & observability practices | observability patterns | Architectures include how to observe them"; section 2, domain coupling "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling", customer–supplier)
  - ontologies/technical/domain-models/journey-map.md (Reference architecture from proven pattern to retirement, stage 3; Providing monitoring and observability tooling, trigger and stage 1)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, description, mode, mode reason, owner and relates_to; basis "map")
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/observability-pattern-adoption
  - tech:catalog/contract/observability-pattern-adoption
  - tech:catalog/capability/architecture-demonstration
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 12)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-50)
---

# Observability pattern design

Describes, for each reference architecture, how a team can observe it once it is running (graph description). It describes; it installs, operates and monitors nothing, and an observability pattern binds no team.

## Where it sits

Subdomain **Reference architectures & patterns** (`tech:subdomain/reference-architectures-patterns`), in the Technical Team's **Architecture & Standards** domain: "Proven architectures and patterns teams can adopt, including how to observe them" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Reliability & observability practices** (Delivery Practices & Tooling), "destination of observability patterns for its practices and tooling". The Technical context map carries it: "Reference architectures & patterns | Reliability & observability practices (both ways) | observability patterns; notice that an architecture is withdrawn and its pattern revised or withdrawn; consultation on a pattern by the Observability tooling engineer role, before it is approved, back" (tech-077). The two subdomains are in different domains, so only agreed messages cross (context map, design principle 4); the cross-domain contract for this row is written with this entry ([contract](../contracts/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns.md)). On the receiving side, Observability pattern adoption turns a pattern into a practice ([its contract](../contracts/observability-pattern-adoption.md), precondition 1, which names this capability).

## Roles

- **Accountable:** Reference architect (`tech:role/reference-architect`), who "checks they are workable for a team that runs it" (graph mode reason).
- **Contributing:** Observability tooling engineer (`tech:role/observability-tooling-engineer`): "Consulted on the pattern before the Reference architect approves it; contributes to the decision between revising and withdrawing a reference pattern (R-50)"; Component maintainer (`tech:role/component-maintainer`): "Contributes to the decision between revising and withdrawing a reference pattern (R-50)".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can derive signals and dashboards from a reference architecture; a role checks they are workable for a team that runs it." A drafted pattern is not made available until a person holding the Reference architect role has approved it.

## Starts when

- A reference architecture is being prepared from a proven pattern and has been demonstrated (`tech:journey/reference-architecture-lifecycle`, stage 3, after stage 2 "Working demonstration of the architecture"). Whether the demonstration must be confirmed first is not recorded (Open questions 4).
- A reference architecture is to gain an observability pattern (`tech:journey/monitoring-tooling-lifecycle`, trigger "A reference architecture gains an observability pattern", stage 1).
- An existing pattern is to be revised. What starts a revision is not recorded (Open questions 6), except that the retirement of its reference architecture does (next).
- The reference architecture the pattern belongs to is withdrawn as retired: the pattern is revised or withdrawn (`tech:journey/reference-architecture-lifecycle`, stage 6; steward survey, Architecture & Standards 12).

## Ends when

The Reference architect has approved the drafted observability pattern for the reference architecture and it is made available to Reliability & observability practices (context-map row "observability patterns"); or has declined it, and nothing is made available. Turning the pattern into a practice and tooling sits in Observability pattern adoption (Reliability & observability practices); publishing the reference architecture with its pattern sits in Reference architecture publication (this subdomain).

## Exceptions

Settled by a recorded decision, a domain or context map or a catalog rule:

- **A person approves, after the Observability tooling engineer is heard.** A pattern drafted with AI is made available only once the Observability tooling engineer has been consulted and the Reference architect approves it (steward survey, Architecture & Standards 11; graph mode reason).
- **Required for publication.** A reference architecture is published only with an approved observability pattern (Architecture & Standards 11).
- **Revised or withdrawn at retirement.** When its reference architecture is retired, the pattern is revised or withdrawn, and Reliability & observability practices is told (Architecture & Standards 12).
- **Described, not run.** The Technical Team runs nothing in production and runs only its own tools-development sandboxes ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1; Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"). A pattern says how a team can observe its running product; the team does the observing.
- **A pattern binds no team.** "Demonstrate, don't police ... Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; Decisions from review, "Who approves technical standards?").

Not settled; each is an open question:

- What an observability pattern contains (Open questions 1).
- What "workable for a team that runs it" is checked against (Open questions 2).
- Which personal data a pattern may tell a team to capture (Open questions 5).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1.
- "Only standards approved by the Management Team's Standards subdomain are binding" and "Demonstrate, don't police" (Technical domain map, purpose and Decisions from review). Recorded; no catalog rule entry.
- "Between domains, only agreed messages cross" (Technical context map, design principle 4): the pattern reaches Reliability & observability practices only on its cross-domain contract.
- Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (repository context-map rule; Technical context map, Business Support, "Technical standards | security policies; ... | Two-way"). Which of them bear on observability is not recorded (Open questions 5).
- Engineering principles (accepted): EP-SEC-10 and EP-SEC-14 ([security](../policies/engineering-principles-security.md)); EP-OPS-05 and EP-OPS-09 ([delivery](../policies/engineering-principles-delivery.md)).
- No law is stated here.

## Used by

| Journey | Stage |
| --- | --- |
| `tech:journey/reference-architecture-lifecycle`, Reference architecture from proven pattern to retirement | 3, Design of how to observe the architecture; 6, Retirement of a superseded architecture (Architecture & Standards 12; not yet in the graph) |
| `tech:journey/monitoring-tooling-lifecycle`, Providing monitoring and observability tooling | 1 |

The specification and contract are written for the first; the second was read for its trigger.

## Specification

[`../specifications/observability-pattern-design.feature`](../specifications/observability-pattern-design.feature)

## Contract

[`../contracts/observability-pattern-design.md`](../contracts/observability-pattern-design.md) (draft). Cross-domain: [`../contracts/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns.md`](../contracts/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns.md) (draft, written with this entry).

## Personal data

None is held here. A pattern describes how to observe an architecture; it names no person and holds no telemetry. What data a pattern may tell a team to capture in its running product is open (Open questions 5); such data would be held in the product, by the Product Team, never here.

## Open questions

1. **What a pattern contains.** The mode reason speaks of "signals and dashboards"; the glossary entry "Observability pattern" says what a pattern contains is not defined. No scenario states its content.
2. **Workable.** What the Reference architect checks "workable for a team that runs it" against is not recorded.
3. **The Observability tooling engineer's part.** Decided (steward survey, Architecture & Standards 11): the role is consulted, and the Reference architect approves. The graph's contributing edge and the two-way row carry it. Closed.
4. **Demonstration first.** Whether a pattern is designed only once the architecture's demonstration is confirmed (Architecture demonstration), or may be drafted alongside it, is not recorded; the journey only orders stage 2 before stage 3.
5. **Personal data in telemetry.** Which facts a pattern may tell a team to capture, and which security and privacy policy applies. Needs agreement from `bss-data-management-security`. No source is in the RAG.
6. **Revision and retirement.** Decided for retirement (steward survey, Architecture & Standards 12): the pattern is revised or withdrawn and Reliability & observability practices is told. Who decides between revising and withdrawing: decided by The Board (R-50, third open register, 10 December 2026), the Reference architect, with the Observability tooling engineer (`tech:role/observability-tooling-engineer`) and the Component maintainer (`tech:role/component-maintainer`) contributing. Not recorded: what else starts a revision.
7. **Binding observability requirements.** Whether any observability requirement is ever proposed as a standard is not recorded; until one is approved in Standards, a pattern binds nothing.
8. **Role question, parked:** who holds the Reference architect role is for the Management domain map's open questions.
