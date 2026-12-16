---
id: tech:catalog/contract/readiness-review
status: accepted
steward: tech:role/capability-assessor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/readiness-review
graph_nodes: [tech:capability/readiness-review]
sources:
  - tech:catalog/capability/readiness-review
  - tech:catalog/specification/readiness-review
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - tech:catalog/contract/transfer-candidate-availability
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-063)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-045, P-80)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-072)
  - ontologies/management/domain-models/reviews/open-register-4/ROUND-2.md (tech4-072, full wording)
---

# Readiness review: capability contract

Promises a member, and Transfer candidate availability, that a member counts as ready only on the Capability assessor's judgement against the published criteria, made on evidence of growth from the member's Mentor; and promises the member and every team that a finding decides no advancement and no transfer. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The published criteria | The advancement and transfer criteria the judgement is made against. *Proposed:* Open: whether transfer has its own (entry, open question 2) | Advancement criteria definition (`tech:capability/advancement-criteria-definition`), same subdomain | no | always |
| Evidence of the member's growth through mentoring | What mentoring has shown of the member's growth ("Evidence of the member's growth through mentoring", graph). *Proposed:* Open: what it holds (entry, open question 7) | Mentor (`tech:role/mentor`); Mentoring & skill growth, by the context-map row "readiness"; held in Talent Development | yes | always |
| That a review is asked for | That the member's readiness is to be judged, and whether to advance or to transfer. It may be asked at any time once the member has a development plan and the Mentor has given evidence of growth (preconditions 2 and 3); after a "not ready" finding, a new ask states what has changed; there is no waiting period (fourth open register, tech4-072, as P-73) | From: the member, the Mentor (`tech:role/mentor`) or the Talent pathway steward (`tech:role/talent-pathway-steward`), with the member's agreement (tech4-072; precondition 4) | yes | always |
| *Proposed.* The member's part | Open: what part the member concerned takes (entry, open question 4) | The member concerned; no role in the graph stands for a member | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Evidence set against the criteria | The Mentor's evidence assembled against the published criteria; not a finding | Capability assessor (`tech:role/capability-assessor`) | yes |
| The readiness finding | That the Capability assessor has found the member ready, or not ready, to advance or to transfer, and from when it stands until it lapses | Transfer candidate availability (`tech:capability/transfer-candidate-availability`, its contract's first input), same subdomain; the member concerned; the Mentor. Kept in the Technical Team's own record, in Advancement & transfer pathways; not sent to the Management Team (Talent Development 5) | yes |
| Readiness evidence for the selecting team | What the finding rests on, as far as it is later to be shown. *Proposed:* Open: what is shown (availability entry, open question 3) | Transfer candidate availability, through the Capability assessor (graph: "Readiness evidence for the selecting team") | yes |
| The finding, for an advancement | That the member has been found ready to advance, for the Technical Team's consensus on the advancement (Talent Development 1) | Consensus decisions & escalation (Team Management, Technical Team). On the row "readiness finding for advancement" to Consensus decisions & escalation | yes |

## Preconditions

1. Advancement and transfer criteria have been published (graph description: "against the published criteria"; Advancement criteria definition; specification, Background). Open: none are published yet (entry, open question 1); until criteria are published the capability stops on `tech.not-found.advancement-criteria-not-published`.
2. The Mentor has given evidence of the member's growth through mentoring (graph edge from `tech:role/mentor`; context-map row "readiness"; specification, first and second scenarios).
3. The person is a member of the Technical Team in development there (graph description: "a member's readiness"; `tech:journey/mentoring-and-skill-growth`, outcome).
4. The review is asked for by someone entitled to ask (fourth open register, tech4-072, 11 December 2026): the member; or the member's Mentor, with the member's agreement; or the Talent pathway steward, to renew a ready finding before it lapses (K-22), with the member's agreement. Nobody outside the Technical Team may ask: a selecting team uses Transfer candidate availability. Specification: "A review asked by someone not entitled to ask is declined"; "A member may ask again after a finding of not ready without waiting". The register notes the "who" part may be a role question and the "when" part policy; if The Board answers either, its answer governs.

## Guarantees

1. A member is a ready member only when the Capability assessor has judged that the member meets the published criteria ("A member is found ready to transfer"; "A member who does not meet the criteria is not found ready").
2. *Proposed.* Evidence assembled against the criteria, whoever or whatever assembled it, is not a finding; without the Capability assessor's judgement there is no readiness finding ("Assembled evidence is not a finding until the Capability assessor has judged it").
3. A finding of ready to transfer can be used to make the member available for selection; a finding of not ready cannot ("A member is found ready to transfer"; "A member who does not meet the criteria is not found ready"; `tech:catalog/contract/transfer-candidate-availability`, precondition 1).
4. A finding decides nothing: the member remains a member of the Technical Team, no transfer and no advancement is decided, and nobody is listed, selected or moved by the review ("Being found ready decides no transfer"; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`, point 2).
5. The judgement is made against the published criteria and nothing else (graph description; entry, Exceptions).
6. A finding of ready stands for a set period and then lapses; a lapsed finding makes nobody a ready member, and a new review is needed ("A finding of ready lapses after the set period"; Talent Development 3). The period is 12 months from the finding (P-80, third open register, 10 December 2026; `status: draft`).
7. A finding to advance decides no advancement: the Technical Team decides it by consensus ("Being found ready to advance decides no advancement"; Talent Development 1).
8. A finding is kept in the Technical Team's own record and is not sent to the Management Team ("A readiness finding stays in the Technical Team"; Talent Development 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A review is asked for and no advancement and transfer criteria have been published | `tech.not-found.advancement-criteria-not-published` | No finding is given (guarantee 5) | Asks for the criteria to be defined and published (Advancement criteria definition) |
| The Mentor has given no evidence of the member's growth | `tech.not-ready.mentoring-evidence-not-given` | No evidence is assembled and no finding is given | Asks the member's Mentor for the evidence |
| *Proposed.* Assembled evidence is to stand, or be read, as a readiness finding and the Capability assessor has made no judgement | `tech.not-ready.readiness-not-judged-by-assessor` | There is no finding and the member is not a ready member (guarantee 2) | Puts the assembled evidence to the Capability assessor |
| A readiness finding is asked for and none has been made for the member | `tech.not-found.no-readiness-finding` | Nothing is returned as a finding | Asks for a readiness review |
| A finding is used, or read as current, after its set period has passed | `tech.not-ready.readiness-finding-lapsed` | The member is not a ready member on it (guarantee 6) | Asks for a new readiness review |
| The review is asked to decide an advancement or a transfer, to list the member for selection, or to select or move the member | `tech.declined.outside-readiness-review` | Nothing changes (guarantee 4) | Goes to Transfer candidate availability for a listing; the receiving team selects |
| *Proposed.* The member disagrees with the finding | `tech.undecided.readiness-finding-disputed` | The finding stands as recorded. Open: what follows | Stops and raises the open question (entry, open question 5) |
| A review is asked for by someone not entitled to ask: anyone outside the Technical Team, or the Mentor or the Talent pathway steward without the member's agreement (precondition 4; tech4-072) | `tech.declined.readiness-review-asker-not-entitled` | No review is started and no finding is given | The member asks, or the Mentor or Talent pathway steward asks with the member's agreement; a selecting team uses Transfer candidate availability |
| *Proposed.* The member leaves the team, or the member's development ends, before the review ends | `tech.withdrawn.person-left-during-development` (existing code) | Open; no finding is given | Open (`tech:journey/departure-during-development`) |

## Rules enforced

- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team` (point 2): guarantee 4 and the error `tech.declined.outside-readiness-review`.
- Technical steward survey decisions of 7 December 2026: Talent Development 3 (guarantees 1 and 6), 1 (guarantee 7) and 5 (guarantee 8).

No other policy or invariant in any catalog governs this capability; the contract adds none.

## Related capabilities

Edges to other capabilities of `tech:journey/transfer-to-product-team` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Transfer candidate availability (`tech:capability/transfer-candidate-availability`) | requires | Readiness review | Its contract's precondition 1 ("A readiness review has found the member ready to transfer", and the finding has not lapsed) holds only because of guarantees 1, 3 and 6 here. Decided that the transfer journeys start at the finding (Talent Development 3), so the review leaves stage 1 and the edge stays |
| Readiness review | precedes | Consensus decision-making (`tech:capability/consensus-decision-making`) | Outside this journey: in `tech:journey/member-advancement` the finding goes to the team's consensus on the advancement (Talent Development 1). In the graph (Talent Development 1) |

No edge to Technical Team member selection, Member transfer handover, Membership change handling, Responsibility cover planning, TMLU record keeping, New member onboarding, TMLU negotiation, Advancement outcome intake or Advancement and transfer reporting is reported: each follows the review only through Transfer candidate availability, and no source shows the finding reaching them directly. Member transfer handover takes a summary from the Capability assessor, not the readiness finding.

## Links

- Capability entry: [`../capabilities/readiness-review.md`](../capabilities/readiness-review.md)
- Specification: [`../specifications/readiness-review.feature`](../specifications/readiness-review.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?". None recorded on how readiness is judged.
- Cross-domain contracts it relies on: none, and none is needed. The row "readiness" runs between two subdomains of Talent Development, which may share a model.

## Open questions

1. Precondition 1 cannot be met today: no criteria are published (entry, open question 1). Every guarantee holds only once criteria exist.
2. Whether transfer has criteria of its own, or criteria per receiving team (entry, open question 2); the finding's "to advance or to transfer" rests on it.
3. *Partly closed (fourth open register, tech4-072, 11 December 2026):* who may ask for a review and when is settled (third input; precondition 4); `tech.undecided.readiness-review-conduct-not-defined` is no longer raised here and is replaced by `tech.declined.readiness-review-asker-not-entitled`. Still open: the member's part in the review itself (fourth input; entry, open question 4). Who judges is decided (Talent Development 3).
4. A disputed finding (entry, open question 5). The lapse is decided (guarantee 6), and the period is 12 months (P-80, third open register); who reviews the period is not recorded (entry, open question 6). The lapse code, `tech.not-ready.readiness-finding-lapsed`, is in the error vocabulary.
5. *Closed:* the fourth output goes to the team's consensus (Talent Development 1), on the row "readiness finding for advancement" from Advancement & transfer pathways to Consensus decisions & escalation.
6. *Closed (tech-063):* this capability leaves stage 1 of `mgmt:journey/pay-change-after-advancement`; no finding crosses to the Management Team (guarantee 8; Talent Development 5).
7. `tech.withdrawn.person-left-during-development` is reused; its wording in the error vocabulary names the assessment, the plan and the pairing, not the review.
8. Precondition 3 rests on an accepted journey (`tech:journey/mentoring-and-skill-growth`, outcome); whether a member not in development (an experienced member) can be reviewed is not recorded.
