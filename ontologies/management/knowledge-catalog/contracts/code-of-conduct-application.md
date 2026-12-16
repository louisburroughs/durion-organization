---
id: mgmt:catalog/contract/code-of-conduct-application
status: accepted
steward: mgmt:role/management-consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/code-of-conduct-application
graph_nodes: [mgmt:capability/code-of-conduct-application]
sources:
  - mgmt:catalog/capability/code-of-conduct-application
  - mgmt:catalog/specification/code-of-conduct-application
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
  - mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
  - mgmt:catalog/contract/code-of-conduct-stewardship
  - mgmt:catalog/contract/management-member-complaint-intake
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 8, 9, 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-037)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-013)
---

# Code of conduct application: capability contract

Promises the Management Team's members that a conduct concern in the team's own work or decisions is measured against the code of conduct Governance sets and no other; that a concern that is not a complaint may be settled by the members concerned in conversation, with only its closing recorded; and that a complaint, or a concern not settled, is taken to Governance's intake, or for someone working in Governance or the whole team to complaint intake in Employment & separation, never investigated or decided inside the team. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The code of conduct in force | The code the team applies; content not in a catalog | Governance (Code of conduct stewardship). No context-map row carries it to this subdomain (open question 2) | no | always |
| The conduct concern | That a concern about conduct has arisen in the team's own work or decisions, and which member or decision it concerns | A member of the Management Team; the Management Team consensus facilitator; the Management Team membership steward for membership matters | yes, and confidential; *Proposed:* held in Consensus decisions & escalation | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The concern recognized against the code | That the concern has been measured against the code Governance sets | Management Team consensus facilitator; Consensus decisions & escalation | yes; *Proposed:* held as above |
| A complaint about a Management Team member, or a concern not settled, referred | The complaint or concern and the member it concerns | Governance (Management member complaint intake). No context-map row (open question 3) | yes; held in Governance once received |
| A complaint or concern about someone working in Governance, or about the whole Management Team, referred | The complaint or concern and whom it concerns | Employment & separation (complaint intake), Human Resources (steward survey decisions, Team Management 8 and 9, as amended in review). No context-map row (open question 3) | yes; held in Employment & separation once received |
| That the concern is for complaint intake in Employment & separation | The concern is about someone who is not a Management Team member | The person who raised it | no |
| That the concern was closed within the team | Only the fact that a concern that was not a complaint has been settled in conversation; nothing said (steward survey decision, Team Management 8) | Consensus decisions & escalation | yes; held there |

## Preconditions

1. A conduct concern has arisen in the Management Team's own work or decisions (specification, every scenario's Given; journey trigger).
2. A code of conduct set in Governance is in force and known to the team ("The team measures a conduct concern against the code Governance sets"; made true by `mgmt:capability/code-of-conduct-stewardship`). No context-map row carries it to this subdomain: see open question 2.
3. For a referral: the concern is a complaint about a Management Team member, or a concern the members concerned have not settled ("A complaint about a Management Team member is referred to Governance"; "A concern the members have not settled is referred like a complaint"). Who decides that a concern has not been settled, or has become a complaint, is open (open question 3).

## Guarantees

1. The concern is measured against the code set in Governance; the team applies no code of its own ("The team measures a conduct concern against the code Governance sets"; policy point 2).
2. A complaint about a Management Team member who does not work in Governance, at any level, or such a concern not settled, is referred to Governance's intake and nowhere else in the Management Team ("A complaint about a Management Team member is referred to Governance"; "A concern the members have not settled is referred like a complaint"; policy on complaints received in Governance; steward survey decision, Team Management 8).
3. The team does not investigate a complaint about one of its members and does not decide its outcome by consensus ("The team neither investigates the complaint nor decides its outcome"; Decisions from review; executive decision list policy).
4. A concern about someone who is not a Management Team member is not referred to Governance; complaint intake in Employment & separation is where it is received ("A concern about someone outside the Management Team is not referred to Governance").
5. *Proposed.* A person applies the code; no AI agent judges a concern or refers a complaint ("A person applies the code to a colleague"). Rests on the capability's candidate mode, which is not agreed.
6. It sets and changes no code: a change the team wants goes to Governance as a change need (entry, Exceptions; no scenario).
7. A concern that is not a complaint may be settled by the members concerned in conversation, with Business Support coaching if they ask; only the fact that it is closed is recorded, and nothing is referred ("A concern that is not a complaint is settled in conversation"; steward survey decision, Team Management 8).
8. A complaint, or a concern not settled, about someone working in Governance, and a concern about the whole Management Team, go to complaint intake in Employment & separation, not to Governance's intake ("A complaint or concern about someone working in Governance goes to Employment & separation"; "A concern about the whole Management Team goes to Employment & separation"; Team Management 8 and 9, as amended in review). A disputed personal stake of someone working in Governance goes there too. A C-level subject, or a mixed complaint, goes to the board; investigation sits in Employment & separation (journey hand-over text, open register mgmt2-013). What makes a complaint mixed, and whether it reaches the board directly or through Governance's intake, is open (open question 8).
9. When the concern is about the holder of the consensus facilitator role, another member holds that role for the case ("Another member holds the facilitator role when the facilitator is the subject"; Team Management 9).
10. The capability tells the team nothing of a complaint; only Employment & separation tells the team that a member's responsibilities need cover for a time ("The team neither investigates the complaint nor decides its outcome"; Team Management 11).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A concern is to be measured against the code and no code of conduct is in force | `mgmt.not-found.code-of-conduct-not-in-force` | Nothing is applied; no draft is used in its place | Stop; what the team does meanwhile is open (open question 6) |
| The concern is about someone who is not a Management Team member | `mgmt.not-permitted.complaint-not-about-management-member` | Nothing is referred to Governance | Bring it to complaint intake in Employment & separation |
| The team would investigate a complaint about one of its members, or decide its outcome | `mgmt.not-permitted.complaint-investigated-in-team` | Nothing is investigated or decided in the team | Refer the complaint to Governance |
| *Proposed.* A complaint is to be referred to Governance or to Employment & separation and no agreed message carries it from Consensus decisions & escalation | `mgmt.undecided.conduct-complaint-referral-link-not-agreed` | Open: the referral is kept as given, not treated as received over an agreed link | Stop and raise the open question (open question 3) |
| A complaint or an unsettled concern about someone working in Governance, or about the whole team, is to be referred to Governance's intake | `mgmt.not-permitted.complaint-about-governance-person-to-governance-intake` (new; open register mgmt-037) | Nothing is referred to Governance's intake (guarantee 8) | Refer it to complaint intake in Employment & separation |

## Rules enforced

- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: guarantees 1 and 6.
- `mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance`: guarantees 2 and 4.
- `mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list`: guarantee 3 (the outcome of a complaint is the C-level executives' or the board's).
- Guarantee 5 rests on the graph's candidate mode; no rule in a catalog stands behind it.

## Related capabilities

Edges to capabilities of `mgmt:journey/mgmt-code-of-conduct-in-team` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Code of conduct application | requires | Code of conduct stewardship (`mgmt:capability/code-of-conduct-stewardship`) | Precondition 2: the code applied is the one stewardship sets and keeps in force |
| Code of conduct application | precedes | Management member complaint intake (`mgmt:capability/management-member-complaint-intake`) | Stage 1 before stage 2 ("Referral of a complaint about a member"). Mere order: intake also receives complaints raised by anyone, so none of its preconditions rests on this capability |

## Links

- Capability entry: [`../capabilities/code-of-conduct-application.md`](../capabilities/code-of-conduct-application.md)
- Specification: [`../specifications/code-of-conduct-application.feature`](../specifications/code-of-conduct-application.feature)
- Rules: [code of conduct set in Governance](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md); [complaints received in Governance](../policies/complaints-about-management-team-members-received-in-governance.md); [consensus unless on the executive decision list](../policies/consensus-unless-on-the-executive-decision-list.md)
- Decisions: Management domain map, Decisions from review: "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"; "Who handles a complaint about a Management Team member?"; "Who decides the outcome of a complaint about a Management Team member?"; "Where does investigating a complaint about a Management Team member sit?"
- Cross-domain contracts it relies on: none exists. The rows carrying the code to the other teams have contracts (for example [Governance to the Technical Team](governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule.md)); none covers the Management Team's own subdomain.

## Open questions

1. *Settled (steward survey decision, Team Management 8):* guarantee 7.
2. No context-map row or cross-domain contract carries the code from Governance to the Management Team's own Consensus decisions & escalation.
3. No context-map row carries a referral from Consensus decisions & escalation to Governance's intake, or to complaint intake in Employment & separation; who decides that a concern has not been settled, or has become a complaint, is not recorded.
4. *Settled (Team Management 9, as amended in review):* guarantees 8 and 9.
5. Boundary with Decision conflict handling: a stake is declared there (Team Management 10); whether a disputed stake passes through this capability on its way to intake is not recorded.
6. What the team does while no code is in force.
7. Whether any law bears on handling or recording a concern (United States: Delaware, federal and the states involved, not listed; Canada differs) is not in the RAG.
8. A mixed complaint goes to the board (open register mgmt2-013); no source defines it or says by which route it reaches the board (entry, open question 10).
