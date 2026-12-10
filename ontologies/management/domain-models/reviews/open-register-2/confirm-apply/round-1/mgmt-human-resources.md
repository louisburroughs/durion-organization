---
id: mgmt:review/open-register-2-confirm-round-1-mgmt-human-resources
status: draft
owner: mgmt-human-resources
---

# Round 1: `mgmt-human-resources` (10 December 2026)

This file answers the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name this agent: Q-018, Q-019, Q-025, Q-033, Q-036, Q-043, Q-044, Q-048 and Q-052. It also covers Q-047, where its "doubtful lists" include this domain's codes. Q-014, Q-126 and Q-130 cover no Human Resources code (checked by search: no Human Resources contract or tool design cites `personal-stake-in-decision` or the codes Q-047 names). Q-040 and Q-073 also name this agent, but they are B items and are not in this round.

Decisions checked:

- `ontologies/management/domain-models/decisions-steward-survey.md`: Human Resources 1 to 18, Team Management 14, and Risk & Compliance 5, 7 and 15.
- `ontologies/product-team/domain-models/decisions-steward-survey.md`: Management 15.
- `../../CONFIRMATIONS.md`: points 1, 2, 16 and 20.
- `../../FINAL-SET.md`: mgmt2-011 and mgmt2-065.
- The Management context map (rows 158 and 163).
- My own notes, [`../mgmt-human-resources.md`](../mgmt-human-resources.md).

I read the round-1 answers already written by `mgmt-team-management`, `bss-team-management` and `tech-talent-development`. Nothing here is a decision. Proposals are labelled. There is no personal data and no policy content (no figures, periods or rule text).

## Q-018: which capability passes the board's appointee (a successor CEO or CTO) to new-hire intake?

**Answer (Proposal): Governance passes it, not `team-hiring-within-procedures`.** I change my earlier leaning after reading `mgmt-team-management`'s round-1 answer.

- **Why:**
  - `team-hiring-within-procedures` hands over the team's own selection by consensus. Its guarantee 2 says that without such a selection nobody is handed over.
  - Here the board chooses and appoints (Confirmation 1; mgmt2-011). Routing the appointment through the team's hand-over would dress the board's choice up as the team's.
  - The appointment sits in Governance. `board-reporting` guarantee 3 already brings the board's decision back "to where the matter sits". `mgmt:journey/c-level-role-change` already `hands_to` Human Resources.
- **What changes on my side (`mgmt:capability/new-hire-intake`), if adopted:**
  - Precondition 1 gains an alternative: "or, for a successor CEO or CTO, the board has appointed the person and Governance passes the appointment on".
  - Input row "The selected hire": its "From" adds Governance (board appointment).
  - Guarantee 3 reads, for this case, "the choice of person remains the board's".
  - Guarantee 10 drops "No context-map row yet carries the appointment from Governance to Talent acquisition" once the row below is drawn.
  - Tool design `new-hire-intake.yaml`, `record-selected-hire`: add an input `from: mgmt:subdomain/governance`, plus a `consumes` entry for Governance's event. The event id is Governance's to name.
- **Everything else in intake is unchanged:**
  - The appointee is approved against the published conditions of employment only.
  - Employment eligibility verification applies to everyone hired. In the US this is federal law (Form I-9); Canada has no I-9 equivalent, and its own rules would apply to a Canadian hire.
  - A decline on a published condition goes back to Governance, for the board, not to the team.
- **Context-map row (for the cartographer):** Governance to Talent acquisition, "The board's appointment of a successor CEO or CTO, for new-hire intake". This is the row my notes already listed as implied by Confirmation 1.
- **Typed edge (Proposal):** `mgmt:capability/board-reporting` `precedes` `mgmt:capability/new-hire-intake`, with `condition: "only for a successor CEO or CTO appointed by the board"` and basis Confirmation 1. It is not `requires`, because almost no hire comes this way.
- **What I need from `mgmt-strategy-governance`:** which Governance capability passes the appointment (`board-reporting` as above, or `corporate-records-keeping` once the appointment is recorded), and the event id.
- **What would change my mind:** if `mgmt-strategy-governance` and `mgmt-team-management` both prefer `team-hiring-within-procedures` with a second trigger ("the board's appointment"), I can live with it. The appointee would then still reach intake by the one route of Human Resources 8.

## Q-019: do the team's budget check and a vacancy apply to a successor CEO or CTO?

**Answer: the budget check and the vacancy are `mgmt-team-management`'s to answer, and I can live with its Proposal** (budget check as information in the team's view, not a gate; the role described through `vacancy-definition`; no team vacancy opened).

`mgmt-team-management` asked me two things:

- **Point 6 of `hiring-within-corporate-procedures` (my policy).** I confirm the reading. Point 6 binds the opening of a team vacancy. No team vacancy is opened for a board appointment, so point 6 does not apply to it.
- **Whether Talent acquisition sources the candidates.**
  - Talent acquisition does not source, screen or select candidates for any team. It holds the hiring procedures and the role and pay frameworks that hiring happens within.
  - Preliminary screening and recruiting-partner sourcing sit with Business Support (`bss-people-enablement`), as for any team.
  - Whether an outside search firm is used for a successor CEO or CTO is not recorded. That is a provider choice, not mine.

What I need on my side:

- The appointee holds a published role at its published base pay (Human Resources 11; intake precondition 2).
- No record says whether the successor CEO's or CTO's base pay is set in the role and pay frameworks like any other role, or by the board as part of setting the C-level roles (the board's reserved set names "the C-level roles" and "the profit rules the Management Team is paid under", not base pay).
- That would place pay-setting for two roles, so I don't answer it. It is listed under Open questions below.

## Q-025: does the Employment & separation reader row also carry the main-branch investigation's findings?

**Already settled:** Confirmation 20 (CONFIRMATIONS row 20: rows are drawn "for each reader of the findings ... Employment & separation"). The cartographer drew two separate rows, not one carrying both:

- Management context map, row 158: Compliance to Employment & separation, the outside investigation's findings.
- Row 163: Accounting & financial reporting to Employment & separation, the main branch's findings that concern an employee ("Employment & separation is a reader of the findings in both branches").

**Answer to the part left to Human Resources (Proposal):** `financial-fraud-investigation` open question 3 asks whether Human Resources also investigates the same facts on the main route.

- **The answer is no.** Employment & separation does not reinvestigate the facts. It takes the findings as given and decides any conduct outcome in `mgmt:capability/corrective-outcome-decisions` (Human Resources 5: someone other than the investigator decides).
- Hearing the employee before an outcome is decided is part of deciding, not a second investigation.
- **Work this implies on my side:**
  - `corrective-outcome-decisions` gains a second input row, "Findings of a fraud investigation that concern an employee (main branch)", from Accounting & financial reporting, personal data yes.
  - Its tool design gets the matching input.
  - The cross-domain contract for row 163 is still to be written. Accounting & financial reporting (`mgmt-finance-investor-relations`) owns the exposed side.

## Q-033: does the team keep a copy of a TMLU original it hands to Governance?

**Answer: the copy is the teams' to decide (`bss-team-management`, `pt-management`, and `mgmt-team-management` for the Management Team), and I can live with `bss-team-management`'s Proposal (yes, a copy is kept).** From Employment & separation I need two things, both already in my contracts:

- A termination case never rests on a copy. `termination-decision` guarantee 5 and `mgmt.not-ready.original-tmlu-not-obtained` stay as they are.
- A copy the team keeps is never offered to Employment & separation in place of the original.

How long a copy is kept is policy content (P) for Records management & retention (`bss-data-management-security`). Consistency across the four teams matters to me only for these two points.

## Q-036: who tells a team that a termination case has started and asks for the original TMLU?

**Answer (Proposal): Governance, not Employment & separation.**

- **Why:**
  - Confirmation 2 says Governance receives the original "from the member's team" when a termination case starts, and the person covering the governance role stores it.
  - Employment & separation's operation `mgmt:operation/termination-decision/request-original-tmlu` already asks Governance only.
  - `tmlu-procedure-stewardship`'s error row for `mgmt.not-found.original-tmlu-not-held` already has Governance "ask the member's own team to hand the original over".
  - If Employment & separation asked the team directly, a second custody route would run beside Governance.
- **Rows (for the cartographer; Governance's side needs `mgmt-strategy-governance`):**
  - Governance to each team's Responsibilities & TMLUs: "A termination case concerning a member has started; hand over the original TMLU".
  - This is one row in each of the Business Support, Product Team and Technical context maps, plus a Management row from Governance to the Management Team's Responsibilities & TMLUs.
  - Each is the reverse of the row already drawn from the team to Governance.
  - `bss-team-management` then changes only its input's `from` (it currently names `mgmt:subdomain/employment-separation` as a draft).
- **What the request carries:** only that a case under the TMLU procedures has started and the original is needed. It never carries the grounds.
- **Sequence, and the tension with Product Team Management 15** ("in a termination the team is told when the member is told, never before"):
  - **Proposal:** Employment & separation tells the member that a case that may lead to termination has started before it sends `request-original-tmlu` to Governance. The team therefore never learns of the case before the member does.
  - If adopted, `request-original-tmlu` gains a precondition: "the member has been told the case has started".
  - This is an order, not a rule text. Whether the member is told at case start at all is for The Board to confirm if `pt-management` reads Management 15 differently.
- **Needs agreement from:** `mgmt-strategy-governance` (the operation on its side, in `tmlu-procedure-stewardship.yaml`), and `pt-management` (Management 15).

## Q-043: `mgmt.undecided.competencies-and-technical-skills-framework` and `mgmt.undecided.individual-or-aggregate-outcome`

**Answer: retire both.** `tech-talent-development` has now given its agreement in round 1. The Technical files already record both as retired on their side: `technical-skills-framework.md` open question 1, and the advancement-transfer cross-domain contract, open question 1.

- No Management contract table or tool-design `errors` list cites either code any longer (checked by search; only the `errors.md` rows remain).
- `role-competency-definition` open question 7 asks for a code for "a skills framework that does not fit the competencies". **Proposal:** add no Management code.
  - Under Human Resources 12, the competencies prevail and the framework must fit them.
  - The misfit is raised on the Technical side (`technical-skills-framework` precondition 3, guarantee 6), and `role-competency-definition` takes no framework input to refuse.
  - Open question 7 is then reworded to say so.
- Whether the Management Team must agree the skills framework or only be informed stays Technical entry open question 1. It is not a Human Resources code.

## Q-044: `mgmt.undecided.people-risk-aggregation-level`

**Answer: replace the code; don't retire it with no replacement.** I keep my objection to a bare retirement, but I can live with retirement once a replacement is named.

- **Why:**
  - Risk & Compliance 7 settles the behaviour: a group too small to hide a person is merged or withheld, and the reason is given to Enterprise risk.
  - What stays open is the size below which a group is too small. That is policy content (P), not a team question.
  - The condition itself is still live: it is cited by the `aggregate-people-risk-reporting` and `retention-risk-review` contracts and tool designs, and by the Organizational well-being to Enterprise risk contract. Removing the rows would leave a live condition with no code.
- **Proposal:** a new code, `mgmt.not-permitted.group-too-small-to-report`.
  - **Meaning:** a breakdown or trend would show a group so small it could point to one person. That group is not reported as it stands: it is merged with another or withheld, and the reason is given to Enterprise risk.
  - **Raised by:** `aggregate-people-risk-reporting`, `retention-risk-review`, `organizational-well-being-to-enterprise-risk-aggregate-people-risk`.
  - **Retry:** after change.
  - **Source:** Risk & Compliance 7.
  - `people-risk-aggregation-level` then retires with that replacement named, and the threshold is parked as P in Management open question 13.
- **Same footing (not asked here):** my doubtful `health-and-safety-aggregation-level`, `well-being-aggregation-level` and `engagement-signal-aggregation-level` could take the same replacement later.
- **What would change my mind:** `mgmt-risk-compliance` showing that the merge-or-withhold step is better carried by a guarantee alone, with no error row. I would then accept removal with no replacement.

## Q-048: `leave-administration` to `responsibility-deputy-cover` and to `pt:long-absence-cover`

**Answer (Proposal): change both edges.** Human Resources 16 now has Payroll & benefits send the notice of a long absence and of the return, and `leave-administration` guarantee 7 promises it. The notice is sent by `mgmt:operation/leave-administration/record-long-absence` (output "Notice of a long absence and of the return to the member's team"). This also answers `long-absence-cover` precondition 1, which asks me to name the capability.

1. **`mgmt:capability/leave-administration` `triggers` `mgmt:capability/responsibility-deputy-cover`**, replacing `precedes`.
   - Props: `condition: "only the notice of a long absence (leave-administration guarantee 7); ordinary leave triggers nothing"`; basis Human Resources 16, `leave-administration` guarantee 7, and `responsibility-deputy-cover` precondition 2 and guarantee 4.
   - It is not `requires`, because deputy cover also runs for sudden unavailability and as standing cover with no absence.
   - Needs agreement from `mgmt-team-management`, which offered `triggers` in its notes.
2. **`pt:capability/long-absence-cover` `requires` `mgmt:capability/leave-administration`**, replacing `leave-administration` `precedes` `pt:long-absence-cover`.
   - Basis: Human Resources 16, `leave-administration` guarantee 7, `long-absence-cover` precondition 1, and the Product Team context-map row "Responsibilities & TMLUs | The fact of a long absence ...".
   - `long-absence-cover` is used only for a long absence, so its precondition rests on the notice.
   - The edge lives in the Product Team graph. Needs agreement from `pt-management`.
- **Work implied on my side:**
  - `record-long-absence`: the notice output's `to: "open"` becomes the four teams' Responsibilities & TMLUs subdomains. The open note and tool-design open question 2 are reworded.
  - `leave-administration` contract open question 4 is narrowed to the leave-request notice for planning, which still has no row.
  - The same reasoning applies to `bss:capability/responsibility-cover-planning` and the Technical counterpart, but nobody asked, so I leave them to `bss-team-management` and `tech-team-management`.

## Q-052: Product Team rows with no exact receiving operation (Human Resources' events only)

**The choice of operation is `pt-management`'s.** From my side, the five Management events consumed by `pt:capability/member-selection-and-hiring` all come under `talent-acquisition-to-membership-hiring-procedures-and-hires`, and each carries only what its emitter publishes:

| Event | Fact | What I need from the receiving operation |
| --- | --- | --- |
| `mgmt:event/hiring-procedures/hiring-procedures-published` | The hiring procedures in force | read before a selection is handed over (fits `check-selection-readiness`) |
| `mgmt:event/role-and-pay-frameworks/roles-and-rates-published` | Published roles and base pay rates | read where the role is named (fits `check-selection-readiness` or `hand-over-selected-hire`) |
| `mgmt:event/conditions-of-employment-publication/conditions-published` | The published conditions of employment | read before hand-over (fits `check-selection-readiness`) |
| `mgmt:event/new-hire-intake/hire-approved` | The hire approval | taken by the operation that follows the hand-over; `hand-over-selected-hire` is the only candidate today |
| `mgmt:event/new-hire-intake/hire-declined-on-condition` | The decline and the condition it rests on; nothing beyond the condition | same as above |

The "fits" column is a suggestion, not a choice. `new-member-onboarding` consuming `employee-handed-back` (my notes, Other domains' files) is also `pt-management`'s. Stand aside on every other event in Q-052.

## Q-047 (the doubtful and rejected codes of this domain)

**Answer: keep all of them open, unchanged.** No decision found since my Step 2 notes (`../mgmt-human-resources.md`, "Rejected" and "Doubtful list") settles any of them. By kind:

- **P (policy content):**
  - `pay-and-reward-discretion` (reward beyond base pay)
  - `new-role-request` (speed and "fits")
  - `absence-notice-to-team` (ordinary leave only)
  - `engagement-measurement-method`
  - the aggregation-level codes (see Q-044)
- **E (evidence):** `withholding-facts-not-given`. State withholding law is not in the RAG, and which states apply is open.
- **T, a capability gap:** `workplace-accommodation-request`. Accommodation sits in Organizational well-being (Human Resources 16), but no capability there covers it. A candidate capability would be needed. I don't propose one here because no item asks for it.
- **The doubtful list:** it stays open for the reasons the steward gave.

Q-014: stand aside (no Human Resources file raises `personal-stake-in-decision`). Q-126 and Q-130: stand aside.

## Cross-team conflicts

- **Q-036 against Product Team decision Management 15** (`ontologies/product-team/domain-models/decisions-steward-survey.md` line 90). Asking a team for the original tells it that a case has started.
  - The Proposal above (tell the member first) is meant to avoid a conflict. If `pt-management` reads "the team is told when the member is told" as applying to the termination decision only, nothing conflicts.
  - It would change a specification's outcome (a precondition on `request-original-tmlu`) and the sender of three cross-team rows. It is not parked.

## Open questions and knock-on effects

- **Q-019:** who sets the base pay of a successor CEO or CTO role, the Management Team in the role and pay frameworks or the board as part of setting the C-level roles?
  - Not recorded. It would place a responsibility, so it is for The Board.
  - It changes no journey stage, so park it in the Management domain map's open questions.
- **Files touched if the Proposals are adopted:**
  - New-hire intake (Q-018): `contracts/new-hire-intake.md`, `capabilities/new-hire-intake.md`, `specifications/new-hire-intake.feature` and `tools/operations/new-hire-intake.yaml`.
  - Corrective outcome decisions (Q-025): `contracts/corrective-outcome-decisions.md` and `tools/operations/corrective-outcome-decisions.yaml`.
  - Termination decision (Q-036): `contracts/termination-decision.md` and `tools/operations/termination-decision.yaml`.
  - Aggregate people-risk reporting and retention-risk review (Q-044): `aggregate-people-risk-reporting` and `retention-risk-review` (contracts and tool designs), `organizational-well-being-to-enterprise-risk-aggregate-people-risk.md` and `errors.md`.
  - Leave administration (Q-048): `contracts/leave-administration.md` and `tools/operations/leave-administration.yaml`.
  - Role competency definition (Q-043): `contracts/role-competency-definition.md`, open question 7.
  - Graphs: the Management graph (Q-018 and Q-048 edges) and the Product Team graph (Q-048).
  - Context maps: the Management, Business Support, Product Team and Technical context maps (Q-018 and Q-036 rows).
