---
id: tech:catalog/contract/technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technical-standards
  to: tech:subdomain/reliability-observability-practices
  carries: "the check definitions of the approved backup and recovery requirements"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes:
  - tech:subdomain/technical-standards
  - tech:subdomain/reliability-observability-practices
  - tech:capability/standards-check-definition
  - tech:capability/backup-and-recovery-practice
sources:
  - "ontologies/technical/domain-models/context-map.md (section 1: Reliability & observability practices (both ways) | Technical standards | drafted backup and recovery requirements, for submission; the check definitions of the approved requirements back, sent by Standards check definition; fourth open register, tech4-058)"
  - "ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-031, option A: a cross-domain contract for the back direction only)"
  - "ontologies/management/domain-models/reviews/open-register-5/round-1/tech-delivery-practices-tooling.md (tech5-031, candidate wording A)"
  - tech:catalog/contract/standards-check-definition
  - tech:catalog/contract/backup-and-recovery-practice
  - tech:catalog/contract/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks
---

# Technical standards to Reliability & observability practices, backup and recovery check definitions: cross-domain contract

Promises Reliability & observability practices that every check definition of the approved backup and recovery requirements it receives states, in testable form, only what Standards approved, confirmed by the Standards proposer; and leaves to Reliability & observability practices how its backup and recovery practice is shown to meet them.

## Context-map link realized

- Technical context map, section 1: "Reliability & observability practices (both ways) | Technical standards | drafted backup and recovery requirements, for submission; the check definitions of the approved requirements back, sent by Standards check definition" (`ontologies/technical/domain-models/context-map.md`; fourth open register, tech4-058).

This contract covers the back direction only (fifth open register, tech5-031, option A). The forward direction (drafted requirements, for submission) has no cross-domain contract; no source asks for one. The link is inside the Technical Team, between two domains (Architecture & Standards and Delivery Practices & Tooling), so only the Technical context map shows it. It carries the same guarantees as the route from the same sender to CI/CD practices & pipeline tooling ([`technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks`](technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks.md)).

## Owner

Technical standards (Architecture & Standards) owns the meaning of a check definition: what an approved backup and recovery requirement requires, in testable form. Reliability & observability practices (Delivery Practices & Tooling) is its customer and owns the backup and recovery practice and tooling it offers as meeting the requirements. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A confirmed check definition of an approved backup and recovery requirement | What the approved requirement requires, in a form against which a practice can be shown to meet it, confirmed by the Standards proposer | no | Once the Standards proposer has confirmed it (`standards-check-definition`, precondition 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing on this direction | The drafted requirements travel the other way on the same row, without a cross-domain contract | no | Not applicable |

## Permitted interactions

Kind of interface: an **agreed message** between two domains of the same team ("Between domains, only agreed messages cross"). It is not a Product Team interface, and nothing on it binds a Product Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technical standards | Make a confirmed definition available; say which approved requirement it tests | Add a requirement the approved requirements do not hold; change a standard; run a check in a product |
| Reliability & observability practices | Read the definition and show its practice against it | Treat a draft or unconfirmed definition as a definition; treat a requirement as approved that Standards has not approved; test for more than the definition states |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Standards check definition | tech | Draft glossary term |
| *Proposed.* Approved standard | Product Team (candidate term) | The Product Team glossary notes the Management glossary may be the better home |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A definition is asked for that the Standards proposer has not confirmed | `tech.not-ready.standards-check-definition-not-confirmed` | Waits for it |
| A definition is asked for and none exists for the requirement meant | `tech.not-found.standards-check-definition-not-found` | Checks which requirement is meant |
| A definition is asked to require more than the approved requirement | `tech.declined.standards-check-definition-adds-no-requirement` | Uses only what is defined; a change goes through Standards |

## Links

- Capability contracts on each side: Technical standards: [`standards-check-definition`](standards-check-definition.md). Reliability & observability practices: [`backup-and-recovery-practice`](backup-and-recovery-practice.md) (input "Check definitions for the approved requirements").
- Specifications: [`../specifications/standards-check-definition.feature`](../specifications/standards-check-definition.feature), [`../specifications/backup-and-recovery-practice.feature`](../specifications/backup-and-recovery-practice.feature)
- Rules: none in a catalog.
- Decisions: fourth open register, tech4-058 (the row widened to both ways); fifth open register, tech5-031 (this contract).

## Open questions

1. Whether anything comes back on this row besides the drafted requirements (for example, that a definition cannot be shown in practice), and by which link. Not recorded. Needs agreement from `tech-delivery-practices-tooling`.
