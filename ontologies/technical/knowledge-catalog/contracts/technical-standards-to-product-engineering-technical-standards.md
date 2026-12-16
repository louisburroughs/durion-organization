---
id: tech:catalog/contract/technical-standards-to-product-engineering-technical-standards
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technical-standards
  to: pt:subdomain/product-engineering
  carries: "technical standards"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technical-standards, pt:subdomain/product-engineering, tech:capability/standards-publication-and-guidance]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/technical/domain-models/journey-map.md, tech:catalog/capability/standards-publication-and-guidance, tech:catalog/specification/standards-publication-and-guidance, tech:catalog/contract/standards-publication-and-guidance, mgmt:catalog/contract/standards-to-product-engineering-approved-standards, pt:catalog/contract/architecture-and-framework-selection, "ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-032, tech3-047)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-070)"]
---

# Technical standards to Product engineering, technical standards: cross-domain contract

Promises each Product Team help to meet the approved standards, and proposals shown only as advice; it is help with a published constraint, never an approval gate. The approved standard itself reaches the team from Standards on its own row.

## Context-map link realized

- Technical Team context map, Product Teams: "Technical standards | technical standards; a request for a standard, a revision or a retirement, into the one intake (Q-123; open register 3, tech3-032) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Product engineering | technical standards; a request for a standard, a revision or a retirement, into the one intake (Q-123; open register 3, tech3-032) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree on the wording and the direction. The row carries guidance to meet approved standards and proposals shown as advice (Architecture & Standards 5; tech3-047). The approved standard reaches the team on a separate row, from Standards ("approved standards"; `mgmt:catalog/contract/standards-to-product-engineering-approved-standards`).

## Owner

Technical standards (Technical Team, Architecture & Standards) owns the meaning of the guidance and of the advice marking. Product engineering (Product Team) is its customer. What an approved standard says, and which version is in force, is owned by Standards (Management Team), not here. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/standards-publication-and-guidance`. Receiving capability: `pt:capability/architecture-and-framework-selection` (in `tech:journey/technical-standard-proposal`, stage 8).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Guidance to meet an approved standard | Help to meet the standard, naming the approved standard and version it helps with and the testable checks (steward survey, Architecture & Standards 5) | no | Once Standards has approved and published the standard (capability contract, precondition 1 and guarantee 1) |
| A proposal marked as advice | A proposed standard Standards has not decided, shown as advice that binds nobody; marked "returned", with the reason, when Standards has returned it (Architecture & Standards 5) | no | From the proposal's submission to Standards until Standards decides (capability contract, precondition 2; third open register, tech3-047) |

The approved text is not exposed here: Standards publishes it, on its own row (Architecture & Standards 5).

## Required

Nothing for guidance or advice: the team does not need to ask to receive them. A team's question on meeting a standard has no row into Technical standards (Open questions 3).

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A request for a standard, a revision or a retirement | That the Product Team asks for one, and why, into the one intake in Technical standards (`tech:operation/standards-proposal-drafting/record-standard-request`). Sent by `pt:operation/architecture-and-framework-selection/request-standard-change` (a command; not `request-standards-exception`, which goes to the Management Team's exception handling); nothing is approved first, and no event is sent or consumed (fourth open register, pt4-070). A request channel, never an approval gate | no | When the team asks (third open register, tech3-032: this row is widened to two-way to carry it) |

## Permitted interactions

Kind of interface: help with a published constraint, open to every Product Team (Technical context map, section 2, Management Team to Product Teams, conformist, "approved standards only"; Product Team context map, design principle 3). It is never an approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technical standards | Publish guidance to meet an approved standard; show a proposal marked as advice | Show a proposal as binding; add a requirement the approved standard does not hold; approve, refuse or gate a team's choice; decide an exception |
| Product engineering | Use the guidance and the advice as it chooses; work within the approved standards; ask Standards for an exception on the separate link; ask Technical standards for a standard, a revision or a retirement (tech3-032) | Treat a proposal or guidance as binding beyond the approved standard (Technical context map, "Proposals that aren't approved stay advice") |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Approved standard | Management and Product Team glossaries | Used as defined there |
| Proposed standard | Technical Team glossary | Used as defined there |
| *Proposed.* Advice (as opposed to approval) | Business Support glossary | Defined for Business Support's advice; used here in the same sense. Whether the Technical Team's advice should have its own entry is reported in the run notes |
| *Proposed.* Standards guidance | Not in a glossary | Proposed term, reported in the run notes |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Guidance is asked for a standard Standards has not approved | `mgmt.not-ready.standard-not-approved` | Treats what it has as advice until Standards approves it |
| A proposal is presented as binding | `tech.declined.standard-proposal-binds-no-team` | Treats it as advice |
| Guidance is taken as adding a requirement or as approving a choice | `tech.declined.standard-guidance-adds-no-requirement` | Decides within the approved standard; asks Standards for an exception if needed |
| *Proposed.* Guidance is asked for and none exists | `tech.not-found.standard-guidance-not-found` | Checks which standard is meant, or works from the approved standard |
| *Proposed.* A team's question is to be sent and no row carries it | `tech.undecided.standards-question-route-not-defined` | Either side stops and raises the open question |

## Links

- Capability contracts on each side: Technical Team: [`standards-publication-and-guidance.md`](standards-publication-and-guidance.md). Product Team: [`architecture-and-framework-selection`](../../../product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md).
- Specifications: [`../specifications/standards-publication-and-guidance.feature`](../specifications/standards-publication-and-guidance.feature)
- Rules: none in a catalog.
- Decisions: Technical domain map, Decisions from review, "Who approves technical standards?"

## Open questions

1. **What the row carries.** Settled (Architecture & Standards 5; tech3-047): both guidance to meet an approved standard and proposals marked as advice; the approved text comes from Standards on its own row.
2. **The boundary with Standards' row.** Decided (steward survey, Architecture & Standards 5): Standards publishes the approved text on its own row; this row carries guidance naming the testable checks, and advice. `mgmt:catalog/contract/standards-to-product-engineering-approved-standards`, open question 3, is for `mgmt-shared-operations` to close.
3. **Questions from teams.** The row is one-way; the graph's mode reason has AI answering teams' questions. No row carries a question into Technical standards.
4. **New versions.** How long a team has to move to a new version (`mgmt.undecided.standard-version-and-transition-rules`).
