---
id: pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/consensus-decisions-escalation
  to: mgmt:subdomain/governance
  carries: limits, contract signature, escalations
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/consensus-decisions-escalation, mgmt:subdomain/governance]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/domain-map.md, pt:catalog/capability/deadlock-escalation, pt:catalog/specification/deadlock-escalation, pt:catalog/contract/deadlock-escalation, pt:catalog/contract/consensus-decision-making, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, "ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)", "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)", "ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 6, 15 and 16)", "ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)"]
---

# Consensus decisions & escalation to Governance, escalations: cross-domain contract

Promises Governance (Management Team) that an issue of a Product Team reaches it only on a member's decision to escalate, and only after Business Support's consensus facilitation (a Coaching & Advice member outside the debate helps the team reach consensus, K-01) has failed (any matter; Strategy & Governance 7); and promises the team that the Management Team's decision comes back on this row: it binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team (The Board, E-0 to E-3, 10 December 2026). The team never sends a matter to The Board. It covers the **escalations** part of the link only; limits and contract signature, which the same row carries, are not covered here.

## Context-map link realized

- Product Team context map, Management Team: "Consensus decisions & escalation | limits, contract signature, escalations | Two-way" (`ontologies/product-team/domain-models/context-map.md`).
- Management Team context map, Product Teams: "Product Teams | Governance | Pricing, spending, outside-buying and signature limits out; contracts above delegated limits and escalated deadlocks in | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps word it differently: the Product Team map says "escalations", the Management map "escalated deadlocks in". Both are quoted and neither is chosen (open question 1). The row mixes three flows; this contract is written for one of them (open question 2).

## Owner

Consensus decisions & escalation (Product Team, Management domain) owns what is exposed: the issue as the team escalates it. Governance (Management Team) receives it and owns its resolution (Management domain map: "It resolves issues escalated when teams cannot reach consensus"). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The escalated issue | That the team has an issue it cannot resolve by consensus, and what the issue is. What else it holds is Open (open question 3) | Open: depends on the matter (a TMLU matter concerns a member, a selection concerns candidates); held in the team | Once a member has decided to escalate; any member may, once facilitation has failed (Strategy & Governance 7) |
| The steps already taken | Which steps the team has taken to resolve the issue; never the content of coaching | depends on the matter | With the escalated issue |
| That consensus facilitation has been tried | That Business Support's consensus facilitation was tried and consensus is still not reached | no | With every escalated issue (Strategy & Governance 7) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The Management Team's decision | The decision on the escalated matter, reached by Management Team consensus; it binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team (E-2; decisions of 5 December 2026). Where the Management Team could not reach consensus and The Board weighed in, the referral is recorded on the Management side (E-3) | Open | Before the team takes the matter up again |

## Permitted interactions

This is an **agreed message** from the team to the Management Team, on the team's own initiative, with the outcome coming back. It is not an approval gate: the Management Team approves no vacancy and no selection through it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Product Team) | Escalate an issue the team cannot resolve by consensus, once facilitation has failed, on any member's decision, sent by the Consensus facilitator; record the Management Team's decision as the Management Team's and take it back to the team (E-3) | Escalate any matter before consensus facilitation has been tried; escalate a reserved matter, which is referred instead (Strategy & Governance 7); pass on the content of coaching; send a matter to The Board (E-0); record the Management Team's decision as the team's own consensus; treat the decision on an escalated hiring decision as the team's decision, open a vacancy on it or hand anybody over for employment on it (Management domain map, Decisions from review, 5 December 2026; E-2) |
| Governance (Management Team) | Decide the escalated matter by Management Team consensus; the decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team (E-2); where the Management Team cannot reach consensus, take it to The Board and record that on the Management side (E-0, E-3) | Make the team's decision to open a vacancy or its selection: the outcome "only returns the matter to the team" (5 December 2026, kept by E-2) |

The Management Team learns which earlier steps have been taken from Business Support, never the content of coaching (Business Support domain map, Decisions from review, "What is shared on escalation?"); that is a separate link, not this one.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Deadlock escalation | Product Team | Proposed term; not yet in a glossary. The Technical Team's glossary has "Escalation (to the Management Team)" |
| Unresolved issue | Technical Team | In the Technical Team's glossary; no Product Team entry yet |
| Steps already taken | Business Support Team | In the Business Support and Technical glossaries |
| Hiring decision | Management Team | "a hiring decision (to open the vacancy, or to select a candidate)" |
| Direction (outcome of an escalation) | Management Team | "The escalation gives direction" |
| Consensus facilitation | Business Support Team | The service of `bss:capability/consensus-facilitation` |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| No member has decided to escalate (only a draft exists) | `pt.not-ready.escalation-not-decided-by-members` | Nothing; nothing is escalated |
| A matter is to be escalated and consensus facilitation has not been tried | `pt.not-ready.consensus-facilitation-not-tried` | Nothing; nothing is escalated |
| The Management Team's decision on an escalated matter is to be recorded or used as the team's own consensus | `pt.declined.escalation-outcome-not-the-teams-decision` | Nothing; the team records it as the Management Team's decision, and on a hiring decision returns to its own consensus |
| The team reaches consensus after escalating | `pt.withdrawn.escalated-issue-resolved-in-team` | Open: the handling is not recorded (open question 6) |

## Links

- Capability contracts on each side: [`deadlock-escalation.md`](deadlock-escalation.md); Management Team side: `mgmt:capability/escalated-deadlock-resolution`, whose contract is being written in the same run.
- Specifications: [`../specifications/deadlock-escalation.feature`](../specifications/deadlock-escalation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`coaching-content-stays-behind-confidentiality-wall`](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md); [`consensus-decision-making.md`](consensus-decision-making.md), guarantee 8.
- Decisions: Management domain map, Decisions from review, the two rows of 5 December 2026 on the route of a failed hiring consensus and on what the outcome yields; Business Support domain map, Decisions from review, "What is shared on escalation?".

## Open questions

1. The two maps word the flow differently ("escalations"; "escalated deadlocks in"). Whether every escalation is an escalated deadlock, or the Product Team's word is wider, is not recorded.
2. The row mixes limits, contract signature and escalations. Whether each flow gets a row and a contract of its own is not decided; limits and contract signature are not covered here, and the limits are Governance's to expose.
3. What an escalated issue holds, and whether anything about a named member or a candidate crosses.
4. Settled (The Board, E-2, 10 December 2026, superseding Strategy & Governance 6 and pt2-039 on this point): on a matter that is not a hiring decision the Management Team's decision binds the team. The row for `pt.undecided.escalation-outcome-for-other-matters` was removed earlier.
5. Settled (Management decisions steward survey, Strategy & Governance 7; second-register confirmations 15 and 16): direct discussion and consensus facilitation come before escalation, any member may escalate once facilitation has failed, and a reserved matter is referred, not escalated. The row for `pt.undecided.escalation-procedure-not-defined` was removed on 10 December 2026.
6. What happens when the team reaches consensus after escalating. The earlier settlement for a matter it still could not agree after the return (to The Board through Governance; tech-066; second-register confirmation 6) is superseded by E-0 to E-3; what follows when the team cannot reach consensus after the Management Team's input on a hiring decision is not decided.
7. Which Management Team role receives and resolves it.
8. Whether the three teams' escalation links (Product Team, Business Support, Technical) should be one contract written once (`tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated`, open question 5).
