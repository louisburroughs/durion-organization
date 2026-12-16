---
id: tech:catalog/contract/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/reference-architectures-patterns
  to: tech:subdomain/reliability-observability-practices
  carries: "observability patterns"
  maps:
    - ontologies/technical/domain-models/context-map.md
graph_nodes:
  - tech:subdomain/reference-architectures-patterns
  - tech:subdomain/reliability-observability-practices
  - tech:capability/observability-pattern-design
  - tech:capability/observability-pattern-adoption
sources:
  - "ontologies/technical/domain-models/context-map.md (section 1: Reference architectures & patterns | Reliability & observability practices | observability patterns | Architectures include how to observe them; section 2: Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling, customer–supplier)"
  - "ontologies/technical/domain-models/domain-map.md (Reference architectures & patterns; Reliability & observability practices; purpose)"
  - tech:catalog/capability/observability-pattern-design
  - tech:catalog/specification/observability-pattern-design
  - tech:catalog/contract/observability-pattern-design
  - tech:catalog/contract/observability-pattern-adoption
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-077)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 12)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-50)
---

# Observability patterns: cross-domain contract

Reference architectures & patterns makes the approved observability pattern of each reference architecture available to Reliability & observability practices, which turns it into practices teams use, pointing to a released version of the tooling in Monitoring tooling provision where a practice needs tooling (fourth open register, tech4-061). Written from Observability pattern design (`tech:journey/reference-architecture-lifecycle`, stage 3).

## Context-map link realized

- Technical context map, section 1, Subdomain connections: "Reference architectures & patterns | Reliability & observability practices (both ways) | observability patterns; notice that an architecture is withdrawn and its pattern revised or withdrawn; consultation on a pattern by the Observability tooling engineer role, before it is approved, back | Architectures include how to observe them (open register decision tech-077)" (`ontologies/technical/domain-models/context-map.md`).

Both subdomains are in the Technical Team, so only the Technical context map shows the link. It crosses from Architecture & Standards to Delivery Practices & Tooling; the domain coupling table records "Architecture & Standards → Delivery Practices & Tooling" as customer–supplier; consultation on an observability pattern comes back as the customer's input in the same relation (fifth open register, tech5-056 point 3).

## Owner

Reference architectures & patterns subdomain, Architecture & Standards domain, Technical Team. It owns the meaning of an observability pattern. Reliability & observability practices is its customer and owns the practices it makes from a pattern (Observability pattern adoption). A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| An observability pattern | How a team can observe a reference architecture once it is running, recorded with the architecture it describes | no | Once the Reference architect has approved it (capability contract, precondition 3 and guarantee 1) |
| Notice that a reference architecture is withdrawn and its pattern revised or withdrawn | Which architecture is withdrawn, and whether its observability pattern is revised or withdrawn | no | When a retired architecture is withdrawn (Architecture & Standards 12; R-50) |

A drafted or declined pattern is not exposed (capability contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Consultation on a pattern by the Observability tooling engineer role | A view on the pattern, given to Reference architectures & patterns before the pattern is approved (the return flow that makes this row two-way; decided in the open register, tech-077) | no | Before the Reference architect approves the pattern |

## Permitted interactions

This is an agreed message between two Technical Team domains, supplier to customer. It is not an approval gate in either direction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Reference architectures & patterns | Make approved patterns available; say what a pattern is for | Make a drafted or declined pattern available; make a pattern binding on any team; install, operate or monitor anything in a product |
| Reliability & observability practices | Read approved patterns and draft practices from them (Observability pattern adoption); be consulted on a pattern, through the Observability tooling engineer role, before it is approved | Treat a drafted pattern as approved; treat a pattern or a practice as binding on a team |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Observability pattern | tech | Proposed term; what a pattern contains is not defined |
| *Proposed.* Reference architecture | tech | Proposed term; what it contains is not defined |
| Observability practice | tech | The receiving side's term for what it makes from a pattern |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A pattern is asked for and none has been approved for the reference architecture | `tech.not-found.no-observability-pattern-described` | Waits for, or asks for, a pattern (Observability pattern design) |
| A drafted pattern is read as made available | `tech.not-ready.observability-pattern-not-approved` | Waits for the Reference architect's approval |
| A pattern is treated as binding on a team | `tech.declined.observability-pattern-is-not-a-requirement` | Looks to approved standards for requirements |

## Links

- Capability contracts on each side: [`observability-pattern-design`](observability-pattern-design.md) (owning side); [`observability-pattern-adoption`](observability-pattern-adoption.md) (receiving side, precondition 1).
- Specifications: [`../specifications/observability-pattern-design.feature`](../specifications/observability-pattern-design.feature); [`../specifications/observability-pattern-adoption.feature`](../specifications/observability-pattern-adoption.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose and Decisions from review "Who approves technical standards?"

## Open questions

1. What a pattern contains (capability entry, open question 1): the Exposed row cannot say more until it is defined.
2. Closed (open register, tech-077): the Observability tooling engineer role is consulted on a pattern before it is approved, which makes the row two-way; the Required row records it. How the consultation is asked and recorded is not stated in the decision.
3. Whether anything comes back: a team's monitoring need reported to Reliability & observability practices (`tech:journey/monitoring-tooling-lifecycle`, trigger) has no row back to Reference architectures & patterns.
4. Personal data a pattern may tell a team to capture, and which Business Support policy applies (capability entry, open question 5).
