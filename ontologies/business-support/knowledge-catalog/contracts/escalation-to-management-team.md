---
id: bss:catalog/contract/escalation-to-management-team
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/escalation-to-management-team
graph_nodes: [bss:capability/escalation-to-management-team]
sources:
  - bss:catalog/capability/escalation-to-management-team
  - bss:catalog/specification/escalation-to-management-team
  - bss:catalog/capability/consensus-decision-making
  - bss:catalog/contract/consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Escalation to Management Team: capability contract

Promises the Business Support Team's members that an issue they cannot resolve by consensus is taken to the Management Team only on their own judgement that consensus has failed, that one of the team's own hiring decisions goes to consensus facilitation first, that what comes back on a hiring decision is direction and never the team's decision, and that an emergency that crosses teams is referred and never led by the team. It sits in **Consensus decisions & escalation** (Business Support Team, Team Management domain). In `mgmt:journey/escalated-deadlock-resolution` it is used at stage 3. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The unresolved issue | A matter the team must decide collectively and has not decided | Consensus decisions & escalation (`bss:capability/consensus-decision-making`, "No consensus") | depends on the matter; held in the team's own records | always, for an escalation |
| The members' judgement | That the team's members judge that consensus has failed | The team's members, with the Business Support consensus steward (graph mode reason; no role in the graph stands for a member) | no | always, for an escalation |
| The steps already taken | Which steps the team has taken to resolve the issue (never the content of coaching) | Consensus decisions & escalation; the escalation record is drafted with AI assistance (graph mode reason) | depends on the matter | always, for an escalation |
| That consensus facilitation has been tried | That consensus facilitation was tried on the matter and consensus is still not reached | Consensus facilitation & escalation support (Business Support context map, row "the team's own failed hiring consensus, for consensus facilitation") | no | when the issue is a hiring decision; Open otherwise (open question 5) |
| An issue that crosses teams or cannot wait for consensus | That the team has such an issue, and what it is | Consensus decisions & escalation. No context-map row carries it from this subdomain (open question 2) | depends on the matter | for an emergency referral |
| The Management Team's outcome | What the Management Team returns on the escalated issue | Governance, Management Team. No context-map row carries it back (open question 1) | depends on the matter | when an outcome is given |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The escalated issue | That the Business Support Team has an issue it cannot resolve by consensus, what the issue is and which steps have been taken | Governance, Management Team. A context-map row carries it for hiring decisions only (open question 1) | depends on the matter; what it may hold is Open (open question 7) |
| That the issue is escalated and still undecided | A fact about the issue | Consensus decisions & escalation (Business Support consensus steward) | no |
| The emergency referral | That the team has an issue that crosses teams or cannot wait for consensus | Enterprise risk, Management Team. The route from this subdomain is Open (open question 2) | depends on the matter |
| The outcome as returned to the team | For a hiring decision: direction to the team. For any other matter: Open (open question 5) | Consensus decisions & escalation, for the team's own consensus and for recording (`bss:capability/team-decision-log`) | depends on the matter |

## Preconditions

1. The team has sought consensus on the issue and has not reached it ("An issue the team cannot resolve by consensus is taken to the Management Team"; made true by `bss:capability/consensus-decision-making`). It does not apply to an emergency referral, whose own condition is Open (open question 2).
2. The team's members judge that consensus has failed ("A drafted escalation record is not an escalation and holds no coaching content"; graph mode reason, a candidate). How the judgement is reached is Open (open question 9).
3. For a hiring decision: consensus facilitation has been tried and consensus is still not reached ("A hiring decision is escalated only after consensus facilitation"; Business Support domain map and Management domain map, Decisions from review, 5 December 2026). Whether Business Support can facilitate its own disagreement is parked, so how this is made true is Open (open question 3).

## Guarantees

1. An issue that meets the preconditions is taken to the Management Team (Governance) for resolution ("An issue the team cannot resolve by consensus is taken to the Management Team"; Business Support domain map, "Unresolved issues go to the Management Team").
2. The issue stays undecided in the team while it is escalated; no vote or tie-breaker settles it (same scenario; `pt:catalog/invariant/consensus-not-voting`; `bss:catalog/capability/consensus-decision-making`, Exceptions).
3. A hiring decision is not escalated before consensus facilitation has been tried ("A hiring decision is escalated only after consensus facilitation").
4. The outcome of an escalated hiring decision is direction to the team and is never recorded or used as the team's decision: the team must reach consensus itself, and no vacancy is opened and nobody is handed over for employment on the outcome alone ("The outcome of an escalated hiring decision returns the matter to the team"; Management domain map, Decisions from review, 5 December 2026).
5. Nothing is taken to the Management Team on a draft alone: an AI agent may draft the escalation record, and the members judge and present the issue ("A drafted escalation record is not an escalation and holds no coaching content").
6. The escalation record names the steps already taken and nothing that was said in coaching (same scenario; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`; Business Support domain map, Decisions from review, "What is shared on escalation?").
7. An issue that crosses teams or cannot wait for consensus is referred to the Management Team, which declares and coordinates the emergency and makes the binding decisions; the team declares no emergency that crosses teams itself ("An emergency that crosses teams is referred, not led, by the team"; Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?").
8. It resolves nothing itself: the resolution sits in Governance (`mgmt:capability/escalated-deadlock-resolution`; Management domain map, Governance, "resolving escalated deadlocks"). No scenario.

## Error behaviour

Codes with the prefix `bss` are defined in the Business Support Team's [`errors.md`](errors.md). `bss.undecided.own-persistent-deadlock-criteria` and `bss.undecided.consensus-facilitation-of-own-team` exist there; every other `bss` code below is new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not sought consensus on the issue | `bss.not-ready.own-consensus-not-sought` | Nothing is escalated | Take the matter to the team's consensus decision (Consensus decision-making) |
| The team's members have not judged that consensus has failed (a draft exists, or one role alone proposes to escalate) | `bss.not-ready.own-failed-consensus-not-judged-by-members` | Nothing is taken to the Management Team; a draft stays in the team | Put the question to the team's members |
| A hiring decision is to be escalated and consensus facilitation has not been tried | `bss.not-ready.own-consensus-facilitation-not-tried` | The hiring decision is not escalated and stays undecided | Ask for consensus facilitation first |
| Consensus facilitation of the team's own hiring decision cannot be shown to have been tried, because facilitating its own disagreement is parked | `bss.undecided.consensus-facilitation-of-own-team` | The hiring decision stays undecided | Stop and raise the open question (open question 3) |
| Whether a failed consensus has become a persistent deadlock is asked | `bss.undecided.own-persistent-deadlock-criteria` | The issue stays undecided | Stop and raise the open question (open question 4) |
| An issue that is not a hiring decision is to be escalated, and no rule says which steps must come first or how it is put to Governance | `bss.undecided.own-escalation-procedure-not-defined` | Open; the issue stays undecided | Stop and raise the open question (open questions 1, 4 and 5) |
| An unresolved service complaint between teams is to be escalated here | `bss.undecided.own-service-complaint-escalation-route` | Open | Stop and raise the open question (open question 6) |
| The outcome of an escalated hiring decision is to be recorded or used as the team's decision | `bss.declined.own-escalation-outcome-not-the-teams-decision` | Nothing stands as the team's decision; no vacancy is opened and nobody is handed over | Take the matter, with the direction, back to the team's consensus decision |
| An outcome is returned on a matter that is not a hiring decision, and no rule says whether it binds the team or returns the matter | `bss.undecided.own-escalation-outcome-for-other-matters` | Open | Stop and raise the open question (open question 5) |
| An outcome is to be recorded, or an escalation read, and no issue has been escalated | `bss.not-found.own-escalated-issue-not-found` | Nothing is recorded | Check which issue is meant |
| The team reaches consensus on the issue, or the matter falls away, after it has been escalated | `bss.withdrawn.own-escalated-issue-resolved-in-team` | Open; the handling is not recorded | Tell Governance; raise the open question (open question 10) |
| The team is asked to declare or lead an emergency that crosses teams | `bss.declined.own-cross-team-emergency-not-led-by-team` | No emergency is declared by the team | Refer the issue to the Management Team (Enterprise risk) |
| An emergency referral is to leave this subdomain, and no rule says by which link or what makes an issue one that cannot wait | `bss.undecided.own-emergency-referral-route` | Open | Stop and raise the open question (open question 2). A security incident is referred from Security operations & incident response |
| The escalation record is to hold what was said in coaching | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | The record names steps only | Name the steps already taken |

## Rules enforced

No policy or invariant in the Business Support Team's catalog was written for this capability.

- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): guarantee 2.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 6.
- Guarantees 3 and 4 and precondition 3 rest on the decisions of 5 December 2026 (Business Support and Management domain maps, Decisions from review), as carried by `mgmt:catalog/contract/common-consensus-decision-making`, guarantee 8; no policy or invariant in a catalog states them yet.
- Guarantee 7 rests on the Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?"; no policy in a catalog states it yet.
- Guarantee 5 and precondition 2 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/consensus-facilitation` | precedes | `bss:capability/escalation-to-management-team` | Precondition 3: for a hiring decision, facilitation comes before escalation (stage 1 before stage 3; decision of 5 December 2026). Not `requires`: for other matters whether facilitation must come first is open, and facilitation of Business Support's own disagreement is parked. The same order is already written in `bss:catalog/contract/consensus-decision-making`, Related capabilities |
| `bss:capability/escalation-to-management-team` | precedes | `mgmt:capability/escalated-deadlock-resolution` | Guarantees 1 and 8: the issue is taken to Governance, where the resolution sits (stage 3 before stage 6; Management domain map, "resolving escalated deadlocks"). Whether resolution `requires` this capability's output is for that capability's contract |
| `bss:capability/escalation-to-management-team` | precedes | `bss:capability/escalation-process-history` | The Management Team asks Business Support which earlier steps were taken once an issue escalates (stage 3 before stage 4; Business Support domain map, "What is shared on escalation?"). Mere order |

No edge to `bss:capability/escalation-readiness-guidance` beyond sharing stage 3: nothing waits for that guidance (`bss.not-ready.escalation-readiness-check-not-requested`). No edge to `pt:capability/deadlock-escalation` or `tech:capability/escalation-to-management`: they are the other teams' versions of the same step.

## Links

- Capability entry: [`../capabilities/escalation-to-management-team.md`](../capabilities/escalation-to-management-team.md)
- Specification: [`../specifications/escalation-to-management-team.feature`](../specifications/escalation-to-management-team.feature)
- Rules: [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md); [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (5 December 2026), "What is shared on escalation?", "Does Business Support lead emergencies that cross teams?". Management domain map, Decisions from review, the rows of 5 December 2026 on the route and on what the outcome of an escalation yields.
- Cross-domain contracts it relies on: [`consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md`](consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md) (draft), for hiring decisions. None for any other matter, none for the outcome coming back, and none for an emergency referral from this subdomain: no context-map row carries them (open questions 1 and 2).

## Open questions

1. No context-map row carries the escalation of a matter that is not a hiring decision from this subdomain, and none carries the Management Team's outcome back to the team for any matter. The Outputs and Inputs rows for them rest on the domain map and the graph relation only.
2. No context-map row carries an emergency referral from this subdomain (the Business Support map's row starts in Security operations & incident response), and nothing says what makes an issue one that "cannot wait for consensus".
3. Whether Business Support can facilitate its own disagreement (parked). Precondition 3 cannot be made true for the team's own hiring decision until it is decided.
4. The escalation procedure and the criteria for persistent deadlock are still to define.
5. Which steps must come first for a matter that is not a hiring decision, and what the Management Team's resolution is for the team on such a matter.
6. Whether an unresolved service complaint between teams is escalated here (`bss:journey/service-complaint-resolution`, stage 4, gap).
7. What an escalation record holds, and how a matter resting on a member's TMLU or on candidates is put without content that stays in the team.
8. Which Management role receives and resolves a Business Support escalation.
9. How the members' judgement that consensus has failed is reached, and whether one member may escalate.
10. What happens when the team resolves the issue itself after escalating, and what happens if the team still cannot reach consensus after a hiring decision is returned to it.
11. Whether the escalation record drafted here and the process history reported from Consensus facilitation & escalation support (`bss:capability/escalation-process-history`) are one report when the escalating team is Business Support itself.
12. Guarantee 8 has no scenario.
