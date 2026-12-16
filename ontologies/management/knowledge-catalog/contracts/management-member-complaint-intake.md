---
id: mgmt:catalog/contract/management-member-complaint-intake
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/management-member-complaint-intake
graph_nodes: [mgmt:capability/management-member-complaint-intake]
sources:
  - mgmt:catalog/capability/management-member-complaint-intake
  - mgmt:catalog/specification/management-member-complaint-intake
  - mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
  - mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
  - mgmt:catalog/contract/executive-decision-list
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-013)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-049)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-02)
---

# Management member complaint intake: capability contract

Promises whoever raises a complaint about a Management Team member, and the places that investigate and decide it, that the complaint is received in Governance and taken to the right investigator and decider: Employment & separation and the C-level executives for a member below C-level, the board for a C-level executive. It promises that intake itself investigates and decides nothing. Here "the C-level executives" means the C-level executives (to start, the CEO and the CTO), so the route still works if the board adds a C-level role; a C-suite title held as a team member follows the member route (decision of 6 December 2026; mgmt4-049, fourth open register). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The complaint | That a complaint is raised, what it is about, and the Management Team member it concerns. Open: what else it holds and in what form (entry, open question 1) | The person who raises it (anyone; journey trigger); the Management Team, on a referral of a complaint or of a conduct concern the members have not settled (`mgmt:journey/mgmt-code-of-conduct-in-team`, stage 2, `hands_to` as decided in open register 2, mgmt2-013; no context-map row) | yes | always |
| The level of the member complained about | Whether the member is a C-level executive | Governance (the board sets the C-level roles; to start, a CEO and a CTO) | no | always |
| Who decides the outcome for a member below C-level | The executive decision list's answer for the outcome of such a complaint | Executive decision list (Governance) | no | for a member below C-level |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A complaint about a member below C-level, for investigation | The complaint as received, with the C-level executives named as deciders of its outcome | Employment & separation (context map, section 1; cross-domain contract) | yes |
| A complaint about a C-level executive | The complaint as received, for the board, which manages an external investigator | The board (external party, through an anti-corruption layer; context map, section 3) | yes |
| That a matter is not received here, and where it belongs | Not received; Human Resources for a report about Governance, complaint intake in Employment & separation for a complaint about someone who is not a Management Team member | The person who brought it | no |
| *Proposed.* Where a received complaint stands in Governance | Received; passed to Employment & separation; taken to the board | Corporate secretary | yes |

## Preconditions

1. The complaint concerns a Management Team member (entry, Exceptions; scenario "A complaint about someone who is not a Management Team member is not received here").
2. The complaint is not a report about Governance itself (policy, item 2; scenario "A report about Governance itself is not received in Governance").
3. Whether the member complained about is a C-level executive is known from the C-level roles the board has set (Management domain map, Decisions from review, "Who sets the C-level roles?", "Which roles are C-level executives?").
4. For a member below C-level: the executive decision list in force gives the outcome to the C-level executives (`mgmt:catalog/contract/executive-decision-list`, guarantee 2).

## Guarantees

1. A complaint about a member below C-level is passed to Employment & separation for investigation, with the C-level executives named as the deciders of its outcome (scenario "A complaint about a member below C-level is passed to Employment & separation for investigation"; policy, items 3 and 5).
2. The outcome of a complaint about a Management Team member is never taken to the Management Team's consensus (same scenario; `mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list`, items 3 and 4).
3. A complaint about a C-level executive is taken to the board, which manages an external investigator and decides the outcome; it is not passed to Employment & separation, and its outcome is given to neither the CEO nor the CTO (scenario "A complaint about a C-level executive is taken to the board"; policy, items 4 and 5).
4. A report about Governance itself is not received in Governance, and the person who brought it is told that Human Resources takes it (scenario "A report about Governance itself is not received in Governance"; policy, item 2).
5. A complaint about someone who is not a Management Team member is not received here, and the person who brought it is told that complaint intake in Employment & separation receives it (scenario "A complaint about someone who is not a Management Team member is not received here").
6. A complaint is never passed for investigation to the member it is about (scenario "A complaint is never routed to its subject"; policy, item 6).
7. Intake investigates nothing, decides no outcome and records no outcome; those sit in Employment & separation, with the C-level executives or the board (entry).
8. Governance receives every complaint about a Management Team member through the Corporate secretary role, except a complaint about someone working in Governance, which Human Resources takes (Strategy & Governance 14, Human Resources 5). The same holds for a referral from the Management Team's own conduct journey: a complaint, or a conduct concern the members have not settled, comes to Governance's intake; one about someone working in Governance, a disputed personal stake of someone working in Governance, or one about the whole Management Team goes to complaint intake in Employment & separation; a C-level subject, or a mixed complaint, goes to the board; investigation is in Employment & separation (open register 2, mgmt2-013; Team Management 9 as amended).
9. A complaint that concerns several members, or members at several levels, goes wholly to the board (Strategy & Governance 14).
10. Protection of the complainant starts at intake, on a new Governance to Organizational well-being row; the board does the same for a C-level case (Strategy & Governance 14).
11. Findings reach the executives on a new row and the decision returns to Governance for applying; a named coordinator or investigator who is party to the matter is replaced (Strategy & Governance 14).
12. Of a complaint, the corporate records keep only that "a decision was made"; nothing else about the person is kept there (Strategy & Governance 8; `mgmt.undecided.personal-matter-in-corporate-records` retired under Confirmation 16 of the second open register, 10 December 2026).
13. Where every holder of the Employment and separation officer and Employee relations investigator roles is named in a complaint, the complaint concerns Management Team members and is still received here by the Corporate secretary. It is investigated by an outside employee-relations investigator, a firm engaged through Procurement, who reports only to the deciding role; the outcome is decided by the CEO and the CTO jointly (R-21), and by the board where either is named (The Board, R-02, 11 December 2026). Intake neither engages nor instructs the firm.

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md); the new ones are proposed with this contract. Strategy & Governance 14 settled who receives a complaint, where a complaint about several members goes and how protection starts, so `mgmt.undecided.management-member-complaint-recipient`, `mgmt.undecided.complaint-about-members-at-several-levels` and `mgmt.undecided.complainant-protection-handover-not-agreed` are no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The complaint is not about a Management Team member | `mgmt.not-permitted.complaint-not-about-management-member` | It is not received here (guarantee 5) | Brings it to complaint intake in Employment & separation |
| The matter is a report about Governance itself | `mgmt.not-permitted.report-about-governance-received-in-governance` | It is not received in Governance (guarantee 4) | Brings it to Human Resources |
| A complaint about a C-level executive is to be passed to Employment & separation, or its outcome given to the CEO or the CTO | `mgmt.not-permitted.c-level-complaint-outside-board` | Nothing is passed or given (guarantee 3) | Takes the complaint to the board |
| *Proposed.* A complaint is to be passed on and its receipt is not recorded | `mgmt.not-ready.management-member-complaint-not-received` | Nothing is passed on | Records the receipt first |
| *Proposed.* A complaint is asked for and none is recorded | `mgmt.not-found.management-member-complaint-not-found` | Nothing is shown | Checks which complaint is meant |
| *Proposed.* What a complaint holds, or in what form, must be known | `mgmt.undecided.management-member-complaint-content` | Nothing beyond the facts in Inputs is asked for | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The person who raised the complaint withdraws it | `mgmt.undecided.management-member-complaint-withdrawn` | Nothing further is passed on on an assumed rule | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The complaint about a member below C-level also concerns a C-level executive, who would be a decider | `mgmt.undecided.listed-decider-party-to-matter` (existing) | The outcome is not given to that executive on the list's account | Stops and raises the open question (entry, open question 6) |
## Rules enforced

- `mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance`: preconditions 1 and 2; guarantees 1 and 3 to 6; the three `not-permitted` errors.
- `mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list`: precondition 4; guarantees 1 to 3.
- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: what the conflict-of-interest rule requires of a person who receives or routes a complaint is not recorded; no guarantee rests on it.
- No external constraint is enforced: no law on receiving a complaint or protecting the person who raises it is in the RAG (US federal and state; Canada).

## Related capabilities

Edges inside `mgmt:journey/management-member-complaint` and `mgmt:journey/management-member-complaint-investigation`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Management member complaint intake | requires | Executive decision list (`mgmt:capability/executive-decision-list`) | Naming the C-level executives as deciders for a member below C-level holds only because the list in force gives them the outcome (precondition 4; journey stage 3) |
| Management member complaint intake | triggers | Complaint investigation (`mgmt:capability/complaint-investigation`) | Passing a complaint about a member below C-level starts its investigation (guarantee 1; investigation journey trigger "Governance passes on a complaint") |
| Management member complaint intake | precedes | Complainant protection and support (`mgmt:capability/complainant-protection-and-support`) | Intake is stage 1 and protection stage 2 of the journey; no link carries anything between them (Open questions, 3) |

## Links

- Capability entry: [`../capabilities/management-member-complaint-intake.md`](../capabilities/management-member-complaint-intake.md)
- Specification: [`../specifications/management-member-complaint-intake.feature`](../specifications/management-member-complaint-intake.feature)
- Rules: [`../policies/complaints-about-management-team-members-received-in-governance.md`](../policies/complaints-about-management-team-members-received-in-governance.md), [`../policies/consensus-unless-on-the-executive-decision-list.md`](../policies/consensus-unless-on-the-executive-decision-list.md), [`../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md)
- Decisions: Management domain map, Decisions from review: "Who handles a complaint about a Management Team member?", "Who decides the outcome of a complaint about a Management Team member?", "Where does investigating a complaint about a Management Team member sit?", "Can a Management Team member's complaint be investigated from inside?", "Which roles are C-level executives?", "Who sets the C-level roles?".
- Cross-domain contracts it relies on: [`governance-to-employment-separation-complaints-about-management-team-members`](governance-to-employment-separation-complaints-about-management-team-members.md). The board is an external party (context map, section 3); no contract is written for that interface.

## Open questions

1. Settled (Strategy & Governance 14): the Corporate secretary role receives a complaint.
2. What a complaint holds and in what form (entry, open question 1).
3. Settled (Strategy & Governance 14): protection starts at intake on a new Governance to Organizational well-being row; the row is not yet in the context maps.
4. A withdrawn complaint (entry, open question 5). A complaint about members at several levels is settled (it goes wholly to the board), as is a party who is replaced.
5. How a complaint reaches the board and what it hands the board's external investigator (entry, open question 8).
6. Where a received complaint is kept while it is in Governance, and for how long (entry, open question 7).
7. Procurement's engagement of the outside employee-relations investigator (`mgmt:role/outside-employee-relations-investigator`, R-02) has no context-map row from this capability.
