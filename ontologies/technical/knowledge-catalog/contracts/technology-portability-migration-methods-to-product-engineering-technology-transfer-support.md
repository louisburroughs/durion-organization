---
id: tech:catalog/contract/technology-portability-migration-methods-to-product-engineering-technology-transfer-support
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technology-portability-migration-methods
  to: pt:subdomain/product-engineering
  carries: "technology transfer support; the method for a mandatory change, as help to meet it"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technology-portability-migration-methods, pt:subdomain/product-engineering]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/capability/technology-transfer-support, tech:catalog/specification/technology-transfer-support, tech:catalog/contract/technology-transfer-support, tech:catalog/contract/cross-team-migration-method, mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management, tech:catalog/policy/one-register-of-recommendations-and-adoptions, ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md]
---

# Technology portability & migration methods to Product engineering, technology transfer support: cross-domain contract

Promises every Product Team that moves its own application to another technology, or applies the method for a declared mandatory change, guidance on request from Technology portability & migration methods; and promises that the team keeps the work and the decisions, and that nothing on this link approves, requires, runs or tracks anything in the team's product.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Technology portability & migration methods | technology transfer support; the method for a mandatory change, as help to meet it (fourth open register, tech4-060 and tech4-073 link 1) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Product engineering | technology transfer support; the method for a mandatory change, as help to meet it (fourth open register, tech4-060) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The fourth open register (tech4-073 link 1, option A, settled by consent, 11 December 2026) widened the row in both maps to "technology transfer support; the method for a mandatory change, as help to meet it"; both maps mark it two-way. The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map, and the Technical graph agrees (`tech:capability/technology-transfer-support` relates to `pt:subdomain/product-engineering`, "carrying out of the transfer for the product"). Neither map says what flows back (open question 1).

## Owner

Technology portability & migration methods (Technical Team, Experimentation & Innovation) owns the meaning of the guidance and of the migration methods it rests on. Product engineering (Product Team, Product Development) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/technology-transfer-support`. No Product Team capability contract is named as the receiver; `tech:journey/product-technology-transfer-support`, stage 3, names Feature implementation, Customer environment and data migration and Release planning and rollback for the team's own work (open question 2).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Transfer guidance | The Portability method steward's guidance for the team's own transfer: a matched migration method, analysis and examples | no | When the team asks, once it has decided to transfer or a mandatory change has been declared and its method supplied (capability contract, preconditions 1 and 2) |
| The method for a mandatory change | The method Cross-team migration method supplied for a declared change, offered as help to meet it; the team may make the change its own way | no | Once the method is supplied (`tech:catalog/contract/cross-team-migration-method`, guarantee 9; tech4-073 link 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team's request for help | That the team asks for help with its transfer or with applying the method | no | Always |
| The team's decision to transfer | That the team has decided, by its own consensus, to move its application | no | For a team's own transfer |
| *Proposed.* What the team reports back | What the team's transfer taught | no | Open: the row is two-way, but what comes back is not recorded (open question 1) |

## Permitted interactions

Kind of interface: a **service** the Technical Team offers every Product Team (Technical context map, section 2, "Experimentation & Innovation → Product Teams, Open host service"). It is never an approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technology portability & migration methods | Give guidance a person holding the Portability method steward role has given; *Proposed:* record the support given with the team and the method | Do the transfer or the change in the team's product; run anything in production; track a mandatory change to its date (Management policy, points 1 to 3); approve, require or stop the team's transfer or plan; record a recommendation (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`) |
| Product engineering | Ask for help or not; take the guidance or the method for a mandatory change or not; carry out its transfer or the change in its own product | Nothing on this link binds the team; only Standards-approved standards bind (Technical domain map, purpose). The method for a mandatory change does not bind; only the change by the fixed date does (open question 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Migration method | Technical Team | In the glossary (draft). The Product Team glossary has no entry |
| Method for a mandatory change | Technical Team | In the glossary (draft) |
| *Proposed.* Technology transfer | Technical Team | In the glossary (proposed term, draft): a team moving its own application from one technology to another. The Product Team glossary has no entry |
| *Proposed.* Transfer guidance | Technical Team | In the glossary (proposed term, draft) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Help during a transfer is asked for before the team has decided to transfer and with no declared mandatory change | `tech.not-ready.team-has-not-decided-to-transfer` | Decides by its own consensus, then asks again |
| Help with a mandatory change is asked for and no method has been supplied | `tech.not-found.migration-method-not-found` (existing) | Waits for the method |
| The Technical Team is asked through this link to do the transfer or the change in the product, or to run or track it | `tech.declined.running-or-tracking-a-mandatory-change` (existing) | Does its own work; Shared services management tracks a mandatory change |
| The Technical Team is asked through this link to approve, require or stop the team's transfer or plan | `tech.declined.outside-technology-transfer-support` | Decides itself |

## Links

- Capability contracts on each side: [`technology-transfer-support.md`](technology-transfer-support.md); [`cross-team-migration-method.md`](cross-team-migration-method.md) for the method supplied. Product Team: none named (open question 2).
- Specifications: [`../specifications/technology-transfer-support.feature`](../specifications/technology-transfer-support.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police") and Decisions from review "Does the Technical Team run a mandatory cross-team change ...?"

## Open questions

1. **What flows back.** Both maps mark the row two-way and neither says what comes back. *Proposed* reading: the team's request and what its transfer taught, for Portability pattern capture. Needs agreement from `pt-product-development`.
2. Which Product Team capability receives the guidance; the team's own transfer work uses Feature implementation, Customer environment and data migration and Release planning and rollback (`tech:journey/product-technology-transfer-support`, stage 3). Needs agreement from `pt-product-development`.
3. Settled: the method for a mandatory change does not bind a team; only the change by the fixed date does (Experimentation & Innovation 8; Architecture & Standards 14; a request to make it binding is declined with `tech.declined.migration-method-offered-not-required`). Still open: whether the change reaches teams other than Product Teams (`mgmt.undecided.mandatory-change-team-scope`); this link reaches Product Teams only.
4. Needs agreement from `pt-product-development`: the Product Team side is stated only as its context map states it.
