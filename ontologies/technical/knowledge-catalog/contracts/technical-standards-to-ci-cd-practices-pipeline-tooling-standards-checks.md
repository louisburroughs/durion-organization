---
id: tech:catalog/contract/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technical-standards
  to: tech:subdomain/ci-cd-practices-pipeline-tooling
  carries: "standards checks"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes:
  - tech:subdomain/technical-standards
  - tech:subdomain/ci-cd-practices-pipeline-tooling
  - tech:capability/standards-check-definition
sources:
  - "ontologies/technical/domain-models/context-map.md (section 1: Technical standards | CI/CD practices & pipeline tooling | standards checks | Pipelines reject missing or stale documentation and permissions; section 2: Knowledge Engineering, AI & Agent Engineering, Architecture & Standards to Delivery Practices & Tooling, customer-supplier)"
  - "ontologies/technical/domain-models/domain-map.md (Technical standards; CI/CD practices & pipeline tooling; Decisions from review, 'Who approves technical standards?')"
  - tech:catalog/capability/standards-check-definition
  - tech:catalog/specification/standards-check-definition
  - tech:catalog/contract/standards-check-definition
  - tech:catalog/contract/documentation-and-permissions-checks
---

# Technical standards to CI/CD practices & pipeline tooling, standards checks: cross-domain contract

Promises CI/CD practices & pipeline tooling that every standards check definition it receives states, in testable form, only what Standards approved, confirmed by the Standards proposer; and leaves to CI/CD practices & pipeline tooling how the check is implemented and offered to teams.

## Context-map link realized

- Technical context map, section 1: "Technical standards | CI/CD practices & pipeline tooling | standards checks | Pipelines reject missing or stale documentation and permissions" (`ontologies/technical/domain-models/context-map.md`).

The link is inside the Technical Team, between two domains (Architecture & Standards and Delivery Practices & Tooling), so only the Technical context map shows it. The coupling is customer–supplier: "Ontology checks, contracts, MCP generation and standards all end up as pipeline tooling" (section 2). The graph agrees on the destination (`tech:capability/standards-check-definition` relates to `tech:subdomain/ci-cd-practices-pipeline-tooling`, "implementation of the standards checks in pipeline tooling").

## Owner

Technical standards (Architecture & Standards) owns the meaning of a standards check definition: what an approved standard requires, in testable form. CI/CD practices & pipeline tooling (Delivery Practices & Tooling) is its customer and owns the check it implements and the tooling teams run. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A confirmed standards check definition | What an approved standard requires, in a form a pipeline check can test, confirmed by the Standards proposer | no | Once the Standards proposer has confirmed it (capability contract, precondition 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | The row runs one way; whether CI/CD practices & pipeline tooling reports what it can test, or that a definition cannot be implemented, is not recorded | no | Open (open question 2) |

## Permitted interactions

Kind of interface: an **agreed message** between two domains of the same team ("Between domains, only agreed messages cross"), in a customer–supplier coupling. It is not a Product Team interface, and nothing on it binds a Product Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technical standards | Make a confirmed definition available; say what in the approved standard it tests | Add a requirement the approved standard does not hold; change a standard; run a check in a team's pipeline; decide whether a check is mandatory |
| CI/CD practices & pipeline tooling | Implement the definition as a check and offer it with help | Treat a draft or unconfirmed definition as a definition; test for more than the definition states; treat a check as binding beyond the approved standard |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Standards check definition | tech | Draft glossary term |
| *Proposed.* Approved standard | Product Team (candidate term) | The Product Team glossary notes the Management glossary may be the better home |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A definition is asked for that the Standards proposer has not confirmed | `tech.not-ready.standards-check-definition-not-confirmed` | Waits for it |
| A definition is asked for and none exists for the standard meant | `tech.not-found.standards-check-definition-not-found` | Checks which standard is meant |
| A definition is asked to require more than the approved standard | `tech.declined.standards-check-definition-adds-no-requirement` | Implements only what is defined; a change goes through Standards |
| *Proposed.* A check is to be made mandatory in team pipelines | `tech.undecided.standards-check-mandatory-or-offered` | Stops and raises the open question |

## Links

- Capability contracts on each side: Technical standards: [`standards-check-definition`](standards-check-definition.md). CI/CD practices & pipeline tooling: [`documentation-and-permissions-checks`](documentation-and-permissions-checks.md).
- Specifications: [`../specifications/standards-check-definition.feature`](../specifications/standards-check-definition.feature)
- Rules: none in a catalog.
- Decisions: Technical domain map, Decisions from review, "Who approves technical standards?"; scope decision "DevOps, CI/CD & reliability".

## Open questions

1. Whether a check may be made mandatory in Product Team pipelines, or is offered only (`tech:journey/documentation-and-permissions-check-rollout`, stage 4 gap). The row's reason ("Pipelines reject missing or stale documentation and permissions") does not settle it. Needs agreement from `tech-delivery-practices-tooling`.
2. Whether anything comes back (what the tooling can test, or that a definition cannot be implemented), and by which link. Needs agreement from `tech-delivery-practices-tooling`.
3. The row's reason names documentation and permissions only; whether it also carries checks for the AI agent and the backup and recovery requirements the graph description names is not stated.
