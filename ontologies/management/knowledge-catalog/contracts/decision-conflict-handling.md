---
id: mgmt:catalog/contract/decision-conflict-handling
status: draft
steward: TBD
version: 0.1.0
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
---

# Decision conflict handling: capability contract

Promises the Management Team's members that a member's personal stake in one of the team's own decisions is handled under the conflict-of-interest rule Governance sets and under no other, and promises whoever relies on the decision that the handling never decides the matter in the team's place. What the rule requires is not in a catalog, so the contract promises nothing about how a member's part changes. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter to decide | A question before the Management Team for its own collective decision; at stage 6 of hiring, the selection of a new member | Consensus decisions & escalation (Consensus decision-making); at stage 6, Membership & hiring (Member selection) | depends on the matter; yes at stage 6 (the candidates), held in Membership & hiring | always |
| A member's personal stake in the matter | That a member has, or may have, a personal stake, and what it is | A member of the Management Team; the Management Team consensus facilitator. Open: how a stake comes to light | yes, and confidential; held in Consensus decisions & escalation | always |
| The conflict-of-interest rule | The rule the team applies; content not in a catalog | Governance (Strategy & Governance); no context-map row carries it to this subdomain | no | always. Open: what it says |
| Facilitation of the decision | Help in reaching the decision | Consensus facilitation & escalation support, Business Support Team; no context-map row carries it | Open | when the team asks for it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That the stake has been handled | That the member's part in the decision was handled under Governance's rule. Open: what the handling is | Consensus decisions & escalation (Consensus decision-making); at stage 6 also Membership & hiring (Member selection) | yes; held in Consensus decisions & escalation |
| That no personal stake was found | That the decision proceeds unchanged | Consensus decisions & escalation (Consensus decision-making) | no |

## Preconditions

1. A matter is before the Management Team for its own collective decision (specification, every scenario's Given; `mgmt:journey/mgmt-consensus-decision`, stages 1 and 2). At stage 6 of `mgmt:journey/mgmt-member-hiring` the matter is the selection of a new member for a vacancy of the team (made true by `mgmt:capability/member-selection`, which fills `mgmt:capability/common-member-selection`).
2. A member has, or may have, a personal stake in the matter (specification, "A member's personal stake is handled under Governance's rule"). Where none is found, only guarantee 4 applies.

## Guarantees

1. A member's part in a decision in which the member has a personal stake is handled under the conflict-of-interest rule set in Governance; the team applies no rule of its own in its place ("A member's personal stake is handled under Governance's rule"; Management domain map, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?").
2. The same holds where the stake is in a candidate for the team's vacancy: the member's part in the selection is handled under that rule and the selection remains the team's own consensus decision ("A personal stake in a candidate is handled as part of selecting a new member").
3. The handling never decides the matter: the matter is still decided by the team's consensus, and no candidate is selected by the handling of a stake ("Handling a stake never decides the matter"; Management domain map, Consensus decisions & escalation; decisions of 5 December 2026).
4. Where no personal stake is found, no member's part in the decision is changed ("A decision with no personal stake proceeds unchanged").
5. A person judges a stake; no AI agent judges it or handles a member's part in a decision ("A person judges a colleague's stake"). Rests on the capability's candidate mode, which is not agreed.
6. It sets and changes no rule: the conflict-of-interest rule stays Governance's (entry, Exceptions; no scenario).

It promises nothing about whether a member with a stake takes part in the discussion or in the consensus, or about what is recorded: the rule is not in a catalog (open question 1).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A stake is raised and no matter is before the team for its collective decision | `mgmt.not-ready.no-matter-before-team` | Nothing is handled | Bring the matter to the team's consensus decision first |
| A stake is recognized and the rule's content is not available, so how the member's part changes cannot be told | `mgmt.undecided.personal-stake-in-decision` | Open: no source says how the stake changes the decision | Stops and raises the open question with Governance, which sets the rule |
| The member and the team disagree on whether there is a stake | `mgmt.undecided.personal-stake-disputed` | Open | Stops and raises the open question (entry, open question 4) |
| The holder of the consensus facilitator role is the member with the stake | `mgmt.undecided.personal-stake-of-consensus-facilitator` | Open: no source says who handles it | Stops and raises the open question (entry, open question 3) |
| A stake comes to light after the team has decided | `mgmt.undecided.personal-stake-found-after-decision` | Open: whether the decision stands is not recorded | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- No policy or invariant states the conflict-of-interest rule. Guarantees 1, 2 and 6 rest on the decision that Governance sets the rule and every team applies it (Management domain map, Decisions from review).
- `pt:catalog/invariant/consensus-not-voting` (worded for a Product Team; extended to the Management Team by its domain map): guarantee 3.
- `mgmt:catalog/policy/hiring-within-corporate-procedures` (every team selects its own members): guarantees 2 and 3 at stage 6.

## Related capabilities

Edges to capabilities of `mgmt:journey/mgmt-member-hiring` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Decision conflict handling | precedes | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | In `mgmt:journey/mgmt-consensus-decision` the declaration and handling of conflicts (stage 2) comes before the facilitated discussion and consensus (stage 3). In the hiring journey both are in stage 6 and no order is recorded there. Mere order: no precondition of the consensus decision rests on it, since how a stake changes the decision is open |
| Decision conflict handling | parallel_with | Member selection (`mgmt:capability/member-selection`) | Same stage 6 of `mgmt:journey/mgmt-member-hiring`; a stake in a candidate can only be recognized once the candidates are known to the team, and no order is recorded |

## Links

- Capability entry: [`../capabilities/decision-conflict-handling.md`](../capabilities/decision-conflict-handling.md)
- Specification: [`../specifications/decision-conflict-handling.feature`](../specifications/decision-conflict-handling.feature)
- Rules: [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team)
- Decisions: Management domain map, Decisions from review: "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"; "Nine differences from the hiring shape were left ... How are they treated?" (5 December 2026); "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026)
- Cross-domain contracts it relies on: none exists (open question 2).

## Open questions

1. What Governance's conflict-of-interest rule says: what counts as a personal stake, whether a member with one takes part in the discussion or in the consensus, and what is recorded. It is not in a catalog or in the RAG.
2. No context-map row carries the rule from Governance to the Management Team's own Consensus decisions & escalation, and none carries Business Support's facilitation of a decision to it. No cross-domain contract was written and the tool design has no event.
3. How a stake comes to light, and whether members declare interests ahead of a decision.
4. Who settles a disputed stake, and who handles a stake held by the consensus facilitator role holder.
5. Whether a decision stands when a stake is found after it, or after the selected person is handed over for employment.
6. A stake every member shares, and a stake held by a candidate for membership rather than a member.
7. Guarantee 5 rests on a candidate mode. The graph's secondary mode has AI flag declared interests against agenda items; which holds for each step is not decided.
8. Whether any law bears on a member's stake in a decision (United States: Delaware, federal and the states involved, not listed; Canada differs) is not in the RAG.
