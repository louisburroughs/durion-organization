---
id: tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/consensus-decisions-escalation
  to: mgmt:subdomain/governance
  carries: Any matter the team still cannot agree after Business Support's facilitation, sent to Governance for the Management Team's decision; the decision back
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/consensus-decisions-escalation, mgmt:subdomain/governance]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - tech:catalog/capability/escalation-to-management
  - tech:catalog/specification/escalation-to-management
  - tech:catalog/contract/escalation-to-management
  - tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated
  - mgmt:catalog/contract/common-consensus-decision-making
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03 to K-07)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-021, tech4-041, mgmt4-035, bss4-059, C54)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, P-34, R-12)
---

# Consensus decisions & escalation to Governance, escalated matters and the decision back: cross-domain contract

Promises the Management Team that any matter of the Technical Team other than a hiring decision reaches it only once the team and Business Support's consensus facilitation have both failed to reach consensus; and promises the team that what comes back is the Management Team's decision (or The Board's answer on the Management Team's referral), kept apart from the team's own consensus, and notice when the matter stalls. Written in the fourth open register (tech4-021, 11 December 2026). It replaces the removed contracts for "a matter sent to the board" and "the board's answer": a team never sends a matter to The Board (E-0). A hiring decision crosses on its own contract, [`consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md`](consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md); the decision on it comes back under this one.

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Consensus decisions & escalation | Any matter the team still cannot agree after Business Support's facilitation ... sent to Governance for the Management Team's decision ...; the decision back (The Board, E-0 to E-3, 10 December 2026) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Technical Team: "Technical Team | Governance | Any matter the Technical Team still cannot agree after Business Support's facilitation ... sent for the Management Team's decision ...; the decision back to the team, with notice that a matter has stalled (The Board, E-0 to E-3, 10 December 2026) | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps word it nearly the same; the Management map adds "with notice that a matter has stalled" (P-09) and names the hiring and research-agenda decisions among the matters.

## Owner

Consensus decisions & escalation (Technical Team, Team Management) owns what is exposed going out: the matter as the team escalates it. Governance (Management Team) owns what comes back: the Management Team's decision, taken in Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`; tech4-041), The Board's answer where the Management Team referred the matter, and the stalled notice. (A subdomain says where the responsibility lives; the roles are in Permitted interactions.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The escalated matter | That the Technical Team has a matter it cannot resolve by consensus, what the matter is and which steps have been taken (never the content of coaching or facilitation) | depends on the matter; what it may hold is Open (open question 2) | Once the team's members judge that consensus has failed and Business Support's facilitation has been tried and has ended (P-34) |
| That facilitation has been tried | That Business Support's consensus facilitation was tried on the matter and has ended, and consensus is still not reached | no | With the escalated matter |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The Management Team's decision | What the Management Team decides on the matter. It binds the team only on a decision that belongs to the team, after the team and facilitation have both failed (K-03); a reserved matter is not decided this way; it cannot set a member's TMLU (K-05) | depends on the matter | When the Management Team has decided |
| The Board's answer, given on the Management Team's referral | The Board's answer where the Management Team itself could not agree and referred the matter (K-07). It comes back on this row, by the same Management operation as the decision (mgmt4-035 A), with the same effect (bss4-059; C54) | depends on the matter | When The Board has answered |
| Notice that the matter has stalled | That the matter has stalled and which step it is at, and nothing else: at once if the Management Team finds it cannot agree, in any case after 10 working days with no decision, then every 10 working days (P-09) | no | When the matter stalls |

## Permitted interactions

This is an **agreed message** from the team to the Management Team, on the team's own initiative, and the decision back. It is not an approval gate: the team asks no permission to escalate, and nothing the team decides by consensus waits on it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Technical Team); the team's Consensus facilitator (`tech:role/consensus-facilitator`) sends and records (E-3; R-55) | Escalate a matter on which the team and facilitation have both failed; record the Management Team's decision, or The Board's answer on its referral, as such; record a stalled notice as the matter's state | Escalate before facilitation has been tried and ended; send anything to The Board (E-0); record the decision as the team's own consensus |
| Governance (Management Team); the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) receives the matter, checks that facilitation took place, frames it for the Management Team's consensus and records the decision; the CEO is accountable for the process; the Governance rules steward checks whether the matter is reserved (R-12; R-20) | Decide a matter that belongs to the team; refer it to The Board if the Management Team cannot agree, recorded on the Management side (K-07); tell the team when the matter stalls (P-09) | Decide a reserved matter this way; set a member's TMLU (K-05); treat a hiring decision's outcome as more than input (K-03, K-04) |

Business Support tells the Management Team the process history only, never the content of coaching (Business Support domain map, Decisions from review, "What is shared on escalation?"); that is a separate link, not this one.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Escalation (to the Management Team) | Technical Team | The glossary still says "(Governance) for resolution"; the decision is the Management Team's (tech4-041) |
| Steps already taken | Technical Team | Business Support's wording is "process history" |
| Persistent deadlock | none | P-34: persistent once facilitation has been tried and has ended and the team states it still has no consensus. Not in a Technical glossary |

## Events

| Direction | Event | Operation | Note |
| --- | --- | --- | --- |
| Out | `tech:event/escalation-to-management/matter-escalated` (*Proposed*) | `tech:operation/escalation-to-management/hand-over-escalation` | Any matter other than a hiring decision, which keeps `tech:event/escalation-to-management/hiring-decision-escalated` |
| Back | Not named | `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome`, received by `tech:operation/escalation-to-management/record-escalation-outcome` | The Management tool design declares no event for the return; naming it is for `mgmt-strategy-governance` (open question 1) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A matter is to be escalated and consensus facilitation has not been tried | `tech.not-ready.consensus-facilitation-not-tried` | Nothing; nothing is escalated |
| The team's members have not judged that consensus has failed | `tech.not-ready.failed-consensus-not-judged-by-members` | Nothing; nothing is escalated |
| The decision is to be recorded as the team's own consensus | `tech.declined.escalation-outcome-not-the-teams-decision` | Nothing; it is recorded as the Management Team's decision |
| A decision arrives and no matter has been escalated | `tech.not-found.no-escalated-issue` | The Management side checks which matter is meant |
| The team reaches consensus after escalating | `tech.withdrawn.escalated-issue-resolved-in-team` | Open: no withdrawal operation exists on the Technical side (open question 3) |

## Links

- Capability contracts on each side: [`escalation-to-management.md`](escalation-to-management.md); Management Team side: `mgmt:catalog/contract/escalated-deadlock-resolution`.
- Specifications: [`../specifications/escalation-to-management.feature`](../specifications/escalation-to-management.feature)
- Rules: [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md), guarantee 8.
- Decisions: The Board's escalation answers, 10 December 2026 (`open-register-3/REVISIT.md`, E-0 to E-3; `CONFIRMATIONS-3.md`, K-03 to K-07); fourth open register, 11 December 2026 (tech4-021, tech4-041, mgmt4-035, bss4-059, P-09, P-34, R-12).

## Open questions

1. The Management Team names no event for the decision, The Board's answer or the stalled notice coming back (`escalated-deadlock-resolution.yaml` declares none for the return). For `mgmt-strategy-governance`.
2. What an escalated matter holds. P-35 sets six items for the Product Team's escalation (pt4-076); whether it governs the Technical Team's is not stated.
3. What happens when the team reaches consensus after escalating: the Product Team has a withdraw-escalation route (pt4-038) and Management consumes its event; the Technical side has no such operation.
4. Whether the three teams' escalation contracts (Product Team, Business Support, Technical) should be one contract written once.
