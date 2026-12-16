---
id: mgmt:catalog/contract/decision-conflict-handling
status: accepted
steward: mgmt:role/management-consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/decision-conflict-handling
graph_nodes: [mgmt:capability/decision-conflict-handling]
sources:
  - mgmt:catalog/capability/decision-conflict-handling
  - mgmt:catalog/specification/decision-conflict-handling
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/contract/common-member-selection
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9, 10)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-27, P-40)
---

# Decision conflict handling: capability contract

Promises the Management Team's members that a member's personal stake in one of the team's own decisions is handled under the conflict-of-interest rule Governance sets and under no other, in one shape (anyone may raise a stake; the member declares it and stands aside; the handling is judged and recorded only if the stake is disputed, and then outside the team), and promises whoever relies on the decision that the handling never decides the matter in the team's place. What the rule requires is not in a catalog, so the contract promises nothing about what counts as a personal stake; what standing aside covers is set by The Board (P-40; guarantee 10). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter to decide | A question before the Management Team for its own collective decision; at stage 6 of hiring, the selection of a new member | Consensus decisions & escalation (Consensus decision-making); at stage 6, Membership & hiring (Member selection) | depends on the matter; yes at stage 6 (the candidates), held in Membership & hiring | always |
| A member's personal stake in the matter | That a member has, or may have, a personal stake, and what it is: raised by anyone and declared by the member (steward survey decision, Team Management 10) | Any member of the Management Team; the member concerned | yes, and confidential; held in Consensus decisions & escalation | always |
| That the stake is disputed | That someone disputes the declared or raised stake | Any member of the Management Team | yes | only when disputed |
| The conflict-of-interest rule | The rule the team applies; content not in a catalog | Governance (Strategy & Governance); no context-map row carries it to this subdomain | no | always. *Proposed:* Open: what it says |
| Facilitation of the decision | Help in reaching the decision | Consensus facilitation & escalation support, Business Support Team; *Proposed:* no context-map row carries it | *Proposed:* Open | when the team asks for it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That the member has declared the stake and stood aside | The declaration, noted in one line with the reason; nothing is judged (guarantee 10) | Consensus decisions & escalation (Consensus decision-making); at stage 6 also Membership & hiring (Member selection) | yes; held in Consensus decisions & escalation |
| That no personal stake was raised | That the decision proceeds unchanged | Consensus decisions & escalation (Consensus decision-making) | no |
| A disputed stake, referred | The stake, the matter and that it is disputed | Governance's intake, under Governance's conflict-of-interest rule; for someone working in Governance, complaint intake in Employment & separation; for a C-level subject, the board, as recorded (steward survey decision, Team Management 9, as amended in review). *Proposed:* which route applies to a C-level executive who works in Governance is open (open question 4). No context-map row carries it | yes |

## Preconditions

1. A matter is before the Management Team for its own collective decision (specification, every scenario's Given; `mgmt:journey/mgmt-consensus-decision`, stages 1 and 2). At stage 6 of `mgmt:journey/mgmt-member-hiring` the matter is the selection of a new member for a vacancy of the team (made true by `mgmt:capability/member-selection`, which fills `mgmt:capability/common-member-selection`).
2. A member has, or may have, a personal stake in the matter, raised by anyone (specification, "A member declares a personal stake and stands aside"; steward survey decision, Team Management 10). Where none is raised, only guarantee 4 applies.

## Guarantees

1. A member with a personal stake in a decision declares it and stands aside under the conflict-of-interest rule set in Governance; the team applies no rule of its own in its place ("A member declares a personal stake and stands aside"; Management domain map, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"; steward survey decision, Team Management 10).
2. The same holds where the stake is in a candidate for the team's vacancy: the member stands aside under that rule and the selection remains the team's own consensus decision ("A personal stake in a candidate is handled as part of selecting a new member").
3. The handling never decides the matter: the matter is still decided by the team's consensus, and no candidate is selected by the handling of a stake ("Handling a stake never decides the matter"; Management domain map, Consensus decisions & escalation; decisions of 5 December 2026).
4. Where no personal stake is raised, no member's part in the decision is changed ("A decision with no personal stake proceeds unchanged").
5. *Proposed.* A person raises or declares a stake; no AI agent judges it or handles a member's part in a decision ("A person declares and raises a stake"). Rests on the capability's candidate mode, which is not agreed.
6. It sets and changes no rule: the conflict-of-interest rule stays Governance's (entry, Exceptions; no scenario).
7. An undisputed stake is not judged, and no handling is recorded beyond the declaration ("An undisputed stake is not judged"; Team Management 10).
8. A disputed stake is not settled by the team: it goes to Governance's intake, under Governance's conflict-of-interest rule; for someone working in Governance to complaint intake in Employment & separation; for a C-level subject to the board ("A disputed stake goes to Governance's intake"; "A disputed stake of someone working in Governance goes to Employment & separation"; "A disputed stake of a C-level executive goes to the board"; Team Management 9, as amended in review). *Proposed:* Which route applies to a C-level executive who works in Governance is open (open question 4).
9. When the holder of the consensus facilitator role has the stake, another member holds that role for the case ("Another member holds the facilitator role when the facilitator has the stake"; Team Management 9).
10. A member who stands aside may give facts when asked, then leaves the discussion and takes no part in the consensus; the team's record notes, in one line, that the member stood aside and why ("A member who stands aside gives facts, then leaves"; third open register P-40, mgmt3-080, The Board, 10 December 2026; an input to Governance's conflict-of-interest rule).
11. On a member's own TMLU the member's stake is handled as [Member TMLU agreement](member-tmlu-agreement.md) guarantee 7 says (third open register P-27, mgmt3-071): the member may give facts and views, does not count in the team's consent on its side, and still agrees or declines as a party.

It promises nothing about what counts as a personal stake: the rule is not in a catalog (open question 1).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A stake is raised and no matter is before the team for its collective decision | `mgmt.not-ready.no-matter-before-team` | Nothing is handled | Bring the matter to the team's consensus decision first |
| *Proposed.* A stake is raised and the rule's content is not available, so whether it counts as a personal stake cannot be told | `mgmt.undecided.personal-stake-in-decision` (to be narrowed: what standing aside covers is set by P-40, and a member's own TMLU by P-27) | Open: no source says what counts as a personal stake | Stops and raises the open question with Governance, which sets the rule |
| *Proposed.* A stake comes to light after the team has decided | `mgmt.undecided.personal-stake-found-after-decision` | Open: whether the decision stands is not recorded | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- No policy or invariant states the conflict-of-interest rule. Guarantees 1, 2 and 6 rest on the decision that Governance sets the rule and every team applies it (Management domain map, Decisions from review).
- `pt:catalog/invariant/consensus-not-voting` (worded for a Product Team; extended to the Management Team by its domain map): guarantee 3.
- `mgmt:catalog/policy/hiring-within-corporate-procedures` (every team selects its own members): guarantees 2 and 3 at stage 6.

## Related capabilities

Edges to capabilities of `mgmt:journey/mgmt-member-hiring` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Decision conflict handling | precedes | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | In `mgmt:journey/mgmt-consensus-decision` the declaration and handling of conflicts (stage 2) comes before the facilitated discussion and consensus (stage 3). In the hiring journey both are in stage 6 and no order is recorded there. Mere order: no precondition of the consensus decision rests on it, since the member stands aside and the team still decides by consensus (guarantees 1, 3 and 10) |
| Decision conflict handling | parallel_with | Member selection (`mgmt:capability/member-selection`) | Same stage 6 of `mgmt:journey/mgmt-member-hiring`; a stake in a candidate can only be recognized once the candidates are known to the team, and no order is recorded |

## Links

- Capability entry: [`../capabilities/decision-conflict-handling.md`](../capabilities/decision-conflict-handling.md)
- Specification: [`../specifications/decision-conflict-handling.feature`](../specifications/decision-conflict-handling.feature)
- Rules: [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team)
- Decisions: Management domain map, Decisions from review: "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"; "Nine differences from the hiring shape were left ... How are they treated?" (5 December 2026); "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026)
- Cross-domain contracts it relies on: none exists (open question 2).

## Open questions

1. What Governance's conflict-of-interest rule says: what counts as a personal stake. It is not in a catalog or in the RAG. *Settled (The Board, 10 December 2026):* what standing aside covers (P-40, guarantee 10) and a member's stake in its own TMLU (P-27, guarantee 11); both are draft and are inputs to Governance's rule.
2. No context-map row carries the rule from Governance to the Management Team's own Consensus decisions & escalation, none carries Business Support's facilitation of a decision to it, and none carries a disputed stake to Governance's intake or to complaint intake in Employment & separation. No cross-domain contract was written and the tool design has no event.
3. *Settled (Team Management 10):* anyone may raise a stake, and the member declares it. Whether members declare interests ahead of every decision is not recorded.
4. *Settled (Team Management 9, as amended in review):* guarantees 8 and 9. A disputed stake is referred as guarantee 8 says and is not an error; `mgmt.undecided.personal-stake-disputed` is no longer raised (second open register, Confirmation 16). Which route applies to a C-level executive who works in Governance is not said.
5. Whether a decision stands when a stake is found after it, or after the selected person is handed over for employment.
6. A stake every member shares, and a stake held by a candidate for membership rather than a member.
7. Guarantee 5 rests on a candidate mode. The graph's secondary mode has AI flag declared interests against agenda items; which holds for each step is not decided.
8. Whether any law bears on a member's stake in a decision (United States: Delaware, federal and the states involved, not listed; Canada differs) is not in the RAG.
