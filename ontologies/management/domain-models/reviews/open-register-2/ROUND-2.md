---
id: mgmt:domain-model/review/open-register-2/round-2
status: draft
owner: Management Team (Governance)
---

# Second open register: the one consensus round, round 2 (collation of round 1)

Collated by the knowledge steward on 10 December 2026 from `ROUND-1.md`, `README.md`, the four `register-*.md` files and the 28 files in `round-1/`. **This file settles nothing and invents nothing.** It gathers what each agent wrote alone in round 1, marks where the answers can all be true together and where they cannot, and gives a candidate wording or lettered options for each item, taken from the agents' own ids and words. Every candidate is a proposal until the agents take it in round 2 and The Board's answer is recorded. Where an agent labelled its answer a **Proposal**, the label is kept.

## What round 1 produced

- **Items:** the 101 rows of kind T in the four registers (44 that one team decides, 57 that cross teams; `README.md`, the ids carry a `2` after the prefix, for example `mgmt2-002`). Every one of the 101 was answered by at least one agent.
- **Files:** 28 agents wrote a file (all 28 named in the README's table "Agent to T item ids for round 1"; `bss-marketing-analytics-enablement` is named on no item and wrote none). Each agent covered every item the README assigned to it, and no agent answered an item it was not assigned.
- **Responses:** 208 in all: 187 Answer, 10 Already settled, 1 Not a team question, 10 Stand aside.

- **The one Not a team question** is `mgmt-strategy-governance` on mgmt2-059 (policy content, P). An Answer from `pt-management` meets it, so the item is "differ".
- **Settled by a recorded decision** (responders cite it and the file was found): pt2-039 and mgmt2-056 are marked "already settled"; the other items where a responder said "Already settled" are marked agreed or differ because another responder gave an Answer (see each item's note).

## How to read it

- **Responses** are the type each agent gave, with the start of its own answer (cut at about 260 characters); the full text is in `round-1/<agent>.md`.
- **Status** (one per item):
  - **Agreed:** all answers are compatible, or one answer stands and the rest stand aside or agree. The candidate wording merges them and names the agents. Where two agents choose the same option and word it a little differently, both wordings are given and round 2 picks one.
  - **Differ:** answers that cannot all be true, or an "Already settled" against an answer that differs. Options are lettered and each names the agents who proposed it. There is no recommendation here.
  - **Already settled:** every responder says a recorded decision settles it. The decision was looked up in the repository and is cited.
  - **Not a team question** and **stand aside only / no answer:** no item has these statuses (see the counts).
- **Agreement asked of an agent that did not answer this item:** an agent that a responder named ("Needs agreement from ..." or "left to ...") but that has no row for the item in `round-1/`, or that a cross-team conflict names. It is listed under the item and is in the round-2 table.
- **Round 2:** the agents listed under each item answer "can live with", "objection, and what would change my mind", or "stand aside". Every agent in the item's owners, its "with" list or its round-1 responders is named, plus the agents just described. Support agents (for example `context-map-cartographer`) are named in notes but not in the round-2 table, which lists domain agents.
- Items are grouped as in `README.md`: the items one team decides first, then the cross-team items grouped by the register that holds the row.

## Counts at a glance

| Status | Items |
| --- | --- |
| Agreed | 75 |
| Differ | 24 |
| Already settled | 2 |
| Not a team question | 0 |
| Stand aside only / no answer | 0 |
| **All** | **101** |

## The items

### One team: Management Team (agents `mgmt-*`) (15)

#### mgmt2-008

**Question:** Whether `mgmt:domain/risk-compliance` gets a `relates_to` edge to `mgmt:capability/controller-fraud-outside-investigation`

**Owner:** mgmt-risk-compliance. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Option B: no edge. `mgmt:capability/controller-fraud-outside-investigation` stays `part_of` `mgmt:subdomain/compliance`, and no `relates_to` from `mgmt:domain/risk-compliance` is drawn. |

**Status: Agreed**

**Candidate wording:** Option B: no edge. `mgmt:capability/controller-fraud-outside-investigation` stays `part_of` `mgmt:subdomain/compliance`, and no `relates_to` from `mgmt:domain/risk-compliance` is drawn. (`mgmt-risk-compliance`)

**Round 2:** `mgmt-risk-compliance`

#### mgmt2-009

**Question:** Optional `relates_to` from `mgmt:capability/risk-appetite-setting` to enterprise risk

**Owner:** mgmt-strategy-governance. **With:** `mgmt-risk-compliance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Option A: add `mgmt:capability/risk-appetite-setting` `relates_to` `mgmt:subdomain/enterprise-risk`, with props `role: "gives the input the appetite is drafted from, and applies the approved appetite; does not originate it"` and basis FINAL-SET mgmt-066 and ... |
| `mgmt-strategy-governance` | Answer | Option A: add `mgmt:capability/risk-appetite-setting` `relates_to` `mgmt:subdomain/enterprise-risk` (props `basis: FINAL-SET mgmt-066`, note "drafts the appetite from Enterprise risk's input, and again when a risk cannot be brought within appetite"). |

**Status: Agreed**

**Candidate wording:** Option A: add `mgmt:capability/risk-appetite-setting` `relates_to` `mgmt:subdomain/enterprise-risk`, basis FINAL-SET mgmt-066 (and mgmt-071). Props wording from `mgmt-risk-compliance`: `role: "gives the input the appetite is drafted from, and applies the approved appetite; does not originate it"`; `mgmt-strategy-governance` words it as a note: "drafts the appetite from Enterprise risk's input, and again when a risk cannot be brought within appetite". (`mgmt-risk-compliance`, `mgmt-strategy-governance`)

**Note:** Both choose A; they word the props differently, so round 2 confirms which props text is carried.

**Round 2:** `mgmt-risk-compliance`, `mgmt-strategy-governance`

#### mgmt2-011

**Question:** Deviation kind for the founder-role case (board states the need, defines the vacancy and selects) in `mgmt:journey/mgmt-member-hiring`

**Owner:** mgmt-team-management. **With:** `mgmt-human-resources`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Option B, in this form: record the founder-role case as a branch and not as a deviation. On `mgmt:journey/mgmt-member-hiring`, add `props.branches` with key `founder-role`, `when` "the hire is for the CEO or CTO founder role", `from_stage: 1`, `to_stage: 6`, ... |
| `mgmt-team-management` | Answer | **New option (D), Proposal:** record the founder-role case as a branch, not a deviation. On `mgmt:journey/mgmt-member-hiring` add `props.branches` item `key: founder-role`, `when: "The role being filled is the CEO or CTO founder role"`, `from_stage: 1`, ... |

**Status: Differ**

**Options:**

- **A** (`mgmt-human-resources`): Option B, in this form: record the founder-role case as a branch and not as a deviation. On `mgmt:journey/mgmt-member-hiring`, add `props.branches` with key `founder-role`, `when` "the hire is for the CEO or CTO founder role", `from_stage: 1`, `to_stage: 6`, `rejoins: 7`, `omits` set to the team's need, vacancy and selection capabilities (ids named by `mgmt-team-management`; the stage 2 budget check stays), and `decision` "Management DSS Team Management 14; open register mgmt-069". For Human Resources, the condition is that stage 7 (the hand-over to new-hire intake and employment) is unchanged in the branch. (`mgmt-human-resources`)
- **B** (`mgmt-team-management`): **New option (D), Proposal:** record the founder-role case as a branch, not a deviation. On `mgmt:journey/mgmt-member-hiring` add `props.branches` item `key: founder-role`, `when: "The role being filled is the CEO or CTO founder role"`, `from_stage: 1`, `to_stage: 6`, `rejoins: 7`, `decision: "Management decisions-steward-survey, Team Management 14 (7 December 2026)"`, with stage `variants` on stage 1 (need), stage 3 (open) and stage 6 (selection) whose `roles` are `mgmt:role/board-member` plus the stage's existing team roles (the team gives the board its view), and stage 2 (budget check) unchanged; no `omit-capability` deviation is written. If the steward holds that branches stay limited to `mgmt:journey/suspected-financial-fraud`, my second choice is A (`omit-capability`). (`mgmt-team-management`)
- **C** (`mgmt-team-management`): Second choice of `mgmt-team-management` if the steward holds that branches stay limited to `mgmt:journey/suspected-financial-fraud`: the register's option A, an `omit-capability` deviation. (`mgmt-human-resources` would then prefer the register's option C, a new deviation kind, over A; it does not say which letter it means beyond the register row.)

**Note:** Both agents choose a branch and not a deviation. They differ on how the branch is shown (`omits` of capabilities, or stage `variants` with `mgmt:role/board-member`), and both say whether branches reach beyond the fraud journey may need The Board's word (cross-team conflict list). `mgmt-team-management` asks whether `validate_graphs.py` counts a branch used through `variants` alone.

**Round 2:** `mgmt-human-resources`, `mgmt-team-management`

#### mgmt2-013

**Question:** Hand-over text of the trigger of `mgmt:journey/mgmt-code-of-conduct-in-team`

**Owner:** mgmt-team-management. **With:** `mgmt-strategy-governance`, `mgmt-human-resources`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Leave the `trigger` of `mgmt:journey/mgmt-code-of-conduct-in-team` unchanged. Set its `hands_to` to: "Complaint about a Management Team member: received at Governance's intake (mgmt-strategy-governance), or at complaint intake in Employment & separation when ... |
| `mgmt-strategy-governance` | Answer | Set the `hands_to` of `mgmt:journey/mgmt-code-of-conduct-in-team` to: "Complaint about a Management Team member (`mgmt:journey/management-member-complaint`): a complaint, or a concern not settled in conversation, goes to Governance's intake ... |
| `mgmt-team-management` | Answer | Set `hands_to` of `mgmt:journey/mgmt-code-of-conduct-in-team` to: "A complaint, or a conduct concern the members have not settled, to Governance's intake (mgmt-strategy-governance); a complaint or concern about someone working in Governance, or about the ... |

**Status: Differ**

**Options:**

- **A** (`mgmt-human-resources`): Leave the `trigger` of `mgmt:journey/mgmt-code-of-conduct-in-team` unchanged. Set its `hands_to` to: "Complaint about a Management Team member: received at Governance's intake (mgmt-strategy-governance), or at complaint intake in Employment & separation when it is about someone working in Governance (mgmt-human-resources); investigated in Employment & separation unless it is about a C-level executive (the board); outcome by the CEO and the CTO jointly below C-level, by the board for a C-level executive". (`mgmt-human-resources`)
- **B** (`mgmt-strategy-governance`): Set the `hands_to` of `mgmt:journey/mgmt-code-of-conduct-in-team` to: "Complaint about a Management Team member (`mgmt:journey/management-member-complaint`): a complaint, or a concern not settled in conversation, goes to Governance's intake (`mgmt:capability/management-member-complaint-intake`); one about someone working in Governance, or a disputed personal stake of someone in Governance, goes to complaint intake in Employment & separation; a C-level subject, or a mixed complaint, goes to the board." The trigger text stays as it is. (`mgmt-strategy-governance`)
- **C** (`mgmt-team-management`): Set `hands_to` of `mgmt:journey/mgmt-code-of-conduct-in-team` to: "A complaint, or a conduct concern the members have not settled, to Governance's intake (mgmt-strategy-governance); a complaint or concern about someone working in Governance, or about the whole Management Team, to complaint intake in Employment & separation (mgmt-human-resources); a C-level subject to the board; investigation in Employment & separation." Trigger and outcome text stay as they are. (`mgmt-team-management`)

**Note:** All three leave the trigger as it is and send a complaint to Governance's intake, with one about someone in Governance going to complaint intake in Employment & separation. They differ in what else the text carries (the C-level and mixed-complaint routes, the unsettled concern, the outcome).

**Round 2:** `mgmt-human-resources`, `mgmt-strategy-governance`, `mgmt-team-management`

#### mgmt2-015

**Question:** Whether the Human Resources journeys that hand to the leaver journey name the hold-check stage

**Owner:** mgmt-human-resources. **With:** `mgmt-shared-operations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | B. The hold-check stage stays only in `mgmt:journey/workplace-leaver-recovery` (stage 5, "Check for legal holds before any disposal"). In `mgmt:journey/voluntary-separation` and `mgmt:journey/termination`, add to `hands_to` "Recovering technology from a ... |
| `mgmt-shared-operations` | Answer | Option B: the Human Resources journeys hand over and `mgmt:journey/workplace-leaver-recovery` alone holds the stage "Check for legal holds before any disposal" (stage 5); `mgmt:journey/voluntary-separation` and `mgmt:journey/termination` each set `hands_to` ... |

**Status: Agreed**

**Candidate wording:** Option B: the hold-check stage stays only in `mgmt:journey/workplace-leaver-recovery` (stage 5, "Check for legal holds before any disposal"). `mgmt:journey/voluntary-separation` and `mgmt:journey/termination` hand to it through `hands_to` and keep only the one-line hold re-check `gap` (mgmt2-014). `mgmt-human-resources` words the `hands_to` "Recovering technology from a leaver: access, preservation, the hold check and disposal (mgmt-shared-operations)"; `mgmt-shared-operations` sets it to `mgmt:journey/workplace-leaver-recovery` (Shared Operations), replacing termination's "offboarding stages as in voluntary-separation". (`mgmt-human-resources`, `mgmt-shared-operations`)

**Round 2:** `mgmt-human-resources`, `mgmt-shared-operations`

#### mgmt2-022

**Question:** Whether a context-map row is drawn for the hand-over from Compliance to Employment & separation in the fraud journey

**Owner:** context-map-cartographer. **With:** `mgmt-risk-compliance`, `mgmt-human-resources`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | A. Draw one Management context-map row, in the table and the diagram: Compliance to Employment & separation, "Findings of a fraud investigation that implicate an employee, for employee-relations action (outside investigation on the controller-implicated ... |
| `mgmt-risk-compliance` | Answer | Option A: draw a Management context-map row (table and `.dot`) "Compliance → Employment & separation: findings of an outside fraud investigation that concern an employee, for any conduct outcome", note "Decided 9 December 2026 (open register mgmt-065)". |

**Status: Agreed**

**Candidate wording:** Option A: draw one Management context-map row (table and `.dot`), Compliance to Employment & separation, for the findings of an outside fraud investigation that concern an employee. Wording: `mgmt-risk-compliance`: "Compliance -> Employment & separation: findings of an outside fraud investigation that concern an employee, for any conduct outcome", note "Decided 9 December 2026 (open register mgmt-065)"; `mgmt-human-resources`: "Findings of a fraud investigation that implicate an employee, for employee-relations action (outside investigation on the controller-implicated branch of suspected-financial-fraud)". (`mgmt-risk-compliance`, `mgmt-human-resources`)

**Round 2:** `mgmt-human-resources`, `mgmt-risk-compliance`

#### mgmt2-031

**Question:** Who besides Compliance reads the outside investigator's findings

**Owner:** mgmt-risk-compliance. **With:** `mgmt-finance-investor-relations`, `mgmt-strategy-governance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-finance-investor-relations` | Answer | For Finance & Investor Relations only: Accounting & financial reporting reads, from the outside investigator's findings, only the established loss and the control failures, to book the loss and correct the controls at stage 6 of ... |
| `mgmt-risk-compliance` | Answer | Besides Compliance, the findings go to `mgmt:subdomain/employment-separation` (conduct outcome), `mgmt:subdomain/disputes-claims` (a claim or an insurance claim) and `mgmt:subdomain/enterprise-risk` (the loss and the risk entry), each receiving only what it ... |
| `mgmt-strategy-governance` | Answer | For Governance's side only: Governance receives the outside investigator's findings in full, to report them to the board through `mgmt:capability/board-reporting` (as S&G 8 does for the outside auditor's findings, in the other direction); which other ... |

**Status: Differ**

**Options:**

- **A** (`mgmt-risk-compliance`, `mgmt-finance-investor-relations`): **Proposal** of `mgmt-risk-compliance`: besides Compliance, the findings go to `mgmt:subdomain/employment-separation` (conduct outcome), `mgmt:subdomain/disputes-claims` (a claim or an insurance claim) and `mgmt:subdomain/enterprise-risk` (the loss and the risk entry), each receiving only what it must act on; `mgmt:subdomain/accounting-financial-reporting` receives only the established loss amount for booking at stage 6, never the findings; Governance is told through `mgmt:capability/board-reporting` that an investigation of the Financial controller is open and when it closes. `mgmt-finance-investor-relations` agrees on its own side: Accounting & financial reporting reads only the established loss and the control failures, no other Finance & Investor Relations subdomain reads the findings, and Existing investor relations receives only what Governance releases under the disclosure policy.
- **B** (`mgmt-strategy-governance`): **Proposal** of `mgmt-strategy-governance`: Governance receives the outside investigator's findings in full, to report them to the board through `mgmt:capability/board-reporting`; which other subdomains read them is left to `mgmt-risk-compliance` and `mgmt-finance-investor-relations`.

**Note:** `mgmt-risk-compliance` says Governance is only told that an investigation is open and when it closes; `mgmt-strategy-governance` says Governance receives the findings in full. The readers other than Governance (Employment & separation, Disputes & claims, Enterprise risk; Accounting & financial reporting only the loss) are not contested. `mgmt-finance-investor-relations` limits the Accounting & financial reporting read to the loss and the control failures, `mgmt-risk-compliance` to the established loss amount.

**Round 2:** `mgmt-finance-investor-relations`, `mgmt-risk-compliance`, `mgmt-strategy-governance`

#### mgmt2-032

**Question:** Whether the outside-investigation route covers others in Accounting & financial reporting

**Owner:** mgmt-risk-compliance. **With:** `mgmt-finance-investor-relations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-finance-investor-relations` | Answer | Option A, worded by role and not by person: the outside-investigation route applies when the suspected person holds the role that runs `mgmt:capability/financial-fraud-investigation` (today `mgmt:role/financial-controller`); fraud suspected of anyone else in ... |
| `mgmt-risk-compliance` | Already settled | Option B: the route covers anyone in Accounting & financial reporting, not only the Financial controller. |

**Status: Differ**

**Options:**

- **A** (`mgmt-risk-compliance`): Settled by Finance & Investor Relations 9, amended in review (`ontologies/management/domain-models/decisions-steward-survey.md`, line 30; found): a finding that implicates someone in Accounting & financial reporting passes to Compliance by named hand-over, and Compliance has it investigated by an outside investigator. So the route covers anyone in Accounting & financial reporting, not only the Financial controller (the register's option B). (`mgmt-risk-compliance`, "Already settled")
- **B** (`mgmt-finance-investor-relations`): Option A, worded by role and not by person: the outside-investigation route applies when the suspected person holds the role that runs `mgmt:capability/financial-fraud-investigation` (today `mgmt:role/financial-controller`); fraud suspected of anyone else in Accounting & financial reporting stays on the default route. (`mgmt-finance-investor-relations`)

**Note:** The decision cited by `mgmt-risk-compliance` was found in the repository. `mgmt-finance-investor-relations` answers as if the question were still open and reads the route as applying only to the holder of the role that runs the investigation. Round 2 should ask `mgmt-finance-investor-relations` whether it can live with the decision as `mgmt-risk-compliance` reads it.

**Round 2:** `mgmt-finance-investor-relations`, `mgmt-risk-compliance`

#### mgmt2-033

**Question:** Whether the outside investigation joins Human Resources' investigation

**Owner:** mgmt-risk-compliance. **With:** `mgmt-human-resources`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | B. The outside investigation stays apart from Human Resources' employee-relations investigation. Employment & separation receives the findings on the mgmt2-022 row. On those findings it runs its own employee-relations step: an outcome short of termination, or ... |
| `mgmt-risk-compliance` | Answer | Option B: the outside investigation stays apart from Human Resources' investigation. Its findings are handed to Employment & separation (row of mgmt2-022), which decides any conduct outcome on them through `mgmt:capability/corrective-outcome-decisions`; Human ... |

**Status: Agreed**

**Candidate wording:** Option B: the outside investigation stays apart from Human Resources' investigation. Its findings go to Employment & separation (the row of mgmt2-022), which decides any conduct outcome on them (`mgmt:capability/corrective-outcome-decisions`; an outcome short of termination, or a referral to the reserved termination decision through `mgmt:journey/termination`). Human Resources does not re-investigate the same facts, does not instruct or join the outside investigator, and the investigator does not decide employment. (`mgmt-risk-compliance`, `mgmt-human-resources`)

**Round 2:** `mgmt-human-resources`, `mgmt-risk-compliance`

#### mgmt2-037

**Question:** The context-map row by which the approved risk appetite reaches Enterprise risk

**Owner:** mgmt-risk-compliance. **With:** `mgmt-strategy-governance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Option A: draw a Management context-map row (table and `.dot`) "Governance → Enterprise risk: the approved risk appetite, as Governance set it and the board approved it", note "Decided 9 December 2026 (open register mgmt-066, mgmt-071)". |
| `mgmt-strategy-governance` | Answer | Option A: draw a new Management context-map row "Governance -> Enterprise risk: the risk appetite the board has approved, and each revision, from `mgmt:capability/risk-appetite-setting`; Enterprise risk applies it and does not originate it" (Why: FINAL-SET ... |

**Status: Agreed**

**Candidate wording:** Option A: draw a new Management context-map row (table and `.dot`) Governance to Enterprise risk, for the risk appetite the board has approved (and each revision, from `mgmt:capability/risk-appetite-setting`); Enterprise risk applies it and does not originate it; basis open register mgmt-066 and mgmt-071. Row 42 (Enterprise risk to Governance, reporting) stays. Wording: `mgmt-risk-compliance`: "the approved risk appetite, as Governance set it and the board approved it"; `mgmt-strategy-governance`: "the risk appetite the board has approved, and each revision, from risk-appetite-setting; Enterprise risk applies it and does not originate it". (`mgmt-risk-compliance`, `mgmt-strategy-governance`)

**Round 2:** `mgmt-risk-compliance`, `mgmt-strategy-governance`

#### mgmt2-038

**Question:** Journey stage that uses `risk-appetite-setting`

**Owner:** mgmt-strategy-governance. **With:** `mgmt-risk-compliance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Option A: `mgmt:journey/delegated-limit-setting` stage 2 ("Risk and capital input") uses `mgmt:capability/risk-appetite-setting`. It is not used in `mgmt:journey/enterprise-risk-reporting-cycle`. Stage 4 of that journey reads the approved appetite (row of ... |
| `mgmt-strategy-governance` | Answer | Option C: add `uses` edges from `mgmt:journey/delegated-limit-setting` stage 2 ("Risk and capital input": the first setting, before limits are drafted) and from `mgmt:journey/enterprise-risk-reporting-cycle` stage 4 ("Assessment and ranking against the risk ... |

**Status: Differ**

**Options:**

- **A** (`mgmt-risk-compliance`): Option A: `mgmt:journey/delegated-limit-setting` stage 2 ("Risk and capital input") uses `mgmt:capability/risk-appetite-setting`. It is not used in `mgmt:journey/enterprise-risk-reporting-cycle`. Stage 4 of that journey reads the approved appetite (row of mgmt2-037), and its gap is removed. (`mgmt-risk-compliance`)
- **C** (`mgmt-strategy-governance`): Option C: add `uses` edges from `mgmt:journey/delegated-limit-setting` stage 2 ("Risk and capital input": the first setting, before limits are drafted) and from `mgmt:journey/enterprise-risk-reporting-cycle` stage 4 ("Assessment and ranking against the risk appetite": a revision when a risk cannot be brought within appetite) to `mgmt:capability/risk-appetite-setting`, each with `basis: FINAL-SET mgmt-066`; remove stage 4's gap "no capability in Governance names the setting of risk appetite explicitly". (`mgmt-strategy-governance`)

**Note:** Letters follow the register row (A: stage 2 of `delegated-limit-setting`; B: stage 4 of `enterprise-risk-reporting-cycle`; C: both).

**Round 2:** `mgmt-risk-compliance`, `mgmt-strategy-governance`

#### mgmt2-042

**Question:** Where the later review of an emergency decision sits

**Owner:** mgmt-risk-compliance. **With:** `mgmt-strategy-governance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Option A: Enterprise risk. The later review of the binding decisions sits in `mgmt:capability/emergency-declaration-and-coordination` (add an operation `record-binding-decision-review`, after `record-emergency-closure`), used at stage 7 of ... |
| `mgmt-strategy-governance` | Answer | Option B: the later review of a binding emergency decision sits in Governance and its result goes to the board through `mgmt:capability/board-reporting`; Enterprise risk's emergency capability hands over the record of the decisions at closure and does not ... |

**Status: Differ**

**Options:**

- **A** (`mgmt-risk-compliance`): Option A: Enterprise risk. The later review of the binding decisions sits in `mgmt:capability/emergency-declaration-and-coordination` (add an operation `record-binding-decision-review`, after `record-emergency-closure`), used at stage 7 of `mgmt:journey/cross-team-emergency`. The review's result goes to Governance over row 42 for the board. Governance does not hold the review. (`mgmt-risk-compliance`)
- **B** (`mgmt-strategy-governance`): Option B: the later review of a binding emergency decision sits in Governance and its result goes to the board through `mgmt:capability/board-reporting`; Enterprise risk's emergency capability hands over the record of the decisions at closure and does not review them. **Proposal.** (`mgmt-strategy-governance`)

**Round 2:** `mgmt-risk-compliance`, `mgmt-strategy-governance`

#### mgmt2-054

**Question:** Whether an exception to a standard has conditions, an end date and a review at lapse

**Owner:** mgmt-shared-operations. **With:** `mgmt-risk-compliance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Option A: all three. Each exception recorded by `mgmt:capability/standards-exception-and-non-conformance-handling` carries its conditions, an end date and a review at lapse. At lapse the exception ends unless renewed, and Enterprise risk's risk entry for it ... |
| `mgmt-shared-operations` | Answer | Option A: every exception that `mgmt:capability/standards-exception-and-non-conformance-handling` grants records its conditions (or "none beyond the stated scope"), an end date, and a review at lapse that ends, renews or turns the exception into a change to ... |

**Status: Agreed**

**Candidate wording:** Option A: every exception that `mgmt:capability/standards-exception-and-non-conformance-handling` grants records its conditions (or "none beyond the stated scope"), an end date, and a review at lapse; at lapse the exception ends unless renewed (or the review turns it into a change to the standard), and Enterprise risk's risk entry for it is closed or reassessed with it. No exception is open-ended. `mgmt-shared-operations` adds: narrow `mgmt.undecided.exception-register-and-review` to the maximum length and review interval, which are policy content. (`mgmt-risk-compliance`, `mgmt-shared-operations`)

**Round 2:** `mgmt-risk-compliance`, `mgmt-shared-operations`

#### mgmt2-060

**Question:** Whether the reserved-matters list is policy content

**Owner:** mgmt-strategy-governance. **With:** `mgmt-team-management`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-strategy-governance` | Already settled | Option B: the reserved set is a decision list, not separate policy content: S&G 1 lists the board's reserved set, held open to additions by later recorded decisions; Governance keeps the classification of matters on the executive decision list ... |
| `mgmt-team-management` | Answer | B: the reserved-matters list is a decision list Governance keeps, namely the classification on the executive decision list, whose changes the board approves; it is not policy content. Which matters are "weighty enough" (mgmt2-061) stays policy content (P) and ... |

**Status: Agreed**

**Candidate wording:** Option B: the reserved set is a decision list and not separate policy content: Governance keeps the classification on the executive decision list (`mgmt:capability/executive-decision-list`) and the board approves a change; which matters are "weighty enough" stays policy content (mgmt2-061) and is not answered here. (`mgmt-strategy-governance`, `mgmt-team-management`)

**Note:** `mgmt-strategy-governance` says Already settled (DSS S&G 1 amended, TM 12, FINAL-SET mgmt-085 and mgmt-088); `mgmt-team-management` gives the same as an Answer. The cited rows exist (FINAL-SET mgmt-085 line 66: "Governance keeps the classification on the executive decision list and the board approves a change"; Management DSS Team Management 12).

**Round 2:** `mgmt-strategy-governance`, `mgmt-team-management`

#### mgmt2-097

**Question:** Whether the fraud journey's stage 5 also replaces `financial-fraud-investigation` on the Financial controller route

**Owner:** mgmt-risk-compliance. **With:** `mgmt-finance-investor-relations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-finance-investor-relations` | Answer | Option A: on the `controller-implicated` branch, add a second branch edge at stage 5 from `mgmt:journey/suspected-financial-fraud` to `mgmt:capability/controller-fraud-outside-investigation` with `replaces: mgmt:capability/financial-fraud-investigation`. |
| `mgmt-risk-compliance` | Answer | Option A: on branch `controller-implicated` of `mgmt:journey/suspected-financial-fraud`, add a `uses` edge to `mgmt:capability/controller-fraud-outside-investigation` with `stage: 5`, `branch: controller-implicated`, `replaces: ... |

**Status: Agreed**

**Candidate wording:** Option A: on branch `controller-implicated` of `mgmt:journey/suspected-financial-fraud`, add a branch `uses` edge at `stage: 5` to `mgmt:capability/controller-fraud-outside-investigation` with `replaces: mgmt:capability/financial-fraud-investigation`; `mgmt-risk-compliance` adds: also remove the stage 5 gap. (`mgmt-finance-investor-relations`, `mgmt-risk-compliance`)

**Round 2:** `mgmt-finance-investor-relations`, `mgmt-risk-compliance`

### One team: Business Support Team (agents `bss-*`) (4)

#### bss2-001

**Question:** Reorder stages 3 and 4 of `bss:journey/new-member-onboarding` so needs are identified before responsibilities are allocated and commitments negotiated; the journey has no needs stage

**Owner:** `bss-coaching-advice`. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | Option A. In `bss:journey/new-member-onboarding`, insert a new stage 3 "Identification of the needs the member's TMLU must cover" (roles: `bss:role/tmlu-facilitator`), move the `uses` edge to `bss:capability/tmlu-needs-identification` from stage 3 to the new ... |

**Status: Agreed**

**Candidate wording:** Option A. In `bss:journey/new-member-onboarding`, insert a new stage 3 "Identification of the needs the member's TMLU must cover" (roles: `bss:role/tmlu-facilitator`), move the `uses` edge to `bss:capability/tmlu-needs-identification` from stage 3 to the new stage 3, and renumber the later stages and their `uses` edges by one: allocation of first responsibilities becomes 4 (`responsibility-allocation`, `consensus-decision-making`), negotiation and recording of the first TMLU becomes 5 (`tmlu-negotiation`, `tmlu-record-keeping`, `tmlu-commitment-negotiation-support`), inclusion in the work plan becomes 6 (`work-to-commitment-matching`, `team-work-planning`). (`bss-coaching-advice`)

**Round 2:** `bss-coaching-advice`

#### bss2-047

**Question:** Whether `materials-release-under-revision` is raised when a release marked under revision is read

**Owner:** `bss-people-enablement`. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-people-enablement` | Answer | C: `bss.not-ready.materials-release-under-revision` is returned as a notice, not a refusal, on every read of a release marked "under revision". The operation `read-current-materials` in `tools/operations/hiring-and-interviewing-training.yaml` and ... |

**Status: Agreed**

**Candidate wording:** C: `bss.not-ready.materials-release-under-revision` is returned as a notice, not a refusal, on every read of a release marked "under revision". The operation `read-current-materials` in `tools/operations/hiring-and-interviewing-training.yaml` and `tools/operations/onboarding-and-feedback-materials.yaml` lists the code as a notice. The read succeeds and returns the release with its mark. Set the code's "Retry?" column in `errors.md` to "no" and its "caller does next" to "Uses the release knowing it is under revision, or waits for the revised release." (`bss-people-enablement`)

**Round 2:** `bss-people-enablement`

#### bss2-054

**Question:** Which stage of `bss:journey/new-service-introduction` is split (decision Service Management 5)

**Owner:** `bss-service-management`. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-service-management` | Answer | Option A: no stage of `bss:journey/new-service-introduction` is split; stage 5 "Check of the service against the service standards" stays before stage 6 "Agreement of the service in the service agreements", and nothing else changes. |

**Status: Agreed**

**Candidate wording:** Option A: no stage of `bss:journey/new-service-introduction` is split; stage 5 "Check of the service against the service standards" stays before stage 6 "Agreement of the service in the service agreements", and nothing else changes. (`bss-service-management`)

**Round 2:** `bss-service-management`

#### bss2-060

**Question:** Whether Data Management & Security agrees that an AI agent reads only commitment facts

**Owner:** `bss-team-management`, `bss-data-management-security`. **With:** `bss-data-management-security`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | **A, agreed.** Data Management & Security agrees that an AI agent that proposes matches in `bss:capability/tmlu-record-keeping` reads only commitment facts (capacity and availability), never TMLU content. It reads them through `read-commitment-facts` (a ... |
| `bss-team-management` | Answer | A) Agreed, for Team Management's side: an AI agent proposing a match in `bss:capability/work-to-commitment-matching` reads only commitment facts through the `read-commitment-facts` operation of `bss:capability/tmlu-record-keeping` (capacity and availability), ... |

**Status: Agreed**

**Candidate wording:** A, agreed: an AI agent that proposes matches in `bss:capability/work-to-commitment-matching` reads only commitment facts (capacity and availability) through `read-commitment-facts` of `bss:capability/tmlu-record-keeping`, never TMLU content, under an access grant limited to that operation and recorded in Identity & access management. `bss-team-management` adds: record it as Business Support's decision and replace the "agreement not recorded" notes in both contracts, the catalog entry and the `open_note` of `read-commitment-facts`. (`bss-data-management-security`, `bss-team-management`)

**Round 2:** `bss-data-management-security`, `bss-team-management`

### One team: Technical Team (agents `tech-*`) (16)

#### tech2-001

**Question:** New capability `ambiguity-criteria-writing` `requires` `domain-modeling-and-context-mapping-method`: keep or drop the edge

**Owner:** `tech-ai-agent-engineering`, `tech-knowledge-engineering`. **With:** `tech-knowledge-engineering`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-ai-agent-engineering` | Answer | Option B: drop the edge `tech:capability/ambiguity-criteria-writing` `requires` `tech:capability/domain-modeling-and-context-mapping-method`; no other edge is added. |
| `tech-knowledge-engineering` | Answer | Option B: drop the edge `tech:capability/ambiguity-criteria-writing` `requires` `domain-modeling-and-context-mapping-method`. |

**Status: Agreed**

**Candidate wording:** Option B: drop the edge `tech:capability/ambiguity-criteria-writing` `requires` `tech:capability/domain-modeling-and-context-mapping-method`; no other edge is added. (`tech-ai-agent-engineering`, `tech-knowledge-engineering`)

**Round 2:** `tech-ai-agent-engineering`, `tech-knowledge-engineering`

#### tech2-002

**Question:** Widen `tech.not-ready.ambiguity-criteria-not-written` to 'reading criteria not yet approved', or keep two codes

**Owner:** `tech-ai-agent-engineering`, `tech-knowledge-engineering`. **With:** `tech-knowledge-engineering`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-ai-agent-engineering` | Answer | Option A: keep `tech.not-ready.ambiguity-criteria-not-written` narrow ("the Ontology methodologist has not written the criteria"). The case "written but not yet approved" stays with `tech.not-ready.ambiguity-criteria-not-approved`, as ... |
| `tech-knowledge-engineering` | Answer | Option A: keep two codes. `tech.not-ready.ambiguity-criteria-not-written` stays narrow (raised by `ambiguity-detection` when no criteria exist), and `tech.not-ready.ambiguity-criteria-not-approved` covers criteria written but not approved (raised by ... |

**Status: Agreed**

**Candidate wording:** Option A: keep two codes. `tech.not-ready.ambiguity-criteria-not-written` stays narrow (the criteria have not been written; raised by `ambiguity-detection`), and `tech.not-ready.ambiguity-criteria-not-approved` covers criteria written but not approved (raised by `ambiguity-criteria-writing`). (`tech-ai-agent-engineering`, `tech-knowledge-engineering`)

**Round 2:** `tech-ai-agent-engineering`, `tech-knowledge-engineering`

#### tech2-004

**Question:** Stage 2 gap of `tech:journey/agent-incident-learning` (and the stage 2 agreement it needs from the delivery agent): keep the gap for the move to Automation & agent tooling, or remove it

**Owner:** `tech-ai-agent-engineering`, `tech-delivery-practices-tooling`. **With:** `tech-delivery-practices-tooling`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-ai-agent-engineering` | Answer | Option A, reworded: keep a gap at stage 2 ("Sharing of the findings with the Technical Team") of `tech:journey/agent-incident-learning`, but replace its text with: "Findings about an AI agent, its tools or its model go into Incident practice guidance ... |
| `tech-delivery-practices-tooling` | Answer | Option A, with new wording: in `tech:journey/agent-incident-learning` stage 2 ("Sharing of the findings with the Technical Team"), replace the gap with "Post-incident findings about an AI agent come into Incident practice guidance directly (Delivery Practices ... |

**Status: Agreed**

**Candidate wording:** Option A, reworded: keep a gap at stage 2 ("Sharing of the findings with the Technical Team") of `tech:journey/agent-incident-learning`, with new text; keep the stage 2 `uses` `tech:capability/incident-practice-guidance`; add no `uses` of `pt:capability/innovation-sharing`. Wording: `tech-ai-agent-engineering`: "Findings about an AI agent, its tools or its model go into Incident practice guidance (Delivery Practices & Tooling 3). No context-map row carries them from Reliability & observability practices to Automation & agent tooling for the analysis at stage 3."; `tech-delivery-practices-tooling`: "Post-incident findings about an AI agent come into Incident practice guidance directly (Delivery Practices & Tooling 3); no context-map row yet carries them from Reliability & observability practices to Automation & agent tooling for the analysis at stage 3." (`tech-ai-agent-engineering`, `tech-delivery-practices-tooling`)

**Note:** Same choice and same substance; the two wordings are close and round 2 picks one.

**Round 2:** `tech-ai-agent-engineering`, `tech-delivery-practices-tooling`

#### tech2-019

**Question:** No operation records a matter being sent to The Board with each member's position: add one or not

**Owner:** `tech-team-management`. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-team-management` | Answer | Option A. **Proposal:** add `tech:operation/escalation-to-management/record-board-referral` (kind command; `ai_agent: none`; caller `tech:role/consensus-facilitator`, candidate) to `ontologies/technical/tools/operations/escalation-to-management.yaml`: inputs ... |

**Status: Agreed**

**Candidate wording:** Option A. **Proposal:** add `tech:operation/escalation-to-management/record-board-referral` (kind command; `ai_agent: none`; caller `tech:role/consensus-facilitator`, candidate) to `ontologies/technical/tools/operations/escalation-to-management.yaml`: inputs the returned matter, the escalation outcome already recorded and each member's position (from `tech:subdomain/consensus-decisions-escalation`); outputs the matter with each member's position to `mgmt:role/board-member` and "status quo stands, matter with The Board" to the team; guarantee 10 of the contract; errors `tech.not-found.no-escalated-issue`. Then remove "no operation records that hand-over to The Board" from the `record-escalation-outcome` open note and run `generate_tools.py`. (`tech-team-management`)

**Note:** **Proposal** (labelled by the agent).

**Round 2:** `tech-team-management`

#### tech2-021

**Question:** Whether `ontology-check-integration` and `mandatory-change-tooling` get their own `issue-fault-warning` operation (E&I 4), or the warning stays a guarantee

**Owner:** `tech-delivery-practices-tooling`, `tech-experimentation-innovation`. **With:** `tech-experimentation-innovation`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-delivery-practices-tooling` | Answer | Option A: add a command `issue-fault-warning` to `ontologies/technical/tools/operations/ontology-check-integration.yaml` and to `mandatory-change-tooling.yaml`, modelled on `tech:operation/pipeline-tooling-provision/issue-fault-warning` (input the published ... |
| `tech-experimentation-innovation` | Answer | Option A. Add an operation `issue-fault-warning` to `tools/operations/ontology-check-integration.yaml` and to `tools/operations/mandatory-change-tooling.yaml`. Model each on `tech:operation/pipeline-tooling-provision/issue-fault-warning`, with the same ... |

**Status: Agreed**

**Candidate wording:** Option A: add a command `issue-fault-warning` to `ontologies/technical/tools/operations/ontology-check-integration.yaml` and to `mandatory-change-tooling.yaml`, modelled on `tech:operation/pipeline-tooling-provision/issue-fault-warning` (same purpose, same use of the one register, same approval, exclusion of packaged innovations, which go to `adopter-fault-notification`); each cites a guarantee in its contract (`tech-delivery-practices-tooling`: ontology-check-integration guarantee 9, mandatory-change-tooling guarantee 10, worded as pipeline-tooling-provision's guarantee 8); then run `generate_tools.py`. Details of the output and approval are in `tech-delivery-practices-tooling`'s answer. (`tech-delivery-practices-tooling`, `tech-experimentation-innovation`)

**Agreement asked of an agent that did not answer this item:** `tech-knowledge-engineering`

**Round 2:** `tech-delivery-practices-tooling`, `tech-experimentation-innovation`, `tech-knowledge-engineering`

#### tech2-022

**Question:** Which operations carry KE 3 (direct tools route to Catalog stewardship) and KE 6 (shared non-adoption)

**Owner:** `tech-delivery-practices-tooling`, `tech-knowledge-engineering`. **With:** `tech-knowledge-engineering`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-delivery-practices-tooling` | Stand aside | Leave to `tech-knowledge-engineering`. |
| `tech-knowledge-engineering` | Answer | KE 3: no new operation. The direct route to Catalog stewardship & change control on "ontology validation tooling" is carried by the existing `tech:operation/ontology-coverage-measurement/publish-coverage-tooling`, ... |

**Status: Agreed**

**Candidate wording:** KE 3: no new operation. The direct route to Catalog stewardship & change control on "ontology validation tooling" is carried by the existing `tech:operation/ontology-coverage-measurement/publish-coverage-tooling`, `tech:operation/ontology-freshness-measurement/publish-freshness-tooling` and `tech:operation/ontology-consistency-checking/publish-consistency-checks` (each outputs to `pt:subdomain/catalog-stewardship-change-control`); `pipeline-ontology-checks` keeps only the CI/CD route, and its open question that "no operation is designed for the second route" is reworded to name those three. KE 6: add the command `tech:operation/model-adoption-record/record-shared-non-adoption` to `tech:capability/model-adoption-record` (deterministic, caller `tech:role/semantic-registry-curator`), input "a decision not to adopt, with its reason, that the team chose to share" from `pt:subdomain/domain-modeling-context-mapping` (the Product Team's `record-adoption-decline`), output to `tech:subdomain/shared-semantic-model-registry`, never recorded as an adoption (contract guarantee 6). (`tech-knowledge-engineering`)

**Note:** `tech-delivery-practices-tooling` stands aside and leaves it to `tech-knowledge-engineering`.

**Round 2:** `tech-delivery-practices-tooling`, `tech-knowledge-engineering`

#### tech2-025

**Question:** Edge showing that the approval of a version in `domain-agent-method-release` waits on the missed-ambiguity test

**Owner:** `tech-ai-agent-engineering`. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-ai-agent-engineering` | Answer | Draw no edge. The approval of a version and the missed-ambiguity test both belong to `tech:capability/ambiguity-detection`: the test is stage 5 of `tech:journey/domain-agent-method-release`, and the approval belongs to the capability's own approve operation. ... |

**Status: Agreed**

**Candidate wording:** Draw no edge. The approval of a version and the missed-ambiguity test both belong to `tech:capability/ambiguity-detection`: the test is stage 5 of `tech:journey/domain-agent-method-release`, and the approval belongs to the capability's own approve operation. A capability-to-capability edge would point the capability at itself. The wait is already carried by stage order (stage 5 comes before the stewards check and publication) and by `contracts/ambiguity-detection.md` (guarantee 7, error `tech.not-ready.method-version-not-trialled-and-tested`). (`tech-ai-agent-engineering`)

**Round 2:** `tech-ai-agent-engineering`

#### tech2-028

**Question:** Rename operation `approve-design-system-release` of `design-system-maintenance` (it is the design-quality check, not the release approval)

**Owner:** `tech-architecture-standards`. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | Rename `tech:operation/design-system-maintenance/approve-design-system-release` to `tech:operation/design-system-maintenance/record-design-quality-check` (permission `tech:permission/design-system-maintenance/record-design-quality-check`), purpose "Record the ... |

**Status: Agreed**

**Candidate wording:** Rename `tech:operation/design-system-maintenance/approve-design-system-release` to `tech:operation/design-system-maintenance/record-design-quality-check` (permission `tech:permission/design-system-maintenance/record-design-quality-check`), purpose "Record the Design system steward's check of a drafted change for design quality and consistency, before the release approval in Component maintenance and release"; then run `generate_tools.py`. (`tech-architecture-standards`)

**Round 2:** `tech-architecture-standards`

#### tech2-030

**Question:** Whether the drafting operation in `backup-and-recovery-requirements-proposal.yaml` moves wholesale to `backup-and-recovery-practice` or stays

**Owner:** `tech-architecture-standards`, `tech-delivery-practices-tooling`. **With:** `tech-delivery-practices-tooling`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | Option A, carried as a merge: remove `tech:operation/backup-and-recovery-requirements-proposal/propose-backup-requirements-draft` and its permission from `backup-and-recovery-requirements-proposal.yaml`, because ... |
| `tech-delivery-practices-tooling` | Answer | Option A: remove the operation `tech:operation/backup-and-recovery-requirements-proposal/propose-backup-requirements-draft` (and its permission, through `generate_tools.py`); the drafting is held by the existing ... |

**Status: Agreed**

**Candidate wording:** Option A, carried as a merge: remove `tech:operation/backup-and-recovery-requirements-proposal/propose-backup-requirements-draft` and its permission; `tech:operation/backup-and-recovery-practice/propose-backup-recovery-requirements` already does the drafting and takes over its inputs not yet there (backup and recovery patterns from `tech:subdomain/reference-architectures-patterns`; security and privacy policies from `tech:subdomain/technical-standards`; the approved requirements in force from `mgmt:subdomain/standards`, for a revision; the continuity-plan input stays open). `approve-backup-requirements-proposal` then reads the draft from `tech:subdomain/reliability-observability-practices` after Business Support's review. (`tech-architecture-standards`, `tech-delivery-practices-tooling`)

**Round 2:** `tech-architecture-standards`, `tech-delivery-practices-tooling`

#### tech2-034

**Question:** Code for the placeholders 'Code to be defined', 'code to add' or 'No code is defined' left in contracts (`cross-context-validation`, `cross-team-migration-method`, `practical-experimentation`, `sandbox-provisioning` (2 rows) and others; 16 lines in 10 Technical contracts)

**Owner:** `tech-experimentation-innovation`, `tech-ai-agent-engineering`, `tech-delivery-practices-tooling`, `tech-team-management`, `tech-talent-development`. **With:** `tech-ai-agent-engineering`, `tech-delivery-practices-tooling`, `tech-team-management`, `tech-talent-development`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-ai-agent-engineering` | Answer | For this domain's row only: in `ontologies/technical/knowledge-catalog/contracts/cross-context-validation.md`, the row "A result is to show agent tooling working beyond its origin..." uses a new code, `tech.not-ready.agent-tooling-not-used-beyond-origin`. ... |
| `tech-delivery-practices-tooling` | Stand aside | Leave to `tech-experimentation-innovation`, `tech-team-management`, `tech-talent-development`, `tech-architecture-standards` and `tech-ai-agent-engineering` for their own contracts. |
| `tech-experimentation-innovation` | Answer | For this domain's lines only (**Proposal** codes): `practical-experimentation`: reuse `tech.not-ready.researcher-has-not-agreed-to-host`. `cross-context-validation`: new `tech.not-ready.agent-tooling-not-used-beyond-origin`. `cross-team-migration-method`: new ... |
| `tech-talent-development` | Answer | For Talent Development's side only: in `technical/knowledge-catalog/contracts/practical-experimentation.md` (row "researcher has not agreed to host") reuse `tech.not-ready.researcher-has-not-agreed-to-host`, adding the contract to that code's "raised by" in ... |
| `tech-team-management` | Answer | For my contracts only: `team-work-planning` line 92 use `tech.not-ready.work-plan-not-agreed-by-team`, line 93 reuse `tech.not-ready.allocation-not-agreed`, line 94 use `tech.not-ready.responsibilities-not-reallocated`; `membership-change-handling` line 81 ... |

**Status: Agreed**

**Candidate wording:** Each agent answers for its own contract lines only, and the answers do not overlap or conflict. `practical-experimentation`: reuse `tech.not-ready.researcher-has-not-agreed-to-host` (`tech-experimentation-innovation`, `tech-talent-development`). `cross-context-validation`: new `tech.not-ready.agent-tooling-not-used-beyond-origin` (`tech-ai-agent-engineering`, `tech-experimentation-innovation`; **Proposal** wording of the first). `cross-team-migration-method`: new `tech.not-ready.migration-method-late-for-fixed-date` (`tech-experimentation-innovation`, **Proposal**). `sandbox-provisioning` row 1: new `tech.declined.person-sandbox-access-not-granted-here`; row 2: new `tech.not-ready.lab-access-not-granted` (`tech-experimentation-innovation`, **Proposal**). `tmlu-negotiation`: reuse `tech.not-ready.development-plan-not-agreed` and `tech.not-ready.member-has-no-mentor`, widened (`tech-talent-development`). `team-work-planning`, `membership-change-handling`, `tmlu-negotiation` line 80, `tmlu-record-keeping`, `conduct-and-conflict-of-interest-application`: the codes listed in `tech-team-management`'s answer (new codes `tech.declined.move-not-agreed-by-member` and `tech.not-ready.too-few-members-to-decide` are **Proposals**). The lines owned by `tech-architecture-standards` are covered by no one in round 1 (see "Assigned but not covered"). (`tech-ai-agent-engineering`, `tech-experimentation-innovation`, `tech-talent-development`, `tech-team-management`; `tech-delivery-practices-tooling` stands aside)

**Note:** Two agents propose a code for `tmlu-negotiation` line 80 (`tech-talent-development`, `tech-team-management`): both reuse `tech.not-ready.development-plan-not-agreed`.

**Agreement asked of an agent that did not answer this item:** `tech-architecture-standards`

**Round 2:** `tech-ai-agent-engineering`, `tech-architecture-standards`, `tech-delivery-practices-tooling`, `tech-experimentation-innovation`, `tech-talent-development`, `tech-team-management`

#### tech2-041

**Question:** Who runs the ontology check in a Technical Team trial or pattern on a sample application (result is marked 'ontology check missing')

**Owner:** `tech-experimentation-innovation`. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-experimentation-innovation` | Answer | Where a catalog exists, the ontology check in a Technical Team trial or pattern is run by `tech:capability/ontology-consistency-checking` and `tech:capability/ontology-coverage-measurement` (Knowledge Engineering), as at stage 4 of ... |

**Status: Agreed**

**Candidate wording:** Where a catalog exists, the ontology check in a Technical Team trial or pattern is run by `tech:capability/ontology-consistency-checking` and `tech:capability/ontology-coverage-measurement` (Knowledge Engineering), as at stage 4 of `tech:journey/migration-method-development`. `tech:capability/technology-transfer-experiments` and `tech:capability/portability-pattern-capture` only read the result and run no check of their own. Which role runs it is a role question (R, parked). Needs agreement from `tech-knowledge-engineering`. (`tech-experimentation-innovation`)

**Agreement asked of an agent that did not answer this item:** `tech-knowledge-engineering`

**Round 2:** `tech-experimentation-innovation`, `tech-knowledge-engineering`

#### tech2-042

**Question:** Which capability of Generalization & validation generalizes a pattern (open question 2 of `portability-pattern-capture`)

**Owner:** `tech-experimentation-innovation`. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-experimentation-innovation` | Answer | `tech:capability/innovation-generalization` generalizes a portability pattern out of one team's terms. The existing edge `tech:capability/portability-pattern-capture` `requires` `tech:capability/innovation-generalization` carries it, so no new edge is needed. ... |

**Status: Agreed**

**Candidate wording:** `tech:capability/innovation-generalization` generalizes a portability pattern out of one team's terms. The existing edge `tech:capability/portability-pattern-capture` `requires` `tech:capability/innovation-generalization` carries it, so no new edge is needed. Close open question 2 of `portability-pattern-capture` by naming it. (`tech-experimentation-innovation`)

**Round 2:** `tech-experimentation-innovation`

#### tech2-047

**Question:** Whether `product-ontology-guideline-drafting` stays related to Standards directly now that it `precedes` `standards-proposal-drafting`

**Owner:** `tech-knowledge-engineering`, `tech-architecture-standards`. **With:** `tech-architecture-standards`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | Option B: remove the edge `tech:capability/product-ontology-guideline-drafting` `relates_to` `mgmt:subdomain/standards` (role "approval of the guidelines as standards"); the route to Standards is the existing `product-ontology-guideline-drafting` `precedes` ... |
| `tech-knowledge-engineering` | Answer | Option B: remove the edge `tech:capability/product-ontology-guideline-drafting` `relates_to` `mgmt:subdomain/standards`; the route to Standards is the edge `product-ontology-guideline-drafting` `precedes` `tech:capability/standards-proposal-drafting`, which ... |

**Status: Agreed**

**Candidate wording:** Option B: remove the edge `tech:capability/product-ontology-guideline-drafting` `relates_to` `mgmt:subdomain/standards`; the route to Standards is the existing edge `product-ontology-guideline-drafting` `precedes` `tech:capability/standards-proposal-drafting`, which `relates_to` `mgmt:subdomain/standards`. The existing `precedes` `mgmt:capability/standards-publication-and-versioning` stays. (`tech-architecture-standards`, `tech-knowledge-engineering`)

**Round 2:** `tech-architecture-standards`, `tech-knowledge-engineering`

#### tech2-054

**Question:** Owner's agreement to the reworded specifications of `commitment-matching`, `responsibility-allocation` and `tmlu-negotiation` ('the role holder has decided the placement')

**Owner:** `tech-talent-development`, `tech-team-management`. **With:** `tech-team-management`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-talent-development` | Answer | A: Talent Development agrees to the wording "the role holder has decided a person's placement in the Technical Team" as it now stands in `commitment-matching.feature` (line 54), `responsibility-allocation.feature` (line 63) and `tmlu-negotiation.feature` ... |
| `tech-team-management` | Answer | Option A: `tech-team-management` agrees the wording "the role holder has decided the person's placement in the Technical Team" in `ontologies/technical/knowledge-catalog/specifications/commitment-matching.feature` (line 54), ... |

**Status: Agreed**

**Candidate wording:** Option A: the wording "the role holder has decided a person's placement in the Technical Team" stays as now in `commitment-matching.feature` (line 54), `responsibility-allocation.feature` (line 63) and `tmlu-negotiation.feature` (line 65); no further rewording. Basis: conflicts OUTCOME row 7. (`tech-talent-development`, `tech-team-management`)

**Round 2:** `tech-talent-development`, `tech-team-management`

#### tech2-055

**Question:** Typed edge between `advancement-criteria-definition` and `advancement-and-transfer-reporting`

**Owner:** `tech-talent-development`. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-talent-development` | Answer | Add one typed edge: `tech:capability/advancement-criteria-definition` `precedes` `tech:capability/advancement-and-transfer-reporting`, basis `open-register/FINAL-SET.md` (tech-063, tech-059). |

**Status: Agreed**

**Candidate wording:** Add one typed edge: `tech:capability/advancement-criteria-definition` `precedes` `tech:capability/advancement-and-transfer-reporting`, basis `open-register/FINAL-SET.md` (tech-063, tech-059). (`tech-talent-development`)

**Round 2:** `tech-talent-development`

#### tech2-064

**Question:** Does a branch ever need a stage the main route lacks, or a loop back?

**Owner:** `tech-knowledge-engineering`. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `tech-knowledge-engineering` | Answer | Option A: no; option B stands. A branch has no stages of its own and does not loop; option D is revisited only when a domain agent records a journey that needs one. |

**Status: Agreed**

**Candidate wording:** Option A: no; option B stands. A branch has no stages of its own and does not loop; option D is revisited only when a domain agent records a journey that needs one. (`tech-knowledge-engineering`)

**Round 2:** `tech-knowledge-engineering`

### One team: Durion Product Team (agents `pt-*`) (9)

#### pt2-002

**Question:** Edge `support-service-design` precedes the new `support-launch-readiness-confirmation`

**Owner:** pt-customer-experience. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-customer-experience` | Answer | Draw `pt:capability/support-service-design` `precedes` `pt:capability/support-launch-readiness-confirmation` in the Product Team graph (props.basis `pt:catalog/contract/support-launch-readiness-confirmation, Related capabilities; open-register-2 pt2-002`; ... |

**Status: Agreed**

**Candidate wording:** Draw `pt:capability/support-service-design` `precedes` `pt:capability/support-launch-readiness-confirmation` in the Product Team graph (props.basis `pt:catalog/contract/support-launch-readiness-confirmation, Related capabilities; open-register-2 pt2-002`; note "The design is agreed before readiness is confirmed; mere order: an unagreed design gives not ready, not a failed precondition"). (`pt-customer-experience`)

**Round 2:** `pt-customer-experience`

#### pt2-003

**Question:** Whether the Account executive keeps `relates_to` `product-launch-coordination` now that sales readiness has its own capability

**Owner:** pt-go-to-market. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-go-to-market` | Answer | Remove the edge `pt:role/account-executive` `relates_to` `pt:capability/product-launch-coordination` ("Sales readiness for the release"); the role's part in a launch is now `pt:role/account-executive` `owned_by` on `pt:capability/sales-readiness-confirmation`. |

**Status: Agreed**

**Candidate wording:** Remove the edge `pt:role/account-executive` `relates_to` `pt:capability/product-launch-coordination` ("Sales readiness for the release"); the role's part in a launch is now `pt:role/account-executive` `owned_by` on `pt:capability/sales-readiness-confirmation`. (`pt-go-to-market`)

**Round 2:** `pt-go-to-market`

#### pt2-017

**Question:** Context-map row for the DevOps capability sending delivery risk to Project management ("the existing row" was not found)

**Owner:** pt-management,  pt-product-development. **With:** `pt-product-development`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-management` | Answer | Draw a new row in the Product Team context map (table and diagram): DevOps to Project management, "Periodic delivery risk (from release deployment), an input to the team's risk report", source "Open register decision pt-029", mirroring the SRE row. |
| `pt-product-development` | Answer | Draw a new Product Team context-map row (table and `subdomain-connections.dot`): "DevOps → Project management: periodic delivery risk (from release planning and rollback), an input to the team's risk report; Open register decision pt-029". In ... |

**Status: Agreed**

**Candidate wording:** Draw a new Product Team context-map row (table and diagram), DevOps to Project management, for the periodic delivery risk, an input to the team's risk report, source open register pt-029. The agents word the parenthesis differently: `pt-management`: "(from release deployment)", mirroring the SRE row; `pt-product-development`: "(from release planning and rollback)", and changes "DevOps, through the existing row" in `pt:catalog/contract/team-risk-reporting` and its entry to name the capability and the new row. (`pt-management`, `pt-product-development`)

**Note:** Same decision; the capability named in the wording follows pt2-036, where the two agents differ.

**Round 2:** `pt-management`, `pt-product-development`

#### pt2-023

**Question:** Whether `pt-go-to-market` agrees to the row from Sales & customer contracts to Customer support (service levels promised, read); `promised-service-levels-to-customer-support-not-agreed` stays until then

**Owner:** pt-customer-experience,  pt-go-to-market. **With:** `pt-go-to-market`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-customer-experience` | Answer | A: keep the row Sales & customer contracts to Customer support (service levels promised to each customer, read from the contract register), retire `pt.undecided.promised-service-levels-to-customer-support-not-agreed` with no replacement, and remove the ... |
| `pt-go-to-market` | Answer | `pt-go-to-market` agrees to the row Sales & customer contracts to Customer support, "Service levels promised to each customer, read from the contract register" (Product Team context map, line 114), as drawn; no objection, so neither A nor B arises, and ... |

**Status: Agreed**

**Candidate wording:** Keep the row Sales & customer contracts to Customer support (service levels promised to each customer, read from the contract register; Product Team context map line 114). `pt-go-to-market` agrees, with no objection; retire `pt.undecided.promised-service-levels-to-customer-support-not-agreed` with no replacement, and remove the "agreement of pt-go-to-market not recorded" statements from `support-service-design` and `support-request-handling` (entries and contracts). (`pt-customer-experience`, `pt-go-to-market`)

**Round 2:** `pt-customer-experience`, `pt-go-to-market`

#### pt2-024

**Question:** The revised draft budget goes to consensus, against the 5 December 2026 decision that changing the budget first does not open the vacancy; and whether a later check may give "fits"

**Owner:** pt-finance,  pt-management. **With:** `pt-management`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-finance` | Answer | The two decisions agree on this reading: the revised draft budget under pt-123 / Finance 9 never opens the vacancy in the hiring journey that gave "does not fit". That journey ends (Management 2). A later check can give "fits" only in a new hiring journey ... |
| `pt-management` | Answer | Confirm the reading: FINAL-SET pt-123 says what follows once a result of "does not fit" stands, and the team's consensus on a revised draft budget never opens the vacancy for that hire. **Proposal** for common contract questions 9 to 11: a new check may give ... |

**Status: Differ**

**Options:**

- **A** (`pt-finance`): The two decisions agree on this reading: the revised draft budget under pt-123 / Finance 9 never opens the vacancy in the hiring journey that gave "does not fit". That journey ends (Management 2). A later check can give "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that new check. Contract open questions: Q9: "the existing budget" means the agreed budget in force when the check is made, including one later changed by consensus or a later period's budget. Q10: **Proposal**: `pt:capability/operating-budget-planning` records each result with its date and the agreed-budget version it was checked against. A "fits" result stands until the vacancy is opened or that budget changes, whichever comes first. The consensus to open the vacancy cites the result, and a missing citation is noticed there. Q11: write guarantee 6 as an invariant of the common hiring shape. (`pt-finance`)
- **B** (`pt-management`): Confirm the reading: FINAL-SET pt-123 says what follows once a result of "does not fit" stands, and the team's consensus on a revised draft budget never opens the vacancy for that hire. **Proposal** for common contract questions 9 to 11: a new check may give "fits" only against the agreed budget of a later period or a budget raised by extra funding granted through Product portfolio management, never against a budget the team changed by its own consensus to make that hire fit; the team's consensus to open the vacancy cites the "fits" result in `pt:capability/team-decision-record` (how long a "fits" result stands is `pt-finance`'s to say). (`pt-management`)

**Note:** Both confirm the reading that the revised draft budget never opens the vacancy for that hire. They differ on when a later check may give "fits": `pt-finance`: in a new hiring journey restarted from the need, against the agreed budget in force at the time of the new check; `pt-management`: only against the agreed budget of a later period or a budget raised by extra funding through Product portfolio management, never one the team changed by its own consensus to make that hire fit. Both label their answers to the common contract's questions 9 to 11 a **Proposal**.

**Round 2:** `pt-finance`, `pt-management`

#### pt2-032

**Question:** The detail of the SRE confirmation of a plan's service levels, and how it reaches Pricing & subscriptions

**Owner:** pt-go-to-market,  pt-product-development. **With:** `pt-product-development`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-go-to-market` | Answer | For Pricing & subscriptions' side only: the confirmation that `pt:capability/plan-and-subscription-design` requires records, per plan, each service level the plan promises, whether SRE confirms it can be met, whether it rests on measurements or only on the ... |
| `pt-product-development` | Answer | **Proposal:** a plan service level confirmation records the drafted plan it refers to. For each service level the plan offers, it records the level, whether it can be kept, and its basis: measured reliability with the period measured, or "the team's recorded ... |

**Status: Agreed**

**Candidate wording:** A plan service level confirmation records the drafted plan it refers to and, for each service level the plan offers: the level, whether SRE confirms it can be met, its basis (measured reliability with the period measured, or "the team's recorded target" where nothing is measured), approved or declined by the Site reliability engineer, and the date. It replaces contract open question 2 and the output row's "Kind of fact". It reaches Pricing & subscriptions as FINAL-SET pt-052 settled: the `requires` edge, no new row. (`pt-product-development`, **Proposal**; `pt-go-to-market` answers the Pricing & subscriptions side with the same fields)

**Round 2:** `pt-go-to-market`, `pt-product-development`

#### pt2-036

**Question:** Typed edge from `production-ai-agent-oversight` (SRE) or a DevOps capability to `pt:capability/team-risk-reporting` (none exists)

**Owner:** pt-management,  pt-product-development. **With:** `pt-product-development`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-management` | Answer | Add two edges: `pt:capability/release-deployment` `precedes` `pt:capability/team-risk-reporting` (periodic delivery risk) and `pt:capability/production-ai-agent-oversight` `precedes` `pt:capability/team-risk-reporting` (periodic AI-agent risk); `precedes`, ... |
| `pt-product-development` | Answer | Add two edges, each with `basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)"` and `note: "An input to the team's risk report."`. They are `pt:capability/production-ai-agent-oversight` `precedes` ... |

**Status: Differ**

**Options:**

- **A** (`pt-management`): Add two edges: `pt:capability/release-deployment` `precedes` `pt:capability/team-risk-reporting` (periodic delivery risk) and `pt:capability/production-ai-agent-oversight` `precedes` `pt:capability/team-risk-reporting` (periodic AI-agent risk); `precedes`, not `triggers`, because an event keeps its own route. (`pt-management`)
- **B** (`pt-product-development`): Add two edges, each with `basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)"` and `note: "An input to the team's risk report."`. They are `pt:capability/production-ai-agent-oversight` `precedes` `pt:capability/team-risk-reporting` and `pt:capability/release-planning-and-rollback` `precedes` `pt:capability/team-risk-reporting`. An event (AI-agent incident, customer data loss, emergency) keeps its own route, so it gets no edge. Needs agreement from `pt-management`. (`pt-product-development`)

**Note:** Both add two `precedes` edges with the same meaning for events (an event keeps its own route) and agree on `production-ai-agent-oversight`; they differ on the DevOps capability (`release-deployment` or `release-planning-and-rollback`).

**Agreement asked of an agent that did not answer this item:** `mgmt-risk-compliance`

**Round 2:** `mgmt-risk-compliance`, `pt-management`, `pt-product-development`

#### pt2-050

**Question:** The row carrying the imposed-change assessment to Product roadmap & improvement; and who writes the entry set of the new capability (the apply notes disagree)

**Owner:** pt-product-development,  pt-product-evolution. **With:** `pt-product-evolution`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-product-development` | Answer | **No new row.** The existing row "Product engineering → Product roadmap & improvement: Assessment of an imposed change" (PT survey, Product Evolution 3) carries it. The `imposed-change-assessment` contract (output row and open question 1) and its entry cite ... |
| `pt-product-evolution` | Already settled | The row is already there: `ontologies/product-team/domain-models/context-map.md` line 95, "Product engineering → Product roadmap & improvement: Assessment of an imposed change", drawn under survey decision Product Evolution 3. No new row is needed. Only work ... |

**Status: Agreed**

**Candidate wording:** No new row: the existing row "Product engineering -> Product roadmap & improvement: Assessment of an imposed change" (Product Team context map line 95, found; steward survey Product Evolution 3) carries it; add "open register pt-053" to its source column; close open question 1 of the `imposed-change-assessment` contract and entry. `pt-product-development` writes the entry set (the capability is `part_of` `pt:subdomain/product-engineering`); `pt-product-evolution` edits only what FINAL-SET pt-053 gives it (owner role, stage 2 use of `production-ai-agent-oversight`, `precedes` edge to `roadmap-prioritization`). (`pt-product-development`, `pt-product-evolution`)

**Note:** `pt-product-evolution` says Already settled, `pt-product-development` gives an Answer to the same effect.

**Round 2:** `pt-product-development`, `pt-product-evolution`

#### pt2-057

**Question:** Whether the code `catalog-entries-on-withdrawn-source` keeps its `undecided` name now that the route is decided

**Owner:** pt-product-ontology. **With:** none.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-product-ontology` | Answer | Option A: keep the id `pt.undecided.catalog-entries-on-withdrawn-source` unchanged; its error-table row (already reworded) says it points to the route of FINAL-SET pt-006 (note on provenance in Catalog version history, entries to ... |

**Status: Agreed**

**Candidate wording:** Option A: keep the id `pt.undecided.catalog-entries-on-withdrawn-source` unchanged; its error-table row (already reworded) says it points to the route of FINAL-SET pt-006 (note on provenance in Catalog version history, entries to `pt:capability/rule-correctness-review`). (`pt-product-ontology`)

**Round 2:** `pt-product-ontology`

### Cross-team: Management Team (agents `mgmt-*`) (18)

#### mgmt2-002

**Question:** Whether `mgmt:capability/calculated-allocation-confirmation` `requires` `mgmt:capability/team-and-consolidated-bookkeeping`

**Owner:** mgmt-finance-investor-relations. **With:** `bss-financial-advisory`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Option A. `mgmt:capability/calculated-allocation-confirmation` `requires` `mgmt:capability/team-and-consolidated-bookkeeping`. This is Financial Advisory's side only; the edge is Management's to draw. |
| `mgmt-finance-investor-relations` | Answer | Option A: draw `mgmt:capability/calculated-allocation-confirmation` `requires` `mgmt:capability/team-and-consolidated-bookkeeping` (basis FINAL-SET mgmt-077, bss-027). |

**Status: Agreed**

**Candidate wording:** Option A: draw `mgmt:capability/calculated-allocation-confirmation` `requires` `mgmt:capability/team-and-consolidated-bookkeeping` (basis FINAL-SET mgmt-077, bss-027). (`mgmt-finance-investor-relations`; `bss-financial-advisory` agrees, the edge being Management's to draw)

**Round 2:** `bss-financial-advisory`, `mgmt-finance-investor-relations`

#### mgmt2-003

**Question:** Reword of the stage 3 `gap` of `mgmt:journey/profit-participation-determination`

**Owner:** mgmt-finance-investor-relations. **With:** `bss-financial-advisory`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Option A. Stage 3 `gap` of `mgmt:journey/profit-participation-determination` becomes: "A team's dispute of a confirmed share goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (Financial Advisory 9); ... |
| `mgmt-finance-investor-relations` | Answer | Option A, with the role clause updated: the stage 3 `gap` of `mgmt:journey/profit-participation-determination` becomes "The shares are confirmed against the books in `mgmt:capability/calculated-allocation-confirmation` before Business Support issues them; a ... |

**Status: Differ**

**Options:**

- **A** (`bss-financial-advisory`): Option A. Stage 3 `gap` of `mgmt:journey/profit-participation-determination` becomes: "A team's dispute of a confirmed share goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (Financial Advisory 9); the role that confirms is a candidate." (`bss-financial-advisory`)
- **B** (`mgmt-finance-investor-relations`): Option A, with the role clause updated: the stage 3 `gap` of `mgmt:journey/profit-participation-determination` becomes "The shares are confirmed against the books in `mgmt:capability/calculated-allocation-confirmation` before Business Support issues them; a team's dispute of a confirmed share goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (Financial Advisory 9)." (`mgmt-finance-investor-relations`)

**Note:** Both choose the register's option A (adopt the proposed wording) but the resulting text differs (the confirming role is a candidate, or the confirmation capability is named).

**Round 2:** `bss-financial-advisory`, `mgmt-finance-investor-relations`

#### mgmt2-004

**Question:** What the confirmation tests against the books, `calculated-allocation-confirmation`

**Owner:** mgmt-finance-investor-relations. **With:** `bss-financial-advisory`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | **Proposal**, from Financial Advisory's side. The confirmation tests two things. First, that each team's period results used as input to the calculation agree with that team's closed per-team books for the period. Second, that the sum of the calculated shares ... |
| `mgmt-finance-investor-relations` | Answer | **Proposal:** `calculated-allocation-confirmation` tests three things and nothing else: (1) each team's results the calculation used equal that team's closed results for the period in `mgmt:capability/team-and-consolidated-bookkeeping`; (2) the sum of the ... |

**Status: Differ**

**Options:**

- **A** (`bss-financial-advisory`): **Proposal**, from Financial Advisory's side. The confirmation tests two things. First, that each team's period results used as input to the calculation agree with that team's closed per-team books for the period. Second, that the sum of the calculated shares agrees with the consolidated books for the same period. It does not re-apply the rules or re-check Business Support's review. Needs agreement from `mgmt-finance-investor-relations`. (`bss-financial-advisory`)
- **B** (`mgmt-finance-investor-relations`): **Proposal:** `calculated-allocation-confirmation` tests three things and nothing else: (1) each team's results the calculation used equal that team's closed results for the period in `mgmt:capability/team-and-consolidated-bookkeeping`; (2) the sum of the teams' shares equals the participation total the rules give on the closed consolidated results; (3) the rules version applied is the one in force for the period in `mgmt:capability/profit-participation-rule-setting`. It does not re-judge how the rules were applied to a team; that dispute keeps the Financial Advisory 9 route. (`mgmt-finance-investor-relations`)

**Note:** Both are labelled **Proposal**. Both test each team's period results against that team's closed books and both leave out the rules' application; they differ on the second test (the sum of the shares against the consolidated books, or against the participation total the rules give) and on the third (the rules version in force, only in B).

**Round 2:** `bss-financial-advisory`, `mgmt-finance-investor-relations`

#### mgmt2-005

**Question:** Whether a declined confirmation carries a reason

**Owner:** mgmt-finance-investor-relations. **With:** `bss-financial-advisory`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Option A. A decline carries a reason in words: which team's figure, or which total, does not agree with the books. `decline-calculated-allocation` records the reason and passes it to Business Support with the decline. |
| `mgmt-finance-investor-relations` | Answer | Option A: a decline carries a reason, stated as which of the tests of mgmt2-004 failed and the difference found, with no personal data; it is an input of `decline-calculated-allocation` and an output to `bss:subdomain/product-economics-profit-participation`. |

**Status: Agreed**

**Candidate wording:** Option A: a decline carries a reason, in words, saying which team's figure or which total does not agree with the books (`mgmt-finance-investor-relations`: stated as which of the tests of mgmt2-004 failed and the difference found, with no personal data). It is an input of `decline-calculated-allocation` and goes to Business Support (`bss:subdomain/product-economics-profit-participation`) with the decline. (`bss-financial-advisory`, `mgmt-finance-investor-relations`)

**Round 2:** `bss-financial-advisory`, `mgmt-finance-investor-relations`

#### mgmt2-006

**Question:** Whether a decline needs its own event id

**Owner:** mgmt-finance-investor-relations. **With:** `bss-financial-advisory`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Option A. `decline-calculated-allocation` emits its own event, `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined`, which carries the reason (mgmt2-005). `bss:operation/profit-participation-calculation/propose-profit-participation` ... |
| `mgmt-finance-investor-relations` | Answer | Option A: add `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined`, emitted by `mgmt:operation/calculated-allocation-confirmation/decline-calculated-allocation`, carrying the reason (mgmt2-005), on the cross-domain contract ... |

**Status: Agreed**

**Candidate wording:** Option A: add the event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined`, emitted by `decline-calculated-allocation`, carrying the reason (mgmt2-005); `calculated-allocation-confirmed` carries the confirmed outcome only. `bss:operation/profit-participation-calculation/propose-profit-participation` consumes the decline event to start the recalculation. `mgmt-finance-investor-relations` puts the event on the cross-domain contract `mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`. Needs the `context-map-cartographer` for the row wording. (`bss-financial-advisory`, `mgmt-finance-investor-relations`)

**Round 2:** `bss-financial-advisory`, `mgmt-finance-investor-relations`

#### mgmt2-007

**Question:** Which existing capability stage 2 of `yearly-pay-rate-adjustment` uses where the decision names only the Business Support subdomain

**Owner:** mgmt-human-resources. **With:** `bss-financial-advisory`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Stage 2 ("Costing of the adjustment against budgets and envelopes") of `mgmt:journey/yearly-pay-rate-adjustment` `uses` `bss:capability/budget-planning-advice` (`props.stage: 2`). The stage's existing gap stays. Needs agreement from `mgmt-human-resources`. |
| `mgmt-human-resources` | Answer | Stage 2 ("Costing of the adjustment against budgets and envelopes") of `mgmt:journey/yearly-pay-rate-adjustment` gets one `uses` edge to `bss:capability/budget-planning-advice` with `props.stage: 2`. The stage's `gap` ("How the adjustment reaches each team's ... |

**Status: Agreed**

**Candidate wording:** Stage 2 ("Costing of the adjustment against budgets and envelopes") of `mgmt:journey/yearly-pay-rate-adjustment` gets one `uses` edge to `bss:capability/budget-planning-advice` with `props.stage: 2`; the stage's existing `gap` stays. (`bss-financial-advisory`, `mgmt-human-resources`)

**Round 2:** `bss-financial-advisory`, `mgmt-human-resources`

#### mgmt2-010

**Question:** Whether `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision`

**Owner:** mgmt-strategy-governance. **With:** `pt-go-to-market`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | Option A: draw `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision`, props `basis: FINAL-SET pt-022`, `condition: "only for a price, credit or refund outside the team pricing limit"` (needs agreement from `pt-go-to-market`). |
| `pt-go-to-market` | Answer | A: draw `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision` (not `requires`: most prices never leave the team), for a price, credit or refund outside the team pricing limit only. |

**Status: Agreed**

**Candidate wording:** Option A: draw `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision` (not `requires`: most prices never leave the team), only for a price, credit or refund outside the team pricing limit; props `basis: FINAL-SET pt-022` and a `condition` to that effect. (`mgmt-strategy-governance`, `pt-go-to-market`)

**Round 2:** `mgmt-strategy-governance`, `pt-go-to-market`

#### mgmt2-014

**Question:** Termination stage 6 of the leaver journey: the row names only voluntary separation

**Owner:** mgmt-human-resources. **With:** `mgmt-shared-operations`, `bss-data-management-security`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | **B** (Records management side only). Stage 6 of `mgmt:journey/termination` covers termination too. It takes the same wording as `mgmt:journey/voluntary-separation` stage 6, "Removal of access, then recovery of devices", and states "hold re-checked when each ... |
| `mgmt-human-resources` | Answer | B. Rename stage 6 of `mgmt:journey/termination` to "Offboarding: removal of access, then recovery of devices", keep its roles, and give it the same `gap` as stage 6 of `mgmt:journey/voluntary-separation`: "The hold is re-checked when the disposal takes effect ... |
| `mgmt-shared-operations` | Answer | Option B: stage 6 of `mgmt:journey/termination` covers termination as well: rename it "Offboarding: removal of access, then recovery of devices" and give it the gap "The hold is re-checked when the disposal takes effect (open register mgmt-032)", as stage 6 ... |

**Status: Agreed**

**Candidate wording:** Option B: stage 6 of `mgmt:journey/termination` covers termination too: rename it "Offboarding: removal of access, then recovery of devices", keep its roles, and give it the same `gap` as stage 6 of `mgmt:journey/voluntary-separation`: "The hold is re-checked when the disposal takes effect (open register mgmt-032)." It hands to `mgmt:journey/workplace-leaver-recovery` with its hold-check stage. Basis: Conflict 25. (`mgmt-human-resources`, `mgmt-shared-operations`, `bss-data-management-security`)

**Round 2:** `bss-data-management-security`, `mgmt-human-resources`, `mgmt-shared-operations`

#### mgmt2-027

**Question:** Whether Corporate records keeping is a hold-notice holder

**Owner:** mgmt-strategy-governance. **With:** `bss-data-management-security`, `mgmt-human-resources`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | **A** (Records management side only). Put `mgmt:capability/corporate-records-keeping` (Governance) on the Management Team's list of hold-notice holders. Governance's confirmation is still needed. |
| `mgmt-human-resources` | Stand aside | Whether Corporate records keeping receives a hold notice is for Governance to confirm. |
| `mgmt-strategy-governance` | Answer | Option A: Governance confirms that Corporate records keeping is a hold-notice holder: `mgmt:subdomain/governance` is added to the Management Team's list of holders for the records kept by `mgmt:capability/corporate-records-keeping` (register of directors and ... |

**Status: Agreed**

**Candidate wording:** Option A: Governance confirms that Corporate records keeping is a hold-notice holder: `mgmt:capability/corporate-records-keeping` (`mgmt:subdomain/governance`) is added to the Management Team's list of holders for the records it keeps (register of directors and officers, board minutes and resolutions, shareholder register, official mail), and the context-map row from Records management & retention reaches Governance on that list. (`mgmt-strategy-governance`, `bss-data-management-security`; `mgmt-human-resources` stands aside and leaves it to Governance)

**Round 2:** `bss-data-management-security`, `mgmt-human-resources`, `mgmt-strategy-governance`

#### mgmt2-034

**Question:** How records are preserved in the outside investigation

**Owner:** mgmt-risk-compliance. **With:** `bss-data-management-security`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | **The legal hold route.** When the outside investigation starts, Compliance requests a hold from `bss:capability/legal-hold-handling`, and holders suspend disposal under it. **Proposal:** the outside investigator works from copies placed in a restricted ... |
| `mgmt-risk-compliance` | Answer | The legal hold route: Compliance requests a legal hold directly through `bss:capability/legal-hold-handling` at stage 3 of `mgmt:journey/suspected-financial-fraud` (already used there), before the investigator is instructed. Add the edge ... |

**Status: Agreed**

**Candidate wording:** The legal hold route: when the outside investigation starts, Compliance requests a legal hold directly through `bss:capability/legal-hold-handling` (stage 3 of `mgmt:journey/suspected-financial-fraud`, before the investigator is instructed). `mgmt-risk-compliance`: add the edge `mgmt:capability/controller-fraud-outside-investigation` `requires` `bss:capability/legal-hold-handling` and a contract precondition "a legal hold covering the records has been requested"; no preservation rule of its own. `bss-data-management-security` adds a **Proposal**: the investigator works from copies in a restricted repository (`bss:capability/restricted-repository-management`) with access through Identity & access management, and the implicated Financial controller keeps no ability to change or dispose of the held records while the hold lasts. (`mgmt-risk-compliance`, `bss-data-management-security`)

**Agreement asked of an agent that did not answer this item:** `mgmt-finance-investor-relations`, `mgmt-strategy-governance`

**Round 2:** `bss-data-management-security`, `mgmt-finance-investor-relations`, `mgmt-risk-compliance`, `mgmt-strategy-governance`

#### mgmt2-052

**Question:** Whether the edge `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` is drawn

**Owner:** mgmt-shared-operations. **With:** `tech-architecture-standards`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | Option A: draw `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` in the Technical graph, with `basis` "DSS Open point 4 and L4; mgmt:catalog/contract/vendor-sourcing-and-selection" and `note` "Order only: for ... |
| `tech-architecture-standards` | Answer | Option B: drop it. Do not draw `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection`; the order is already shown by the existing edges `mgmt:capability/supplier-risk-and-exit-planning` `requires` and ... |

**Status: Differ**

**Options:**

- **A** (`mgmt-shared-operations`): Option A: draw `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` in the Technical graph, with `basis` "DSS Open point 4 and L4; mgmt:catalog/contract/vendor-sourcing-and-selection" and `note` "Order only: for a vendor every product depends on, the Technical Team's recommendation comes before Procurement confirms the checks and contracts with the vendor." (`mgmt-shared-operations`)
- **B** (`tech-architecture-standards`): Option B: drop it. Do not draw `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection`; the order is already shown by the existing edges `mgmt:capability/supplier-risk-and-exit-planning` `requires` and `mgmt:capability/shared-vendor-contract-ownership` `requires` `tech:capability/shared-vendor-selection` (Management graph). (`tech-architecture-standards`)

**Round 2:** `mgmt-shared-operations`, `tech-architecture-standards`

#### mgmt2-053

**Question:** The three Standards decisions on the Technical Team's contract template, error scheme and graph types

**Owner:** mgmt-shared-operations. **With:** `tech-architecture-standards`, `tech-knowledge-engineering`, `mgmt-risk-compliance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Compliance's part: Compliance raises no condition on any of the three. I can live with the mgmt-098 recommendation: approve the contract template and the error scheme as Technical Team proposals, and approve the graph types on `tech-knowledge-engineering`'s ... |
| `mgmt-shared-operations` | Answer | Three decisions: (1) approve `ontologies/_templates/contract.md` as a standard, unchanged; (2) approve the error scheme (the per-team `contracts/errors.md` vocabulary and code form) as a standard, unchanged; (3) approve the node and edge types of ... |
| `tech-architecture-standards` | Stand aside | Approving, changing or declining the contract template, the error scheme and the graph types is Standards' decision (Management Team consensus with the CTO's agreement, after the Business Support and Compliance checks), per `FINAL-SET.md` mgmt-098. Left to ... |
| `tech-knowledge-engineering` | Stand aside | Left to `mgmt-shared-operations` and `mgmt-risk-compliance` (Management Team consensus with the CTO's agreement). |

**Status: Agreed**

**Candidate wording:** Three separate decisions, each by Management Team consensus with the CTO's agreement, after Data Management & Security's check against Business Support's security policies and Compliance's check against obligations (FINAL-SET mgmt-098): (1) approve `ontologies/_templates/contract.md` as a standard, unchanged; (2) approve the error scheme (the per-team `contracts/errors.md` vocabulary and code form) as a standard, unchanged; (3) approve the node and edge types of `ontologies/_schemas/README.md` and `knowledge-graph.schema.json` (11 node types, 11 edge types), excluding the `props` conventions (mode, abstract journeys and deviations, branches), which stay Technical Team proposals. (`mgmt-shared-operations`; `mgmt-risk-compliance` raises no condition and can live with it; `tech-architecture-standards` and `tech-knowledge-engineering` stand aside)

**Note:** Approving is a Management decision. The agents' answers are proposals toward that decision, not the decision.

**Round 2:** `mgmt-risk-compliance`, `mgmt-shared-operations`, `tech-architecture-standards`, `tech-knowledge-engineering`

#### mgmt2-056

**Question:** Who decides the corporate bonus rules

**Owner:** mgmt-strategy-governance. **With:** `pt-management`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-strategy-governance` | Already settled | Option A: Management Team consensus decides the corporate bonus rules, drafted in `mgmt:capability/corporate-bonus-rule-setting`; the board approves only where they are the profit rules the Management Team is paid under. |
| `pt-management` | Stand aside | Left to `mgmt-strategy-governance` and `mgmt-team-management` (A: Management Team consensus, or B: Governance alone). |

**Status: Already settled**

**Candidate wording:** Already settled, Option A: Management Team consensus decides the corporate bonus rules, drafted in `mgmt:capability/corporate-bonus-rule-setting`; the board approves only where they are the profit rules the Management Team is paid under. Cited: Strategy & Governance 1 (Management `decisions-steward-survey.md`, line 102; found). (`mgmt-strategy-governance`; `pt-management` stands aside and leaves it to `mgmt-strategy-governance` and `mgmt-team-management`)

**Agreement asked of an agent that did not answer this item:** `mgmt-team-management`

**Round 2:** `mgmt-strategy-governance`, `mgmt-team-management`, `pt-management`

#### mgmt2-058

**Question:** Whether a count of exceptions to the team pricing limit is recorded

**Owner:** mgmt-strategy-governance. **With:** `pt-go-to-market`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | Option B: no separate count is recorded; each above-limit price decision is already a recorded exception in `mgmt:capability/above-limit-price-decision`, and stage 1 of `mgmt:journey/delegated-limit-setting` ("Collection of evidence on current limits") reads ... |
| `pt-go-to-market` | Answer | B for the Product Team's side: Pricing & subscriptions records no count and owes no report of exceptions; each exception is already recorded once by `mgmt:capability/above-limit-price-decision`. Whether Governance itself reads a count from those records when ... |

**Status: Agreed**

**Candidate wording:** Option B: no separate count of exceptions to the team pricing limit is recorded; each above-limit price decision is already a recorded exception in `mgmt:capability/above-limit-price-decision`, and stage 1 of `mgmt:journey/delegated-limit-setting` reads the number of exceptions from those records as evidence that a limit may no longer fit (**Proposal** of `mgmt-strategy-governance`). Pricing & subscriptions records no count and owes no report (`pt-go-to-market`).

**Round 2:** `mgmt-strategy-governance`, `pt-go-to-market`

#### mgmt2-059

**Question:** Whether a member's own TMLU is a personal stake (part (c) of `pt-099`, stays a Proposal)

**Owner:** mgmt-strategy-governance. **With:** `pt-management`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-strategy-governance` | Not a team question | P (policy content) |
| `pt-management` | Answer | Confirm part (c) of pt-099: a member's own TMLU is not a stake to stand aside from, because the member takes part as a party to it; no member is barred from a TMLU they are party to, and `pt:capability/conflict-of-interest-handling` (entry, contract guarantee ... |

**Status: Differ**

**Options:**

- **A** (`mgmt-strategy-governance`): Not a team question: P (policy content). Whether a member's own TMLU is a stake is the content of Governance's conflict-of-interest rule; the new kind would be P and the item is not answered. (`mgmt-strategy-governance`)
- **B** (`pt-management`): Confirm part (c) of pt-099: a member's own TMLU is not a stake to stand aside from, because the member takes part as a party to it; no member is barred from a TMLU they are party to, and `pt:capability/conflict-of-interest-handling` (entry, contract guarantee 8, specification) drops the words "stays a Proposal". (`pt-management`)

**Note:** The proposed new kind from `mgmt-strategy-governance` is P. `pt-management` answers it as a team design choice (part (c) of pt-099).

**Round 2:** `mgmt-strategy-governance`, `pt-management`

#### mgmt2-064

**Question:** Whether an AI agent may read a Management TMLU record

**Owner:** mgmt-team-management. **With:** `bss-data-management-security`, `bss-coaching-advice`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | Option B, for the TMLU facilitation side: an AI agent may read only the facts of a Management TMLU record (that a TMLU exists, its status and dates, and commitment facts such as capacity and availability), never its content, and only with a person ... |
| `bss-data-management-security` | Answer | **B, facts only.** An AI agent may read only the commitment facts (capacity, availability) held with a Management TMLU record in `mgmt:capability/member-tmlu-record-keeping`, never its content. Any approved AI step (`mode_secondary: ai-led-human-approved`, ... |
| `mgmt-team-management` | Answer | B, facts only: an AI agent may read the facts of a Management TMLU record (that a TMLU is agreed, its dates, whether it is closed, its retention status and any legal hold), only to prepare a disposal list a person approves (`dispose-member-tmlu-record`) or a ... |

**Status: Agreed**

**Candidate wording:** B, facts only: an AI agent may read only the facts of a Management TMLU record in `mgmt:capability/member-tmlu-record-keeping`, never its content, and only with a person accountable (guarantee 8 of `mgmt:catalog/contract/member-tmlu-record-keeping`). The facts: `bss-coaching-advice`: that a TMLU exists, its status and dates, and commitment facts (capacity and availability); `bss-data-management-security`: the commitment facts (capacity, availability), under an access grant limited to them; `mgmt-team-management`: that a TMLU is agreed, its dates, whether closed, its retention status and any legal hold, only to prepare a disposal list a person approves or a commitment match; other operations stay `ai_agent: none`. Mirrors Business Support DSS Team Management 8. (`bss-coaching-advice`, `bss-data-management-security`, `mgmt-team-management`)

**Round 2:** `bss-coaching-advice`, `bss-data-management-security`, `mgmt-team-management`

#### mgmt2-065

**Question:** How the original of a Management TMLU record passes to Governance

**Owner:** mgmt-team-management. **With:** `mgmt-strategy-governance`, `bss-coaching-advice`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-coaching-advice` | Stand aside | Left to `mgmt-team-management` and `mgmt-strategy-governance`. |
| `mgmt-strategy-governance` | Answer | When Employment & separation tells Governance that a case that may lead to termination is open for a Management Team member, `mgmt:capability/tmlu-procedure-stewardship` asks `mgmt:capability/member-tmlu-record-keeping` for the original, which passes in one ... |
| `mgmt-team-management` | Answer | The same route as the other teams: custody of the original passes to Governance only when a termination case opens, at stage 2 ("Transfer of the original from the team") of `mgmt:journey/termination-tmlu-custody`; that stage `uses` ... |

**Status: Differ**

**Options:**

- **A** (`mgmt-strategy-governance`): When Employment & separation tells Governance that a case that may lead to termination is open for a Management Team member, `mgmt:capability/tmlu-procedure-stewardship` asks `mgmt:capability/member-tmlu-record-keeping` for the original, which passes in one hand-over on a new row "Responsibilities & TMLUs -> Governance: the original Management TMLU record for an open termination case; receipt back"; the team keeps only the fact that Governance holds the original. **Proposal.** (`mgmt-strategy-governance`)
- **B** (`mgmt-team-management`): The same route as the other teams: custody of the original passes to Governance only when a termination case opens, at stage 2 ("Transfer of the original from the team") of `mgmt:journey/termination-tmlu-custody`; that stage `uses` `mgmt:capability/member-tmlu-record-keeping` alongside the other teams' record keeping, the team keeps a copy and records only the fact of the hand-over, and `mgmt:role/management-responsibilities-steward` is added to the stage's roles. (`mgmt-team-management`)

**Note:** `bss-coaching-advice` stands aside. `mgmt-strategy-governance` answers for the Management Team's own records only and says the route for other teams is not decided here; `mgmt-team-management` takes the other teams' route (Technical Team Management 10). `mgmt-team-management` also notes a Governance member's own case (Team Management 8 and 9 send complaints about someone in Governance to Employment & separation).

**Round 2:** `bss-coaching-advice`, `mgmt-strategy-governance`, `mgmt-team-management`

#### mgmt2-098

**Question:** Whether the `variants` and `replaces` property names for journey branches are acceptable or go to the guidelines as Proposed rules

**Owner:** mgmt-shared-operations. **With:** `tech-knowledge-engineering`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | Option A: `branches`, `variants`, `replaces` and `adds` are acceptable as named; they stay a Technical Team proposal in `ontologies/_schemas/README.md`, adopted for this repository (CONFIRMATIONS), and are not put into the product-ontology guidelines as ... |
| `tech-knowledge-engineering` | Answer | Option A: `branches`, `variants`, `replaces`, `adds` and `omits` stay as they are, as a Technical Team proposal in `ontologies/_schemas/README.md` ("Branches"); no rule goes into guide 9 now, and the names go to Standards only as part of the graph-types ... |

**Status: Agreed**

**Candidate wording:** Option A: `branches`, `variants`, `replaces` and `adds` (and `omits`, as `tech-knowledge-engineering` names it) are acceptable as named; they stay a Technical Team proposal in `ontologies/_schemas/README.md` (Branches), adopted for this repository (CONFIRMATIONS); no rule goes into the product-ontology guidelines (guide 9) now; the names reach Standards only with the other `props` conventions or the graph-types decision (mgmt2-053). (`mgmt-shared-operations`, `tech-knowledge-engineering`)

**Round 2:** `mgmt-shared-operations`, `tech-knowledge-engineering`

### Cross-team: Business Support Team (agents `bss-*`) (12)

#### bss2-011

**Question:** Approval before effect for approved kinds of change in `bss:capability/data-catalog-maintenance`: how to show it in the tool design

**Owner:** `bss-data-management-security`. **With:** `mgmt-shared-operations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | **A.** Give `bss:capability/data-catalog-maintenance` `mode_secondary: [deterministic, ai-led-human-approved]` (primary stays `ai-autonomous`). Add an approve operation `bss:operation/data-catalog-maintenance/approve-catalog-change`, held by the Data steward ... |
| `mgmt-shared-operations` | Answer | Option A: add `ai-led-human-approved` as a secondary mode of `bss:capability/data-catalog-maintenance` (primary stays `ai-autonomous`, secondary `deterministic` kept) and give its tool design one approve operation before effect, used only for the approved ... |

**Status: Agreed**

**Candidate wording:** Option A: give `bss:capability/data-catalog-maintenance` `mode_secondary` including `ai-led-human-approved` (primary stays `ai-autonomous`; `deterministic` kept) and one approve operation before effect, `bss:operation/data-catalog-maintenance/approve-catalog-change` (held by the Data steward role), used only for the approved kinds of change: settling a disagreement between two records, or changing an asset's owner, classification or meaning. Routine additions and refreshes stay unattended, with sampling or review afterwards. Same pattern as mgmt-082 (b). (`bss-data-management-security`, `mgmt-shared-operations`)

**Round 2:** `bss-data-management-security`, `mgmt-shared-operations`

#### bss2-014

**Question:** Whether the restricted research store (`bss-061`: Knowledge acquisition & practitioner research) is the Product Team's product research repository held by Product design & UX (conflict 24)

**Owner:** `bss-data-management-security`, `pt-product-ontology`. **With:** `pt-product-ontology`, `pt-product-development`, `tech-talent-development`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | **B.** Two restricted stores, each with one named holder under the retention schedule. (1) The practitioner-research store is held in `pt:subdomain/knowledge-acquisition-practitioner-research` (FINAL-SET bss-061, Product Team part). (2) The product research ... |
| `pt-product-development` | Answer | **B: two stores, each with a named holder under the retention schedule.** The *product research repository* holds usability and research session material and is held by Product design & UX (`pt:subdomain/product-design-ux`). The *restricted research store* ... |
| `pt-product-ontology` | Answer | Option B: two stores. The restricted research store for practitioner research personal data sits in Knowledge acquisition & practitioner research (`pt:capability/research-privacy-safeguards`); the product research repository for usability session material ... |
| `tech-talent-development` | Stand aside | Left to `bss-data-management-security`, `pt-product-ontology` and `pt-product-development`. |

**Status: Agreed**

**Candidate wording:** B: two restricted stores, each with one named holder under the retention schedule. The restricted research store (practitioner-research personal data) is held in `pt:subdomain/knowledge-acquisition-practitioner-research` (FINAL-SET bss-061); the product research repository (usability and research session material) is held by Product design & UX, `pt:subdomain/product-design-ux` (Conflict 24). `pt:capability/research-privacy-safeguards` names each store once with its holder. `pt-product-development` adds: drop the sentence "Whether the team's restricted store ... is this repository stays open" from the glossary term "Product research repository" and close contract open question 7 of `research-privacy-safeguards`. (`bss-data-management-security`, `pt-product-development`, `pt-product-ontology`; `tech-talent-development` stands aside)

**Note:** Conflict 24 exists in the Product Team and Business Support `decisions-steward-survey.md` (found).

**Round 2:** `bss-data-management-security`, `pt-product-development`, `pt-product-ontology`, `tech-talent-development`

#### bss2-018

**Question:** Stage in `profit-participation-calculation` that uses `mgmt:capability/calculated-allocation-confirmation`, and the typed edge between them

**Owner:** `bss-financial-advisory`, `mgmt-finance-investor-relations`. **With:** `mgmt-finance-investor-relations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Option A. Stage 4 of `bss:journey/profit-participation-calculation` ("Return of the calculated allocations to the Management Team") `uses` `mgmt:capability/calculated-allocation-confirmation` (`props.stage: 4`), and that stage's `gap` is removed. The typed ... |
| `mgmt-finance-investor-relations` | Answer | Stage 4 ("Return of the calculated allocations to the Management Team") of `bss:journey/profit-participation-calculation` `uses` `mgmt:capability/calculated-allocation-confirmation`; option A: draw `bss:capability/profit-participation-calculation` `requires` ... |

**Status: Differ**

**Options:**

- **A** (`bss-financial-advisory`): Option A. Stage 4 of `bss:journey/profit-participation-calculation` ("Return of the calculated allocations to the Management Team") `uses` `mgmt:capability/calculated-allocation-confirmation` (`props.stage: 4`), and that stage's `gap` is removed. The typed edge is `bss:capability/profit-participation-calculation` `requires` `mgmt:capability/calculated-allocation-confirmation` (note: "issue runs only after Accounting & financial reporting has confirmed the returned allocation against the books"). The reverse direction stays the `relates_to` that Management's contract proposes, so the graph has no `requires` cycle. (`bss-financial-advisory`)
- **B** (`mgmt-finance-investor-relations`): Stage 4 ("Return of the calculated allocations to the Management Team") of `bss:journey/profit-participation-calculation` `uses` `mgmt:capability/calculated-allocation-confirmation`; option A: draw `bss:capability/profit-participation-calculation` `requires` `mgmt:capability/calculated-allocation-confirmation` (issue needs the confirmation's result), replacing the `relates_to` from `mgmt:capability/calculated-allocation-confirmation` to `bss:capability/profit-participation-calculation` in the Management graph. Needs agreement from `bss-financial-advisory`. (`mgmt-finance-investor-relations`)

**Note:** Both put the use at stage 4 and draw `bss:capability/profit-participation-calculation` `requires` `mgmt:capability/calculated-allocation-confirmation`. They differ on the reverse edge: `bss-financial-advisory` keeps the `relates_to` from Management's contract so there is no `requires` cycle; `mgmt-finance-investor-relations` replaces it.

**Round 2:** `bss-financial-advisory`, `mgmt-finance-investor-relations`

#### bss2-020

**Question:** Event id consumed by `issue-profit-participation` (the agent's proposal)

**Owner:** `bss-financial-advisory`, `mgmt-finance-investor-relations`. **With:** `mgmt-finance-investor-relations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Option A. Keep `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed` as the event `bss:operation/profit-participation-calculation/issue-profit-participation` consumes. |
| `mgmt-finance-investor-relations` | Answer | Option A: keep `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed` as the event `bss:operation/profit-participation-calculation/issue-profit-participation` consumes; it carries the confirmed outcome only (a decline travels on its ... |

**Status: Agreed**

**Candidate wording:** Option A: keep `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed` as the event `bss:operation/profit-participation-calculation/issue-profit-participation` consumes; it carries the confirmed outcome only (a decline travels on its own event, mgmt2-006). (`bss-financial-advisory`, `mgmt-finance-investor-relations`)

**Round 2:** `bss-financial-advisory`, `mgmt-finance-investor-relations`

#### bss2-021

**Question:** Whether issued profit participation itself reaches Team budget & P&L

**Owner:** `bss-financial-advisory`, `pt-finance`. **With:** `pt-finance`, `mgmt-finance-investor-relations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Option A. The issued profit participation itself, not only the explanation, lands in `pt:subdomain/team-budget-pl`, where Profit participation allocation reads it. The edge `bss:capability/profit-participation-calculation` `relates_to` ... |
| `mgmt-finance-investor-relations` | Stand aside | Left to `bss-financial-advisory` (sending side) and `pt-finance` (receiving side). |
| `pt-finance` | Answer | Option A, for the Product Team side. The issued profit participation lands in `pt:subdomain/team-budget-pl` as part of the one message "team P&L explained, profit participation". Profit participation allocation reads it there. Reword Product Team context-map ... |

**Status: Agreed**

**Candidate wording:** Option A: the issued profit participation itself, not only the explanation, lands in `pt:subdomain/team-budget-pl`, where Profit participation allocation reads it (Pricing & subscriptions too, per `pt-finance`). The edge `bss:capability/profit-participation-calculation` `relates_to` `pt:subdomain/team-budget-pl` stays. The context-map row "team P&L explained" is reworded in both teams' maps (Product Team row 272) to include the issued profit participation. (`bss-financial-advisory`, `pt-finance`; `mgmt-finance-investor-relations` stands aside)

**Round 2:** `bss-financial-advisory`, `mgmt-finance-investor-relations`, `pt-finance`

#### bss2-023

**Question:** What funding-and-phasing options does when no alternative fits

**Owner:** `bss-financial-advisory`, `pt-finance`. **With:** `pt-finance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Option A. When no funding, phasing or lower-cost alternative makes the plan fit, `bss:capability/funding-and-phasing-options` still hands over advice. That advice says no option fits, gives the remaining shortfall and names what is missing (inputs, funding or ... |
| `pt-finance` | Answer | Option A. When no alternative fits, `bss:capability/funding-and-phasing-options` states that no option fits and names what is missing (the shortfall, or the inputs it lacked). It names the separate funding request to Product portfolio management as the route ... |

**Status: Agreed**

**Candidate wording:** Option A: when no funding, phasing or lower-cost alternative makes the plan fit, `bss:capability/funding-and-phasing-options` still hands over advice; it states that no option fits and names what is missing (the remaining shortfall, or the inputs, funding or scope it lacked). It is never a refusal. The team decides by its own consensus what to do next. `pt-finance` adds that the advice names the separate funding request to Product portfolio management as the route for more funding; `bss-financial-advisory` does not say this. (`bss-financial-advisory`, `pt-finance`)

**Note:** Compatible, with one addition from `pt-finance` that `bss-financial-advisory` has not seen.

**Round 2:** `bss-financial-advisory`, `pt-finance`

#### bss2-026

**Question:** What follows if the person on the list does not sign a contract within the limit

**Owner:** `bss-legal`, `mgmt-strategy-governance`. **With:** `mgmt-strategy-governance`, `pt-go-to-market`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-legal` | Answer | **Proposal:** A, with C when the signer declines on the merits. If the person on Governance's list does not sign because they are unavailable, `bss:capability/delegated-contract-signing` passes the contract to another person on the list (A); if a person on ... |
| `mgmt-strategy-governance` | Answer | Option A, with one limit: if the listed signatory cannot sign (absent or unavailable), the request passes to another holder of the Contract support signing role named in `mgmt:capability/signing-authority-register`; it never goes to Governance on that ground ... |
| `pt-go-to-market` | Answer | For Sales & customer contracts' side: where the listed signer cannot sign in time, the contract passes to another Contract support role on Governance's list (A); where the listed signer declines to sign, it returns to Sales & customer contracts with the ... |

**Status: Agreed**

**Candidate wording:** A, with C when the signer declines on the merits: if the person on Governance's list cannot sign (unavailable), `bss:capability/delegated-contract-signing` passes the contract to another holder of the Contract support signing role on the list; if a listed signer declines on the merits, or no listed holder can sign, the contract returns to the requesting team with the reason (`bss-legal`: new code `bss.declined.within-limit-signature-declined`; the team may revise and ask again). It never goes to Governance as above the limit (not B). Basis: Conflict 10. (`bss-legal`, `mgmt-strategy-governance`, `pt-go-to-market`; labelled **Proposal** by `bss-legal` and `mgmt-strategy-governance`)

**Round 2:** `bss-legal`, `mgmt-strategy-governance`, `pt-go-to-market`

#### bss2-027

**Question:** Where the signature record of a within-limit signing is kept

**Owner:** `bss-legal`. **With:** `mgmt-strategy-governance`, `pt-go-to-market`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-legal` | Answer | **Proposal:** A. The record of the signing (that the contract was signed within the limit, and when) is kept in `bss:subdomain/contract-support` by `bss:capability/delegated-contract-signing`; the signed contract itself goes to the team (for a customer ... |
| `mgmt-strategy-governance` | Answer | Option A: the signature record (who signed, when, under which entry of `mgmt:capability/signing-authority-register` and which limit) is kept by Contract support in `bss:capability/delegated-contract-signing`; not B, because ... |
| `pt-go-to-market` | Answer | A: the signature record of a within-limit signing (who signed, under which listing, when) is kept by `bss:capability/delegated-contract-signing` in `bss:subdomain/contract-support`; Sales & customer contracts keeps only the signed contract and the fact that ... |

**Status: Agreed**

**Candidate wording:** A: the record of a within-limit signing (who signed, when, under which entry of `mgmt:capability/signing-authority-register` and which limit) is kept by Contract support in `bss:capability/delegated-contract-signing` (`bss:subdomain/contract-support`); the signed contract itself goes to the team (for a customer contract, Sales & customer contracts' register, which keeps the contract and the fact that it was signed and under which authority). How long the record is kept is set by Records management & retention. Not B: `mgmt:capability/corporate-records-keeping` holds the corporation's own records. (`bss-legal`, `mgmt-strategy-governance`, `pt-go-to-market`; labelled **Proposal** by the first two)

**Round 2:** `bss-legal`, `mgmt-strategy-governance`, `pt-go-to-market`

#### bss2-040

**Question:** What a training gap is (definition used in people-practice materials feedback)

**Owner:** `bss-people-enablement`. **With:** `tech-talent-development`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-people-enablement` | Answer | New option D (**Proposal**). Glossary wording for "training gap" in the Business Support glossary: "A need for people-practice training, shown by feedback from teams or screeners on the materials, that the current in-house people-practice materials do not ... |
| `tech-talent-development` | Answer | B, for the Technical Team's side: a training gap is "a difference a team reports between what its members need to learn and what the people-practice materials or training offered cover"; the Technical Team's report of it comes from ... |

**Status: Differ**

**Options:**

- **A** (`bss-people-enablement`): New option D (**Proposal**). Glossary wording for "training gap" in the Business Support glossary: "A need for people-practice training, shown by feedback from teams or screeners on the materials, that the current in-house people-practice materials do not cover; it is stated by the people-practice trainer and names no member." Once this wording is in the glossary, `bss.undecided.training-gap-not-defined` is retired from `bss:catalog/contract/people-practice-materials-feedback`. Not A or C, because a member's assessed need is assessment content. (`bss-people-enablement`)
- **B** (`tech-talent-development`): B, for the Technical Team's side: a training gap is "a difference a team reports between what its members need to learn and what the people-practice materials or training offered cover"; the Technical Team's report of it comes from `tech:capability/learning-effectiveness-review` and never names a member or carries an assessment. The glossary wording is `bss-people-enablement`'s (needs agreement from `bss-people-enablement`). (`tech-talent-development`)

**Note:** Both reject a definition built on a member's assessed need. `tech-talent-development` leaves the glossary wording to `bss-people-enablement`.

**Round 2:** `bss-people-enablement`, `tech-talent-development`

#### bss2-042

**Question:** Whether a cross-domain contract for member feedback is written, and between which subdomains

**Owner:** `bss-people-enablement`, `tech-talent-development`. **With:** `tech-talent-development`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-people-enablement` | Answer | B: no cross-domain contract and no context-map row from `tech:capability/learning-effectiveness-review` to `bss:capability/people-practice-materials-feedback`. Members' feedback stays in the Technical Team. A team's feedback on the materials, the Technical ... |
| `tech-talent-development` | Answer | A, narrowed: one cross-domain contract and one context-map row (both teams' maps) from `tech:subdomain/mentoring-skill-growth` (`tech:capability/learning-effectiveness-review`) to `bss:subdomain/people-practice-training-materials` ... |

**Status: Differ**

**Options:**

- **A** (`bss-people-enablement`): B: no cross-domain contract and no context-map row from `tech:capability/learning-effectiveness-review` to `bss:capability/people-practice-materials-feedback`. Members' feedback stays in the Technical Team. A team's feedback on the materials, the Technical Team's included, comes in on the existing two-way row "people-practice training". To carry it, widen `bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training` with a "team feedback on the materials" input (closing open question 2 of the feedback contract). (`bss-people-enablement`)
- **B** (`tech-talent-development`): A, narrowed: one cross-domain contract and one context-map row (both teams' maps) from `tech:subdomain/mentoring-skill-growth` (`tech:capability/learning-effectiveness-review`) to `bss:subdomain/people-practice-training-materials` (`bss:capability/people-practice-materials-feedback`), carrying only feedback on Business Support's people-practice materials and training, aggregated with no member names and no assessment, development-plan or coaching content; feedback on a member's own development stays in the Technical Team. Pattern customer-supplier, the Technical Team as customer (cartographer to confirm; needs agreement from `bss-people-enablement`). (`tech-talent-development`)

**Note:** Letters here are the agents' own: `bss-people-enablement` chooses the register's B (no contract), `tech-talent-development` the register's A narrowed (one contract and one row).

**Round 2:** `bss-people-enablement`, `tech-talent-development`

#### bss2-052

**Question:** Whether the approval before a deadline warning is kept (it could delay the warning) or the warning becomes a deterministic part

**Owner:** `bss-procurement-advisory`. **With:** `mgmt-shared-operations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-procurement-advisory` | Answer | **B.** On node `bss:capability/renewal-and-exit-advice` add `props.mode_secondary: [deterministic]` (primary mode stays `ai-led-human-approved`). In `tools/operations/renewal-and-exit-advice.yaml`, operation ... |
| `mgmt-shared-operations` | Answer | Option B: `issue-advice-not-ready-warning` in `bss/tools/operations/renewal-and-exit-advice.yaml` names the `deterministic` secondary mode, has no approval block, and is reviewed after effect; the advice operations keep their approval. |

**Status: Agreed**

**Candidate wording:** B: `bss:capability/renewal-and-exit-advice` gets `props.mode_secondary: [deterministic]` (primary stays `ai-led-human-approved`); the operation `issue-advice-not-ready-warning` in `tools/operations/renewal-and-exit-advice.yaml` is `deterministic`, keeps `ai_agent: unattended`, has no approval before effect (`required: false`, `moment: after_effect`; the Vendor relationship advisor reviews after it is sent) and its `open_note` loses the sentence on the approval. The approval before release of the advice itself is unchanged. (`bss-procurement-advisory`, `mgmt-shared-operations`)

**Round 2:** `bss-procurement-advisory`, `mgmt-shared-operations`

#### bss2-056

**Question:** Which Technical subdomain is the party to the "service catalog" row

**Owner:** `bss-service-management`, `tech-experimentation-innovation`. **With:** `tech-experimentation-innovation`, `tech-architecture-standards`, `mgmt-shared-operations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-service-management` | Answer | The Technical party to the "service catalog" row (Business Support context map, Technical Team table, first row) is `tech:subdomain/packaging-dissemination`, through `tech:capability/technical-service-offering` as the single contact point; Business Support's ... |
| `mgmt-shared-operations` | Answer | The "service catalog" row joins `bss:subdomain/service-catalog-service-levels` and `tech:subdomain/packaging-dissemination` (through `tech:capability/technical-service-offering`), the same single Technical contact point as the service-agreements row; the ... |
| `tech-architecture-standards` | Already settled | `FINAL-SET.md` mgmt-076 and tech-081 (Board choice, Option B): the Technical party to the "service catalog" (service-agreements) row is `tech:subdomain/packaging-dissemination` through `tech:capability/technical-service-offering`, with one cross-domain ... |
| `tech-experimentation-innovation` | Already settled | `FINAL-SET.md` tech-081 and mgmt-076 (Board choice, option B): the Technical party is `tech:subdomain/packaging-dissemination` through `tech:capability/technical-service-offering`, a single contact point; the agreement names the subdomain that provides each ... |

**Status: Agreed**

**Candidate wording:** The Technical party to the "service catalog" row (Business Support context map, Technical Team table, first row) is `tech:subdomain/packaging-dissemination`, through `tech:capability/technical-service-offering` as the single contact point; Business Support's side is `bss:subdomain/service-catalog-service-levels`. Name both in the row, matching the Technical map's "Packaging & dissemination / service catalog / Two-way" row. The Management row from Shared services management stays as the route by which agreed services are listed. (`bss-service-management`, `mgmt-shared-operations`; `tech-architecture-standards` and `tech-experimentation-innovation` say Already settled)

**Note:** Two agents say Already settled by FINAL-SET mgmt-076 and tech-081 (Board choice, Option B; both rows found, lines 57 and 176) and two answer the same; no one differs.

**Round 2:** `bss-service-management`, `mgmt-shared-operations`, `tech-architecture-standards`, `tech-experimentation-innovation`

### Cross-team: Technical Team (agents `tech-*`) (10)

#### tech2-012

**Question:** `tech.undecided.interest-identified-not-declared`, still named by `conduct-and-conflict-of-interest-application`: keep it or replace it

**Owner:** `tech-team-management`. **With:** `mgmt-strategy-governance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | Neither keep nor replace: retire `tech.undecided.interest-identified-not-declared` under the `mgmt-099` rule with no replacement code; TM 10 settles the subject (anyone may raise a stake, the member declares it and stands aside, and it is judged and recorded ... |
| `tech-team-management` | Answer | Option B, with no replacement code: retire `tech.undecided.interest-identified-not-declared` in `ontologies/technical/knowledge-catalog/contracts/errors.md` (row kept, marked retired, citing Management `decisions-steward-survey.md` Team Management 10), and ... |

**Status: Agreed**

**Candidate wording:** Retire `tech.undecided.interest-identified-not-declared` with no replacement code (row kept in `contracts/errors.md`, marked retired, citing Management `decisions-steward-survey.md` Team Management 10); reword the row in `conduct-and-conflict-of-interest-application.md` (line 77) to say no code: no refusal arises; anyone may raise the interest, the member declares it and stands aside (guarantee 8). A disputed stake goes to Governance's intake (Team Management 9, amended). (`mgmt-strategy-governance`, `tech-team-management`)

**Round 2:** `mgmt-strategy-governance`, `tech-team-management`

#### tech2-017

**Question:** Whether `tmlu-review` and `tmlu-negotiation` in the Technical Team take the consensus-and-mediation rule

**Owner:** `tech-team-management`. **With:** `bss-coaching-advice`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | Option A: the Technical Team's `tmlu-review` and `tmlu-negotiation` take the same rule as `../open-register/FINAL-SET.md` bss-118: a renegotiation after a held TMLU review needs the agreement of the member and the team, is recorded in Responsibilities & ... |
| `tech-team-management` | Answer | Option B: the Technical Team keeps its own rule. A renegotiation after a held `tech:capability/tmlu-review` needs the agreement of those affected (the member and affected colleagues), recorded in `tech:capability/tmlu-record-keeping`, with whole-team ... |

**Status: Differ**

**Options:**

- **A** (`bss-coaching-advice`): Option A: the Technical Team's `tmlu-review` and `tmlu-negotiation` take the same rule as `../open-register/FINAL-SET.md` bss-118: a renegotiation after a held TMLU review needs the agreement of the member and the team, is recorded in Responsibilities & TMLUs, and if they cannot agree goes to mediation by a Coaching & Advice member who steps outside the debate, then Governance, then back to the team; if the team still cannot agree, the Technical "tech-066" route applies. Needs agreement from `tech-team-management`. (`bss-coaching-advice`)
- **B** (`tech-team-management`): Option B: the Technical Team keeps its own rule. A renegotiation after a held `tech:capability/tmlu-review` needs the agreement of those affected (the member and affected colleagues), recorded in `tech:capability/tmlu-record-keeping`, with whole-team consensus only for a dispute; a dispute the team cannot settle follows the Technical route (Business Support's consensus facilitation, then Governance, back to the team, then The Board with each member's position). State this in `tmlu-review` and `tmlu-negotiation` (entry, contract, specification) and close open question 5 of `contracts/tmlu-negotiation.md` with it. (`tech-team-management`)

**Note:** `bss-coaching-advice` also reports that Conflict 20 (a TMLU is recorded after agreement of those affected, whole-team consensus only for a dispute) and FINAL-SET bss-118 (a renegotiation needs the consensus of the member and the team) say different things; owners `bss-team-management` and `tech-team-management`.

**Agreement asked of an agent that did not answer this item:** `bss-team-management`

**Round 2:** `bss-coaching-advice`, `bss-team-management`, `tech-team-management`

#### tech2-032

**Question:** `contract-compatibility-checking`: does the check reach teams only through the CI/CD row (open question 1; the Contract and tool curator runs it, not DevOps)?

**Owner:** `tech-delivery-practices-tooling`. **With:** `pt-product-development`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-product-development` | Answer | **A, for the Product Team side.** A release of the contract compatibility check reaches the Product Team only on the row "pipeline tooling, CI checks" (Technical CI/CD practices & pipeline tooling ⇄ Product Team DevOps), and DevOps takes it into the team's ... |
| `tech-delivery-practices-tooling` | Answer | Option A: a release of `tech:capability/contract-compatibility-checking` reaches Product Teams only on the row "pipeline tooling, CI checks" (to `pt:subdomain/devops`), as guarantee 5 already states; no row is drawn from API documentation & contract tooling ... |

**Status: Agreed**

**Candidate wording:** A: a release of `tech:capability/contract-compatibility-checking` reaches Product Teams only on the row "pipeline tooling, CI checks" (Technical CI/CD practices & pipeline tooling and Product Team DevOps, `pt:subdomain/devops`), as guarantee 5 already states, and DevOps takes it into the team's pipeline; its results stay inside the team; no row is drawn from API documentation & contract tooling to a Product Team. Close open question 1 of the entry and contract and remove `tech.undecided.api-contract-tooling-route-to-teams` from this capability's contract error table and tool design (the code stays defined; other capabilities use it). Who runs the check is a role question, left open. (`pt-product-development`, `tech-delivery-practices-tooling`)

**Agreement asked of an agent that did not answer this item:** `pt-product-ontology`

**Round 2:** `pt-product-development`, `pt-product-ontology`, `tech-delivery-practices-tooling`

#### tech2-044

**Question:** Report of an experiment's findings (stage 6 gap of `innovation-intake-and-experiment`); and whether the meaning check with the origin team (`innovation-generalization` open question 2) is closed by tech-079

**Owner:** `tech-experimentation-innovation`. **With:** `pt-product-evolution`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-product-evolution` | Answer | Option B, for the Product Team side. tech-079 settles only the sender of the generalization outcome and the credit. It does not settle the meaning check, so open question 2 of `innovation-generalization` stays open, and Local innovation stands ready to answer ... |
| `tech-experimentation-innovation` | Answer | New option C. (1) The stage 6 gap names its sender: add `tech:journey/innovation-intake-and-experiment` `uses` `tech:capability/product-team-innovation-intake` at stage 6. That capability also sends the experiment's findings to the origin team on the same row ... |

**Status: Differ**

**Options:**

- **B** (`pt-product-evolution`): Option B, for the Product Team side. tech-079 settles only the sender of the generalization outcome and the credit. It does not settle the meaning check, so open question 2 of `innovation-generalization` stays open, and Local innovation stands ready to answer a meaning query from the Innovation generalizer through `pt:role/innovation-liaison`. The stage 6 gap (findings of an experiment) is `tech-experimentation-innovation`'s to fill. If they name `tech:capability/product-team-innovation-intake` as the one sender of the findings as well, Local innovation receives them on the existing two-way row, and I agree. (`pt-product-evolution`)
- **C** (`tech-experimentation-innovation`): New option C. (1) The stage 6 gap names its sender: add `tech:journey/innovation-intake-and-experiment` `uses` `tech:capability/product-team-innovation-intake` at stage 6. That capability also sends the experiment's findings to the origin team on the same row to Local innovation. Reword the gap to keep only "How long experiment records are kept is not stated" (P). (2) tech-079 does not close open question 2 of `innovation-generalization`. **Proposal** to close it: before approving a draft, the Innovation generalizer asks the origin team about its meaning through `product-team-innovation-intake` on the same row. The origin team's answer is recorded as advice, and the approval does not wait for the team's agreement. On that, `tech.undecided.meaning-check-with-origin-team-route` is retired. Needs agreement from `pt-product-evolution`. (`tech-experimentation-innovation`)

**Note:** Letters follow the register (A: tech-079 closes the meaning check; B: stays open) and the agents' own. Both agree on the stage 6 sender (`tech:capability/product-team-innovation-intake`, the existing row to Local innovation); they differ on open question 2 of `innovation-generalization`: `pt-product-evolution` says it stays open, `tech-experimentation-innovation` proposes a way to close it (labelled **Proposal**).

**Round 2:** `pt-product-evolution`, `tech-experimentation-innovation`

#### tech2-048

**Question:** Which Product Team capability records a pilot-hosting decision (`pt:capability/team-decision-record` or `pt:capability/consensus-decision-making`)

**Owner:** `tech-knowledge-engineering`, `pt-management`. **With:** `pt-management`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-management` | Answer | A: `pt:capability/team-decision-record` records the team's acceptance or refusal of a pilot invitation; the decision itself is reached in `pt:capability/consensus-decision-making`. |
| `tech-knowledge-engineering` | Answer | Option A: `pt:capability/team-decision-record` records the hosting team's decision (the decision itself is reached in `pt:capability/consensus-decision-making`); `research-method-piloting` reads the accept or decline from `team-decision-record`. |

**Status: Agreed**

**Candidate wording:** A: `pt:capability/team-decision-record` records the hosting team's acceptance or refusal of a pilot invitation; the decision itself is reached in `pt:capability/consensus-decision-making`; `research-method-piloting` reads the accept or decline from `team-decision-record`. (`pt-management`, `tech-knowledge-engineering`)

**Round 2:** `pt-management`, `tech-knowledge-engineering`

#### tech2-049

**Question:** Practitioner recruitment and withdrawal in pilot hosting (contract open question 3)

**Owner:** `tech-knowledge-engineering`. **With:** `pt-product-ontology`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-product-ontology` | Answer | **Proposal** (Product Ontology side only): in a pilot the hosting Product Team recruits practitioners in `pt:capability/practitioner-interviews-and-observation`, after the safeguards and consent are recorded in `pt:capability/research-privacy-safeguards` ... |
| `tech-knowledge-engineering` | Answer | Practitioner research methods recruits nobody and handles no withdrawal: the hosting Product Team finds its practitioners and handles a withdrawal in its own research under `pt:capability/research-privacy-safeguards`. ... |

**Status: Agreed**

**Candidate wording:** The hosting Product Team finds its practitioners and handles a withdrawal in its own research: it recruits them in `pt:capability/practitioner-interviews-and-observation` after the safeguards and consent are recorded in `pt:capability/research-privacy-safeguards`; a withdrawal is recorded there and nothing more is recorded from the practitioner. Practitioner research methods recruits nobody. `tech:capability/research-method-piloting` records a pilot with too few practitioners, or one weakened by a withdrawal, as "pilot incomplete" (a finding against its success criteria, never a result about the method) and keeps only de-identified findings already made; `tech.undecided.pilot-practitioner-recruitment-not-defined` is retired and `tech.undecided.pilot-participation-shortfall-or-withdrawal` reworded to that outcome. What happens to records already made follows Business Support's privacy policy (left to `bss-data-management-security` by `pt-product-ontology`); incentive rules stay open (policy). (`pt-product-ontology`, **Proposal**; `tech-knowledge-engineering`)

**Agreement asked of an agent that did not answer this item:** `bss-data-management-security`

**Round 2:** `bss-data-management-security`, `pt-product-ontology`, `tech-knowledge-engineering`

#### tech2-052

**Question:** Knowledge formats and the Data steward's scope in the 'data catalog, stewardship' contract (open questions 2 and 3)

**Owner:** `tech-knowledge-engineering`. **With:** `bss-data-management-security`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | **Data steward's scope:** already settled by FINAL-SET bss-078 (the narrow reading); write it into the contract and close the open question. **Format, Business Support side (Proposal):** the contract states the fields that cross, not a storage format. A data ... |
| `tech-knowledge-engineering` | Answer | Data steward's scope: as decided in `FINAL-SET.md` bss-078 (a catalog change that settles a disagreement between two records, or changes an asset's owner, classification or meaning), carried into open question 3 of `registry-and-data-catalog-alignment` and ... |

**Status: Differ**

**Options:**

- **A** (`bss-data-management-security`): **Data steward's scope:** already settled by FINAL-SET bss-078 (the narrow reading); write it into the contract and close the open question. **Format, Business Support side (Proposal):** the contract states the fields that cross, not a storage format. A data catalog entry exposes asset id, label, meaning, location, owning subdomain, classification, personal-data marking and status (current or retired). Each side keeps its own storage format, and `bss.undecided.data-catalog-format` is no longer cited by this contract. The registry's format is left to `tech-knowledge-engineering`. (`bss-data-management-security`)
- **B** (`tech-knowledge-engineering`): Data steward's scope: as decided in `FINAL-SET.md` bss-078 (a catalog change that settles a disagreement between two records, or changes an asset's owner, classification or meaning), carried into open question 3 of `registry-and-data-catalog-alignment` and closed. Knowledge formats: **Proposal**: the contracts set no storage format for either side; they name only the fields that cross for a comparison (identifier, label, meaning, owning side, data asset reference, status), and precondition 3 of `registry-and-data-catalog-alignment` is reworded to "both sides expose those fields". (`tech-knowledge-engineering`)

**Note:** Both say the Data steward's scope is settled by FINAL-SET bss-078 (narrow reading) and the open question closes on it, and both propose the contract states the fields that cross and not a storage format. They differ on the field list.

**Round 2:** `bss-data-management-security`, `tech-knowledge-engineering`

#### tech2-059

**Question:** Field for a stage note in the graph schema (stage note on stage 3 of `graduate-and-developing-employee-placement` is held in the journey `description`)

**Owner:** `tech-talent-development`, `tech-knowledge-engineering`. **With:** `tech-knowledge-engineering`, `mgmt-human-resources`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | A. Add no stage-note field. `tech:journey/graduate-and-developing-employee-placement` keeps its stage 3 note in the journey `description`, and `mgmt:journey/technical-team-placement` keeps the matching text in its stage 2 `gap`, as FINAL-SET mgmt-062 records. |
| `tech-knowledge-engineering` | Answer | Option A: keep the stage note in the journey `description`; no stage field is added to `ontologies/_schemas/README.md` or the JSON Schema. |
| `tech-talent-development` | Answer | A: keep the description fallback; the stage note stays in the `description` of `tech:journey/graduate-and-developing-employee-placement` as now written, and no stage field is added to `ontologies/_schemas/README.md` or the JSON Schema. |

**Status: Agreed**

**Candidate wording:** Option A: add no stage-note field. The stage 3 note of `tech:journey/graduate-and-developing-employee-placement` stays in the journey `description` (and `mgmt:journey/technical-team-placement` keeps the matching text in its stage 2 `gap`, FINAL-SET mgmt-062); nothing is added to `ontologies/_schemas/README.md` or the JSON Schema. (`mgmt-human-resources`, `tech-knowledge-engineering`, `tech-talent-development`)

**Round 2:** `mgmt-human-resources`, `tech-knowledge-engineering`, `tech-talent-development`

#### tech2-063

**Question:** Is a branch into another journey (vulnerability exploited, discrimination alleged) a branch of the adopted shape or a `hands_to`?

**Owner:** `tech-knowledge-engineering`, `bss-data-management-security`. **With:** `bss-data-management-security`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | **A, `hands_to`**, for `bss:journey/vulnerability-remediation`. Keep `props.hands_to: ["Responding to a security incident (this domain), if exploited"]` and add no entry to `props.branches`. The gap on stage 5 becomes: "If the vulnerability has been ... |
| `tech-knowledge-engineering` | Answer | Option A: a branch that sends the work into another journey with its own trigger and outcome (vulnerability exploited, discrimination alleged) is a `hands_to`, not a branch. |

**Status: Agreed**

**Candidate wording:** Option A: a branch that sends the work into another journey with its own trigger and outcome is a `hands_to`, not a branch. For `bss:journey/vulnerability-remediation`: keep `props.hands_to: ["Responding to a security incident (this domain), if exploited"]`, add no entry to `props.branches`, and the stage 5 gap becomes "If the vulnerability has been exploited, the journey hands to `bss:journey/security-incident-response`." The discrimination case is left to its owning agents. (`bss-data-management-security`, `tech-knowledge-engineering`)

**Round 2:** `bss-data-management-security`, `tech-knowledge-engineering`

#### tech2-066

**Question:** Does a branch condition need a decision row of its own each time?

**Owner:** `tech-knowledge-engineering`. **With:** `mgmt-strategy-governance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | Option A: yes; each declared branch's `decision` names the recorded decision (a Decisions-from-review row, or a `FINAL-SET` or `CONFIRMATIONS` id) that adopted that branch's condition, and until it does the branch is proposed and `validate_graphs.py` warns ... |
| `tech-knowledge-engineering` | Answer | Option A: every branch carries in `decision` the "Decisions from review" row (domain map or decisions file, and date) that adopted it, as for deviations; one row may cover several branches, and an empty `decision` stays a validator warning. |

**Status: Agreed**

**Candidate wording:** Option A: yes. Each declared branch's `decision` names the "Decisions from review" row (domain map or decisions file, and date, or a FINAL-SET or CONFIRMATIONS id) that adopted it; one row may cover several branches if it names each by journey and key; an empty `decision` stays a validator warning, as for deviations. (`mgmt-strategy-governance`, `tech-knowledge-engineering`)

**Round 2:** `mgmt-strategy-governance`, `tech-knowledge-engineering`

### Cross-team: Durion Product Team (agents `pt-*`) (17)

#### pt2-001

**Question:** Edge and `relates_to` for the new capability `customer-breach-notice-delivery`: `bss:capability/breach-notification` precedes it, and `relates_to` its domain

**Owner:** pt-customer-experience. **With:** `bss-data-management-security`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | Draw `bss:capability/breach-notification` `precedes` `pt:capability/customer-breach-notice-delivery`. For the second edge, use the pattern that already exists, not a domain edge: `pt:capability/customer-breach-notice-delivery` `relates_to` ... |
| `pt-customer-experience` | Answer | New option for the first edge: draw `pt:capability/customer-breach-notice-delivery` `requires` `bss:capability/breach-notification` in the Product Team graph (props.basis `open-register-2 pt2-001; pt:catalog/contract/customer-breach-notice-delivery, ... |

**Status: Differ**

**Options:**

- **A** (`bss-data-management-security`): Draw `bss:capability/breach-notification` `precedes` `pt:capability/customer-breach-notice-delivery`. For the second edge, use the pattern that already exists, not a domain edge: `pt:capability/customer-breach-notice-delivery` `relates_to` `bss:subdomain/privacy-data-protection`, with `props.role: "source of the approved breach notice"`. (`bss-data-management-security`)
- **B** (`pt-customer-experience`): New option for the first edge: draw `pt:capability/customer-breach-notice-delivery` `requires` `bss:capability/breach-notification` in the Product Team graph (props.basis `open-register-2 pt2-001; pt:catalog/contract/customer-breach-notice-delivery, precondition 1`; note "Delivery rests on the notice Privacy & data protection approved, carried on the new row"), not a mere `precedes`; and update the contract's Related capabilities row to `requires`. Draw no `relates_to` edge from the capability to `pt:domain/customer-experience`: no capability in the Product Team graph has one, and its `part_of` `pt:subdomain/customer-success-accounts` already places it in the domain. (`pt-customer-experience`)

**Note:** They differ on the first edge (`precedes` or `requires`) and on the second (a `relates_to` to `bss:subdomain/privacy-data-protection`, or none).

**Round 2:** `bss-data-management-security`, `pt-customer-experience`

#### pt2-005

**Question:** `pt:journey/team-vendor-exit` stage 5 still `uses` `mgmt:capability/supplier-risk-and-exit-planning`

**Owner:** pt-management. **With:** `mgmt-shared-operations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | Option B: remove the `uses` edge from `pt:journey/team-vendor-exit` stage 5 to `mgmt:capability/supplier-risk-and-exit-planning` (stage 5 keeps `pt:capability/team-risk-reporting`), and change the journey's `hands_to` "Management: supplier risk and exit ... |
| `pt-management` | Answer | B: remove the use of `mgmt:capability/supplier-risk-and-exit-planning` from stage 5 of `pt:journey/team-vendor-exit`; stage 5 becomes "Input to the team's risk report", uses `pt:capability/team-risk-reporting`, roles `pt:role/team-purchasing-coordinator` and ... |

**Status: Agreed**

**Candidate wording:** Option B: remove the `uses` edge from stage 5 of `pt:journey/team-vendor-exit` to `mgmt:capability/supplier-risk-and-exit-planning`; stage 5 keeps `pt:capability/team-risk-reporting`. `mgmt-shared-operations`: change `hands_to` "Management: supplier risk and exit planning" to "Management: Enterprise risk, through pt:capability/team-risk-reporting". `pt-management`: stage 5 becomes "Input to the team's risk report", roles `pt:role/team-purchasing-coordinator` and `pt:role/work-coordinator` (`mgmt:role/corporate-buyer` and `mgmt:role/enterprise-risk-officer` leave the stage). (`mgmt-shared-operations`, `pt-management`)

**Note:** Roles are a role question in this repository; the roles in `pt-management`'s wording are as it wrote them.

**Agreement asked of an agent that did not answer this item:** `pt-finance`

**Round 2:** `mgmt-shared-operations`, `pt-finance`, `pt-management`

#### pt2-006

**Question:** Edges around the rule correction method (`precedes` the method, `parallel_with` error correction) in `pt:journey/catalog-error-correction`

**Owner:** pt-product-ontology,  tech-knowledge-engineering. **With:** `tech-knowledge-engineering`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-product-ontology` | Answer | Draw both edges from the Technical note in `ontologies/product-team/knowledge-graph/graph.yaml`: `pt:capability/rule-correctness-review` `precedes` `tech:capability/ontology-rule-correction-method` (note: "stage 2 before stage 5 of ... |
| `tech-knowledge-engineering` | Answer | Draw both edges, as the Technical contract's Related capabilities table has them: `pt:capability/rule-correctness-review` `precedes` `tech:capability/ontology-rule-correction-method`, and `tech:capability/ontology-rule-correction-method` `parallel_with` ... |

**Status: Agreed**

**Candidate wording:** Draw both edges: `pt:capability/rule-correctness-review` `precedes` `tech:capability/ontology-rule-correction-method` (order only; the method is optional), and `tech:capability/ontology-rule-correction-method` `parallel_with` `pt:capability/catalog-error-correction` (both at stage 5 of `pt:journey/catalog-error-correction`; optional coaching during the correction), each with basis FINAL-SET pt-007 and `tech:catalog/contract/ontology-rule-correction-method`. `tech-knowledge-engineering` adds: in the Technical graph they replace the stale `ontology-rule-correction-method` `parallel_with` `rule-correctness-review` and `ontology-rule-correction-method` `precedes` `catalog-error-correction`. (`pt-product-ontology`, `tech-knowledge-engineering`)

**Round 2:** `pt-product-ontology`, `tech-knowledge-engineering`

#### pt2-007

**Question:** The older `parallel_with` between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing`

**Owner:** pt-go-to-market,  bss-legal. **With:** `bss-legal`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-legal` | Answer | Remove the edge `pt:capability/contract-signature-routing` `parallel_with` `bss:capability/signature-routing` from the Product Team graph; it is superseded by the `requires` edge between the same two capabilities (basis Conflict 10). Business Support's side ... |
| `pt-go-to-market` | Answer | Remove the `parallel_with` edge between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing`: it is superseded by `pt:capability/contract-signature-routing` `requires` `bss:capability/signature-routing`. Needs the same agreement ... |

**Status: Agreed**

**Candidate wording:** Remove the edge `pt:capability/contract-signature-routing` `parallel_with` `bss:capability/signature-routing` from the Product Team graph; it is superseded by the `requires` edge between the same two capabilities (basis Conflict 10). Business Support's side agrees. (`bss-legal`)

**Note:** `pt-go-to-market` gives the same answer and needs the same agreement from `bss-legal`. The basis, Conflict 10, exists in the Product Team and Business Support `decisions-steward-survey.md`.

**Round 2:** `bss-legal`, `pt-go-to-market`

#### pt2-011

**Question:** What replaces `mgmt.undecided.emergency-closure` in `emergency-referral-and-response` (Product Team side)

**Owner:** pt-product-development,  mgmt-risk-compliance. **With:** `mgmt-risk-compliance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Enterprise risk's side: in `pt:catalog/contract/emergency-referral-and-response`, the closure row reads "Enterprise risk closes the emergency (`mgmt:operation/emergency-declaration-and-coordination/record-emergency-closure`; Management contract guarantee 9) ... |
| `pt-product-development` | Answer | In `pt:catalog/contract/emergency-referral-and-response`, the input row "The closure" reads "From: Enterprise risk (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9; operation `record-emergency-closure`)", needed "when Enterprise ... |

**Status: Agreed**

**Candidate wording:** No code replaces `mgmt.undecided.emergency-closure` in `pt:catalog/contract/emergency-referral-and-response`: delete the error row that cites it and remove the code from `pt/tools/operations/emergency-referral-and-response.yaml`; the closure is an input from Enterprise risk (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9; operation `record-emergency-closure`) and the emergency stays declared for the team until it arrives. `mgmt-risk-compliance` words the closure row "Enterprise risk closes the emergency ... and tells the team over the row Product Teams – Enterprise risk (emergency declaration and coordination out)". `pt-product-development` words the input row "The closure" and adds to guarantee 8 "until the emergency is closed; at closure the binding decisions stop prevailing and the incident is the Incident coordinator's again", and closes open question 5. (`mgmt-risk-compliance`, `pt-product-development`)

**Agreement asked of an agent that did not answer this item:** `pt-management`

**Round 2:** `mgmt-risk-compliance`, `pt-management`, `pt-product-development`

#### pt2-018

**Question:** Context-map row Purchasing & outside services to Component sourcing adoption (`pt-finance` row 4)

**Owner:** pt-finance,  tech-architecture-standards. **With:** `tech-architecture-standards`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-finance` | Answer | Draw no new row. Widen the existing two-way row between Purchasing & outside services and Component sourcing (build or buy), in both maps (Product Team `context-map.md` line 332, Technical `context-map.md` line 171), by adding: "; a team's own purchase of a ... |
| `tech-architecture-standards` | Answer | Draw no new row from Purchasing & outside services to Component sourcing (build or buy): the adoption from a team's own purchase of a recommended component reaches `tech:capability/recommendation-and-adoption-register` on the existing row Product engineering ... |

**Status: Differ**

**Options:**

- **A** (`pt-finance`): Draw no new row. Widen the existing two-way row between Purchasing & outside services and Component sourcing (build or buy), in both maps (Product Team `context-map.md` line 332, Technical `context-map.md` line 171), by adding: "; a team's own purchase of a recommended component, recorded as an adoption in the recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`)". This matches the applied edge `pt:capability/product-purchasing` `relates_to` `tech:capability/recommendation-and-adoption-register`. (`pt-finance`)
- **B** (`tech-architecture-standards`): Draw no new row from Purchasing & outside services to Component sourcing (build or buy): the adoption from a team's own purchase of a recommended component reaches `tech:capability/recommendation-and-adoption-register` on the existing row Product engineering to Reusable frameworks & components, "Shipped-component records, read for adoption" (Technical map line 170), and the output "That the team bought a component Durion has recommended, as an adoption" to `tech:subdomain/component-sourcing-build-or-buy` is removed from `pt:operation/product-purchasing/approve-order` (needs agreement from `pt-finance`). (`tech-architecture-standards`)

**Note:** Both draw no new row. They differ on the route: widen the existing Purchasing & outside services to Component sourcing row, or use the row Product engineering to Reusable frameworks & components and remove the adoption output from `approve-order`.

**Round 2:** `pt-finance`, `tech-architecture-standards`

#### pt2-019

**Question:** Which Customer success & accounts or Privacy channel and record of delivery serves a breach notice, and who tells individuals under a business customer's contract

**Owner:** pt-customer-experience. **With:** `bss-data-management-security`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | **Proposal**, for the channel and record only. Customer success & accounts delivers the approved notice, through the Customer success partner, to the notice contact recorded on the customer's account. It also opens a request in ... |
| `pt-customer-experience` | Answer | Proposal (Customer success & accounts): the approved notice is delivered in writing to each affected customer's notice contact recorded in the customer contract register (Sales & customer contracts, read), sent by the Customer success partner, with the same ... |

**Status: Differ**

**Options:**

- **A** (`bss-data-management-security`): **Proposal**, for the channel and record only. Customer success & accounts delivers the approved notice, through the Customer success partner, to the notice contact recorded on the customer's account. It also opens a request in `pt:capability/support-request-handling`. The record of delivery, one per customer, holds the approved notice's version, the recipient, the channel, the time and any acknowledgement. Customer success & accounts keeps it and returns "notice delivered" to Privacy & data protection for the breach record, under the retention schedule and any legal hold. Who tells individuals under a business customer's contract is not answered here. (`bss-data-management-security`)
- **B** (`pt-customer-experience`): Proposal (Customer success & accounts): the approved notice is delivered in writing to each affected customer's notice contact recorded in the customer contract register (Sales & customer contracts, read), sent by the Customer success partner, with the same text posted to the customer's open support channel so replies reach `pt:capability/support-request-handling`; the record of delivery, kept in Customer success & accounts, holds per customer the notice id and version, contact, channel, time sent and delivered or failed, and a failed delivery is retried on the account's other recorded contact and reported to Privacy & data protection. Who tells individuals under a business customer's contract is not answered here: it waits on the law (pt2-020, E) and stays with `bss-data-management-security`. (`pt-customer-experience`)

**Note:** Both are labelled Proposal, both deliver through the Customer success partner to a notice contact, and both leave who tells individuals under a business customer's contract unanswered. They differ on the contact source, the support channel, the record's fields and failed delivery.

**Round 2:** `bss-data-management-security`, `pt-customer-experience`

#### pt2-025

**Question:** Whether `role-and-pay-frameworks` stays in stage 1 of `pt:journey/bonus-structure-and-payout` now that `corporate-bonus-rule-setting` is added

**Owner:** pt-finance. **With:** `mgmt-strategy-governance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | Keep `mgmt:capability/role-and-pay-frameworks` in stage 1 of `pt:journey/bonus-structure-and-payout` beside `mgmt:capability/corporate-bonus-rule-setting`: the stage reads "the corporate bonus and pay rules", and the corporate bonus rules do not restate the ... |
| `pt-finance` | Answer | Drop the use of `mgmt:capability/role-and-pay-frameworks` at stage 1 of `pt:journey/bonus-structure-and-payout`, and drop the edge `mgmt:capability/role-and-pay-frameworks` `precedes` `pt:capability/bonus-structure-design`. Stage 1 then uses ... |

**Status: Differ**

**Options:**

- **A** (`mgmt-strategy-governance`): Keep `mgmt:capability/role-and-pay-frameworks` in stage 1 of `pt:journey/bonus-structure-and-payout` beside `mgmt:capability/corporate-bonus-rule-setting`: the stage reads "the corporate bonus and pay rules", and the corporate bonus rules do not restate the pay frameworks. (`mgmt-strategy-governance`)
- **B** (`pt-finance`): Drop the use of `mgmt:capability/role-and-pay-frameworks` at stage 1 of `pt:journey/bonus-structure-and-payout`, and drop the edge `mgmt:capability/role-and-pay-frameworks` `precedes` `pt:capability/bonus-structure-design`. Stage 1 then uses `mgmt:capability/corporate-bonus-rule-setting` (and keeps `bss:capability/role-and-pay-framework-alignment`). Rename stage 1 to "Reading of the corporate bonus rules". (`pt-finance`)

**Agreement asked of an agent that did not answer this item:** `mgmt-human-resources`

**Round 2:** `mgmt-human-resources`, `mgmt-strategy-governance`, `pt-finance`

#### pt2-027

**Question:** Whether an event and a cross-domain contract carry `hand-over-agreed-budget` and the funding requests

**Owner:** pt-finance,  mgmt-finance-investor-relations. **With:** `mgmt-finance-investor-relations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-finance-investor-relations` | Answer | For the agreed budget: define event `pt:event/operating-budget-planning/agreed-budget-handed-over`, emitted by `pt:operation/operating-budget-planning/hand-over-agreed-budget` and consumed by `mgmt:capability/team-and-consolidated-bookkeeping`, and one ... |
| `pt-finance` | Answer | Define both. Add the events `pt:event/operating-budget-planning/agreed-budget-handed-over`, `pt:event/operating-budget-planning/extra-funding-requested` and `pt:event/budget-tracking-and-variance/extra-funding-requested`. Add two cross-domain contracts on the ... |

**Status: Agreed**

**Candidate wording:** For the agreed budget: define the event `pt:event/operating-budget-planning/agreed-budget-handed-over`, emitted by `pt:operation/operating-budget-planning/hand-over-agreed-budget` and consumed by `mgmt:capability/team-and-consolidated-bookkeeping`, and one cross-domain contract on the existing row "The team's agreed budget, registered" (Product Team context map line 217; Management line 271) (`pt-finance`, `mgmt-finance-investor-relations`). For the funding requests: only `pt-finance` answers: events `pt:event/operating-budget-planning/extra-funding-requested` and `pt:event/budget-tracking-and-variance/extra-funding-requested`, and a two-way cross-domain contract on the row Team budget & P&L to Product portfolio management, "Funding requests; the decision back" (line 219). `mgmt-finance-investor-relations` stands aside on that part, so its Management side (`mgmt-strategy-governance`) has not answered.

**Note:** `pt-finance` names `mgmt-strategy-governance` as the other side of the funding-request contract (cross-team conflict list). The funding part is open until it answers in round 2.

**Agreement asked of an agent that did not answer this item:** `mgmt-strategy-governance`

**Round 2:** `mgmt-finance-investor-relations`, `mgmt-strategy-governance`, `pt-finance`

#### pt2-028

**Question:** Which subdomain sends a price request to Governance: no row carries it from Pricing & subscriptions

**Owner:** pt-go-to-market,  mgmt-strategy-governance. **With:** `mgmt-strategy-governance`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | The row exists: Product Team context map, Management Team table, "Pricing & subscriptions: Requests for a price outside the team pricing limit; the answer back" (two-way, `ontologies/product-team/domain-models/context-map.md` line 226), mirrored by the ... |
| `pt-go-to-market` | Answer | No new row: the existing two-way row Pricing & subscriptions to the Management Team, "Requests for a price outside the team pricing limit; the answer back" (Product Team context map, line 226; Management context map, line 241, Product Teams to Governance) ... |

**Status: Agreed**

**Candidate wording:** No new row: the existing two-way row Pricing & subscriptions to the Management Team, "Requests for a price outside the team pricing limit; the answer back" (Product Team context map, line 226; Management context map, line 241, Product Teams to Governance) carries the price request, sent by `pt:capability/price-setting` and received by `mgmt:capability/above-limit-price-decision`. (`pt-go-to-market`)

**Note:** `mgmt-strategy-governance` gives the same answer: the row exists in both maps (Product Team context map line 226; Management line 241, found). The register's wording "no row carries it" is stale.

**Round 2:** `mgmt-strategy-governance`, `pt-go-to-market`

#### pt2-030

**Question:** How Revenue collection & billing operations' acceptance is carried back to the launch; what else makes sales ready; how a launch that does not sell is recognised

**Owner:** pt-go-to-market. **With:** `bss-service-management`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-service-management` | Stand aside | Leave to `pt-go-to-market`, with the Management agent for Revenue collection & billing operations. |
| `pt-go-to-market` | Answer | (1) Widen the row Pricing & subscriptions to Revenue collection & billing operations (Product Team context map, line 225; Management, line 272) to two-way, with "the acceptance of the hand-over (configured, or returned with reasons) back", received by ... |

**Status: Agreed**

**Candidate wording:** (1) Widen the row Pricing & subscriptions to Revenue collection & billing operations (Product Team context map, line 225; Management, line 272) to two-way, with "the acceptance of the hand-over (configured, or returned with reasons) back", received by `pt:capability/billing-service-configuration` and read by `pt:capability/sales-readiness-confirmation` inside Go-to-Market; the acceptance is that it is configured, not a re-check of the price. (2) What else makes sales ready is the readiness criteria, policy content parked as pt2-021 (P). (3) **Proposal:** a launch "sells" when its release puts a new or changed plan or price on sale, marked when `pt:capability/product-launch-coordination` takes the launch in; any other launch has no billing condition. (`pt-go-to-market`)

**Note:** `bss-service-management` stands aside and leaves it to `pt-go-to-market` with the Management agent for Revenue collection & billing operations. Part (2) is policy content parked as pt2-021 (P); part (3) is labelled a **Proposal**.

**Agreement asked of an agent that did not answer this item:** `mgmt-finance-investor-relations`

**Round 2:** `bss-service-management`, `mgmt-finance-investor-relations`, `pt-go-to-market`

#### pt2-034

**Question:** No row carries the request for chargeback evidence (to Customer contract register)

**Owner:** pt-go-to-market,  mgmt-finance-investor-relations. **With:** `mgmt-finance-investor-relations`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-finance-investor-relations` | Already settled | Product Team decision Go-to-Market 16 (`product-team/domain-models/decisions-steward-survey.md`, line 71) with FINAL-SET pt-057; the rows exist: Management context map line 273 (Product Teams to Revenue collection & billing operations, "A request for ... |
| `pt-go-to-market` | Answer | No new row: the existing two-way row Sales & customer contracts to the Management Team, "Requests for chargeback evidence; the evidence back" (Product Team context map, line 224; Management context map, line 273, Product Teams to Revenue collection & billing ... |

**Status: Agreed**

**Candidate wording:** No new row: the existing two-way row Sales & customer contracts to the Management Team, "Requests for chargeback evidence; the evidence back" (Product Team context map, line 224; Management context map, line 273, Product Teams to Revenue collection & billing operations) carries the request, answered by the operation `hand-over-chargeback-evidence` of `pt:capability/customer-contract-register`. (`pt-go-to-market`)

**Note:** `mgmt-finance-investor-relations` says Already settled by Product Team Go-to-Market 16 with FINAL-SET pt-057 (both rows exist: Management context map line 273; Product Team line 224; found) and adds that the Management row should name Sales & customer contracts as the Product Team subdomain.

**Round 2:** `mgmt-finance-investor-relations`, `pt-go-to-market`

#### pt2-039

**Question:** Whether the Management Team's outcome on a matter other than a hiring decision binds the team; `escalation-outcome-for-other-matters` and `escalation-procedure-not-defined`

**Owner:** pt-management,  mgmt-strategy-governance,  tech-team-management. **With:** `mgmt-strategy-governance`, `tech-team-management`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `mgmt-strategy-governance` | Already settled | Option B: on a matter other than a hiring decision, Governance resolves by Management Team consensus and the outcome is direction that returns the matter to the team, binding only on a reserved matter; the escalation procedure is S&G 7; a team that still ... |
| `pt-management` | Already settled | The Management Team's outcome is direction that returns the matter to the team, binding only on a reserved matter (B, except reserved matters). |
| `tech-team-management` | Already settled | For the Technical Team, option B: the Management Team's outcome on any matter, a hiring decision or not, is direction only and returns the matter to the team, which must then agree itself; if it still cannot, the status quo stands and the matter goes to The ... |

**Status: Already settled**

**Candidate wording:** Already settled, Option B: on a matter other than a hiring decision the Management Team's outcome is direction that returns the matter to the team, binding only on a reserved matter; a team that still cannot agree sends the matter to The Board with each member's position. Cited: Management `decisions-steward-survey.md` Strategy & Governance 6 (line 107) and 7 (line 108); FINAL-SET tech-066; Technical `decisions-steward-survey.md` Team Management 3 (line 133). All four found. (`mgmt-strategy-governance`, `pt-management`, `tech-team-management`)

**Note:** Round 2 can confirm. `mgmt-strategy-governance` also reports that several escalation contracts still call the outcome undecided (carry-through gap).

**Agreement asked of an agent that did not answer this item:** `bss-team-management`

**Round 2:** `bss-team-management`, `mgmt-strategy-governance`, `pt-management`, `tech-team-management`

#### pt2-047

**Question:** Whether agent logs are covered by `backup-and-restore-operation`

**Owner:** pt-product-development,  bss-data-management-security. **With:** `bss-data-management-security`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-data-management-security` | Answer | **A, yes, for logs held in production.** AI agent logs that a product holds in production, including in backups, are product records. `pt:capability/backup-and-restore-operation` disposes of them to the retention schedule, after a fresh hold check, and ... |
| `pt-product-development` | Answer | **B: own route.** Entries in the AI agent's action trail (agent logs) are disposed of in `pt:capability/production-ai-agent-oversight` (SRE). It keeps its `requires` edges to `bss:capability/retention-schedule-management` and ... |

**Status: Differ**

**Options:**

- **A** (`bss-data-management-security`): **A, yes, for logs held in production.** AI agent logs that a product holds in production, including in backups, are product records. `pt:capability/backup-and-restore-operation` disposes of them to the retention schedule, after a fresh hold check, and reports each disposal to `bss:capability/records-disposal`. Agent logs held elsewhere (workplace systems, Technical sandboxes) stay with their own holders. (`bss-data-management-security`)
- **B** (`pt-product-development`): **B: own route.** Entries in the AI agent's action trail (agent logs) are disposed of in `pt:capability/production-ai-agent-oversight` (SRE). It keeps its `requires` edges to `bss:capability/retention-schedule-management` and `bss:capability/legal-hold-handling` and its stage 5 use in `bss:journey/retention-and-disposal-cycle`. `backup-and-restore-operation` covers trail entries only as part of a backup it disposes of. Needs agreement from `bss-data-management-security`. (`pt-product-development`)

**Round 2:** `bss-data-management-security`, `pt-product-development`

#### pt2-051

**Question:** Whether `team-vendor-exit` stage 4 uses `vendor-data-recovery`

**Owner:** pt-product-development,  bss-legal. **With:** `bss-legal`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `bss-legal` | Answer | A: `pt:journey/team-vendor-exit` stage 4 uses `pt:capability/vendor-data-recovery`, alongside `bss:capability/contract-ending-and-transfer-support`, which passes it what the vendor contract obliges on data return. Whether ... |
| `pt-product-development` | Answer | **A.** Stage 4 ("Return of data and closure of the contract") of `pt:journey/team-vendor-exit` `uses` `pt:capability/vendor-data-recovery`, in place of `pt:capability/customer-environment-and-data-migration`. That capability sets up a new customer's ... |

**Status: Agreed**

**Candidate wording:** A: stage 4 ("Return of data and closure of the contract") of `pt:journey/team-vendor-exit` `uses` `pt:capability/vendor-data-recovery`, alongside `bss:capability/contract-ending-and-transfer-support`, which passes it what the vendor contract obliges on data return. `pt-product-development` places it in place of `pt:capability/customer-environment-and-data-migration` (which sets up a new customer's environment); `bss-legal` leaves that to `pt-product-development`. (`bss-legal`, `pt-product-development`)

**Agreement asked of an agent that did not answer this item:** `pt-finance`

**Round 2:** `bss-legal`, `pt-finance`, `pt-product-development`

#### pt2-054

**Question:** New wording of the outcome of `pt:journey/local-innovation-sharing` (a Proposal)

**Owner:** pt-product-evolution,  tech-experimentation-innovation. **With:** `tech-experimentation-innovation`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-product-evolution` | Answer | Adopt the wording already in the graph as the outcome of `pt:journey/local-innovation-sharing`: "The innovation is recorded, tried and handed to the Technical Team, which reports the outcome and the credit back through its own journey". Its status changes ... |
| `tech-experimentation-innovation` | Answer | I accept the wording the agent proposes for the outcome of `pt:journey/local-innovation-sharing`: "The innovation is recorded, tried and handed to the Technical Team, which reports the outcome and the credit back through its own journey". On the Technical ... |

**Status: Agreed**

**Candidate wording:** Adopt the wording already in the graph as the outcome of `pt:journey/local-innovation-sharing`: "The innovation is recorded, tried and handed to the Technical Team, which reports the outcome and the credit back through its own journey"; its status changes from Proposal to decided once The Board confirms it. On the Technical side the report back is sent by `tech:capability/product-team-innovation-intake` at stage 5 of `tech:journey/innovation-generalization-and-validation`. (`pt-product-evolution`, `tech-experimentation-innovation`)

**Round 2:** `pt-product-evolution`, `tech-experimentation-innovation`

#### pt2-055

**Question:** The graph has no field for "read as an offer" (the edge `innovation-sharing` triggers `semantic-model-registration`)

**Owner:** pt-product-evolution,  tech-knowledge-engineering. **With:** `tech-knowledge-engineering`.

| Agent | Response | Start of the answer |
| --- | --- | --- |
| `pt-product-evolution` | Answer | Option A: the edge `pt:capability/innovation-sharing` `triggers` `tech:capability/semantic-model-registration` carries `props.note` "An offer, not an obligation…", as already applied. No new field and no schema change (rejecting C), and no stage gap ... |
| `tech-knowledge-engineering` | Answer | Option A: keep the offer in `props.note` of the edge `pt:capability/innovation-sharing` `triggers` `tech:capability/semantic-model-registration`, as already written in the Product Team graph (with `props.basis` citing `FINAL-SET.md` pt-076); no new field. |

**Status: Agreed**

**Candidate wording:** Option A: the edge `pt:capability/innovation-sharing` `triggers` `tech:capability/semantic-model-registration` carries `props.note` "An offer, not an obligation..." and `props.basis` citing FINAL-SET pt-076, as already applied; no new field, no schema change, no stage gap. (`pt-product-evolution`, `tech-knowledge-engineering`)

**Round 2:** `pt-product-evolution`, `tech-knowledge-engineering`

## Assigned but not covered

Check of each of the 28 round-1 files against the README's table "Agent to T item ids for round 1": every agent answered every item assigned to it (208 rows in all, matching the table's counts), and none answered an item not assigned. **No assigned item was left uncovered by a whole agent.** What follows are gaps inside an item or agents named by responders who have no row for the item:

- **tech2-034** (placeholder codes in Technical contracts): `tech-architecture-standards` is named by four responders as owner of some of the 16 placeholder lines in 10 contracts, but it is not assigned the item and has no row; the lines it owns are therefore unanswered. It is in the round-2 list for the item. `tech-delivery-practices-tooling` stood aside because none of the contracts is its own.
- **tech2-021**: `tech-knowledge-engineering` (named by a responder or a cross-team conflict, no row of its own).
- **tech2-041**: `tech-knowledge-engineering` (named by a responder or a cross-team conflict, no row of its own).
- **pt2-036**: `mgmt-risk-compliance` (named by a responder or a cross-team conflict, no row of its own).
- **mgmt2-034**: `mgmt-finance-investor-relations`, `mgmt-strategy-governance` (named by a responder or a cross-team conflict, no row of its own).
- **mgmt2-056**: `mgmt-team-management` (named by a responder or a cross-team conflict, no row of its own).
- **tech2-017**: `bss-team-management` (named by a responder or a cross-team conflict, no row of its own).
- **tech2-032**: `pt-product-ontology` (named by a responder or a cross-team conflict, no row of its own).
- **tech2-049**: `bss-data-management-security` (named by a responder or a cross-team conflict, no row of its own).
- **pt2-005**: `pt-finance` (named by a responder or a cross-team conflict, no row of its own).
- **pt2-011**: `pt-management` (named by a responder or a cross-team conflict, no row of its own).
- **pt2-025**: `mgmt-human-resources` (named by a responder or a cross-team conflict, no row of its own).
- **pt2-027**: `mgmt-strategy-governance` (named by a responder or a cross-team conflict, no row of its own).
- **pt2-030**: `mgmt-finance-investor-relations` (named by a responder or a cross-team conflict, no row of its own).
- **pt2-039**: `bss-team-management` (named by a responder or a cross-team conflict, no row of its own).
- **pt2-051**: `pt-finance` (named by a responder or a cross-team conflict, no row of its own).

## Cross-team conflicts reported in round 1

Reported by the agents as conflicts with another agent's or a recorded position. They are listed here, not resolved; items they touch are in the second column and carry them in their notes or options. Agents who wrote "None": `bss-financial-advisory`, `bss-legal`, `bss-people-enablement` (none recorded; notes that `tech-talent-development` had not yet recorded its position), `bss-procurement-advisory`, `bss-service-management`, `bss-team-management`, `mgmt-shared-operations`, `pt-go-to-market` (stale register text only), `tech-delivery-practices-tooling`, `tech-experimentation-innovation`, `tech-knowledge-engineering` (two points to watch), `mgmt-risk-compliance` (agreements still needed), `pt-customer-experience` and `pt-product-development` (notes, not conflicts).

| Reported by | Items | The conflict |
| --- | --- | --- |
| `bss-coaching-advice` | tech2-017 | Conflict 20 (Business Support and Technical `decisions-steward-survey.md`: a TMLU is recorded after agreement of those affected, whole-team consensus only for a dispute) against FINAL-SET bss-118 (a renegotiation needs the consensus of the member and the team). Owners `bss-team-management` and `tech-team-management`; it would change a specification's outcome (`tmlu-negotiation`, `tmlu-review`). |
| `bss-coaching-advice` | mgmt2-065 | `mgmt:journey/termination-tmlu-custody` stage 2 still carries the gap "When custody passes from the team to Governance is not decided", while Technical Team Management 10 and guarantee 6 of the `member-tmlu-record-keeping` contract say it passes when a termination case opens. A stale gap; owners `mgmt-strategy-governance`, `mgmt-team-management`. |
| `bss-data-management-security` | bss2-014 | FINAL-SET bss-061 puts the Product Team's restricted research store in Knowledge acquisition & practitioner research; Conflict 24 and FINAL-SET pt-010 name a product research repository held by Product design & UX. Read as two stores in option B; if meant as one, two decisions name different holders. `pt-product-ontology` reports the same if an agent holds to exactly one store per team (its Option A). |
| `bss-data-management-security` | mgmt2-034 | FINAL-SET bss-059 lists the Management hold-notice holders as Workplace technology & support and Procurement, with Corporate records keeping and Human Resources pending; it does not name Accounting & financial reporting, which holds the financial records an investigation of the Financial controller must preserve. For `mgmt-finance-investor-relations` and `mgmt-strategy-governance` (added to the item's round-2 list). |
| `mgmt-finance-investor-relations` | bss2-018, mgmt2-006, bss2-020 | The stage 4 gap of `bss:journey/profit-participation-calculation` still says the confirmation is not stated; `bss-financial-advisory`'s tool design treats `calculated-allocation-confirmed` as carrying both outcomes, which its answer to mgmt2-006 splits. For `bss-financial-advisory`. |
| `mgmt-human-resources` | mgmt2-011 | Its branch answer differs from the `omit-capability` deviation `mgmt-team-management` proposed earlier (open register apply notes, mgmt-026), and from the words "recorded deviation" in FINAL-SET mgmt-069. A branch would change the journey's stages. |
| `mgmt-team-management` | mgmt2-011 | Adoption of branches named the fraud journey only; use for `mgmt-member-hiring` may need The Board's word. |
| `mgmt-team-management` | mgmt2-065 | Where the member in the termination case works in Governance, Governance would take custody of a record about one of its own people, while Team Management 8 and 9 send complaints about someone in Governance to Employment & separation. For `mgmt-strategy-governance` and `mgmt-human-resources`. |
| `mgmt-strategy-governance` | pt2-039 | The Product Team, Business Support and Technical escalation contracts (`deadlock-escalation`, `consensus-decisions-escalation-to-governance-escalations`, `escalation-to-management-team`, the Technical `errors.md`) still treat the outcome on other matters as undecided although S&G 6 settles it: a carry-through gap. Owners `pt-management`, `bss-team-management`, `tech-team-management` (`bss-team-management` is added to the item's round-2 list; the other two answered the item). |
| `mgmt-strategy-governance` | tech2-012 | The Technical `conduct-and-conflict-of-interest-application` contract line 74 still says no source states what follows a declared interest, while FINAL-SET pt-099 and Management Team Management 10 record it. Owner `tech-team-management`, with Governance's agreement. |
| `tech-team-management` | tech2-012 | Technical Team Management 8 keeps each team's own conflict-of-interest shape until Governance's rule exists, while Management Team Management 10 makes one shape; the Technical contract already follows Management Team Management 10. |
| `mgmt-strategy-governance`, `pt-go-to-market` | pt2-028, pt2-034 | The register rows say no context-map row carries the price request or the chargeback-evidence request; both rows already exist in both maps (Product Team lines 224 and 226; Management lines 241 and 273). Stale register text, not a position. |
| `pt-customer-experience` | pt2-001 | A stale Business Support edge `bss:capability/breach-notification` `precedes` `pt:capability/support-request-handling`; a knock-on for `bss-data-management-security`. |
| `pt-finance` | bss2-021 | The Product Team map (line 272) names only "team P&L explained"; the Business Support side (bss-095 / pt-090) also names profit participation. Wording work for `context-map-cartographer`. |
| `pt-finance` | pt2-027 | The register names only `mgmt-finance-investor-relations`, but Product portfolio management sits in Strategy & Governance, so `mgmt-strategy-governance` is the other side of the funding-request contract (added to the item's round-2 list). |
| `pt-management` | pt2-036 | The capability map shows `pt:capability/release-deployment` spanning Enterprise risk; after one team report and pt-029 delivery risk reaches Enterprise risk only through the team's risk report. Whether that `relates_to` edge is removed is for `pt-product-development` with `mgmt-risk-compliance`. |
| `pt-product-development` | pt2-032 | The Product Team map still has the row "SRE -> Pricing & subscriptions: Confirmation that a plan's service levels can be delivered" (Go-to-Market 6) although FINAL-SET pt-052 says no such row. Product Team only. |
| `pt-product-development` | pt2-011 | The Management cross-domain contract `enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination` still marks the closure row "Open". File of `mgmt-risk-compliance`. |
| `pt-product-evolution` | pt2-050, tech2-044 | The Product Team map (line 312) carries the row for outcome and credit of a shared innovation; the Technical map (line 144) has only "adoption report back" and no row from Generalization & validation. Work for `context-map-cartographer`. |
| `tech-ai-agent-engineering` | tech2-004 | Its answer keeps a gap at stage 2; the note from `tech-delivery-practices-tooling` (open register apply notes, line 42) removes it. Both agents then answered Option A with new gap wording (agreed). |
| `tech-architecture-standards` | mgmt2-052 | `mgmt-shared-operations` reads it as "draw it" in its apply notes; `tech-architecture-standards` answers "drop it" (differ). |
| `tech-architecture-standards` | pt2-018 | `pt-finance`'s apply notes propose a new row and record its agreement as given; `tech-architecture-standards` answers no new row and removes the adoption output of `approve-order` (differ). |
| `tech-talent-development` | bss2-040 | If `bss-people-enablement` chose a gap measured against a member's assessed need, it would conflict with the Technical Team's restricted assessment store (bss-061) and Conflict 23. `bss-people-enablement`'s answer avoids this (see the item). |
| `tech-knowledge-engineering` | tech2-048, mgmt2-098 | Watch points only: `pt-management`'s choice governs on tech2-048 (both chose A); mgmt2-098 differs only if `mgmt-shared-operations` wants a guide 9 rule now (it does not). |

## Agent to item ids it must respond to in round 2

Every agent named on any item (owners, "with" list, round-1 responders, and agents named by a responder or a cross-team conflict), for every item (all 101 are agreed, differ or already settled; none is "not a team question" or "no answer"). Each item has at least the agents that answered it in round 1 plus the owning agents in the README. Support agents are not listed.

| Agent | Items | Item ids |
| --- | --- | --- |
| `bss-coaching-advice` | 4 | bss2-001, mgmt2-064, mgmt2-065, tech2-017 |
| `bss-data-management-security` | 13 | bss2-060, mgmt2-014, mgmt2-027, mgmt2-034, mgmt2-064, bss2-011, bss2-014, tech2-049, tech2-052, tech2-063, pt2-001, pt2-019, pt2-047 |
| `bss-financial-advisory` | 10 | mgmt2-002, mgmt2-003, mgmt2-004, mgmt2-005, mgmt2-006, mgmt2-007, bss2-018, bss2-020, bss2-021, bss2-023 |
| `bss-legal` | 4 | bss2-026, bss2-027, pt2-007, pt2-051 |
| `bss-people-enablement` | 3 | bss2-047, bss2-040, bss2-042 |
| `bss-procurement-advisory` | 1 | bss2-052 |
| `bss-service-management` | 3 | bss2-054, bss2-056, pt2-030 |
| `bss-team-management` | 3 | bss2-060, tech2-017, pt2-039 |
| `mgmt-finance-investor-relations` | 15 | mgmt2-031, mgmt2-032, mgmt2-097, mgmt2-002, mgmt2-003, mgmt2-004, mgmt2-005, mgmt2-006, mgmt2-034, bss2-018, bss2-020, bss2-021, pt2-027, pt2-030, pt2-034 |
| `mgmt-human-resources` | 10 | mgmt2-011, mgmt2-013, mgmt2-015, mgmt2-022, mgmt2-033, mgmt2-007, mgmt2-014, mgmt2-027, tech2-059, pt2-025 |
| `mgmt-risk-compliance` | 15 | mgmt2-008, mgmt2-009, mgmt2-022, mgmt2-031, mgmt2-032, mgmt2-033, mgmt2-037, mgmt2-038, mgmt2-042, mgmt2-054, mgmt2-097, pt2-036, mgmt2-034, mgmt2-053, pt2-011 |
| `mgmt-shared-operations` | 10 | mgmt2-015, mgmt2-054, mgmt2-014, mgmt2-052, mgmt2-053, mgmt2-098, bss2-011, bss2-052, bss2-056, pt2-005 |
| `mgmt-strategy-governance` | 22 | mgmt2-009, mgmt2-013, mgmt2-031, mgmt2-037, mgmt2-038, mgmt2-042, mgmt2-060, mgmt2-010, mgmt2-027, mgmt2-034, mgmt2-056, mgmt2-058, mgmt2-059, mgmt2-065, bss2-026, bss2-027, tech2-012, tech2-066, pt2-025, pt2-027, pt2-028, pt2-039 |
| `mgmt-team-management` | 6 | mgmt2-011, mgmt2-013, mgmt2-060, mgmt2-056, mgmt2-064, mgmt2-065 |
| `pt-customer-experience` | 4 | pt2-002, pt2-023, pt2-001, pt2-019 |
| `pt-finance` | 8 | pt2-024, bss2-021, bss2-023, pt2-005, pt2-018, pt2-025, pt2-027, pt2-051 |
| `pt-go-to-market` | 11 | pt2-003, pt2-023, pt2-032, mgmt2-010, mgmt2-058, bss2-026, bss2-027, pt2-007, pt2-028, pt2-030, pt2-034 |
| `pt-management` | 9 | pt2-017, pt2-024, pt2-036, mgmt2-056, mgmt2-059, tech2-048, pt2-005, pt2-011, pt2-039 |
| `pt-product-development` | 9 | pt2-017, pt2-032, pt2-036, pt2-050, bss2-014, tech2-032, pt2-011, pt2-047, pt2-051 |
| `pt-product-evolution` | 4 | pt2-050, tech2-044, pt2-054, pt2-055 |
| `pt-product-ontology` | 5 | pt2-057, bss2-014, tech2-032, tech2-049, pt2-006 |
| `tech-ai-agent-engineering` | 5 | tech2-001, tech2-002, tech2-004, tech2-025, tech2-034 |
| `tech-architecture-standards` | 8 | tech2-028, tech2-030, tech2-034, tech2-047, mgmt2-052, mgmt2-053, bss2-056, pt2-018 |
| `tech-delivery-practices-tooling` | 6 | tech2-004, tech2-021, tech2-022, tech2-030, tech2-034, tech2-032 |
| `tech-experimentation-innovation` | 7 | tech2-021, tech2-034, tech2-041, tech2-042, bss2-056, tech2-044, pt2-054 |
| `tech-knowledge-engineering` | 17 | tech2-001, tech2-002, tech2-021, tech2-022, tech2-041, tech2-047, tech2-064, mgmt2-053, mgmt2-098, tech2-048, tech2-049, tech2-052, tech2-059, tech2-063, tech2-066, pt2-006, pt2-055 |
| `tech-talent-development` | 7 | tech2-034, tech2-054, tech2-055, bss2-014, bss2-040, bss2-042, tech2-059 |
| `tech-team-management` | 6 | tech2-019, tech2-034, tech2-054, tech2-012, tech2-017, pt2-039 |

28 agents are in the table. Agents not in it: `bss-marketing-analytics-enablement` (named on no item).

## Counts by status (end)

| Status | Items | Ids |
| --- | --- | --- |
| Agreed | 75 | mgmt2-008, mgmt2-009, mgmt2-015, mgmt2-022, mgmt2-033, mgmt2-037, mgmt2-054, mgmt2-060, mgmt2-097, bss2-001, bss2-047, bss2-054, bss2-060, tech2-001, tech2-002, tech2-004, tech2-019, tech2-021, tech2-022, tech2-025, tech2-028, tech2-030, tech2-034, tech2-041, tech2-042, tech2-047, tech2-054, tech2-055, tech2-064, pt2-002, pt2-003, pt2-017, pt2-023, pt2-032, pt2-050, pt2-057, mgmt2-002, mgmt2-005, mgmt2-006, mgmt2-007, mgmt2-010, mgmt2-014, mgmt2-027, mgmt2-034, mgmt2-053, mgmt2-058, mgmt2-064, mgmt2-098, bss2-011, bss2-014, bss2-020, bss2-021, bss2-023, bss2-026, bss2-027, bss2-052, bss2-056, tech2-012, tech2-032, tech2-048, tech2-049, tech2-059, tech2-063, tech2-066, pt2-005, pt2-006, pt2-007, pt2-011, pt2-027, pt2-028, pt2-030, pt2-034, pt2-051, pt2-054, pt2-055 |
| Differ | 24 | mgmt2-011, mgmt2-013, mgmt2-031, mgmt2-032, mgmt2-038, mgmt2-042, pt2-024, pt2-036, mgmt2-003, mgmt2-004, mgmt2-052, mgmt2-059, mgmt2-065, bss2-018, bss2-040, bss2-042, tech2-017, tech2-044, tech2-052, pt2-001, pt2-018, pt2-019, pt2-025, pt2-047 |
| Already settled | 2 | mgmt2-056, pt2-039 |
| Not a team question | 0 | none |
| Stand aside only / no answer | 0 | none |
| **All** | **101** | |

### By group

| Group | Agreed | Differ | Already settled | Items |
| --- | --- | --- | --- | --- |
| One team: Management Team (agents `mgmt-*`) | 9 | 6 | 0 | 15 |
| One team: Business Support Team (agents `bss-*`) | 4 | 0 | 0 | 4 |
| One team: Technical Team (agents `tech-*`) | 16 | 0 | 0 | 16 |
| One team: Durion Product Team (agents `pt-*`) | 7 | 2 | 0 | 9 |
| Cross-team: Management Team (agents `mgmt-*`) | 12 | 5 | 1 | 18 |
| Cross-team: Business Support Team (agents `bss-*`) | 9 | 3 | 0 | 12 |
| Cross-team: Technical Team (agents `tech-*`) | 7 | 3 | 0 | 10 |
| Cross-team: Durion Product Team (agents `pt-*`) | 11 | 5 | 1 | 17 |

## Close readings

Where the status could be read the other way, round 2 can reverse it:

- mgmt2-011, mgmt2-013, mgmt2-003, mgmt2-004, tech2-052, pt2-019: marked differ because the item is the wording or detail itself and the agents choose the same direction with different text; they could be read as agreed with a choice of wording.
- mgmt2-060, bss2-056, pt2-050, pt2-034: a responder says Already settled and another answers the same; marked agreed because not every responder says so.
- mgmt2-056: marked already settled because the only responder with an answer says so and the other stood aside.
- mgmt2-059: marked differ because an Answer meets a Not a team question (P).
- pt2-017, bss2-023, mgmt2-009, tech2-004, mgmt2-015, mgmt2-022, mgmt2-037: marked agreed with two wordings or one added clause; round 2 settles the wording.
- mgmt2-053: the answers are proposals toward Management decisions that are Standards' to take, not the decisions themselves.
