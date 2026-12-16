---
id: tech:catalog/contract/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technology-portability-migration-methods
  to: mgmt:subdomain/shared-services-management
  carries: "The method for a mandatory change every team must make by a fixed date"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technology-portability-migration-methods, mgmt:subdomain/shared-services-management]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, tech:catalog/capability/cross-team-migration-method, tech:catalog/specification/cross-team-migration-method, tech:catalog/contract/cross-team-migration-method, mgmt:catalog/contract/mandatory-cross-team-change-coordination, mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management, ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md]
---

# Technology portability & migration methods to Shared services management, the method for a mandatory change: cross-domain contract

Promises the Management Team that the method it receives for a mandatory change was decided by a person in the Technical Team's Technology portability & migration methods, for a change Shared services management has declared, and leaves declaring, dating and tracking the change to Shared services management and the work to each team.

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Technology portability & migration methods | A declared mandatory change that starts the method; the method for a mandatory change every team must make by a fixed date | Two-way" (`ontologies/technical/domain-models/context-map.md`; widened before the third open register, confirmed by tech3-043).
- Management Team context map, Other Durion teams: "Technical Team | Shared services management | A declared mandatory change out, which starts the method; the method for a mandatory change every team must make by a fixed date back | Two-way" (`ontologies/management/domain-models/context-map.md`).

Both maps mark the row two-way. The Management map names the Technical Team and no subdomain; the sending subdomain is taken from the Technical map.

## Owner

Technology portability & migration methods (Technical Team, Experimentation & Innovation) owns the meaning of the method. Shared services management (Management Team, Shared Operations) is its customer and owns what follows: declaring the change when its basis is an approved standard or a vendor exit (by Management Team consensus, Shared Operations 4), publishing every declared change, including those Compliance declares from a legal obligation, with its fixed date, and tracking it to that date (conflict 13). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/cross-team-migration-method`. Receiving capability: `mgmt:capability/mandatory-cross-team-change-coordination` (its contract's input "The method for the change", "after declaration").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The method for the change | How each team makes the declared change in its own product | no | Once the change is declared, the Portability method steward has decided the method and Technology transfer experiments has tried it without the trial being declined (capability contract, preconditions 1 and 2; Experimentation & Innovation 8) |
| Notice that the method is late | That the method cannot be ready by the fixed date; no untried or undecided method is supplied in its place | no | When the method cannot be ready by the fixed date |
| *Proposed.* That no method has been supplied yet | That nothing has been supplied for a declared change | no | On asking |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The declared mandatory change and its fixed date | That a change is mandatory, what it is and by when | no | Before the method is supplied. Carried on the same row, now two-way (tech3-043, third open register; open question 1) |

## Permitted interactions

Kind of interface: an **agreed message** from the Technical Team to the Management Team. It is not an approval gate in either direction: no source has Shared services management approve the method, and the method is not an approval of any team's plan (Management contract, guarantee 4).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technology portability & migration methods | Supply the method for a declared change once the Portability method steward has decided it and its trial was not declined; say whether a method has been supplied | Declare the change, set or move its date, track it, run it or do its work in a product (Technical domain map, Decisions from review; Management policy, points 1 to 3); select the replacement vendor (`tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`); supply the tooling (CI/CD practices & pipeline tooling) |
| Shared services management (Management Team) | Receive the method; ask whether a method has been supplied | Make the method itself (Management contract, guarantee 6) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Mandatory cross-team change | Management Team and Technical Team | Both glossaries hold it, in different words: the Management entry says "every Product Team", the Technical entry "every team". *Proposed:* Which is meant is open (open question 3) |
| Fixed date (of a mandatory change) | Management Team and Technical Team | Both glossaries hold it; the Management entry says "every Product Team" |
| *Proposed.* Method for a mandatory change | Technical Team | In the glossary (proposed term, draft) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A method is asked for a change that has not been declared or dated | `tech.not-ready.mandatory-change-not-declared` | Declares the change with its fixed date; the method follows |
| A method is expected and the Portability method steward has not decided it | `tech.not-ready.migration-method-not-decided` | Waits, or asks when it will be supplied |
| *Proposed.* A method is asked for and none has been supplied | `tech.not-found.migration-method-not-found` | Asks which change is meant, or waits |
| The Technical Team is asked through this link to run, track or do the work of the change | `tech.declined.running-or-tracking-a-mandatory-change` | Tracks the change itself; each team does the work |
| The method is asked to be made binding on a team | `tech.declined.migration-method-offered-not-required` | Only the change by the fixed date binds; the method is offered, and a team may make the change its own way. A method that must bind goes to the standards path (Experimentation & Innovation 8; Architecture & Standards 14) |
| *Proposed.* It is needed whether the change reaches Business Support or the Technical Team | `mgmt.undecided.mandatory-change-team-scope` | Either side stops and raises the open question |

## Links

- Capability contracts on each side: [`cross-team-migration-method.md`](cross-team-migration-method.md); Management Team: [`mandatory-cross-team-change-coordination`](../../../management/knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md).
- Specifications: [`../specifications/cross-team-migration-method.feature`](../specifications/cross-team-migration-method.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md); [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)
- Decisions: Technical domain map, Decisions from review, "Does the Technical Team run a mandatory cross-team change ...?" and "Which Technical Team subdomain supplies the method and tooling ...?"; Management domain map, Decisions from review, "Who runs a change that every Product Team must make by a fixed date?"

## Open questions

1. *Settled* (tech3-043, third open register, 10 December 2026): the Technical context map's row is two-way, "A declared mandatory change that starts the method; the method for a mandatory change every team must make by a fixed date"; the declared change and its date reach the Technical Team on it. Still to do: the `carries` field gives the method only; no event id is defined for the declaration; the Management contract's open question 4 should be closed on its side.
2. How the method reaches the teams that must make the change: *settled* (fourth open register, tech4-073 link 1, option A, 11 December 2026): the method reaches the Product Teams as help to meet the change, on the widened Product Team row "technology transfer support; the method for a mandatory change, as help to meet it" (`technology-portability-migration-methods-to-product-engineering-technology-transfer-support`). This row stays as it is, for the declared change and the method.
3. "Every team" (both context maps) or "every Product Team" (Management decision and glossary).
4. Settled (Experimentation & Innovation 8; Architecture & Standards 14): only the change by the fixed date binds a team; the method is offered and is supplied only after a trial. `tech.undecided.migration-method-binding-on-teams` is no longer raised here (open register 2, confirmation point 16).
5. Needs agreement from `mgmt-shared-operations`: the Management side is stated only as its context map and its contract of Mandatory cross-team change coordination state it.
