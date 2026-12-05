---
id: bss:catalog/contract/tmlu-commitment-mediation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/tmlu-commitment-mediation
graph_nodes: [bss:capability/tmlu-commitment-mediation]
sources: [bss:catalog/capability/tmlu-commitment-mediation, bss:catalog/specification/tmlu-commitment-mediation, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, pt:catalog/policy/team-keeps-its-own-tmlu-records, bss:catalog/contract/disagreement-mediation, bss:catalog/contract/mediation-suitability-screening, bss:catalog/contract/tmlu-commitment-negotiation-support, bss:catalog/contract/escalation-process-history, bss:catalog/contract/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/domain-models/context-map.md]
---

# TMLU commitment conflict coaching: capability contract

Promises the people concerned with an unfulfilled TMLU commitment who ask for it coaching and advice, by a person, on ways through it; and promises every team that the Conflict coach is never a neutral go-between, decides nothing about the commitment, holds no TMLU record, gives no approval of an escalation and keeps what is said behind the confidentiality wall. It sits in Conflict coaching & advice (`bss:subdomain/mediation-conflict-resolution`; the ids keep the earlier names). Written for `bss:journey/tmlu-commitment-dispute`, stages 3 and 5, where the team is a Product Team. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for conflict coaching | That the people concerned with an unfulfilled TMLU commitment want conflict coaching | The team's Consensus decisions & escalation (Product Team; context-map row "conflict coaching"), through `pt:capability/facilitation-and-mediation-requests`. Open: who must ask (open question 2) | yes: it shows that a named member's commitment is in dispute. What intake may record of it is open (open question 9) | always |
| Hand-over of the unfulfilled commitment | That a commitment has not been settled by direct discussion and renegotiation; never the TMLU record | TMLU facilitation, `bss:role/tmlu-facilitator` (context-map row "unfulfilled commitments"; graph). What else it may carry is open (open question 4) | yes | when TMLU facilitation supported the renegotiation |
| That direct discussion and renegotiation took place | A fact about the team's own earlier steps | The people concerned. Open: how the Conflict coach comes to know it (open question 1) | yes | Open |
| What the people say in conflict coaching | What each person says about the commitment and the disagreement | The people coached; it stays in the engagement, in Conflict coaching & advice | yes | always |
| That the matter is a disagreement and not a complaint | The result of the suitability check (`bss:catalog/contract/mediation-suitability-screening`, Outputs, "The kind of matter") | `bss:role/mediator`; it stays in the engagement | yes | always |

The TMLU and its content are **not** inputs. The Conflict coach works without the TMLU record.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The conflict coaching | The coaching and the advice on ways through the unfulfilled commitment | The people who asked | no |
| That conflict coaching took place | A fact about the engagement, never anything said and never an outcome | The people coached; held in Conflict coaching & advice; on escalation it is one of the steps already taken (`bss:capability/escalation-process-history`). Open: when an engagement has ended (open question 5) | yes: it is about named people |

A settlement is **not** an output of this capability: it is the people's own. A changed commitment and the entry in the TMLU record are not outputs either: they are the team's (`pt:capability/tmlu-negotiation`, `pt:capability/tmlu-record-keeping`). An escalation is the team's (`pt:capability/deadlock-escalation`).

## Preconditions

1. The people concerned have asked for conflict coaching (scenario "The people concerned are coached and settle the matter themselves"; entry, "Starts when"). Open: whether every person concerned must have asked (open question 2).
2. The matter is a disagreement over an unfulfilled TMLU commitment and not a conduct or wage complaint (entry, Exceptions; `bss:catalog/contract/mediation-suitability-screening`, guarantees 1 and 2).
3. Direct discussion and renegotiation have come first and have not settled the matter (same scenario, Given; context map, section 1, "unfulfilled commitments"; graph description). Open: whether conflict coaching is refused when they have not, and how it is known (open question 1). Until that is decided this precondition is checked only as what the people say.

## Guarantees

1. The people concerned are coached and advised on ways through the matter by a person, and any settlement is their own (scenario "The people concerned are coached and settle the matter themselves").
2. The Conflict coach is never a neutral go-between within a team: the coach carries nothing between the member and the team, does not stand between them as a neutral party and brings them no settlement (scenario "The Conflict coach is never a neutral go-between and decides nothing about the commitment"; domain map, Decisions from review).
3. The Conflict coach decides nothing about the commitment: not whether it was fulfilled, not who is right, and not what it should now be. A commitment is agreed only by the member and the team (same scenario; `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`).
4. Business Support holds no TMLU record: conflict coaching is given without it, and any outcome is recorded by the team in its own TMLU records (scenario "Conflict coaching is given without the TMLU record").
5. Nothing that was said is passed on outside the engagement, including to the rest of the team and to TMLU facilitation; on escalation the Management Team learns only that conflict coaching took place (scenario "What is said in conflict coaching stays behind the confidentiality wall").
6. Conflict coaching gives no approval of an escalation and no recommendation on one, on membership or on termination; the decision to escalate is the team's own (scenario "An unsettled commitment is the team's to escalate"; context map, design principle 2). It promises nothing about whether conflict coaching must come before an escalation: that is not defined (open question 7).
7. No AI agent takes part in the coaching, and nothing said passes through AI (graph mode, a candidate: "trust, judgement and confidentiality that need a person"). No scenario.
8. Business Support arranges no outside mediator; a team that wants one buys it itself within its limits (domain map, Decisions from review). No scenario.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Nobody concerned has asked for conflict coaching | `bss.not-ready.conflict-coaching-not-requested` (exists) | Nobody is coached; the team's own steps go on | The people ask, or go on without conflict coaching |
| The Conflict coach is asked to carry proposals between the member and the team, to stand between them as a neutral party, or to bring a settlement | `bss.declined.conflict-coach-not-a-go-between` (exists) | Nothing is carried between the people; the coaching goes on if they want it | The people work it through themselves, with coaching |
| The Conflict coach is asked to say whether the commitment was fulfilled or who is right, or to settle the matter | `bss.declined.resolution-stays-with-the-people` (exists) | Nothing is settled or judged | The people settle it themselves, or the team escalates |
| The Conflict coach is asked to set, change or agree the commitment | `bss.declined.tmlu-commitments-stay-with-member-and-team` (exists) | No commitment is set by Business Support | The member and the team agree it themselves, in the team's own negotiation |
| The Conflict coach is offered the TMLU, or Business Support is asked to keep, hold or supply it | `bss.not-permitted.tmlu-record-not-held-in-business-support` (exists) | No TMLU record is held in Business Support | Goes to the team's own TMLU records |
| The matter is a conduct or wage complaint | `bss.declined.complaint-not-taken-in-conflict-coaching` (exists) | The complaint is not taken; the person is told the route | As that contract states (`bss:catalog/contract/mediation-suitability-screening`) |
| Business Support is asked to arrange an outside mediator | `bss.declined.outside-mediator-not-arranged` (exists) | No outside party is engaged by Business Support | The team buys the service itself within its limits |
| Somebody outside the engagement asks what was said | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing said is passed on | On escalation, asks for the steps already taken (`bss:capability/escalation-process-history`) |
| The team asks Business Support to approve, or to advise for or against, an escalation | `bss.declined.escalation-decision-stays-with-team` (exists) | No approval and no recommendation is given | The team decides itself (`pt:capability/deadlock-escalation`) |
| Conflict coaching is asked for and direct discussion or renegotiation has not taken place, or it cannot be told whether it has | `bss.undecided.earlier-steps-before-tmlu-commitment-coaching` | Open: no source says the people are refused; none says they are coached | Raises the open question (open question 1) |
| Only some of the people concerned have asked, or the team asks about a member who has not asked | `bss.undecided.conflict-coaching-without-every-person` (exists) | Open | Raises the open question (open question 2) |
| The hand-over from TMLU facilitation is to carry more than that a commitment is unsettled | `bss.undecided.unfulfilled-commitment-hand-over-content` | Nothing said in a negotiation and no TMLU content is passed | Raises the open question (open question 4) |
| It must be known whether an engagement has ended, or what may be kept of it | `bss.undecided.conflict-coaching-engagement-end` (exists) | Nothing said, and no outcome, is recorded | Raises the open question (open question 5) |
| Somebody is to be told whether the people settled the matter | `bss.undecided.tmlu-commitment-coaching-outcome-told` | No outcome is told by Business Support; the people may say it themselves | Raises the open question (open question 5) |
| The request comes from the Technical Team, the Management Team or within the Business Support Team itself | `bss.undecided.tmlu-commitment-coaching-for-team-without-link` | Open | Raises the open question (open question 6) |
| The request is to be recorded at intake as a request for a confidential service | `bss.undecided.confidential-request-record` (exists) | As that code states | Raises the open question (open question 9) |
| The people withdraw or change their request | `bss.undecided.service-request-withdrawn-or-changed` (exists) | As that code states | Raises the open question |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 5; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record` and `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantees 3 and 4; errors `bss.declined.tmlu-commitments-stay-with-member-and-team` and `bss.not-permitted.tmlu-record-not-held-in-business-support`. The first policy was written for TMLU facilitation; the domain map's statement behind it covers Business Support as a whole.
- Business Support domain map, Decisions from review, "Does Business Support act as a neutral go-between (a mediator) inside a team?", "What happens to the Mediation & conflict resolution subdomain?" and "Does Business Support arrange outside professional mediators?": guarantees 2 and 8. Not catalog entries of their own.
- Context-map design principle 2, "Enable, don't gate": guarantee 6. Not a catalog entry of its own.
- No rule states precondition 3 as a condition: it rests on the context-map row and the graph description, which give an order.

## Related capabilities

Edges to capabilities of `bss:journey/tmlu-commitment-dispute` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/tmlu-commitment-mediation` | requires | `bss:capability/mediation-suitability-screening` | Precondition 2 holds because of guarantees 1 and 2 of the suitability check (stage 4 before stage 5; the check also runs during the coaching). If the steward folds the check into conflict coaching, the edge falls away |
| `bss:capability/tmlu-commitment-mediation` | requires | `pt:capability/facilitation-and-mediation-requests` | Precondition 1: for a Product Team the request for conflict coaching is that capability's output (its contract, Outputs, "The request for conflict coaching or advice"; both in stage 3). Whether a person may ask the Conflict coach directly is open |
| `pt:capability/tmlu-review` | precedes | `bss:capability/tmlu-commitment-mediation` | Stage 1 before stages 3 and 5. Mere order: precondition 3 is not a decided condition (open question 1) |
| `pt:capability/tmlu-negotiation` | precedes | `bss:capability/tmlu-commitment-mediation` | Stage 2 before stages 3 and 5 ("after direct discussion and renegotiation"). Mere order, for the same reason |
| `bss:capability/tmlu-commitment-negotiation-support` | precedes | `bss:capability/tmlu-commitment-mediation` | Stage 2 before stage 3; where the renegotiation was facilitated, the TMLU facilitator hands the unfulfilled commitment over without the TMLU record (graph; context-map row "unfulfilled commitments"). Mere order: a team may renegotiate without facilitation |
| `bss:capability/tmlu-commitment-mediation` | precedes | `pt:capability/tmlu-record-keeping` | Stage 5 before stage 6. Mere order: the team records its own outcome and nothing from conflict coaching is passed to it (guarantees 4 and 5) |
| `bss:capability/tmlu-commitment-mediation` | precedes | `pt:capability/deadlock-escalation` | Stage 5 before stage 7; "the conflict coaching step before escalation" (graph). Mere order: no source makes conflict coaching a condition of escalating (guarantee 6) |
| `bss:capability/tmlu-commitment-mediation` | precedes | `bss:capability/escalation-process-history` | Stage 5 before stage 7; it is a source of "That conflict coaching took place". Mere order: the history is given whether or not conflict coaching took place |

No edge to `bss:capability/escalation-readiness-guidance` (stage 7): it works from the team's own account and rests on nothing this capability produces.

## Links

- Capability entry: [`../capabilities/tmlu-commitment-mediation.md`](../capabilities/tmlu-commitment-mediation.md)
- Specification: [`../specifications/tmlu-commitment-mediation.feature`](../specifications/tmlu-commitment-mediation.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md), [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md), [`team-keeps-its-own-tmlu-records`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?", "Who keeps TMLU records?", "Does Business Support act as a neutral go-between (a mediator) inside a team?", "What happens to the Mediation & conflict resolution subdomain?" and "Does Business Support arrange outside professional mediators?".
- Capability contracts it meets: [`disagreement-mediation.md`](disagreement-mediation.md), [`mediation-suitability-screening.md`](mediation-suitability-screening.md), [`tmlu-commitment-negotiation-support.md`](tmlu-commitment-negotiation-support.md), [`escalation-process-history.md`](escalation-process-history.md); Product Team, [`facilitation-and-mediation-requests.md`](../../../product-team/knowledge-catalog/contracts/facilitation-and-mediation-requests.md).
- Cross-domain contracts it relies on: [`mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md`](mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md) (exists; its open question 5 names this use, and its text was written for another journey). None was written: the row "unfulfilled commitments" joins two subdomains of one domain.

## Open questions

1. Whether direct discussion and renegotiation are a condition of conflict coaching over a commitment, and how the Conflict coach knows they took place (entry, open question 1).
2. Who the people concerned are, who must ask and whether one side may be coached without the other (entry, open question 2).
3. What the TMLU procedures say about an unfulfilled commitment (entry, open question 3).
4. What the hand-over from TMLU facilitation may carry, given that the two subdomains share only anonymised patterns (entry, open question 4).
5. When an engagement ends, what is kept of it, and whether the fact that the matter was settled may be told to anybody (entry, open question 5).
6. Requests from the Technical Team, the Management Team and inside the Business Support Team (entry, open question 6).
7. Whether conflict coaching must come before an escalation of an unfulfilled commitment, and whether the Management Team may send an issue back for it (entry, open question 7).
8. A settlement that changes the commitment, and "corrective commitments" (entry, open questions 8 and 9).
9. What intake, service usage and usage reports may record of a request that by itself shows a named member's commitment is in dispute (existing undecided codes of Service Management), and how the request reaches the subdomain (`bss:catalog/contract/disagreement-mediation`, open question 1).
10. What law bears on confidentiality and on a matter connected with a protected ground, an accommodation, leave or wages (entry, open question 10). None is stated.
11. Whether this capability is kept apart from conflict coaching (entry, open question 11).
12. Guarantees 7 and 8 have no scenario.
