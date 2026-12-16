---
id: pt:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/responsibilities-tmlus
  to: mgmt:subdomain/governance
  carries: The original TMLU of a member when a termination case concerning the member starts, to Governance (the team keeps its own originals otherwise; the person covering the governance role stores it)
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/responsibilities-tmlus, mgmt:subdomain/governance]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - pt:catalog/capability/tmlu-record-keeping
  - pt:catalog/specification/tmlu-record-keeping
  - pt:catalog/contract/tmlu-record-keeping
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - mgmt:catalog/contract/tmlu-procedure-stewardship
  - mgmt:catalog/contract/termination-decision
  - mgmt:catalog/contract/employment-separation-to-pt-responsibilities-tmlus-case-start-notice
  - tech:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (2)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-033, Q-036)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-41, P-44)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-043)
---

# Responsibilities & TMLUs to Governance, the original TMLU in a termination case: cross-domain contract

Promises Governance (Management Team) that the original of a Product Team member's TMLU reaches it from the member's own team when, and only when, a termination case concerning the member has started; and promises the team that it keeps a marked copy and that nothing else of its TMLU records leaves the team. Written in the fourth open register (W row pt4-029), on the pattern of the Technical Team's contract for the same row (`tech:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu`, tech4-022).

## Context-map link realized

- Product Team context map, Management Team: "Responsibilities & TMLUs | The original TMLU of a member when a termination case concerning the member starts, to Governance (the team keeps its own originals otherwise; the person covering the governance role stores it) (CONFIRMATIONS point 2, 10 December 2026) | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management Team context map, Product Teams: "Product Teams | Governance | The original TMLU of a member when a termination case concerning the member starts, from the member's team's Responsibilities & TMLUs (each team keeps its own originals otherwise; the person covering the governance role stores it) (CONFIRMATIONS point 2, 10 December 2026) | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word it the same in substance. The case-start notice that starts the hand-over comes on a separate row, from Employment & separation to Responsibilities & TMLUs, with its own contract on the Management side (`mgmt:catalog/contract/employment-separation-to-pt-responsibilities-tmlus-case-start-notice`; Board answer C-01; Q-036).

## Owner

Responsibilities & TMLUs (Product Team, Management domain) owns what is exposed: the original as the team holds it. Governance (Management Team) receives it and owns its custody (`mgmt:capability/tmlu-procedure-stewardship`). (A subdomain says where the responsibility lives; the roles are in Permitted interactions.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The original of the member's TMLU | The original TMLU of the member a termination case concerns, as the team recorded it. Event `pt:event/tmlu-record-keeping/tmlu-original-handed-over` (id named by the emitter and agreed, fifth open register, pt5-029; see Open questions) | yes; held in the team's own TMLU records until handed over, then in Governance | Once Employment & separation's case-start notice has reached the team, after the member has been told; never before (CONFIRMATIONS point 2; C-01; Q-036) |
| The fact and date of the hand-over | That the original was handed over, and when | yes | With the original |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| That a termination case has started | Employment & separation's own notice that a case under the TMLU procedures concerning the member has started and that the original is to be handed to Governance; never the grounds (C-01; Q-036). Event `mgmt:event/termination-decision/case-start-notified`, consumed by `pt:operation/tmlu-record-keeping/hand-over-tmlu-original` | yes | Before anything is handed over |
| That the original has not arrived and is still needed | Governance's follow-up, only if the original does not arrive | yes | Only if the original does not arrive |

No routine request comes from Governance; it follows up only if the original does not arrive (Q-036).

## Permitted interactions

This is an **agreed message** from the team to the Management Team, sent only when a termination case starts. It is not an approval gate on the team's records: Governance has no access to the team's TMLU records through it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Responsibilities & TMLUs (Product Team); `pt:operation/tmlu-record-keeping/hand-over-tmlu-original`, called by the TMLU steward (`pt:role/tmlu-steward`) | Hand over the original once the case-start notice has arrived; keep a copy marked as a copy, with the fact and date, kept and disposed of with the record it belongs to (Q-033; P-44) | Hand over anything before a termination case has started, or any other TMLU; send the copy elsewhere or offer it in place of the original; hand the original to the person it concerns. Where the holder of the role keeping TMLU originals is the member concerned, the Corporate secretary covers; if one person holds both roles, the team names another member by consensus (R-41; tech4-043, every team) |
| Governance (Management Team); `mgmt:operation/tmlu-procedure-stewardship/record-original-custody` | Record custody of the original for the case; follow up if it does not arrive | Ask for an original when no termination case has started; take the copy as the original (`mgmt.declined.copy-not-accepted-as-original-tmlu`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| TMLU (Team Member Letter of Understanding) | Product Team | The member agreement |
| Original TMLU | none | Used in both maps and the TMLU procedures contract; in no Product Team glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The original is asked for and no termination case has started | `pt.not-permitted.tmlu-content-stays-in-team` | Nothing; nothing passes |
| The team keeps no TMLU record for the member | `pt.not-found.tmlu-record-not-found` | *Proposed:* Governance records that no original is held (`mgmt.not-found.original-tmlu-not-held`) |

## Links

- Capability contracts on each side: [`tmlu-record-keeping.md`](tmlu-record-keeping.md); Management Team side: `mgmt:catalog/contract/tmlu-procedure-stewardship`.
- Specifications: [`../specifications/tmlu-record-keeping.feature`](../specifications/tmlu-record-keeping.feature)
- Rules: [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md).
- Decisions: open register 2, confirmation 2; second confirmation cycle, C-01, Q-033, Q-036; third open register, R-41 and P-44; fourth open register, pt4-029 and tech4-043.

## Open questions

1. The event id `pt:event/tmlu-record-keeping/tmlu-original-handed-over`: Settled (fifth open register, pt5-029): the id is agreed and Governance's `record-original-custody` consumes it.
2. How long the team keeps its TMLU record, and so the copy: no period is set for the Product Team (P-20 answered for Business Support only).
3. What happens to the original after the case (Governance's open question).
