---
id: bss:catalog/contract/consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken
status: accepted
steward: bss:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/consensus-facilitation-escalation-support
  to: mgmt:subdomain/governance
  carries: "escalation: steps already taken"
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/consensus-facilitation-escalation-support, mgmt:subdomain/governance]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/escalation-process-history, bss:catalog/specification/escalation-process-history, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 3), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 4), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-042), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-043), ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-12)]
---

# Consensus facilitation & escalation support to Governance, escalation: steps already taken: cross-domain contract

Promises the Management Team that, when a team has escalated an issue, it learns from Business Support which earlier steps have been taken on it, and never what was said in them. Written for `mgmt:journey/escalated-deadlock-resolution`, stage 4.

## Context-map link realized

- Business Support context map, section 4, Management Team: "Consensus facilitation & escalation support | escalation: steps already taken | Out to the team" (`ontologies/business-support/domain-models/context-map.md`). The Business Support map names no Management subdomain.
- Management context map: "Business Support Team | Governance | A request for the steps already taken in facilitation; on escalation, the steps already taken, with consensus facilitation required and direct discussion not verified by Business Support (never the content of coaching) | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps word the link differently and agree in meaning. The front matter copies the Business Support row; both are quoted here and neither is chosen (open question 1).

## Owner

Consensus facilitation & escalation support (Business Support Team, Coaching & Advice) owns the meaning of the steps already taken. Governance (Management Team) is the other side; the decision on the escalated issue is the Management Team's, binding the team only on a decision that belongs to it, after the team and facilitation have both failed (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself) (The Board, E-0 to E-2, 10 December 2026, `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The steps already taken | Which of the named steps (consensus facilitation, the only step Business Support requires or reports as required, for every matter; and as information direct discussion, renegotiation and conflict coaching) have been taken on the escalated issue, and the fact of a conflict coaching suitability check (team, date, result; no person, content or reasons) where one was made; never what was said. The Management Team expects direct discussion; Business Support does not verify it (OUTCOME.md, conflicts 3 and 4; fourth open register, bss4-043) | yes: it is about a named team's members; the facts behind it are held in Coaching & Advice | On escalation, when the Management Team asks |
| That Business Support holds no fact about a step | That nothing is held about the step, stated as such | no | On escalation, when the Management Team asks |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| That an issue has been escalated | That a team has taken an issue it could not resolve by consensus to the Management Team, and which issue it is | depends on the matter | To start |
| The Management Team's question | That the Management Team asks which earlier steps have been taken | no | To start |

## Permitted interactions

This is an **agreed message** given at the Management Team's question on an escalation. It is not an approval in either direction: Business Support approves no escalation and no resolution, and the message is no judgement on the team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance (Management Team) | Ask, when a team has escalated an issue, which earlier steps have been taken; use the answer in resolving the issue | Ask what was said in coaching or in a facilitated discussion; ask about a team's engagements when no issue has been escalated; treat the answer as Business Support's judgement on the issue |
| Consensus facilitation & escalation support | Tell the steps already taken about which it holds a fact; say where it holds none | Pass on what was said; report a step no held fact supports; give a judgement or a recommendation; resolve the issue |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Steps already taken | Business Support | The Technical Team's glossary has the same term and lists consensus facilitation among the steps for any issue; the Business Support glossary lists it for a hiring decision. Open question 2 |
| Confidentiality wall | Business Support | |
| Process history | Business Support | The domain map's wording for the same list (`bss:term/process-history`) |
| Escalated issue | Business Support | The Technical Team's glossary has "Escalation (to the Management Team)" and "Unresolved issue" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The steps are asked for and no issue has been escalated | `bss.not-ready.issue-not-escalated` | Asks again when a team has escalated an issue |
| The Management Team asks what was said in a step | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | Uses the steps already taken |
| The Management Team asks for a judgement on the issue | `bss.declined.process-history-gives-no-judgement` | Resolves the issue itself |
| *Proposed.* A step the team took itself is asked about and Business Support holds no fact | `bss.undecided.process-history-source-and-matching` | Asks the team that escalated; raises the open question |

## Links

- Capability contracts on each side: [`escalation-process-history.md`](escalation-process-history.md); Management Team side: the contract for `mgmt:capability/escalated-deadlock-resolution`, written by the Management Team's agent.
- Specifications: [`../specifications/escalation-process-history.feature`](../specifications/escalation-process-history.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?".

## Open questions

1. The two context maps word the row differently, and the Business Support map names no Management subdomain; Governance is taken from the Management map and the graph.
2. Closed (steward survey, Coaching & Advice 1; OUTCOME.md, conflict 4): consensus facilitation is the step for every issue and the only one required. The two glossaries still differ and are for the knowledge steward.
3. The row is one-way ("Out to the team"; "Into the Management Team"), while the domain map has the Management Team "talk with" Business Support. The Management map's row is two-way and carries the request; the Business Support map's row is still one-way (for the cartographer).
4. Closed (fourth open register, bss4-042): the process history for the Management Team's own deadlock (to the CEO or the CTO) goes to that team's Consensus facilitator, on the coaching row, and is covered by `consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md`, not by this contract. The row's widened label ("Coaching through the Management Team's own deadlocks; that help has ended and the steps already taken, back") is the cartographer's to draw in both maps.
5. Settled in part (The Board, R-12; approval round 4b): the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) checks that facilitation took place, and so asks; the accepted stage 4 of `mgmt:journey/escalated-deadlock-resolution` names that role. Still open: whether the team that escalated is told what was shared.
6. Where Business Support learns of a team's own steps (direct discussion, renegotiation).
