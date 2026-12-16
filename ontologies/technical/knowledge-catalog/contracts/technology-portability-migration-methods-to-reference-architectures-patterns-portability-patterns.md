---
id: tech:catalog/contract/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technology-portability-migration-methods
  to: tech:subdomain/reference-architectures-patterns
  carries: "portability patterns"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technology-portability-migration-methods, tech:subdomain/reference-architectures-patterns]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/capability/portability-pattern-capture, tech:catalog/specification/portability-pattern-capture, tech:catalog/contract/portability-pattern-capture, tech:catalog/contract/pattern-catalog-curation, tech:catalog/policy/one-register-of-recommendations-and-adoptions]
---

# Technology portability & migration methods to Reference architectures & patterns, portability patterns: cross-domain contract

Promises Reference architectures & patterns that every portability pattern it receives has been approved by the Portability method steward and comes with the transfer records it draws on; and leaves to Reference architectures & patterns whether and how its architectures use it.

## Context-map link realized

- Technical Team context map, section 1: "Technology portability & migration methods | Reference architectures & patterns | portability patterns | Portability lessons shape reference architectures" (`ontologies/technical/domain-models/context-map.md`).

The link is inside the Technical Team, between two domains (Experimentation & Innovation and Architecture & Standards), so only the Technical context map shows it. The coupling recorded between the two domains is customer–supplier, with the reason "Packaged components join the reusable frameworks" (section 2); no reason is recorded there for portability patterns (open question 2). The graph agrees on the destination (`tech:capability/portability-pattern-capture` relates to `tech:subdomain/reference-architectures-patterns`, "destination of portability patterns").

## Owner

Technology portability & migration methods (Experimentation & Innovation) owns the meaning of a portability pattern. Reference architectures & patterns (Architecture & Standards) is its customer and owns its reference architectures and pattern catalog. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/portability-pattern-capture`. On the receiving side, `tech:journey/migration-method-development`, stage 5, and `tech:journey/reference-architecture-lifecycle`, stage 1, name Pattern catalog curation (`tech:capability/pattern-catalog-curation`), which receives the pattern (its contract, Inputs "An approved portability pattern").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| An approved portability pattern | A lesson of technology transfers, approved by the Portability method steward, with the transfer records it draws on | no | *Proposed:* Once the Portability method steward has approved it (capability contract, precondition 2). Offered for the pattern catalog only once generalized beyond one team and used in at least one product, and marked "ontology check missing" where its transfers were not checked against the product's catalog and graph from before the transfer (Experimentation & Innovation 10) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | The row runs one way; whether Reference architectures & patterns reports which patterns it uses is not recorded | no | Open (open question 3) |

## Permitted interactions

Kind of interface: an **agreed message** between two domains of the same team ("Between domains, only agreed messages cross", design principle 4), in a customer–supplier coupling. It is not a Product Team interface, and nothing on it binds a Product Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technology portability & migration methods | Make an approved pattern available with its transfer records | Change a reference architecture or the pattern catalog; propose a standard; require a pattern of any team; record a pattern as a recommendation (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`) |
| Reference architectures & patterns | Use a pattern in its reference architectures and pattern catalog, or not | Treat a pattern as binding on a team (only Standards-approved standards bind, Technical domain map, purpose); catalogue a portability pattern before it is generalized beyond one team and used in at least one product, or as preserving an ontology before the ontology check (Experimentation & Innovation 10); *Proposed:* treat a drafted or declined pattern as a pattern |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Portability pattern | Technical Team | In the glossary (proposed term, draft) |
| *Proposed.* Transfer record | Technical Team | In the glossary (proposed term, draft): a judged trial or a record of support |
| Migration method | Technical Team | In the glossary (draft) |
| Pattern | none | In the Architecture & Standards shared kernel ("Pattern, decision, standard, component", context map, section 2); no glossary entry. Whether a portability pattern is a kind of it is open (open question 1) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A pattern is asked for that has not been approved | `tech.not-ready.portability-pattern-not-approved` | Waits for the approval |
| *Proposed.* A pattern is asked for and none has been approved for the subject meant | `tech.not-found.portability-pattern-not-found` | Checks which pattern is meant |
| Technology portability & migration methods is asked through this link to change a reference architecture, propose a standard or require a pattern | `tech.declined.outside-portability-pattern-capture` | Decides its own architectures; uses the standards path for a standard |

## Links

- Capability contracts on each side: [`portability-pattern-capture.md`](portability-pattern-capture.md). Reference architectures & patterns: [`pattern-catalog-curation.md`](pattern-catalog-curation.md).
- Specifications: [`../specifications/portability-pattern-capture.feature`](../specifications/portability-pattern-capture.feature)
- Rules: [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose and Decisions from review "Who approves technical standards?"

## Open questions

1. Whether a portability pattern is a kind of the Architecture & Standards "pattern", with the same meaning. Needs agreement from `tech-architecture-standards`.
2. The coupling's recorded reason concerns packaged components only; whether portability patterns ride on the same customer–supplier coupling is not stated. Needs agreement from `tech-architecture-standards`.
3. Whether anything comes back (which patterns were used), and by which link. Needs agreement from `tech-architecture-standards`.
