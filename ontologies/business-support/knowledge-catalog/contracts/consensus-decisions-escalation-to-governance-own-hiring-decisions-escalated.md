---
id: bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/consensus-decisions-escalation
  to: mgmt:subdomain/governance
  carries: Business Support's own hiring decisions escalated when consensus is still not reached after facilitation
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/consensus-decisions-escalation, mgmt:subdomain/governance]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/capability/escalation-to-management-team, bss:catalog/specification/escalation-to-management-team, bss:catalog/contract/escalation-to-management-team, mgmt:catalog/contract/common-consensus-decision-making, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)]
---

# Consensus decisions & escalation to Governance, own hiring decisions escalated: cross-domain contract

Promises Governance (Management Team) that a hiring decision of the Business Support Team reaches it only when consensus is still not reached after consensus facilitation; and promises the team that what comes back is direction, not its decision.

## Context-map link realized

- Business Support Team context map, Management Team: "Consensus decisions & escalation | Business Support's own hiring decisions escalated when consensus is still not reached after facilitation | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Management Team context map, Business Support Team: "Business Support Team | Governance | Business Support's own hiring decisions escalated when consensus is still not reached after facilitation | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word it the same. Both rows run one way, from the team to the Management Team (open question 1). The Management map has a like row for the Technical Team, which has its own contract (`tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated`); this contract covers the Business Support Team's row only.

## Owner

Consensus decisions & escalation (Business Support Team, Team Management) owns what is exposed: the hiring decision as the team escalates it. Governance (Management Team) receives it and owns its resolution ("resolving escalated deadlocks", Management domain map). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The escalated hiring decision | That the Business Support Team has not reached consensus on a hiring decision (to open a vacancy, or to select a candidate), and which of the two it is. What else it holds is Open (open question 2) | Open: a selection concerns candidates, whose records are held in the team's Membership & hiring | Once the team's members judge that consensus has failed and consensus facilitation has been tried |
| That consensus facilitation has been tried | That consensus facilitation was tried and consensus is still not reached | no | With the escalated hiring decision |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The outcome of the escalation | Direction to the team on the hiring decision. No context-map row carries it back (open question 1) | Open | Before the team returns to its own consensus on the matter |

## Permitted interactions

This is an **agreed message** from the team to the Management Team, on the team's own initiative. It is not an approval gate: the Management Team approves no vacancy and no selection through it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Business Support Team) | Escalate a hiring decision on which consensus is still not reached after facilitation; take the direction back to the team's own consensus | Escalate a hiring decision before consensus facilitation has been tried; treat the outcome as the team's decision, open a vacancy on it or hand anybody over for employment on it (Management domain map, Decisions from review, 5 December 2026) |
| Governance (Management Team) | Resolve the escalated deadlock by giving direction to the team | Make the team's decision to open the vacancy or its selection: the outcome only returns the matter to the team (same decision) |

The Management Team learns which earlier steps have been taken from Consensus facilitation & escalation support, never the content of coaching (Business Support domain map, Decisions from review, "What is shared on escalation?"); that is a separate link ("escalation: steps already taken"), not this one.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Hiring decision | Management Team | Draft term in the Management glossary |
| Direction (outcome of an escalation) | Management Team | Draft term in the Management glossary |
| Escalation (to the Management Team) | Business Support Team | Proposed term; the Technical Team's glossary has its own; not yet in the Business Support glossary |
| Consensus facilitation | Business Support Team | The service of `bss:capability/consensus-facilitation` |
| Steps already taken | Business Support Team | Draft term in the Business Support glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A hiring decision is to be escalated and consensus facilitation has not been tried | `bss.not-ready.own-consensus-facilitation-not-tried` | Nothing; nothing is escalated |
| The team's members have not judged that consensus has failed | `bss.not-ready.own-failed-consensus-not-judged-by-members` | Nothing; nothing is escalated |
| The outcome is to be used as the team's decision | `bss.declined.own-escalation-outcome-not-the-teams-decision` | Nothing; the team returns to its own consensus |
| The team reaches consensus after escalating | `bss.withdrawn.own-escalated-issue-resolved-in-team` | Open: the handling is not recorded (open question 4) |

## Links

- Capability contracts on each side: [`escalation-to-management-team.md`](escalation-to-management-team.md); Management Team side: `mgmt:capability/escalated-deadlock-resolution`, whose contract is being written in the same run and is not linked here.
- Specifications: [`../specifications/escalation-to-management-team.feature`](../specifications/escalation-to-management-team.feature)
- Rules: [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md), guarantee 8.
- Decisions: Business Support domain map, Decisions from review, "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (5 December 2026); Management domain map, Decisions from review, the two rows of 5 December 2026 on the route and on what the outcome yields.

## Open questions

1. No context-map row carries the outcome back to the team: both maps show the link one way. The "Required" row rests on the decision of 5 December 2026 only.
2. What an escalated hiring decision holds, and whether anything about a candidate crosses. Not recorded.
3. Which Management role receives and resolves it.
4. What happens when the team reaches consensus after escalating is not recorded. Changed by The Board (E-0 to E-3, 10 December 2026, `open-register-3/REVISIT.md`), which replaces pt2-039 and Strategy & Governance 6 for this point: the team never sends a matter to The Board itself; The Board weighs in only when the Management Team cannot agree, recorded on the Management side. On a hiring decision the Management Team's decision stays direction, and the team must still reach consensus. What follows if the team still cannot after that direction is not recorded.
5. Settled; no longer open: Business Support's own disagreement is facilitated by a Coaching & Advice member who is not party to it, so "after facilitation" holds for this team as for the others (steward survey, Coaching & Advice 6, 7 December 2026).
6. Whether the rows of the three teams (Product Team, Business Support, Technical) should be one contract written once.
7. Whether the escalation of matters that are not hiring decisions gets a row and a contract of its own, or this row is widened. The route is the same for those matters, but the reading of the outcome differs: there the Management Team's decision binds the team (E-2, 10 December 2026). The row and its contract are open.
8. E-1 names mediation by Business Support (read as facilitation, K-01) before the Management Team; for this team that is a Coaching & Advice member who steps outside the debate (Coaching & Advice 6), so "after facilitation" in this row reads as "after the member outside the debate has helped". E-3 has the team's "Consensus facilitator" send and record; in this team that is taken to be the Business Support consensus steward (`bss:role/bss-consensus-steward`), a point to confirm.
