---
id: bss:catalog/contract/consensus-facilitation
status: accepted
steward: bss:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/consensus-facilitation
graph_nodes: [bss:capability/consensus-facilitation]
sources: [bss:catalog/capability/consensus-facilitation, bss:catalog/specification/consensus-facilitation, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, pt:catalog/invariant/consensus-not-voting, pt:catalog/contract/consensus-decision-making, mgmt:catalog/contract/common-consensus-decision-making, bss:catalog/contract/service-request-intake, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 16), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 11), ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-002), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-045), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-103), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-049), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-09), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-31), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-042, P-17), ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03, K-05)]
---

# Consensus facilitation: capability contract

Promises a team that asks for it a person who facilitates its discussion so that it can reach its own consensus decision; and promises every team that the facilitation decides nothing for it, settles nothing by a vote or a tie-breaker, keeps what is said behind the confidentiality wall, and is never a condition of a decision. It sits in Consensus facilitation & escalation support. Written for `bss:journey/new-team-self-management-start`, stage 5, where the team is a Product Team. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for consensus facilitation | That a team wants help reaching consensus on a decision. Any member may ask alone (steward survey, Coaching & Advice 3) | The team's own request operation in its Consensus decisions & escalation (Product Team: `pt:capability/facilitation-and-mediation-requests`), made by a person (AI may only draft it), reaching Business Support through Service request intake as a catalog service (steward survey, Coaching & Advice 4). The context-map rows are drawn (Business Support context map: Product Teams table, "Consensus facilitation on every matter …"; Technical Team table, "Consensus facilitation when the Technical Team's own consensus fails on any matter …"; the Business Support Team's own Consensus decisions & escalation row; Management Team table) | no. What intake may record of it is open (open question 6) | always |
| The matter to decide | The question the team must decide collectively, as the team words it | The team's Consensus decisions & escalation; it stays the team's | depends on the matter | always |
| What the team says in the discussion | What members say, their positions and their proposals | The team's members; it stays in the engagement, in Consensus facilitation & escalation support | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The facilitated discussion | The facilitation itself | The team that asked | no |
| *Proposed.* Agenda and summary of the options | What the Consensus facilitator prepared for the discussion, with the help of AI | The team that asked; held in Consensus facilitation & escalation support | Open: whether it draws on what the team said (open question 5) |
| That a facilitated discussion took place | A fact about the engagement, never anything said and never whether the team reached consensus (steward survey, Coaching & Advice 2) | The team that asked; held in Consensus facilitation & escalation support; on escalation it is one of the steps already taken (`bss:capability/escalation-process-history`) | yes: it is about a named team's members |
| That the help has ended | That Business Support's help with the request has ended, so that the team's record of the request closes (steward survey, Coaching & Advice 4). Carried by the event `bss:event/consensus-facilitation/help-ended`, with only the request reference; no coaching content and no outcome, and never a precondition of the team's own decision (third open register, bss3-042) | The team's Consensus decisions & escalation (Product Team, Technical Team, Business Support Team, Management Team), on the cross-domain contract for its row | no |
| Offer of consensus facilitation at start-up | That a newly formed team may ask for facilitation of its first consensus decisions; never a request and never a condition (steward survey, Coaching & Advice 4 and 5) | The new team's Consensus decisions & escalation. How Coaching & Advice learns the team exists is open (open question 3) | no |

The team's decision is **not** an output of this capability. It is the team's, reached and recorded in the team (`pt:capability/consensus-decision-making`).

## Preconditions

1. A team, or any one of its members, has asked for help reaching consensus on a decision (scenarios "A team that asks is facilitated and reaches its own consensus decision" and "Any member may ask alone"; steward survey, Coaching & Advice 3). A newly formed team is offered facilitation at start-up and accepts it by asking (scenario "A new team is offered facilitation and accepts it by asking"; steward survey, Coaching & Advice 4). That the team's members have their first TMLUs is not a precondition (steward survey, Coaching & Advice 5).
2. The matter is one the team must decide collectively (`pt:catalog/contract/consensus-decision-making`; `mgmt:catalog/contract/common-consensus-decision-making`, precondition 1). A disagreement between people is handled in Conflict coaching & advice (entry, Exceptions).

## Guarantees

1. The team's discussion is facilitated (*Proposed:* by a person), and a decision reached in it is the team's own (scenarios "A team that asks is facilitated and reaches its own consensus decision" and "A person facilitates and AI only helps to prepare and to record proposals").
2. The Consensus facilitator decides nothing for the team, and *Proposed:* AI decides nothing for the team or for the Consensus facilitator (same scenarios).
3. Where the team does not reach consensus, the matter is not a decision of the team; no vote, no tie-breaker and no act of the facilitator settles it (scenario "A facilitated discussion without consensus leaves the matter undecided").
4. For every matter of a team other than the Management Team, the discussion is facilitated before the matter is escalated; a matter still unresolved after facilitation goes to the **Management Team for a decision**, which binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself) (scenario "A matter the team cannot settle goes to consensus facilitation first, then to the Management Team for a decision"; steward survey, Coaching & Advice 1; The Board, E-0 to E-2, 10 December 2026, `open-register-3/REVISIT.md`, which supersedes C-02 and the earlier "outcome only returns the matter" wording). It promises nothing about how escalation works: the team's own Consensus facilitator sends the matter and records the decision (E-3), the board of directors weighs in only when the Management Team cannot reach consensus, and a team never sends a matter to the board of directors itself; all of this is held by the teams' escalation capabilities and the Management Team, not here. No test of when a team is stuck applies: any member may escalate once facilitation was tried and brought no consensus, on the team's own statement, and Business Support checks only that facilitation took place (scenario "Business Support checks only that facilitation took place before a member escalates"; The Board, P-17, bss3-064; steward survey, Conflict 4; Q-045).
5. Nothing that was said, and not whether the team reached consensus, is passed on outside the facilitation; on escalation the Management Team learns only which steps have been taken (scenario "What is said in a facilitated discussion stays behind the confidentiality wall"; steward survey, Coaching & Advice 2).
6. Facilitation is never a condition of a decision: a team that has not asked decides without it, and no approval from Consensus facilitation & escalation support is needed (entry, Exceptions; context map, design principle 2; no scenario). Guarantee 4 sets the route before escalation; it is not a condition of the team's deciding.
7. A request by one member alone is taken up; no agreement of the team is needed to ask (scenario "Any member may ask alone"; steward survey, Coaching & Advice 3).
8. Business Support reports to the team when its help ends, so that the team's record of the request closes, and notes no outcome (scenario "Business Support reports when its help ends"; steward survey, Coaching & Advice 2 and 4). The report is the event `bss:event/consensus-facilitation/help-ended`, carrying only the request reference; it is never a precondition of the team's own decision (third open register, bss3-042).
9. Facilitation does not wait for a new team's first TMLUs (scenario "A new team is offered facilitation and accepts it by asking"; steward survey, Coaching & Advice 5).
10. The Business Support Team's own disagreement is facilitated by a Coaching & Advice member who is not party to the matter, who steps outside the debate and takes no side (scenario "The Business Support Team's own disagreement is facilitated by a member not party to it"; domain map, Decisions from review, 7 December 2026; steward survey, Coaching & Advice 6).
11. A first TMLU that a transferred member and the team cannot agree is helped to consensus by a Coaching & Advice member who steps outside the debate; what is still not agreed goes to the Management Team for a decision, and the transfer stands (scenario "A first TMLU a transferred member and the team cannot agree is helped to consensus by a member outside the debate"; steward survey, Team Management 6, route superseded by E-0 to E-2). That decision does not set the member's TMLU, which is not agreed until the member agrees (The Board, K-05, 10 December 2026).
12. A data owner that has not fixed a reported data problem is facilitated only at its own request (scenario "A data owner asks for facilitation on a data problem it has not fixed"; steward survey, Data Management & Security 16).
13. After a failed facilitation the Consensus facilitator may offer the check of remaining steps; it is guidance, never a condition (scenario "After a failed facilitation the check of remaining steps may be offered"; Product Team steward survey, Management 11).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No team has asked for consensus facilitation | `bss.not-ready.consensus-facilitation-not-requested` | Nothing is facilitated; the team's own decision-making goes on | The team asks, or decides without facilitation |
| The Consensus facilitator, or AI, is asked to decide the matter or to settle it for the team | `bss.declined.facilitator-does-not-decide` | Nothing is decided for the team | The team goes on seeking consensus |
| A vote or tie-breaker is proposed to end the discussion | `pt.declined.vote-or-tie-breaker` (exists; raised by the team's own capability) | The matter is not decided | Return to seeking consensus |
| The facilitated discussion ends without consensus | `pt.declined.consensus-not-reached` (exists; raised by the team's own capability) | The matter is not a decision of the team; no option stands | Keep working on it, or the team's Consensus facilitator sends it to the Management Team for a decision (guarantee 4) |
| Somebody outside the facilitation asks what was said, or whether the team reached consensus | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing said, and no outcome, is passed on | On escalation, asks for the steps already taken (`bss:capability/escalation-process-history`) |
| *Proposed.* It must be known what may be kept of a facilitation beyond that it took place and that the help has ended | `bss.undecided.consensus-facilitation-end-and-note` | Nothing said, and no outcome, is recorded | Raises the open question (open question 4) |
| *Proposed.* Something the team said is to be given to AI, to prepare or to record proposals | `bss.undecided.facilitation-content-given-to-ai` | Nothing said is given to AI | Raises the open question (open question 5) |
| *Proposed.* The request is to be recorded at intake as a request for a confidential service | `bss.undecided.confidential-request-record` (exists) | As that code states | Raises the open question |
| *Proposed.* The team withdraws or changes its request | `bss.undecided.service-request-withdrawn-or-changed` (exists) | As that code states | Raises the open question |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 5; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- `pt:catalog/invariant/consensus-not-voting`: guarantees 1 to 3; errors `bss.declined.facilitator-does-not-decide` (the name is *Proposed* shape), `pt.declined.vote-or-tie-breaker` and `pt.declined.consensus-not-reached`.
- Guarantee 4 rests on the steward survey, Coaching & Advice 1 (facilitation first, for every matter) and The Board's escalation path of 10 December 2026 (E-0 to E-3, `open-register-3/REVISIT.md`), which supersedes what follows facilitation in the earlier decisions; guarantees 7 to 10 rest on Coaching & Advice 2 to 6 and the Business Support domain map's decision of 7 December 2026. No policy or invariant in a catalog states them yet.
- Context-map design principle 2, "Enable, don't gate": guarantee 6. Not a catalog entry of its own.

## Related capabilities

Edges to capabilities of `bss:journey/new-team-self-management-start` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/consensus-facilitation` | parallel_with | `pt:capability/consensus-decision-making` | Both are in stage 5, "Facilitation of the first consensus decisions" (journey map): the facilitated discussion is the team's own decision-making. Neither produces a precondition of the other: the team can decide without facilitation (guarantee 6), and the decision is not an output of facilitation |

No edge to the capabilities of stages 1 to 4 or 6 is reported: only the order of the stages links them. Already in the graphs, and not of this journey: `mgmt:capability/common-consensus-decision-making` precedes this capability, and this capability precedes `mgmt:capability/escalated-deadlock-resolution` (both for a hiring decision; `mgmt:catalog/contract/common-consensus-decision-making`, guarantee 8). Confirmed by The Board on 10 December 2026 (C-31 item 1; Q-049), not of this journey: `pt:capability/deadlock-escalation` `requires` this capability, drawn in the Product Team graph, replacing this capability `precedes` `pt:capability/deadlock-escalation`. The `requires` means facilitation was **tried**, not that it succeeded (guarantee 3); it does not cover a reserved matter, which is referred, not escalated; and it rests on consensus facilitation only, not on conflict coaching, mediation or `bss:capability/escalation-readiness-guidance` (guarantee 13).

## Links

- Capability entry: [`../capabilities/consensus-facilitation.md`](../capabilities/consensus-facilitation.md)
- Specification: [`../specifications/consensus-facilitation.feature`](../specifications/consensus-facilitation.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?", "Does Business Support act as a neutral go-between (a mediator) inside a team?" and "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (5 December 2026); Management domain map, Decisions from review, 5 December 2026 (where a failed hiring consensus goes); superseded after facilitation by The Board's escalation path of 10 December 2026 (`ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, E-0 to E-3).
- Cross-domain contracts it relies on, one per drawn row (third open register, bss3-042): [`consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation.md`](consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation.md) (Product Team), [`consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation.md`](consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation.md) (Technical Team), [`consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation.md`](consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation.md) (Business Support Team), [`consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md`](consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md) (Management Team).

## Open questions

1. Closed (steward survey, Coaching & Advice 4; second confirmation cycle, Q-103 and The Board's C-09, 10 December 2026): the context-map rows that carry consensus facilitation to a Product Team and to the other teams for every matter are drawn, and `bss.undecided.consensus-facilitation-for-team-without-link` is retired with no replacement. The cross-domain contracts for the four rows are written, with one event, "help has ended" (third open register, bss3-042).
2. Closed (steward survey, Coaching & Advice 4): a request is routed through Service request intake as a catalog service.
3. Closed (steward survey, Coaching & Advice 4): a new team is offered facilitation and accepts it by asking. How Coaching & Advice learns that the team exists is still open (entry, open question 2).
4. Partly closed: Business Support reports when its help ends and notes no outcome (steward survey, Coaching & Advice 2 and 4); what else is kept is open (entry, open question 4).
5. What AI may be given of what the team says (entry, open question 6; policy, open question 4).
6. What intake, service usage and usage reports may record of a request for a confidential service (existing undecided codes of Service Management).
7. Closed for persistent deadlock (second confirmation cycle, Q-045; The Board, P-17, bss3-064, third open register): no test applies; any member may escalate once facilitation was tried and brought no consensus, and Business Support checks only that facilitation took place; `pt.undecided.persistent-deadlock-criteria` is no longer raised here. The escalation procedure itself is not this capability's (entry, open question 5).
8. Whether a facilitated team discussion is behind the confidentiality wall in the same way as coaching (entry, open question 8).
9. The other journeys that use this capability are not covered where they differ (entry, open question 7).
