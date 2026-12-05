---
id: mgmt:catalog/contract/own-deadlock-handling
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/own-deadlock-handling
graph_nodes: [mgmt:capability/own-deadlock-handling]
sources:
  - mgmt:catalog/capability/own-deadlock-handling
  - mgmt:catalog/specification/own-deadlock-handling
  - mgmt:catalog/contract/common-consensus-decision-making
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
---

# Own-deadlock handling: capability contract

Promises the Management Team's members, and whoever waits on one of the team's own decisions, that a matter the team cannot decide by consensus follows one route: Business Support's coaching first, then the CEO or the CTO; and that the route never passes for the team's consensus where a recorded decision says it does not. It promises nothing about which of the CEO or the CTO decides a given matter: that is not set. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter without consensus | A question before the Management Team for its own collective decision, on which it has not reached consensus | Consensus decisions & escalation (Consensus decision-making) | depends on the matter; yes for a selection (the candidates), held in Membership & hiring | always |
| That the team has not reached consensus | That consensus was sought and not reached. Open: when that counts as a deadlock | Consensus decisions & escalation; Management Team consensus facilitator | yes (that members disagree); held in Consensus decisions & escalation | always |
| The outcome of coaching | That the team reached consensus after coaching, or that coaching has not resolved the matter. Never the content of coaching | The Management Team's members; Consensus facilitation & escalation support, Business Support Team (context-map row "Coaching through the Management Team's own deadlocks") | no | before a referral |
| The steps already taken | Which steps were taken before the referral (the process history) | Consensus facilitation & escalation support, Business Support Team. Open: the row does not name this fact | no | at the referral |
| The CEO's or the CTO's decision | What was decided on the deadlock | Chief executive officer or Chief technology officer. Open: which of the two | depends on the matter | when the matter was referred |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The matter brought for coaching | That the Management Team has a deadlock and asks to be coached through it | Consensus facilitation & escalation support, Business Support Team (same row) | depends on the matter |
| The referral | The matter and the steps already taken, never coaching content | Chief executive officer or Chief technology officer. Open: which | depends on the matter |
| The outcome of the deadlock | That the team resolved the matter by consensus after coaching; or what the CEO or the CTO decided; or, for a hiring decision, the direction returned to the team | Consensus decisions & escalation (Consensus decision-making; Team decision recording) | depends on the matter |

## Preconditions

1. The matter is one of the Management Team's own collective decisions (specification, every scenario; entry, Where it sits). A matter another team escalated is not handled here ("Another team's deadlock is not handled as the Management Team's own").
2. The team has sought consensus on the matter and has not reached it ("A deadlock goes first to Business Support for coaching"; `mgmt:journey/mgmt-own-deadlock`, stage 1; made true by `mgmt:capability/consensus-decision-making`).
3. For a referral to the CEO or the CTO: the matter has been taken to Business Support for coaching and the coaching has not resolved it ("A matter coaching has not resolved goes to the CEO or the CTO to decide"; Management domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?").

## Guarantees

1. A deadlocked matter is taken first to Business Support for coaching through it; it does not go to the CEO or the CTO before that ("A deadlock goes first to Business Support for coaching"; Management domain map, Decisions from review).
2. No vote or tie-breaker inside the team settles a deadlocked matter (same scenario; `pt:catalog/invariant/consensus-not-voting`, extended to the Management Team by its domain map).
3. Where the team reaches consensus after coaching, the matter is a decision of the team and is not referred ("The team resolves the matter itself after coaching").
4. Where coaching has not resolved the matter, it goes to the CEO or the CTO to decide ("A matter coaching has not resolved goes to the CEO or the CTO to decide"; Management domain map). It promises nothing about which of the two, or about the weight a matter needs: neither is set (open question 1).
5. The referral carries the steps already taken and no content of the coaching (same scenario; `mgmt:journey/mgmt-own-deadlock`, stage 3; Business Support domain map, Consensus facilitation & escalation support).
6. For a hiring decision (to open a vacancy, or to select a new member), what the CEO or the CTO decides is direction to the team, not the team's decision: no vacancy is opened and no candidate is selected until the team itself reaches consensus ("On a hiring decision the CEO's or the CTO's decision is direction to the team"; decision of 5 December 2026; common consensus contract, guarantee 8).
7. A deadlock another team escalated is never handled as the Management Team's own; it is resolved in Governance ("Another team's deadlock is not handled as the Management Team's own"; Management context map, "escalated deadlocks in").
8. A person does every step; no AI agent recognizes a deadlock, refers a matter or decides it (entry, How it is done; no scenario). Rests on the capability's candidate mode, which is not agreed.

It promises nothing about how the outcome is recorded (Team decision recording, open question 1), or about whether, outside hiring, the CEO's or the CTO's decision stands without the team's consensus (open question 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A deadlock is raised on a matter the team has not yet tried to decide by consensus | `mgmt.not-ready.consensus-not-yet-sought` | Nothing is taken to coaching or referred | Bring the matter to the team's consensus decision first |
| A failed consensus may or may not count as a deadlock | `mgmt.undecided.persistent-deadlock-criteria` | The matter stays undecided | Stops and raises the open question |
| A referral to the CEO or the CTO is asked for and the matter has not been taken to Business Support for coaching | `mgmt.not-ready.deadlock-not-yet-coached` | Nothing is referred | Take the matter to Business Support for coaching first |
| A referral is asked for and nothing says whether coaching has resolved the matter | `mgmt.not-ready.coaching-outcome-not-known` | Nothing is referred | Establish the outcome of the coaching with the team. Open: who judges it |
| A referral would carry content of the coaching | `mgmt.not-permitted.coaching-content-in-referral` | Nothing is referred | Refer with the steps already taken only |
| The matter is a deadlock another team escalated | `mgmt.not-permitted.deadlock-not-the-teams-own` | Nothing is handled here | Take it to Escalated deadlock resolution, in Governance |
| A matter is to be referred and no source says whether the CEO or the CTO decides it, or whether it is weighty enough | `mgmt.undecided.deadlock-decider-not-set` | Open: nothing says who decides | Stops and raises the open question (Management domain map, open question 6) |
| The CEO or the CTO who would decide is among the members who disagree, or has a personal stake in the matter | `mgmt.undecided.deadlock-decider-party-to-matter` | Open | Stops and raises the open question; a personal stake is Decision conflict handling's |
| A hiring decision returned as direction and the team still cannot reach consensus | `mgmt.undecided.no-consensus-after-direction` | No vacancy is opened and no candidate is selected (guarantee 6) | Stops and raises the open question (common consensus contract, open question 12) |
| Business Support cannot coach the team (for example no coach is free) | Open: no code is defined in a Business Support contract for the Management Team's deadlocks | Open | Open |

## Rules enforced

- No policy or invariant states the route. Guarantees 1, 3 and 4 rest on the decision "How are the Management Team's own deadlocks resolved?"; guarantee 6 on the decision of 5 December 2026 (Management domain map, Decisions from review).
- `pt:catalog/invariant/consensus-not-voting` (worded for a Product Team; extended to the Management Team by its domain map): guarantee 2.
- `mgmt:catalog/policy/hiring-within-corporate-procedures` (every team selects its own members): guarantee 6.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Consensus decision-making (`mgmt:capability/consensus-decision-making`) | precedes | Own-deadlock handling | Precondition 2: the team has sought consensus and not reached it. Only when consensus fails, so `precedes` and not `requires` or `triggers` (as the common consensus contract treats Consensus facilitation for the other teams) |
| Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`) | precedes | Own-deadlock handling | Same stage 6; `mgmt:journey/mgmt-own-deadlock` "comes from" escalated-deadlock-resolution when the Management Team's own consensus fails. Mere order, and only then. Rests on open question 5 |
| Own-deadlock handling | precedes | Team decision recording (`mgmt:capability/team-decision-recording`) | Stage 6 before stage 7; in `mgmt:journey/mgmt-own-deadlock`, stage 4 before stage 5. Mere order: how a CEO or CTO outcome is recorded is open there |

No edge to Decision conflict handling: it is in stage 5 here and in the same stage 4 of `mgmt:journey/mgmt-own-deadlock`, and no source orders the two.

## Links

- Capability entry: [`../capabilities/own-deadlock-handling.md`](../capabilities/own-deadlock-handling.md)
- Specification: [`../specifications/own-deadlock-handling.feature`](../specifications/own-deadlock-handling.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team); [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md)
- Decisions: Management domain map, Decisions from review: "How are the Management Team's own deadlocks resolved?"; "How do the executives fit a Management Team that decides by consensus?"; "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026)
- Cross-domain contracts it relies on: none exists. The context-map row "Coaching through the Management Team's own deadlocks" (Business Support Team, Consensus facilitation & escalation support; two-way) has no cross-domain contract; Business Support is the side that exposes the coaching (open question 4).

## Open questions

1. Which matters go to the CEO and which to the CTO, and which count as weighty enough (Management domain map, Decisions from review; open question 6 there).
2. When a failed consensus counts as a deadlock, and who judges that coaching has not resolved it.
3. Whether, for a matter other than a hiring decision, what the CEO or the CTO decides stands without the team's consensus. The decision of 5 December 2026 speaks of hiring decisions only.
4. No cross-domain contract carries the coaching row, the row does not name the steps already taken as a fact that comes back, and no row carries the referral or Governance's operating rules. The tool design has no event.
5. Whether the Management Team resolves another team's escalated deadlock by its own consensus, so that this route applies when that fails, or the CEO resolves it directly (Escalated deadlock resolution is owned by the CEO role).
6. A deadlock the decider is party to, and a team that still cannot reach consensus after direction.
7. Guarantee 8 rests on a candidate mode.
8. Whether any law or corporate document bears on a deadlock among those who run the corporation (United States: Delaware; Canada would differ) is not in the RAG.
