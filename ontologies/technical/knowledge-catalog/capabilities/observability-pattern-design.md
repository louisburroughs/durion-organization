---
id: tech:catalog/capability/observability-pattern-design
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/observability-pattern-design]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Reference architectures & patterns, "including how to observe them"; Reliability & observability practices; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Reference architectures & patterns | Reliability & observability practices | observability patterns | Architectures include how to observe them"; section 2, domain coupling "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling", customer–supplier)
  - ontologies/technical/domain-models/journey-map.md (Reference architecture from proven pattern to retirement, stage 3; Providing monitoring and observability tooling, trigger and stage 1)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, description, mode, mode reason, owner and relates_to; basis "map"; none agreed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/observability-pattern-adoption
  - tech:catalog/contract/observability-pattern-adoption
  - tech:catalog/capability/architecture-demonstration
---

# Observability pattern design

Describes, for each reference architecture, how a team can observe it once it is running (graph description). It describes; it installs, operates and monitors nothing, and an observability pattern binds no team.

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Reference architectures & patterns** (`tech:subdomain/reference-architectures-patterns`), in the Technical Team's **Architecture & Standards** domain: "Proven architectures and patterns teams can adopt, including how to observe them" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Reliability & observability practices** (Delivery Practices & Tooling), "destination of observability patterns for its practices and tooling". The Technical context map carries it: "Reference architectures & patterns | Reliability & observability practices | observability patterns | Architectures include how to observe them". The two subdomains are in different domains, so only agreed messages cross (context map, design principle 4); the cross-domain contract for this row is written with this entry ([contract](../contracts/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns.md)). On the receiving side, Observability pattern adoption turns a pattern into a practice ([its contract](../contracts/observability-pattern-adoption.md), precondition 1, which names this capability).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Reference architect (`tech:role/reference-architect`), who "checks they are workable for a team that runs it" (graph mode reason).
- **Contributing:** none in the graph.
- **Named on the journey stage, without a graph edge to the capability:** Observability tooling engineer (`tech:role/observability-tooling-engineer`), `tech:journey/reference-architecture-lifecycle`, stage 3, "Design of how to observe the architecture". Whether that role's view is needed before a pattern is approved is not recorded (Open questions 3).

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can derive signals and dashboards from a reference architecture; a role checks they are workable for a team that runs it." A drafted pattern is not made available until a person holding the Reference architect role has approved it.

## Starts when

- A reference architecture is being prepared from a proven pattern and has been demonstrated (`tech:journey/reference-architecture-lifecycle`, stage 3, after stage 2 "Working demonstration of the architecture"). Whether the demonstration must be confirmed first is not recorded (Open questions 4).
- A reference architecture is to gain an observability pattern (`tech:journey/monitoring-tooling-lifecycle`, trigger "A reference architecture gains an observability pattern", stage 1).
- An existing pattern is to be revised. What starts a revision is not recorded (Open questions 6).

## Ends when

The Reference architect has approved the drafted observability pattern for the reference architecture and it is made available to Reliability & observability practices (context-map row "observability patterns"); or has declined it, and nothing is made available. Turning the pattern into a practice and tooling sits in Observability pattern adoption (Reliability & observability practices); publishing the reference architecture with its pattern sits in Reference architecture publication (this subdomain).

## Exceptions

Settled by a recorded decision, a domain or context map or a catalog rule:

- **A person approves.** A pattern drafted with AI is made available only once the Reference architect approves it (graph mode reason; candidate).
- **Described, not run.** The Technical Team runs nothing in production and runs only its own tools-development sandboxes ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1; Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"). A pattern says how a team can observe its running product; the team does the observing.
- **A pattern binds no team.** "Demonstrate, don't police ... Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; Decisions from review, "Who approves technical standards?").

Not settled; each is an open question:

- What an observability pattern contains (Open questions 1).
- What "workable for a team that runs it" is checked against (Open questions 2), and whether the Observability tooling engineer's view is needed first (Open questions 3).
- Which personal data a pattern may tell a team to capture (Open questions 5).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1.
- "Only standards approved by the Management Team's Standards subdomain are binding" and "Demonstrate, don't police" (Technical domain map, purpose and Decisions from review). Recorded; no catalog rule entry.
- "Between domains, only agreed messages cross" (Technical context map, design principle 4): the pattern reaches Reliability & observability practices only on its cross-domain contract.
- Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (repository context-map rule; Technical context map, "Technical standards | security policies | Into the Technical Team"). Which of them bear on observability is not recorded (Open questions 5).
- No law is stated here.

## Used by

| Journey | Stage |
| --- | --- |
| `tech:journey/reference-architecture-lifecycle`, Reference architecture from proven pattern to retirement | 3, Design of how to observe the architecture |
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
3. **The Observability tooling engineer's part.** The role is on stage 3 of the journey but has no graph edge to this capability. Whether its view is needed before approval, or it only receives the pattern in Observability pattern adoption, is not recorded. For the steward: the answer changes who approves in the specification's first scenario.
4. **Demonstration first.** Whether a pattern is designed only once the architecture's demonstration is confirmed (Architecture demonstration), or may be drafted alongside it, is not recorded; the journey only orders stage 2 before stage 3.
5. **Personal data in telemetry.** Which facts a pattern may tell a team to capture, and which security and privacy policy applies. Needs agreement from `bss-data-management-security`. No source is in the RAG.
6. **Revision and retirement.** What starts a revision of a pattern, and what happens to a pattern when its reference architecture is retired (journey stage 6 is a recorded gap).
7. **Binding observability requirements.** Whether any observability requirement is ever proposed as a standard is not recorded; until one is approved in Standards, a pattern binds nothing.
8. **Role question, parked:** who holds the Reference architect role is for the Management domain map's open questions.
