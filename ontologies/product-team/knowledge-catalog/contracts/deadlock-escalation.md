---
id: pt:catalog/contract/deadlock-escalation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/deadlock-escalation
graph_nodes: [pt:capability/deadlock-escalation]
sources:
  - pt:catalog/capability/deadlock-escalation
  - pt:catalog/specification/deadlock-escalation
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/contract/facilitation-and-mediation-requests
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - bss:catalog/contract/escalation-readiness-guidance
  - tech:catalog/contract/escalation-to-management
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-073)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 11)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 6, 15 and 16)
---

# Deadlock escalation: capability contract

Promises the team's members that an issue they cannot resolve by consensus is taken to the Management Team only on a member's decision to escalate once consensus facilitation has failed, that every matter goes to consensus facilitation first, that nothing said in coaching goes with it, and that what comes back on a hiring decision is direction and never the team's decision. It sits in **Consensus decisions & escalation** (Product Team, Management domain). `mgmt:journey/escalated-deadlock-resolution` uses it at stage 3. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The unresolved issue | A matter the team must decide collectively and has not decided | Consensus decisions & escalation (`pt:capability/consensus-decision-making`, "No decision") | depends on the matter; held in the team's own records | always |
| A member's decision to escalate | That a member of the team has decided to escalate the issue; any member may, once consensus facilitation has failed (Management decisions steward survey, Strategy & Governance 7) | A member of the team, with the Consensus facilitator (`pt:role/consensus-facilitator`; graph mode reason; no role in the graph stands for a member) | no | always |
| The steps already taken | Which steps the team has taken to resolve the issue (direct discussion, renegotiation, facilitation, conflict coaching); never the content of coaching | Consensus decisions & escalation; assembled with AI assistance (graph mode reason) | depends on the matter | always |
| That consensus facilitation has been tried | That Business Support's consensus facilitation was tried on the matter and consensus is still not reached | Consensus facilitation & escalation support, Business Support Team, on the Product Team context-map row "Requests for consensus facilitation on any matter ...; facilitation, and notice that help has ended, back" (Consensus decisions & escalation, two-way) | no | always (Strategy & Governance 7; for a hiring decision also the decision of 5 December 2026) |
| The Management Team's outcome | What the Management Team returns on the escalated issue | Governance, Management Team (context-map row "limits, contract signature, escalations", two-way) | depends on the matter | when an outcome is given |

Guidance from Business Support on which resolution steps remain (`bss:capability/escalation-readiness-guidance`) may inform the members; it is not an input this capability waits for.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The escalated issue | That the team has an issue it cannot resolve by consensus, what the issue is and which steps have been taken | Governance, Management Team (context-map row "limits, contract signature, escalations"; Management map: "escalated deadlocks in"); submitted by the Team governance liaison (`pt:role/team-governance-liaison`) | depends on the matter; what it may hold is Open (open question 5) |
| That the issue is escalated and still undecided | A fact about the issue | Consensus decisions & escalation (Consensus facilitator) | no |
| The outcome as returned to the team | Direction that returns the matter to the team: for a hiring decision, and for any other matter, binding only on a reserved matter (Management Strategy & Governance 6; open register 2, pt2-039) | Consensus decisions & escalation, for the team's own consensus (`pt:capability/consensus-decision-making`); routed by the Team governance liaison | depends on the matter |

## Preconditions

1. The team has sought consensus on the issue and has not reached it (scenario "An issue the team cannot resolve by consensus is taken to the Management Team"; made true by `pt:capability/consensus-decision-making`, error row `pt.declined.consensus-not-reached`). Open for a referral without a failed consensus (open question 8).
2. A member of the team has decided to escalate; any member may do so alone once consensus facilitation has failed (scenario "A drafted escalation is not an escalation"; graph mode reason, a candidate; Management decisions steward survey, Strategy & Governance 7).
3. For every matter: direct discussion (the team has sought consensus, precondition 1) and Business Support's consensus facilitation have been tried and consensus is still not reached; coaching is a step only where it applies (Strategy & Governance 7). For a hiring decision this was already decided (scenario "A hiring decision is escalated only after consensus facilitation"; Management domain map, Decisions from review, 5 December 2026; `pt:catalog/contract/consensus-decision-making`, guarantee 8).
4. For a commitment a member has not fulfilled: a TMLU review or a direct renegotiation has been held first (scenario "An unfulfilled commitment is escalated only after a TMLU review or renegotiation"; made true by `pt:capability/tmlu-review` or `pt:capability/tmlu-negotiation`; steward survey, Management 10). Business Support's coaching stays offered and is never a condition.

## Guarantees

1. An issue that meets the preconditions is taken to the Management Team (Governance) for resolution (scenario "An issue the team cannot resolve by consensus is taken to the Management Team"; domain map, "unresolved issues go to the Management Team").
2. The issue stays undecided in the team while it is escalated; no vote or tie-breaker settles it (same scenario; `pt:catalog/invariant/consensus-not-voting`).
3. No matter is escalated before Business Support's consensus facilitation has been tried (scenario "A hiring decision is escalated only after consensus facilitation", for a hiring decision; Strategy & Governance 7 for every matter, no scenario yet).
4. An outcome the Management Team gives is routed back to the team. For a hiring decision it is direction and is never recorded or used as the team's decision: the team must reach consensus itself, and no vacancy is opened and nobody is handed over for employment on the outcome alone (scenario "The outcome of an escalated hiring decision returns the matter to the team"; Management domain map, Decisions from review, 5 December 2026). On a matter that is not a hiring decision the outcome is likewise direction that returns the matter to the team, binding only on a reserved matter; Governance reaches it by Management Team consensus (scenario "The outcome on a matter other than a hiring decision returns the matter to the team"; Management decisions steward survey, Strategy & Governance 6; open register 2, pt2-039). A team that still cannot agree after the return sends the matter to The Board with each member's position (open question 7; tech-066), through Governance, which puts the matter to the board (second-register confirmation 6).
5. Nothing is taken to the Management Team on a draft alone: an AI agent may assemble the record of steps already taken and draft the escalation, and a member decides to escalate and the members own the case (scenario "A drafted escalation is not an escalation").
6. The escalation and the record of steps already taken name the steps and never hold the content of coaching (scenario "The escalation names the steps taken and never the content of coaching"; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
7. It resolves nothing itself: the resolution sits in Governance (`mgmt:capability/escalated-deadlock-resolution`; Management domain map, "It resolves issues escalated when teams cannot reach consensus"). No scenario.
8. An unfulfilled commitment is not escalated before a TMLU review or a direct renegotiation; conflict coaching is never required first (scenario "An unfulfilled commitment is escalated only after a TMLU review or renegotiation"; steward survey, Management 10).

## Error behaviour

Codes with the prefix `pt` are new with this contract unless marked (exists); the others exist in the named team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not sought consensus on the issue | `pt.not-ready.consensus-not-sought` | Nothing is escalated | Take the matter to the team's consensus decision (Consensus decision-making) |
| No member has decided to escalate (only a draft exists, prepared by an AI agent or a role) | `pt.not-ready.escalation-not-decided-by-members` | Nothing is taken to the Management Team; a draft stays in the team | Put the draft to the team's members; any member may decide to escalate once facilitation has failed (Strategy & Governance 7) |
| A matter is to be escalated and Business Support's consensus facilitation has not been tried | `pt.not-ready.consensus-facilitation-not-tried` | The matter is not escalated and stays undecided | Ask Business Support for consensus facilitation first (Facilitation and mediation requests; Strategy & Governance 7, and for a hiring decision the decision of 5 December 2026) |
| An unfulfilled commitment is to be escalated and no TMLU review or direct renegotiation has been held | `pt.not-ready.tmlu-review-not-held` (exists) | Nothing is escalated (guarantee 8) | Hold a TMLU review or renegotiate the commitment directly first (steward survey, Management 10) |
| It matters what the escalation may hold about named members or candidates | `pt.undecided.escalation-content` | Open: only what the issue is and which steps were taken is passed on | Stop and raise the open question (open question 5) |
| The record of steps or the escalation would hold what was said in coaching | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | No coaching content is held or passed on (guarantee 6) | Name the steps only |
| A matter is to be escalated on which the team has not failed to reach consensus (a reserved matter referred from compliant-path design) | `pt.undecided.escalation-without-failed-consensus` | Open | Stop and raise the open question (open question 8) |
| The outcome of an escalated matter that is not a reserved matter (a hiring decision or any other) is to be recorded or used as the team's decision | `pt.declined.escalation-outcome-not-the-teams-decision` | Nothing stands as the team's decision; for a hiring decision no vacancy is opened and nobody is handed over (guarantee 4) | Take the matter, with the direction, back to the team's consensus decision |
| An outcome is to be recorded, or an escalation read, and no such issue has been drafted or escalated | `pt.not-found.no-escalated-issue` | Nothing is recorded | Check which issue is meant |
| The team reaches consensus on the issue, or the matter falls away, after it has been escalated | `pt.withdrawn.escalated-issue-resolved-in-team` | Open; the handling is not recorded | Tell Governance; raise the open question (open question 7) |

The earlier rows for `pt.undecided.persistent-deadlock-criteria`, `pt.undecided.escalation-procedure-not-defined` and `pt.undecided.who-decides-to-escalate` were removed on 10 December 2026: Strategy & Governance 7 settles which steps come first and who may escalate, the row to Governance carries the escalation, and confirmation 6 the route to The Board (second-register confirmations 15 and 16).

Business Support telling the Management Team the steps already taken is not this capability: that exchange is between the two of them (Business Support domain map, "What is shared on escalation?").

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 2.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 6.
- Precondition 3 and guarantees 3 and 4 rest on the decisions of 5 December 2026 (Management domain map, Decisions from review); guarantee 4 for other matters rests on Management Strategy & Governance 6 (open register 2, pt2-039); precondition 2, and precondition 3 and guarantee 3 for other matters, rest on Strategy & Governance 7. No policy or invariant in a catalog states them yet.
- Guarantee 5 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only. Proposed; not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/deadlock-escalation` | requires | `pt:capability/consensus-decision-making` | Precondition 1 holds only because the team sought consensus and that capability gave "consensus not reached" (journey stage 1 before stage 3; trigger "A team cannot reach consensus on a matter") |
| `pt:capability/facilitation-and-mediation-requests` | precedes | `pt:capability/deadlock-escalation` | Stage 1 before stage 3; that contract's guarantee 4 (facilitation is asked for before a hiring decision is escalated). Since Strategy & Governance 7 facilitation comes before every escalation and every request goes through that capability (Product Team steward survey, Management 11), so `requires` may now fit; the edge type is left for the steward (notes file) |
| `pt:capability/tmlu-review` | precedes | `pt:capability/deadlock-escalation` | Precondition 4 and guarantee 8, for an unfulfilled commitment only and not `requires`; the edge is not drawn the other way round (open register, pt-073) |
| `bss:capability/consensus-facilitation` | precedes | `pt:capability/deadlock-escalation` | Precondition 3: for a hiring decision (decision of 5 December 2026) and, since Strategy & Governance 7, for every matter. Kept as `precedes` here; whether it becomes `requires` is left for the steward (notes file) |
| `pt:capability/deadlock-escalation` | parallel_with | `bss:capability/escalation-readiness-guidance` | Same stage 3; the guidance tells the team which steps remain and nothing waits for it (`bss:catalog/contract/escalation-readiness-guidance`, guarantee 3 and `bss.not-ready.escalation-readiness-check-not-requested`) |
| `pt:capability/deadlock-escalation` | triggers | `mgmt:capability/escalated-deadlock-resolution` | Guarantee 1: the escalated issue is what Governance resolves (graph relation "receipt and resolution of escalations"; stage 3 to stage 6) |
| `pt:capability/deadlock-escalation` | precedes | `bss:capability/escalation-process-history` | Stage 3 before stage 4: on escalation the Management Team asks Business Support which steps were taken (Business Support domain map). The team does not start that exchange, so not `triggers` |

No edge to `bss:capability/escalation-to-management-team` or `tech:capability/escalation-to-management` (same stage): they are the other teams' counterparts, used by whichever team is deadlocked. No edge to `pt:capability/team-decision-record` (stage 7) beyond the order of the stages: that record holds a decision the team reached by consensus, and whether an escalation's outcome is recorded there is not stated.

## Links

- Capability entry: [`../capabilities/deadlock-escalation.md`](../capabilities/deadlock-escalation.md)
- Specification: [`../specifications/deadlock-escalation.feature`](../specifications/deadlock-escalation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`coaching-content-stays-behind-confidentiality-wall`](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Product Team domain map, Management domain row "Consensus decisions & escalation" and open question 2. Management domain map, Decisions from review, 5 December 2026 ("When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?", which names the Product Team route; "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"). Business Support domain map, Decisions from review, "What is shared on escalation?".
- Capability contracts it follows or hands to: [`consensus-decision-making.md`](consensus-decision-making.md), [`facilitation-and-mediation-requests.md`](facilitation-and-mediation-requests.md); Business Support Team: [`escalation-readiness-guidance`](../../../business-support/knowledge-catalog/contracts/escalation-readiness-guidance.md); Technical Team's counterpart: [`escalation-to-management`](../../../technical/knowledge-catalog/contracts/escalation-to-management.md). `mgmt:capability/escalated-deadlock-resolution` is being written in the same run.
- Cross-domain contracts it relies on: [`consensus-decisions-escalation-to-governance-escalations.md`](consensus-decisions-escalation-to-governance-escalations.md) (draft), for the escalation crossing to Governance and the outcome coming back.

## Open questions

1. Settled (Management decisions steward survey, Strategy & Governance 7; second-register confirmation 16): direct discussion and consensus facilitation come before escalation, and any member may escalate once facilitation has failed. No step here waits on criteria for a "persistent deadlock"; whether the domain map's open question 2 needs any as policy content is parked (open register 2, pt2-067, P).
2. Settled: the Product Team context-map row "Requests for consensus facilitation on any matter, and for a check of remaining steps; facilitation, and notice that help has ended, back" (Consensus decisions & escalation, two-way, Business Support Team) carries the input "That consensus facilitation has been tried".
3. Settled (Strategy & Governance 7): for every matter, direct discussion and consensus facilitation come first, and coaching only where it applies; for an unfulfilled commitment also a TMLU review or direct renegotiation, never conflict coaching as a condition (precondition 4; steward survey, Management 10). Strategy & Governance 7 also says Escalated deadlock resolution asks Business Support for the steps already taken; whether the Management Team may send an escalation back for more steps is for `mgmt-strategy-governance`.
4. Settled (Strategy & Governance 7): any member may escalate, alone, once facilitation has failed.
5. What an escalation holds, and how a matter resting on a member's TMLU or on candidates is put without content that stays in the team.
6. Settled (Management decisions steward survey, Strategy & Governance 6; open register 2, pt2-039): on a matter that is not a hiring decision the Management Team's outcome is direction that returns the matter to the team, binding only on a reserved matter (guarantee 4). The row for `pt.undecided.escalation-outcome-for-other-matters` was removed.
7. What happens when the team resolves the issue itself after escalating. Settled for a matter returned to the team that it still cannot agree (open register, tech-066, Board choice): there is no second escalation to Governance; nothing is decided for the team and the status quo stands, and the team sends the matter to The Board with each member's position; facilitation may be offered again. It applies to every matter, as the hiring route does.
8. Whether a reserved matter is referred here without a failed consensus (`bss:journey/compliant-path-design`, stage 6, gap). Strategy & Governance 7 says "a reserved matter is referred, not escalated", which reads as answering it (not here); the code `pt.undecided.escalation-without-failed-consensus` was not in the steward's list of settled codes, so it is kept until the steward matches it (notes file).
9. Which Management Team role receives the escalation.
10. Guarantee 7 has no scenario.
11. No legal point is stated; none has a source in the RAG.
