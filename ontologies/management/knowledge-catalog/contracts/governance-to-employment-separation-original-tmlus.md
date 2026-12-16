---
id: mgmt:catalog/contract/governance-to-employment-separation-original-tmlus
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: mgmt:subdomain/employment-separation
  carries: "Original TMLUs for termination cases"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - mgmt:subdomain/employment-separation
  - mgmt:capability/tmlu-procedure-stewardship
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Employment & separation; section 2, Strategy & Governance to Human Resources)
  - ontologies/management/domain-models/domain-map.md (Governance; Employment & separation; Decisions from review, "Who owns the TMLU procedures?")
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/termination-tmlu-custody)
  - mgmt:catalog/capability/tmlu-procedure-stewardship
  - mgmt:catalog/specification/tmlu-procedure-stewardship
  - mgmt:catalog/contract/tmlu-procedure-stewardship
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-065)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (2, 16)
---

# Original TMLUs for termination cases: cross-domain contract

The original TMLU of the member concerned is supplied from Governance to Employment & separation when a case may lead to termination, and to nobody else. The original is personal data: this contract names it by kind only, and the record is held outside this repository.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Governance | Employment & separation | Original TMLUs for termination cases | A termination case draws on the original TMLU |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 gives the pattern from Strategy & Governance to Human Resources as published language with an anti-corruption layer in Human Resources, and says no personal data flows back.

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It holds the originals and owns what is exposed. Employment & separation (Human Resources domain) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/tmlu-procedure-stewardship` (graph edge to Employment & separation, "use of original TMLUs in termination cases"). Receiving capability: `mgmt:capability/termination-decision`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The original TMLU of the member concerned | The member's original Team Member Letter of Understanding | yes; held in Governance | When a case that may lead to termination is open and the original is held in Governance (stewardship contract, guarantees 4 and 5) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| That a case that may lead to termination is open, and which member it concerns | A fact about the case; never its grounds | yes; held in Employment & separation | Before an original is supplied, and only once the member has been told that the case has started (Q-036; Board answer C-01) |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Employment & separation | Ask for the original TMLU of the member a case concerns, and use it in the termination decision | Ask for an original where no case that may lead to termination is open |
| Governance | Supply the original for the case | Supply an original or its content to anyone else; decide anything about the case; ask for the grounds of the case |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Original TMLU | Management | The original held in Governance for a case that leads to termination |
| TMLU (Team Member Letter of Understanding) | Product Team | The member agreement |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| An original is asked for and Governance holds none for the member | `mgmt.not-found.original-tmlu-not-held` | Employment & separation's own `mgmt.not-ready.original-tmlu-not-obtained` applies; the member's own team, whichever team it is, hands the original over once the case is open (Confirmation 2, 10 December 2026) |
| An original is asked for and no case that may lead to termination is open | `mgmt.declined.original-tmlu-for-termination-cases-only` | Nothing is supplied |

## Links

- Capability contracts on each side: Governance: [`tmlu-procedure-stewardship`](tmlu-procedure-stewardship.md). Employment & separation: [`termination-decision`](termination-decision.md).
- Specifications: [`../specifications/tmlu-procedure-stewardship.feature`](../specifications/tmlu-procedure-stewardship.feature)
- Rules: [`../policies/tmlu-procedures-and-originals-sit-in-governance.md`](../policies/tmlu-procedures-and-originals-sit-in-governance.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review, "Who owns the TMLU procedures?"; "Who owns employment termination?".

## Open questions

1. *Settled* (Confirmation 2 of the second open register, The Board, 10 December 2026): each team keeps its own originals, Product Teams and Business Support included; Governance receives an original only when a termination case starts, from the member's team, and the person covering the governance role stores it. `mgmt.undecided.original-tmlu-custody-transfer` is no longer raised. Earlier: for a Management Team member the original passes to Governance when a termination case opens, on the row "Responsibilities & TMLUs -> Governance", and the Management Team keeps a copy; the original is never collected or kept by the person it concerns, and where that person holds the governance role the person newly covering the role collects it (open register 2, mgmt2-065, Board answer 10). A Technical Team member's original passes the same way (Technical Team Management 10).
2. What happens to the original when the case does not lead to termination, and after a termination: whether it returns to the team, stays in Governance or passes into the employee record, and for how long it is kept.
3. "No personal data flows back" (context map, section 2) is written for capacity requests from the portfolio; here personal data flows forward, from Governance into Human Resources. Whether the sentence is meant to cover this link is not recorded.
4. *Resolved* (Management domain map, open question 2): Management Team members have TMLUs, and the link carries their originals as for any team (mgmt2-065).
