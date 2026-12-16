---
id: pt:catalog/contract/facilitation-and-mediation-requests
status: accepted
steward: pt:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/facilitation-and-mediation-requests
graph_nodes: [pt:capability/facilitation-and-mediation-requests]
sources:
  - pt:catalog/capability/facilitation-and-mediation-requests
  - pt:catalog/specification/facilitation-and-mediation-requests
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - bss:catalog/contract/consensus-facilitation
  - bss:catalog/contract/service-request-intake
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 11, Management 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-065)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Facilitation, coaching and advice requests: capability contract

Promises the team that when it cannot reach consensus, or members cannot settle a disagreement on their own, Business Support is asked for the help the team wants (consensus facilitation, conflict coaching or advice) and for nothing more: the asking settles nothing, hands the matter to nobody and is not a condition of the team's deciding. It sits in **Consensus decisions & escalation** (Product Team, Management domain). `bss:journey/consensus-facilitation` uses it at stage 1. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter without consensus | That the team has not reached consensus on a matter it must decide collectively | Consensus decisions & escalation (`pt:capability/consensus-decision-making`, "No decision") | depends on the matter | when consensus facilitation is asked for |
| The disagreement | That members have not settled a disagreement on their own; never what was said | The members concerned; held in the team | yes | when conflict coaching or advice is asked for |
| The help wanted | Which service is wanted: consensus facilitation, conflict coaching, advice, or a check of the steps that remain before escalation | Any member of the team, alone, or the Consensus facilitator (`pt:role/consensus-facilitator`), who may also offer it after a failed facilitation (steward survey, Management 11) | no | always |
| That the matter is a hiring decision | That the decision is one to open a vacancy or to select a candidate | Consensus decisions & escalation | no | when the request follows a failed hiring consensus |
| That the help has ended | Business Support's report that the help asked for has ended; never anything said. For consensus facilitation the event `bss:event/consensus-facilitation/help-ended` (bss3-042); for conflict coaching and advice the event `bss:event/disagreement-mediation/help-ended` (fourth open register, bss4-041). Never a precondition of the team's own decision (P-17) | Consensus facilitation & escalation support or Conflict coaching & advice, Business Support Team (steward survey, Coaching & Advice 4) | no | to close the team's record of the request |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The request for consensus facilitation | That the team wants help reaching consensus on a decision | Consensus facilitation & escalation support, Business Support Team (graph relation; `bss:catalog/contract/consensus-facilitation`, first input), on the Product Team context-map row "Requests for consensus facilitation on any matter, and for a check of remaining steps; facilitation, and notice that help has ended, back" (Consensus decisions & escalation, two-way); it reaches Coaching & Advice through Service request intake as a catalog service (Business Support steward survey, Coaching & Advice 4) | *Proposed:* Open: what the request says of the members (open question 3) |
| The request for conflict coaching or advice | That people in a disagreement want coaching and advice | Conflict coaching & advice, Business Support Team (both context maps, "conflict coaching") | yes: it is about named members; *Proposed:* what it says is Open (open question 3) |
| The request for a check of remaining steps | That the team or a member wants guidance on which resolution steps remain before an escalation | Consensus facilitation & escalation support, Business Support Team (`bss:capability/escalation-readiness-guidance`; steward survey, Management 11) | *Proposed:* Open: what the request says of the members (open question 3) |
| That help has been asked for | A fact about the request: which service was asked for and that it is open; never anything said | Consensus decisions & escalation (Consensus facilitator, Team governance liaison); for a later escalation it is one of the steps taken | yes; held in the team |

The settling of the matter is **not** an output: a decision is the team's (`pt:capability/consensus-decision-making`), and a disagreement is settled by the members.

## Preconditions

1. The team has not reached consensus on a matter it must decide collectively, or members have not settled a disagreement on their own (scenarios "A team that cannot reach consensus asks Business Support for consensus facilitation" and "Members in a disagreement ask for conflict coaching and advice", Given; graph description).
2. The help asked for is one Business Support gives: consensus facilitation, coaching, advice, or a check of remaining steps (scenario "Business Support is not asked to settle the matter or to act as a go-between"; Business Support domain map, Decisions from review; steward survey, Management 11).

The team's agreement to ask is not a condition: any member may ask alone (steward survey, Management 11).

## Guarantees

1. Business Support is asked for the service the team wants, in the team's own words (first two scenarios; `bss:catalog/contract/service-request-intake`, guarantee 3, for a request that passes through intake).
2. The asking settles nothing: a matter without consensus stays undecided until the team itself reaches consensus, and a disagreement stays the members' to settle (first two scenarios; `pt:catalog/invariant/consensus-not-voting`).
3. Business Support is never asked through this capability to decide the matter or to act as a neutral go-between, within the team or between teams (scenario "Business Support is not asked to settle the matter or to act as a go-between"; steward survey, Management 14).
4. For any matter the team cannot reach by consensus, consensus facilitation is asked for before the matter is escalated to the Management Team (scenario "A hiring decision without consensus is taken to consensus facilitation before it is escalated", for a hiring decision; `pt:catalog/contract/consensus-decision-making`, guarantee 8; Management decisions steward survey, Strategy & Governance 7, for every matter). It promises nothing about how facilitation works.
5. Asking is never a condition of the team's deciding: a team that does not ask goes on deciding, and no approval from Business Support is needed (scenario "The team decides without asking for help"). Guarantee 4 sets an order before escalation; it is not a condition of the team's deciding.
6. No AI agent decides to ask, or asks, for the team: a person asks, and AI may only draft the request (graph mode human-only, a candidate; scenario "A person asks and AI only drafts the request"; Business Support steward survey, Coaching & Advice 4).
7. Nothing that is said in the facilitation or the coaching is brought back into the team's records by this capability; only the fact that help was asked for is kept (capability entry, Exceptions and Personal data; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). No scenario.
8. Every request for Business Support's help in a disagreement goes through this capability, whichever of the four kinds of help it is; any member may ask alone, and the Consensus facilitator may also offer a check of remaining steps after a failed facilitation (scenarios "Any member may ask for help alone" and "A check of remaining steps is asked for through the same route"; steward survey, Management 11).
9. The team's own request is the request Business Support receives, and the team's record of it is closed when Business Support reports that the help has ended; nothing said in the help is added (scenario "The team's record of a request closes when Business Support reports that the help has ended"; Business Support steward survey, Coaching & Advice 4).

## Error behaviour

Codes marked (exists) are in a team's `errors.md`; the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Help is asked for and there is no matter without consensus and no unsettled disagreement in the team | `pt.not-ready.no-matter-to-ask-help-for` | Nothing is asked of Business Support (precondition 1) | Go on with the team's own decision-making |
| The request would have Business Support decide the matter, settle the disagreement or act as a neutral go-between | `pt.not-permitted.business-support-not-asked-to-settle` | No such request is made (guarantee 3) | Ask for consensus facilitation, coaching or advice; an outside mediator is bought by the team itself (Purchasing & outside services) |
| *Proposed.* It matters what the request may say of the matter or of named members | `pt.undecided.help-request-content` | Open: only that help is wanted, and which, is passed on | Stop and raise the open question (open question 3) |
| *Proposed.* A request is looked for and none is recorded | `pt.not-found.help-request-not-found` | Nothing changes | Check whether the team has asked |
| *Proposed.* The team withdraws or changes its request | `bss.undecided.service-request-withdrawn-or-changed` (exists) | As that code states | Stop and raise the open question (open question 6) |

The earlier row for `pt.undecided.who-may-ask-for-help` was removed by the steward survey decision Management 11 (7 December 2026): any member may ask alone. The rows for `pt.undecided.facilitation-request-route-not-agreed` (the row to Business Support now exists; Management 11 and Coaching & Advice 4) and `pt.undecided.persistent-deadlock-criteria` (facilitation comes before every escalation; Strategy & Governance 7) were removed on 10 December 2026 (second-register confirmation 16).

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 2.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 7.
- Guarantee 3 rests on the Business Support domain map (Decisions from review, "Does Business Support act as a neutral go-between (a mediator) inside a team?"); guarantee 4 on the decisions of 5 December 2026 (Management domain map) and Strategy & Governance 7; guarantee 5 on the context-map design rules. No policy or invariant in a catalog states them yet.

## Related capabilities

Edges to capabilities of `bss:journey/consensus-facilitation` only. All three are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/consensus-decision-making` | precedes | `pt:capability/facilitation-and-mediation-requests` | Precondition 1: help is asked for after the team has not reached consensus (that contract's error row for `pt.declined.consensus-not-reached` names this capability). Only when consensus fails, so not `requires` or `triggers`. The journey lists the request (stage 1) before the facilitated decision-making (stage 3), which is the team's next attempt |
| `pt:capability/facilitation-and-mediation-requests` | triggers | `bss:capability/consensus-facilitation` | Journey trigger "A team asks for help reaching consensus on a decision"; `bss:catalog/contract/consensus-facilitation`, precondition 1 |
| `pt:capability/facilitation-and-mediation-requests` | triggers | `bss:capability/escalation-readiness-guidance` | Guarantee 8: the check of remaining steps is asked for through this capability (steward survey, Management 11). Now in the graph |

No edge to `bss:capability/service-request-intake` (same stage) is proposed here: the request passes through intake (Coaching & Advice 4), but whether that is an edge of this capability or of Business Support's is for `bss-coaching-advice`. No edge to the capabilities of stages 4 to 6 beyond the order of the stages.

## Links

- Capability entry: [`../capabilities/facilitation-and-mediation-requests.md`](../capabilities/facilitation-and-mediation-requests.md)
- Specification: [`../specifications/facilitation-and-mediation-requests.feature`](../specifications/facilitation-and-mediation-requests.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`coaching-content-stays-behind-confidentiality-wall`](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "Does Business Support act as a neutral go-between (a mediator) inside a team?", "Does Business Support arrange outside professional mediators?" and "What is shared on escalation?"; Management domain map, Decisions from review, 5 December 2026 (where a failed hiring consensus goes; the outcome only returns the matter to the team).
- Capability contracts it follows or hands to: [`consensus-decision-making.md`](consensus-decision-making.md); Business Support Team: [`consensus-facilitation`](../../../business-support/knowledge-catalog/contracts/consensus-facilitation.md), [`service-request-intake`](../../../business-support/knowledge-catalog/contracts/service-request-intake.md).
- Cross-domain contracts it relies on (both written by the Business Support Team, which owns the service exposed): [`consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation`](../../../business-support/knowledge-catalog/contracts/consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation.md), for the row "Requests for consensus facilitation on any matter, and for a check of remaining steps; facilitation, and notice that help has ended, back"; and [`mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching`](../../../business-support/knowledge-catalog/contracts/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md), for the row "conflict coaching" (fourth open register, bss4-041).

## Open questions

1. Settled; no longer open: any member may ask alone; the team's agreement is not needed (guarantee 8; steward survey, Management 11). The graph description's "the team's agreed request" now states an old position (reworded wording is in the notes file for the graph; open register, pt-065).
2. Settled: requests reach Coaching & Advice through Service request intake as a catalog service (Business Support steward survey, Coaching & Advice 4), on the Product Team context-map row "Requests for consensus facilitation on any matter ..." (Consensus decisions & escalation, two-way). The error row for `pt.undecided.facilitation-request-route-not-agreed` was removed (second-register confirmation 16). Whether Business Support's `bss.undecided.consensus-facilitation-for-team-without-link` still applies to other teams is for `bss-coaching-advice`.
3. What a request may say of the matter and of named members, and what Business Support may record of it.
4. Settled for a disagreement: every request for help in a disagreement goes through this capability (steward survey, Management 11). Still open: whether requests for individual and team coaching outside a disagreement sit here; the context map carries "coaching" to Responsibilities & TMLUs.
5. Settled (Management decisions steward survey, Strategy & Governance 7): every matter goes to facilitation before escalation, and any member may escalate once it has failed. Settled (P-17, third open register, 10 December 2026): there is no test of being stuck; Business Support checks only that facilitation took place. After facilitation the Management Team decides (E-0 to E-3). Confirmed (P-34, fourth open register, 11 December 2026): a deadlock counts as "persistent" once Business Support's facilitation has been tried and has ended and the team states it still has no consensus; there is no separate test.
6. Withdrawing or changing a request. What the team learns when the help has ended is settled: that it has ended, and the team's record closes (guarantee 9; Coaching & Advice 4).
7. Guarantee 7 has no scenario.
8. No legal point is stated; none has a source in the RAG.
