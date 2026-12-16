---
id: mgmt:catalog/contract/complaint-investigation
status: accepted
steward: mgmt:role/employee-relations-investigator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/complaint-investigation
graph_nodes: [mgmt:capability/complaint-investigation]
sources:
  - mgmt:catalog/capability/complaint-investigation
  - mgmt:catalog/specification/complaint-investigation
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/contract/governance-to-employment-separation-code-of-conduct
  - mgmt:catalog/contract/corrective-outcome-decisions
  - mgmt:catalog/contract/termination-decision
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 11)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-049; R-02)
  - ontologies/management/domain-models/reviews/open-register-4/CHOICES.md (R-02, option A, accepted by The Board)
---

# Complaint investigation: capability contract

Promises the person who raised a complaint, the person it is about and whoever decides its outcome that the complaint is investigated by someone who is not its subject, that a person makes the findings, that conduct is measured against Governance's code, and that a complaint about a C-level executive is left to the board's external investigator. It does not decide any outcome. When every holder of the Employee relations investigator role is named in a complaint, an outside investigator engaged through Procurement investigates it (guarantee 9; fourth open register, R-02).

**C-level executive**, in this contract, means one of the C-level executives (to start, the CEO and the CTO: `mgmt:role/chief-executive-officer` and `mgmt:role/chief-technology-officer`), so the route still works if the board adds a C-level role. A C-suite title held as a team member (decision of 6 December 2026) is not a C-level executive here: a complaint about its holder follows the Management Team member route, and the CEO and the CTO decide the outcome (fourth open register, mgmt4-049, settled by consent; R-21).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The complaint passed on for investigation | What the complaint is, who raised it and whom it is about | Governance, for a complaint about a Management Team member below C-level (context-map row "Complaints about Management Team members, for investigation"); otherwise complaint intake or governance report handling (Employment & separation) | yes | always |
| Whether the subject is a Management Team member, and whether a C-level executive | A fact about the person complained about | Same source as the complaint | yes | always |
| The code of conduct in force | The code conduct is measured against | Governance, on `mgmt:catalog/contract/governance-to-employment-separation-code-of-conduct` | no | for a conduct complaint |
| Pay and time records | The records a wage complaint is investigated against | Payroll and benefits administrator (Payroll & benefits) | yes | for a wage complaint |
| *Proposed.* The employment rules the investigation works under | Open: no context-map row carries them from Compliance (entry, open question 3) | Compliance | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The investigation findings | What the investigation found, including whether the complaint is upheld (glossary, "Investigation findings") | Employment & separation; held there. Used by corrective outcome decisions and, for a conduct-based case, the termination decision | yes |
| The findings for the C-level executives | The findings about a Management Team member below C-level, for their decision on the outcome. Open: no context-map row carries them (entry, open question 2) | Chief executive officer, Chief technology officer | yes |
| The complainant needing protection and support | Who raised the complaint, handed over for protection (graph edge "Hand-off of complainants needing protection from intake and investigation") | Well-being and safety coordinator (Organizational well-being) | yes |
| The cover notice | Only that a Management Team member's responsibilities need cover for a time; no complaint content (Team Management 11) | Responsibilities & TMLUs and Project management (Team Management), on the context-map rows "Notice that responsibilities need cover for a time" | yes (it names the member, never the complaint) |

## Preconditions

1. A complaint has been passed on for investigation: from Governance for a Management Team member below C-level, otherwise from complaint intake or governance report handling ("A complaint about a Management Team member below C-level is investigated in Employment & separation"; context-map row).
2. The complaint is not about a C-level executive ("A complaint about a C-level executive is not investigated in Employment & separation"; Decisions from review).
3. The person who would investigate is not the person the complaint is about ("Nobody investigates a complaint about themselves").
4. For a conduct complaint: a code of conduct is in force and made known by Governance ("Conduct is measured against the code of conduct Governance sets"; `mgmt:catalog/contract/governance-to-employment-separation-code-of-conduct`).

## Guarantees

1. The investigation findings, including whether the complaint is upheld, are recorded in Employment & separation ("A complaint about a Management Team member below C-level is investigated in Employment & separation").
2. A person makes and confirms the findings; *Proposed:* an AI agent may organise evidence and draft the record only in a session that person drives, and never makes a finding ("A person makes the findings ..."; graph mode, AI-assisted).
3. Nobody investigates a complaint about themselves ("Nobody investigates a complaint about themselves"; Decisions from review).
4. A complaint about a C-level executive is not investigated here; it is left to the external investigator the board manages ("A complaint about a C-level executive is not investigated in Employment & separation").
5. Conduct is measured against the code of conduct in force that Governance sets, and no other text is used as if it were the code ("Conduct is measured against the code of conduct Governance sets"; policy point 3).
6. The investigation decides no outcome. For a Management Team member below C-level the findings are for the C-level executives to decide; otherwise they go to corrective outcome decisions ("A complaint about a Management Team member below C-level ..."; Decisions from review, "Who decides the outcome ...?").
7. Nothing about the individuals concerned leaves Human Resources on this contract, except the findings for the decision on the outcome and the cover notice ("A person makes the findings ..."; `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`, point 2).
8. Where a complaint about a Management Team member is investigated here, the Management Team is told, before it reallocates responsibilities or plans work, only that the member's responsibilities need cover for a time, with no complaint content ("The Management Team is told only that cover is needed"; Team Management 11).
9. When a holder of the Employee relations investigator role is named in a complaint, a holder who is not named investigates it. When every holder of the role is named, the complaint concerns Management Team members: it is investigated by an outside employee relations investigator (`mgmt:role/outside-employee-relations-investigator`, a candidate role held by an outside firm engaged through Procurement), who reports only to the deciding role; the outcome is decided by the CEO and the CTO jointly (R-21), and by the board where either of them is named (fourth open register, R-02, The Board, 11 December 2026). The engagement starts at stage 2 of `mgmt:journey/management-member-complaint-investigation` ("Check that no investigator is the subject"): when the check finds every holder named, Employment & separation asks Procurement to engage the firm as a corporate purchase, on the Management context-map row "Employment & separation to Procurement"; how Procurement engages it is Shared Operations'. The firm passes its findings to the deciding role only, never through Procurement (fifth open register, mgmt5-017, settled by consent).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No complaint has been passed on for investigation | `mgmt.not-ready.complaint-not-received` | No investigation is opened | Has the complaint taken in first (complaint intake, or Governance for a Management Team member) |
| The complaint is about a C-level executive | `mgmt.not-permitted.c-level-complaint-investigated-in-house` | No investigation is opened in Employment & separation (guarantee 4) | Leaves the complaint with the board, which manages an external investigator |
| The person who would investigate is the subject of the complaint, or is named in it | `mgmt.not-permitted.investigator-is-subject-of-complaint` | That person does not investigate it (guarantees 3 and 9) | A holder of the role who is not named investigates; if every holder is named, the outside employee relations investigator does, reporting only to the deciding role (guarantee 9; R-02). `mgmt.undecided.substitute-investigator` is no longer used here |
| *Proposed.* A wage complaint questions the work of a person taking part in the investigation | `mgmt.undecided.investigation-of-own-work` | That person's records are used; that person does not make findings on this contract | Stops and raises the open question (entry, open question 4) |
| The code of conduct is asked for and none is in force | `mgmt.not-found.code-of-conduct-not-in-force` | No conduct is measured against a draft or another text (guarantee 5) | Stops; what the investigation does meanwhile is open |
| *Proposed.* The code changes during the investigation | `mgmt.undecided.code-of-conduct-changed-during-investigation` | No text is assumed to apply | Stops and raises the open question (entry, open question 8) |
| *Proposed.* Findings about a Management Team member below C-level are to be passed to the C-level executives | `mgmt.undecided.findings-handover-to-executives-not-agreed` | The findings stay recorded in Employment & separation; nothing is passed over an assumed route | Stops and raises the open question (entry, open question 2) |
| *Proposed.* An AI agent would make or confirm a finding | `mgmt.not-permitted.finding-made-by-ai-agent` | No finding is recorded (guarantee 2) | A person makes and confirms the finding |
| The findings are asked for from outside Human Resources, other than for the decision on the outcome | `mgmt.not-permitted.investigation-findings-requested-outside-human-resources` | Nothing about the individuals is returned (guarantee 7) | Asks for complaint trends in aggregate |
| *Proposed.* Findings are asked for and none are recorded for the complaint | `mgmt.not-found.investigation-findings-not-recorded` | Nothing is returned | Checks which complaint is meant, or completes the investigation |
| *Proposed.* What the people concerned are told is asked | `mgmt.undecided.investigation-notice-to-people-concerned` | Nothing is passed to the people concerned or to a team on this contract | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: precondition 4, guarantee 5 and the code-of-conduct error rows.
- `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`, point 2: guarantee 7 and the error row on findings asked for from outside Human Resources.
- The decisions on investigating complaints about Management Team members (Decisions from review; no catalog rule): preconditions 2 and 3, guarantees 3, 4 and 6.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Management member complaint intake (`mgmt:capability/management-member-complaint-intake`) | triggers | Complaint investigation | Precondition 1: routing a complaint about a member below C-level passes it on for investigation (context-map row "Complaints about Management Team members, for investigation"; journey stages 3 and 4) |
| Complaint investigation | requires | Code of conduct stewardship (`mgmt:capability/code-of-conduct-stewardship`) | Precondition 4: conduct is measured only against the code in force that Governance makes known (journey stage 4; `mgmt:catalog/contract/governance-to-employment-separation-code-of-conduct`) |
| Complaint investigation | precedes | Executive decision list (`mgmt:capability/executive-decision-list`) | Guarantee 6: findings are recorded at stage 4 before the decision on the outcome at stage 5. Order only: no context-map row carries the findings |
| Complainant protection and support (`mgmt:capability/complainant-protection-and-support`) | parallel_with | Complaint investigation | Written in the graph edge's direction (from protection to investigation). Graph description of protection, "during and after its handling"; journey outcome, "the complainant is protected throughout" |
| Corrective outcome decisions (`mgmt:capability/corrective-outcome-decisions`) | requires | Complaint investigation | Already in the graph; precondition 1 of corrective outcome decisions |
| Termination decision (`mgmt:capability/termination-decision`) | requires | Complaint investigation | The termination decision contract takes "Investigation findings" for a conduct-based case; journey stage 5 |

## Links

- Capability entry: [`../capabilities/complaint-investigation.md`](../capabilities/complaint-investigation.md)
- Specification: [`../specifications/complaint-investigation.feature`](../specifications/complaint-investigation.feature)
- Rules: [`../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md); [`../policies/people-risk-reported-in-aggregate-only.md`](../policies/people-risk-reported-in-aggregate-only.md)
- Decisions: steward survey Team Management 11; second open register mgmt2-033; fourth open register R-02 and mgmt4-049; fifth open register mgmt5-017. Management domain map, Decisions from review: "Who owns employee relations ...?", "Where does investigating a complaint about a Management Team member sit?", "Can a Management Team member's complaint be investigated from inside?", "Who decides the outcome of a complaint about a Management Team member?", "Who sets the code of conduct ...?"
- Cross-domain contracts it relies on: [`governance-to-employment-separation-code-of-conduct`](governance-to-employment-separation-code-of-conduct.md), and [`governance-to-employment-separation-complaints-about-management-team-members`](governance-to-employment-separation-complaints-about-management-team-members.md) for the row "Complaints about Management Team members, for investigation"; Governance owns what it exposes.

## Open questions

1. *Settled (fourth open register, R-02; fifth open register, mgmt5-017):* who steps in when the investigator is the subject, where the engagement starts (stage 2) and that the findings go to the deciding role only (guarantee 9). Still open: the outside investigator as an external party has no context-map row (the row Employment & separation to Procurement is drawn), and no operation or event id carries the engagement request.
2. The findings for the C-level executives cross from Human Resources with no context-map row (entry, open question 2). Reported, not invented.
3. The employment rules from Compliance have no context-map row (entry, open question 3).
4. The termination decision's `requires` edge rests on its contract's input "Investigation findings"; whether the termination decision for a Management Team member uses the findings from this capability or from the executives' decision is not recorded (`mgmt:catalog/capability/corrective-outcome-decisions`, open question 7).
5. What the law requires of an investigation (entry, open question 6). No guarantee states a legal duty.
