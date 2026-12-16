---
id: mgmt:catalog/contract/executive-decision-list
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/executive-decision-list
graph_nodes: [mgmt:capability/executive-decision-list]
sources:
  - mgmt:catalog/capability/executive-decision-list
  - mgmt:catalog/specification/executive-decision-list
  - mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-085)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-087)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-088)
---

# Executive decision list: capability contract

Promises the Management Team one list in force of the decisions that belong to the CEO or the CTO, changed only when a change is decided and approved; promises that a matter not on the list is answered as the team's consensus decision; and promises that the list itself takes no decision. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A matter to check | The kind of decision a matter calls for; never its content | Consensus decisions & escalation (Management consensus facilitator); Governance, for a complaint's routing and outcome. Open: no context-map row from Consensus decisions & escalation | no | when a matter is checked |
| A proposed change to the list | That a kind of decision should belong to the CEO or the CTO, or no longer should | The Management Team or the board (journey trigger); the CEO and the CTO propose the decisions named for them (graph) | no | when a change starts |
| The decision on the change | That the Management Team decided the change by consensus | Consensus decisions & escalation (Management Team consensus, change journey stage 2) | no | before a change goes to the board |
| The board's approval of the change | That the board approved the change (Team Management 12) | Board member (`mgmt:role/board-member`) | no | before a change is in force |
| The board's decision on a C-level role | That a C-level role was set, changed or filled | Governance (board reporting; corporate records) | no | in the C-level role change journey |
| *Proposed.* The approval of the updated list | That the updated list states the change as it was decided | Corporate secretary | no | before a change is in force |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Whether a matter is on the list | On the list, with the executive role it belongs to; or not on the list, so a consensus decision | The caller: Consensus decisions & escalation (Open, no row); Governance, for a complaint | no |
| The drafted change to the list | A draft; never the list in force | *Proposed:* Corporate secretary; the Management Team's consensus, for decision | no |
| The executive decision list in force | The kinds of decision that belong to the CEO or the CTO | The Management Team (published); Employment & separation, for a complaint's outcome (Open, no row) | no |
| The approved change, for the corporate records and for announcement | The text of the change as approved | Corporate records keeping (Governance); Internal corporate announcements (Brand & corporate communications) | no |

## Preconditions

1. For a change to be approved and come into force: the Management Team has decided it by consensus and the board has approved it ("A proposed change is not in force until it is decided and approved"; change journey, stage 2; Team Management 12).
2. For a matter to be answered: a list is in force. It holds the recorded decisions and no others (open register mgmt-088 and mgmt-085; entry, Exceptions).
3. For a matter to be answered as belonging to one executive: the list names which. Each entry names the executive or executives it belongs to; the CEO and the CTO decide jointly the outcome of a complaint about a member below C-level, a termination, and the reserved debt, equity and sale of the company (Team Management 12; mgmt-088, mgmt-085).

## Guarantees

1. A matter the list does not name is answered as a consensus decision of the Management Team, and neither the CEO nor the CTO decides it on the list's account ("A matter not on the list stays a consensus decision"; policy, items 1 and 2).
2. The outcome of a complaint about a Management Team member below C-level is answered as the C-level executives' to decide, not the team's consensus ("The outcome of a complaint about a member below C-level belongs to the C-level executives"; policy, item 3).
3. The outcome of a complaint about a C-level executive is never answered as the CEO's or the CTO's; it is the board's ("The outcome of a complaint about a C-level executive is not on the list"; policy, item 4).
4. A proposed or undecided change is never used as the list in force ("A proposed change is not in force until it is decided and approved").
5. *Proposed.* A decided change comes into force only once the corporate secretary approves the updated list, and is then published and passed on for the corporate records and for announcement ("A decided change is approved and published").
6. The list takes no decision on a matter and is not a route for a deadlock; a deadlock goes to Own-deadlock handling (policy, item 6; entry, description and Exceptions).
7. The list leaves the definition of reserved authority as it is; it stands beside it (Management glossary, "Executive decision list"; entry, description).
8. A matter found on the list is answered with the executive it names, and the team's consensus journey ends for that matter; the answer rests on the version of the list in force when the matter was checked, even if the list changes afterwards ("A matter on the list goes to the named executive under the list checked"; Team Management 13).
9. An executive the list names who is a party to the matter is not given the matter; for the joint complaint outcome, the other executive decides ("An executive who is a party steps aside"; Team Management 12).
10. The list holds the recorded decisions and no others; a later addition needs a recorded decision and the board's approval ("The list holds the recorded decisions and no others"; open register mgmt-088).
11. The classification of the subjects of the own-deadlock route is kept on the list in Governance, and the board approves a change to it; a matter that fits no subject, or two, is direction only and is never a tie-break inside the team ("A matter that fits no subject, or two, is direction only in the own-deadlock route"; open register mgmt-085).
12. An emergency decision belongs to the executive of its domain; one that touches both domains has each executive decide their own part and the shared part together by consensus, for the emergency's duration only; if they cannot agree in time the shared part goes to the board, and the board is told at once through board reporting; if one executive is unavailable the other acts ("An emergency that touches both domains is decided together"; "A shared emergency decision the executives cannot agree goes to the board"; open register mgmt-087).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). All are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team sets out to decide by consensus a matter the list gives to the CEO or the CTO | `mgmt.not-permitted.matter-on-executive-decision-list` | The team takes no consensus decision on it (guarantee 8) | Takes the matter to the executive the list names |
| A change is to be approved or published and it has not been decided | `mgmt.not-ready.executive-decision-list-change-not-decided` | The list in force stands (guarantee 4) | Takes the change to decision |
| *Proposed.* The corporate secretary finds the updated list does not state the change as decided | `mgmt.declined.executive-decision-list-change-not-approved` | The list in force stands; the draft is set aside | Redrafts from the decision as it was given |
| *Proposed.* The executive a single-executive entry names is a party to the matter | `mgmt.undecided.listed-decider-party-to-matter` | The matter is not given to that executive on the list's account (guarantee 9) | Stops and raises the open question: who decides in its place is not recorded (entry, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list`: guarantees 1, 2, 3 and 6; the error `mgmt.not-permitted.matter-on-executive-decision-list`.
- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: applies to a listed decision as to any other: the party declares the stake and stands aside (policy, points 4 to 8; P-40); who decides a single-executive entry in its place is not recorded, hence `mgmt.undecided.listed-decider-party-to-matter`.
- Guarantee 5 rests on the graph's mode reason ("each change needs approval as it alters authority") and the change journey's outcome.
- No external constraint is enforced: what law or the corporate documents give to officers is not in the RAG.

## Related capabilities

Edges inside `mgmt:journey/mgmt-consensus-decision`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Executive decision list | precedes | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Whether the matter is a consensus decision is checked (stage 1) before the facilitated discussion and consensus (stage 3) |

## Links

- Capability entry: [`../capabilities/executive-decision-list.md`](../capabilities/executive-decision-list.md)
- Specification: [`../specifications/executive-decision-list.feature`](../specifications/executive-decision-list.feature)
- Rules: [`../policies/consensus-unless-on-the-executive-decision-list.md`](../policies/consensus-unless-on-the-executive-decision-list.md), [`../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md)
- Decisions: Management domain map, Decisions from review: "How do the executives fit a Management Team that decides by consensus?", "Who decides the outcome of a complaint about a Management Team member?", "Which roles are C-level executives?", "Who sets the C-level roles?", "How are the Management Team's own deadlocks resolved?".
- Cross-domain contracts it relies on: none. No context-map row carries the list from Governance to Consensus decisions & escalation or to Employment & separation; Corporate records keeping (Governance) and Internal corporate announcements (Brand & corporate communications) are in the same domain.

## Open questions

1. *Settled* (Team Management 12): the board approves a change.
2. *Settled* (Team Management 12): one executive per entry, except the joint complaint outcome. Who replaces a single named executive who is a party is still open.
3. No context-map row carries the list or a checked matter between Governance and the Management Team's Consensus decisions & escalation, or to Employment & separation (entry, open question 5).
4. In `mgmt:journey/executive-decision-list-change` the change is decided by consensus (stage 2) before it is published here (stage 3), so this capability would `require` Consensus decision-making there, the opposite direction to the edge above. Which edge the graph keeps is for the steward.
