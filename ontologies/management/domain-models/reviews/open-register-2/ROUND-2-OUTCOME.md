---
id: mgmt:domain-model/review/open-register-2/round-2-outcome
status: draft
owner: Management Team (Governance)
---

# Second open register: round 2 outcome (consent)

Collated by the knowledge steward on 10 December 2026 from `ROUND-2.md`, `ROUND-2-BRIEF.md` and the 28 files in `round-2/`. **This file settles nothing and invents nothing.** It records, for each of the 101 T items, what each responding agent said in round 2 and whether the responses reach consent. Every wording below is a proposal until The Board's answer is recorded. Where an agent made a condition of consent, the condition is folded into the wording or listed beside the option; the wordings are the candidates and options of `ROUND-2.md` and the agents' own words. Where a response is quoted in the per-item list, the option or wording and the reason are shortened at about 300 characters; the full text is in `round-2/<agent>.md`.

## Results

- **Consent:** every responding agent can live with one wording (Agreed or Already settled items: the candidate, with any wording an agent made a condition folded in; Differ items: the one option or merged wording no agent objects to and every agent named can live with).
- **Consent, choice of options:** more than one option is acceptable to every agent; the options, preferences and conditions are listed and no choice is made here.
- **Unresolved:** some agent objects to every option, or two agents' conditions conflict. No item has this result in this round.
- **No answer:** nobody answered. No item has this result in this round.
- **Not a team question:** an agent said so and nobody contested; the proposed kind (P policy content, R role, E evidence) is recorded and the item is left to its owner.
- Agents who stood aside are not counted against consent. In round 2 the 28 agents gave 225 responses (213 "Can live with", 10 "Stand aside", 1 "Objection", 1 "Not a team question (P)"). The one formal Objection is `pt-customer-experience` on pt2-001, to the first edge of option A only; it is met by the wording in the result (the `requires` edge). Other conditions and objections to particular options are inside the "Can live with" responses and quoted below. Every item received responses from exactly the agents `ROUND-2.md` listed for it (225 responses, no missing and no extra).

## Counts by result

| Result | Items |
| --- | --- |
| Consent | 93 |
| Consent, choice of options | 7 |
| Unresolved | 0 |
| No answer | 0 |
| Not a team question | 1 |
| **All** | **101** |

Of the 93 Consent items, 16 were Differ in round 1 and are resolved to one option or merged wording (mgmt2-013, mgmt2-031, mgmt2-032, mgmt2-038, mgmt2-042, mgmt2-003, mgmt2-004, mgmt2-052, mgmt2-065, bss2-040, bss2-042, tech2-017, tech2-052, pt2-018, pt2-019, pt2-036); the 2 Already settled items (mgmt2-056, pt2-039) are Consent. Of the 24 Differ items, 7 are Consent, choice of options (mgmt2-011, bss2-018, tech2-044, pt2-001, pt2-024, pt2-025, pt2-047) and 1 is Not a team question (mgmt2-059).

| Result | Item ids |
| --- | --- |
| Consent, choice of options | mgmt2-011, bss2-018, tech2-044, pt2-001, pt2-024, pt2-025, pt2-047 |
| Not a team question | mgmt2-059 (proposed kind P) |
| Unresolved | none |
| No answer | none |

## The items

#### mgmt2-008

**Question:** Whether `mgmt:domain/risk-compliance` gets a `relates_to` edge to `mgmt:capability/controller-fraud-outside-investigation`

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [candidate (Option B: no edge)]. The capability's `part_of` `mgmt:subdomain/compliance` already places it in the domain; a domain-level `relates_to` adds nothing (Risk & Compliance 15; open register mgmt-065).

**Result: Consent.** Final wording: Option B: no edge. `mgmt:capability/controller-fraud-outside-investigation` stays `part_of` `mgmt:subdomain/compliance`, and no `relates_to` from `mgmt:domain/risk-compliance` is drawn. (`mgmt-risk-compliance`)

#### mgmt2-009

**Question:** Optional `relates_to` from `mgmt:capability/risk-appetite-setting` to enterprise risk

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [candidate, either props text; I prefer carrying both: `role` as `mgmt-risk-compliance` words it and the note as `mgmt-strategy-governance` words it]. Both texts say the same thing from each side: Governance drafts (and redrafts when a risk cannot be brought within appetite), Enterprise risk gives input and applies (FINAL-SET mgmt-066, mgmt-071).
- `mgmt-strategy-governance`: Can live with [candidate, Option A, carrying `mgmt-risk-compliance`'s props text (`role: "gives the input the appetite is drafted from, and applies the approved appetite; does not originate it"`), basis FINAL-SET mgmt-066 and mgmt-071]. Its text carries the mgmt-071 condition (Board choice), which my note did not; I drop my note wording.

**Result: Consent.** Final wording: Option A: add `mgmt:capability/risk-appetite-setting` `relates_to` `mgmt:subdomain/enterprise-risk`, basis FINAL-SET mgmt-066 and mgmt-071, with props `role: "gives the input the appetite is drafted from, and applies the approved appetite; does not originate it"` (the text of `mgmt-risk-compliance`, which `mgmt-strategy-governance` takes, dropping its own note wording). `mgmt-risk-compliance` would also carry `mgmt-strategy-governance`'s note ("drafts the appetite from Enterprise risk's input, and again when a risk cannot be brought within appetite") beside it, and can live with either; no agent objects to carrying both, so whether the note is added is left to the apply. (`mgmt-risk-compliance`, `mgmt-strategy-governance`)

#### mgmt2-011

**Question:** Deviation kind for the founder-role case (board states the need, defines the vacancy and selects) in `mgmt:journey/mgmt-member-hiring`

**Round 1 status:** Differ

**Round 2 responses:**

- `mgmt-human-resources`: Can live with [B (also A; C only if the steward holds that branches stay limited to `mgmt:journey/suspected-financial-fraud`)]. Close reading: both options record the founder-role case as a branch that rejoins at stage 7, which was my only condition (the hand-over to new-hire intake and employment is unchanged; Team Management 14, open register mgmt-069). ...
- `mgmt-team-management`: Can live with [B (preferred); A also, with one wording change]. Both record the founder-role case as a branch with stage 7 unchanged, as Management DSS Team Management 14 requires. I can live with A only if the omitted stages carry the note "the team gives the board its view" (TM 14), because TM 14 keeps a team step at the need, vacancy and selection; ...

**Result: Consent, choice of options.** Acceptable to both agents: **B** (record the founder-role case as a branch `founder-role` with stage `variants` on stages 1, 3 and 6 whose roles are `mgmt:role/board-member` plus the stage's existing team roles; stage 2 unchanged; stage 7 unchanged; no `omit-capability` deviation) and **A** (the same branch with `omits`). Preferences: `mgmt-team-management` prefers B and accepts A only if the omitted stages carry the note "the team gives the board its view" (Team Management 14); `mgmt-human-resources` takes B's way of showing the branch rather than its own `omits` form, and accepts A. Both state their one condition as met by either: the hand-over to new-hire intake and employment at stage 7 is unchanged and the branch rejoins at 7. **C** (`omit-capability` deviation) is acceptable to both only if The Board holds that branches stay limited to `mgmt:journey/suspected-financial-fraud`. No choice is made here. Left to The Board (as `mgmt-team-management` says): whether `props.branches` may be used beyond the fraud journey and whether `validate_graphs.py` counts a branch shown through stage `variants` alone.

#### mgmt2-013

**Question:** Hand-over text of the trigger of `mgmt:journey/mgmt-code-of-conduct-in-team`

**Round 1 status:** Differ

**Round 2 responses:**

- `mgmt-human-resources`: Can live with [C, preferably merged with B's routes]. I withdraw A: the outcome text belongs in the outcome, not in `hands_to`. C matches Team Management 9 as amended (a concern about the whole Management Team goes to complaint intake in Employment & separation) and Strategy & Governance 14; ...
- `mgmt-strategy-governance`: Can live with [C, or B; with C the board clause reads "a C-level subject, or a mixed complaint, to the board"]. C carries TM 9 (amended: a concern about the whole Management Team goes to Employment & separation), which my B left out; the added words carry S&G 14 (a mixed complaint goes wholly to the board). A as worded omits both recorded routes, so I do not take it.
- `mgmt-team-management`: Can live with [C (preferred); B with one addition]. All three keep the trigger and route a complaint to Governance's intake, as TM 8 (amended) says. B is acceptable if "or about the whole Management Team" is added to the route to complaint intake in Employment & separation, as TM 9 (amended) records; ...

**Result: Consent.** Final wording: Option C, merged with B's routes. `hands_to` of `mgmt:journey/mgmt-code-of-conduct-in-team` (trigger and outcome text stay as they are): a complaint, or a conduct concern the members have not settled, goes to Governance's intake (`mgmt-strategy-governance`); a complaint or concern about someone working in Governance, a disputed personal stake of someone working in Governance, or about the whole Management Team, goes to complaint intake in Employment & separation (`mgmt-human-resources`); a C-level subject, or a mixed complaint, goes to the board; investigation in Employment & separation. Conditions folded in: `mgmt-human-resources` (withdraws A; C merged with B's "mixed complaint goes to the board" and "disputed personal stake" routes); `mgmt-strategy-governance` (the board clause reads "a C-level subject, or a mixed complaint, to the board"; A not taken, as it omits both recorded routes); `mgmt-team-management` ("or about the whole Management Team" to complaint intake in Employment & separation, Team Management 9 as amended). B as collated is acceptable only with that addition.

#### mgmt2-015

**Question:** Whether the Human Resources journeys that hand to the leaver journey name the hold-check stage

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with [candidate]. Either `hands_to` wording works; I prefer the journey id `mgmt:journey/workplace-leaver-recovery` (`mgmt-shared-operations`' form), which replaces termination's "offboarding stages as in voluntary-separation", with my description as its label if one is carried.
- `mgmt-shared-operations`: Can live with [candidate (Option B)]. It merges my round-1 answer and `mgmt-human-resources`'s: Workplace technology & support alone holds the hold check, at stage 5 of `mgmt:journey/workplace-leaver-recovery`, and the Human Resources journeys hand to it. ...

**Result: Consent.** Final wording: Option B as collated: the hold-check stage stays only in `mgmt:journey/workplace-leaver-recovery` (stage 5, "Check for legal holds before any disposal"); `mgmt:journey/voluntary-separation` and `mgmt:journey/termination` hand to it and keep only the one-line hold re-check `gap` (mgmt2-014). The `hands_to` target is the journey id `mgmt:journey/workplace-leaver-recovery` (Shared Operations), replacing termination's "offboarding stages as in voluntary-separation", with `mgmt-human-resources`' description ("Recovering technology from a leaver: access, preservation, the hold check and disposal") as the label if one is carried. (`mgmt-human-resources`, `mgmt-shared-operations`)

#### mgmt2-022

**Question:** Whether a context-map row is drawn for the hand-over from Compliance to Employment & separation in the fraud journey

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with [candidate (either wording)]. Both wordings describe the same row from Compliance to Employment & separation; I can take `mgmt-risk-compliance`'s wording as the sending side's, with its note "Decided 9 December 2026 (open register mgmt-065)".
- `mgmt-risk-compliance`: Can live with [candidate; I take either wording, and prefer "Compliance -> Employment & separation: findings of an outside fraud investigation that concern an employee, for any conduct outcome (controller-implicated branch of suspected-financial-fraud)", note "Decided 9 December 2026 (open register mgmt-065)"]. This merges the two wordings without changing meaning; the hand-over carries findings, and Employment & separation decides the outcome (mgmt2-033).

**Result: Consent.** Final wording: Option A: draw one Management context-map row (table and `.dot`), Compliance to Employment & separation: "Compliance -> Employment & separation: findings of an outside fraud investigation that concern an employee, for any conduct outcome (controller-implicated branch of suspected-financial-fraud)", note "Decided 9 December 2026 (open register mgmt-065)" (the merge `mgmt-risk-compliance` prefers; `mgmt-human-resources` takes either wording and the sending side's). (`mgmt-risk-compliance`, `mgmt-human-resources`)

#### mgmt2-031

**Question:** Who besides Compliance reads the outside investigator's findings

**Round 1 status:** Differ

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with [A, with one wording change: "`mgmt:subdomain/accounting-financial-reporting` receives only the established loss amount and the control failures it must correct, for stage 6, never the findings in full". On the Governance part (told only, or the findings in full) I can live with A or B.]. Stage 6 of `mgmt:journey/suspected-financial-fraud` is "Correction of controls and booking of the loss", so the books need the control failures as well as the amount. Without them Accounting & financial reporting cannot correct the controls. ...
- `mgmt-risk-compliance`: Can live with [A; and B if merged into A as: "Governance receives the findings to report them to the board through `mgmt:capability/board-reporting` and acts on none of them"; ...]. Governance's reason (the board must see findings on its Financial controller; S&G 8 by analogy) is sound oversight; my concern is only that Governance does not become a reader that acts or investigates (FINAL-SET mgmt-065 keeps the investigation under Compliance). The other readers stay as in A.
- `mgmt-strategy-governance`: Can live with [A, with one wording change: "Governance is told through `mgmt:capability/board-reporting` that an investigation of the Financial controller is open and, when it closes, the result (the established loss and the control failures found) goes to the board through board reporting"]. Withdrawing B: other readers are Compliance's to set (FIR 9 amended, mgmt-065). The change is needed because board reporting carries control findings (graph description of `board-reporting`) and the outside auditor reports to the board (S&G 8); ...

**Result: Consent.** Final wording: Option A, with two changes: (1) `mgmt:subdomain/accounting-financial-reporting` receives only the established loss amount and the control failures it must correct, for stage 6, never the findings in full (`mgmt-finance-investor-relations`, accepted by `mgmt-risk-compliance`); (2) Governance is told through `mgmt:capability/board-reporting` that an investigation of the Financial controller is open and, when it closes, the result (the established loss and the control failures found) goes to the board through board reporting (`mgmt-strategy-governance`, which withdraws B). The other readers stay as in A: Employment & separation (conduct outcome), Disputes & claims (a claim or an insurance claim) and Enterprise risk (the loss and the risk entry), each receiving only what it must act on; Existing investor relations gets only what Governance releases under the disclosure policy. `mgmt-finance-investor-relations` can live with A or B on the Governance part. `mgmt-risk-compliance` can live with B if merged into A as "Governance receives the findings to report them to the board through board-reporting and acts on none of them"; it did not answer `mgmt-strategy-governance`'s exact words, but its one concern (Governance must not become a reader that acts or investigates) is not touched by them.

#### mgmt2-032

**Question:** Whether the outside-investigation route covers others in Accounting & financial reporting

**Round 1 status:** Differ

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with [A (the route covers anyone in Accounting & financial reporting)]. I withdraw my round-1 answer. Finance & Investor Relations 9, as amended in review (`decisions-steward-survey.md`, line 30), already sends every finding that implicates someone in Accounting & financial reporting to Compliance and an outside investigator. ...
- `mgmt-risk-compliance`: Can live with [A only]. FIR 9, amended in review and confirmed (`decisions-steward-survey.md` line 30), says a finding that implicates "someone in Accounting & financial reporting" passes to Compliance by named hand-over and Compliance has it investigated by an outside investigator; B narrows a Board-confirmed decision. ...

**Result: Consent.** Final wording: Option A: Settled by Finance & Investor Relations 9, amended in review (`ontologies/management/domain-models/decisions-steward-survey.md`, line 30; found): a finding that implicates someone in Accounting & financial reporting passes to Compliance by named hand-over, and Compliance has it investigated by an outside investigator. So the route covers anyone in Accounting & financial reporting, not only the Financial controller (the register's option B). (`mgmt-risk-compliance`, "Already settled") `mgmt-finance-investor-relations` withdraws its round-1 answer (B) and takes A (Finance & Investor Relations 9 as amended, `decisions-steward-survey.md` line 30); `mgmt-risk-compliance` accepts A only (B would narrow a Board-confirmed decision; it could live with B only if The Board amended Finance & Investor Relations 9).

#### mgmt2-033

**Question:** Whether the outside investigation joins Human Resources' investigation

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with [candidate]. It matches my round 1 answer: Employment & separation acts on the findings through `mgmt:capability/corrective-outcome-decisions` or a referral to the reserved termination decision, without re-investigating, and the investigator does not decide employment.
- `mgmt-risk-compliance`: Can live with [candidate (Option B)]. Same as my round 1 answer; it keeps the investigator out of employment decisions and Human Resources out of re-investigating.

**Result: Consent.** Final wording: Option B: the outside investigation stays apart from Human Resources' investigation. Its findings go to Employment & separation (the row of mgmt2-022), which decides any conduct outcome on them (`mgmt:capability/corrective-outcome-decisions`; an outcome short of termination, or a referral to the reserved termination decision through `mgmt:journey/termination`). Human Resources does not re-investigate the same facts, does not instruct or join the outside investigator, and the investigator does not decide employment. (`mgmt-risk-compliance`, `mgmt-human-resources`)

#### mgmt2-037

**Question:** The context-map row by which the approved risk appetite reaches Enterprise risk

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [candidate; I prefer the `mgmt-strategy-governance` wording ("the risk appetite the board has approved, and each revision, from risk-appetite-setting; Enterprise risk applies it and does not originate it")]. It is more complete than mine (it carries revisions) and says the same thing (FINAL-SET mgmt-066, mgmt-071); row 42 stays.
- `mgmt-strategy-governance`: Can live with [candidate, Option A, either wording; preferred merged: "the risk appetite Governance set and the board approved, and each revision, from `mgmt:capability/risk-appetite-setting`; Enterprise risk applies it and does not originate it"]. Both wordings carry FINAL-SET mgmt-066 and the mgmt-071 condition; row 42 stays.

**Result: Consent.** Final wording: Option A: draw a new Management context-map row (table and `.dot`) Governance to Enterprise risk: "the risk appetite Governance set and the board approved, and each revision, from `mgmt:capability/risk-appetite-setting`; Enterprise risk applies it and does not originate it"; basis open register mgmt-066 and mgmt-071. Row 42 (Enterprise risk to Governance, reporting) stays. (`mgmt-strategy-governance`'s wording merged as it proposes; `mgmt-risk-compliance` prefers that wording to its own.)

#### mgmt2-038

**Question:** Journey stage that uses `risk-appetite-setting`

**Round 1 status:** Differ

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [A or C (I prefer A)]. C is consistent with FINAL-SET mgmt-066 (the appetite is drafted again when a risk cannot be brought within appetite), provided the stage 4 use is the revision Governance drafts and Enterprise risk still does not originate the appetite; with that, stage 4's gap can go under either option.
- `mgmt-strategy-governance`: Can live with [A, with one added clause: "a risk that cannot be brought within appetite reaches Governance on row 42 as Enterprise risk's report, and the revision is drafted at stage 2 of `delegated-limit-setting` or as a separate act of `risk-appetite-setting`, not inside stage 4"]. Withdrawing C: `mgmt-risk-compliance` is right that using the setting inside Enterprise risk's assessment would blur the mgmt-071 condition. The clause keeps the revision trigger of FINAL-SET mgmt-066 visible; if it is already carried by row 42's wording, A as worded is enough.

**Result: Consent.** Final wording: Option A, with one added clause: `mgmt:journey/delegated-limit-setting` stage 2 ("Risk and capital input") uses `mgmt:capability/risk-appetite-setting`; it is not used in `mgmt:journey/enterprise-risk-reporting-cycle`, whose stage 4 reads the approved appetite (row of mgmt2-037) and loses its gap. Added clause (`mgmt-strategy-governance`): "a risk that cannot be brought within appetite reaches Governance on row 42 as Enterprise risk's report, and the revision is drafted at stage 2 of `delegated-limit-setting` or as a separate act of `risk-appetite-setting`, not inside stage 4"; `mgmt-strategy-governance` says A as worded is enough if row 42's wording already carries it. `mgmt-strategy-governance` withdraws C. `mgmt-risk-compliance` prefers A and could live with C only if the stage 4 use were Governance's revision, which the clause makes unnecessary.

#### mgmt2-042

**Question:** Where the later review of an emergency decision sits

**Round 1 status:** Differ

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [B (and A); wording needed for B: "Enterprise risk hands Governance the record of the binding decisions at closure, and the review's findings return to Enterprise risk for the risk register and the continuity plan"]. Governance's reason, that the subdomain that declared and coordinated the emergency should not review the decisions taken in it, matches the self-review principle the team applied in FIR 9 ("nobody investigates a complaint about themselves"), so I withdraw my preference for A. ...
- `mgmt-strategy-governance`: Can live with [A, provided the review's result reaches the board through `mgmt:capability/board-reporting` (as A's "to Governance over row 42 for the board" states)]. Withdrawing B: the binding decisions are the CEO's or the CTO's (DM, emergencies that cannot wait), not Enterprise risk's, so Enterprise risk reviewing them is not reviewing its own decision. Who reviews stays a role question (parked).

**Result: Consent.** Final wording: Option A: the later review of the binding decisions sits in Enterprise risk, in `mgmt:capability/emergency-declaration-and-coordination` (add an operation `record-binding-decision-review`, after `record-emergency-closure`), used at stage 7 of `mgmt:journey/cross-team-emergency`; the review's result goes to Governance over row 42 for the board and reaches the board through `mgmt:capability/board-reporting` (the proviso of `mgmt-strategy-governance`, which A's "to Governance over row 42 for the board" already states). Who reviews stays a role question (parked). Position swap noted: `mgmt-risk-compliance` now prefers B (Governance holds the review, with its added clause that Enterprise risk hands Governance the record of the binding decisions at closure and the findings return to Enterprise risk for the risk register and the continuity plan) and can also live with A; `mgmt-strategy-governance` withdraws B (the binding decisions are the CEO's or the CTO's, not Enterprise risk's, so Enterprise risk does not review its own decision) and takes A. A is therefore the only option every agent can live with.

#### mgmt2-054

**Question:** Whether an exception to a standard has conditions, an end date and a review at lapse

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [candidate (Option A, with `mgmt-shared-operations`' narrowing of `mgmt.undecided.exception-register-and-review` to the maximum length and review interval)]. No exception is open-ended, and its risk entry closes or is reassessed with it; the length and interval are policy content (P) and are not answered here.
- `mgmt-shared-operations`: Can live with [candidate (Option A)]. It is my round-1 answer plus Enterprise risk's closing or reassessing of its risk entry, and that addition is on Risk & Compliance's side. The maximum length and review interval remain policy content under `mgmt.undecided.exception-register-and-review`, which the candidate narrows to those two points.

**Result: Consent.** Final wording: Option A: every exception that `mgmt:capability/standards-exception-and-non-conformance-handling` grants records its conditions (or "none beyond the stated scope"), an end date, and a review at lapse; at lapse the exception ends unless renewed (or the review turns it into a change to the standard), and Enterprise risk's risk entry for it is closed or reassessed with it. No exception is open-ended. `mgmt-shared-operations` adds: narrow `mgmt.undecided.exception-register-and-review` to the maximum length and review interval, which are policy content. (`mgmt-risk-compliance`, `mgmt-shared-operations`) `mgmt-shared-operations`' narrowing of `mgmt.undecided.exception-register-and-review` to the maximum length and the review interval is already in the candidate; both lengths are policy content (P) and are not answered here.

#### mgmt2-060

**Question:** Whether the reserved-matters list is policy content

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with [candidate (Option B)]. Matches my round-1 answer; DSS S&G 1, TM 12, FINAL-SET mgmt-085 and mgmt-088.
- `mgmt-team-management`: Can live with [candidate]. Matches TM 12 and FINAL-SET mgmt-085: Governance keeps the classification on the executive decision list and the board approves a change; "weighty enough" stays policy content (mgmt2-061).

**Result: Consent.** Final wording: Option B: the reserved set is a decision list and not separate policy content: Governance keeps the classification on the executive decision list (`mgmt:capability/executive-decision-list`) and the board approves a change; which matters are "weighty enough" stays policy content (mgmt2-061) and is not answered here. (`mgmt-strategy-governance`, `mgmt-team-management`)

#### mgmt2-097

**Question:** Whether the fraud journey's stage 5 also replaces `financial-fraud-investigation` on the Financial controller route

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with [candidate (including removing the stage 5 gap)]. Same as my round-1 answer. On that branch, Accounting & financial reporting's own investigation capability stays out of the route (FINAL-SET mgmt-065).
- `mgmt-risk-compliance`: Can live with [candidate (Option A, with the stage 5 gap removed)]. Matches FINAL-SET mgmt-065 and the branch method adopted in CONFIRMATIONS for the fraud journey.

**Result: Consent.** Final wording: Option A: on branch `controller-implicated` of `mgmt:journey/suspected-financial-fraud`, add a branch `uses` edge at `stage: 5` to `mgmt:capability/controller-fraud-outside-investigation` with `replaces: mgmt:capability/financial-fraud-investigation`; `mgmt-risk-compliance` adds: also remove the stage 5 gap. (`mgmt-finance-investor-relations`, `mgmt-risk-compliance`)

#### bss2-001

**Question:** Reorder stages 3 and 4 of `bss:journey/new-member-onboarding` so needs are identified before responsibilities are allocated and commitments negotiated; the journey has no needs stage

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with [candidate]. It carries out Business Support "Coaching & Advice 5" (needs identified before responsibilities are allocated and commitments negotiated) and matches `bss:journey/tmlu-establishment-for-new-member`; typed edges and review notes citing this journey's old stage numbers take the same renumbering.

**Result: Consent.** Final wording: Option A. In `bss:journey/new-member-onboarding`, insert a new stage 3 "Identification of the needs the member's TMLU must cover" (roles: `bss:role/tmlu-facilitator`), move the `uses` edge to `bss:capability/tmlu-needs-identification` from stage 3 to the new stage 3, and renumber the later stages and their `uses` edges by one: allocation of first responsibilities becomes 4 (`responsibility-allocation`, `consensus-decision-making`), negotiation and recording of the first TMLU becomes 5 (`tmlu-negotiation`, `tmlu-record-keeping`, `tmlu-commitment-negotiation-support`), inclusion in the work plan becomes 6 (`work-to-commitment-matching`, `team-work-planning`). (`bss-coaching-advice`)

**Knock-on:** Typed edges and review notes that cite the journey's old stage numbers take the same renumbering (`bss-coaching-advice`).

#### bss2-047

**Question:** Whether `materials-release-under-revision` is raised when a release marked under revision is read

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-people-enablement`: Can live with [candidate (C: notice, not a refusal)]. My own round 1 answer, unchanged. The "under revision" mark is already exposed with every release in `bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training` (People Enablement 5), so the read succeeds with the mark and a notice: people-practice materials enable and never gate a team.

**Result: Consent.** Final wording: C: `bss.not-ready.materials-release-under-revision` is returned as a notice, not a refusal, on every read of a release marked "under revision". The operation `read-current-materials` in `tools/operations/hiring-and-interviewing-training.yaml` and `tools/operations/onboarding-and-feedback-materials.yaml` lists the code as a notice. The read succeeds and returns the release with its mark. Set the code's "Retry?" column in `errors.md` to "no" and its "caller does next" to "Uses the release knowing it is under revision, or waits for the revised release." (`bss-people-enablement`)

#### bss2-054

**Question:** Which stage of `bss:journey/new-service-introduction` is split (decision Service Management 5)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-service-management`: Can live with [candidate (Option A)]. It is my own round 1 answer: decision Service Management 5 is met by keeping the standards check (stage 5) before the service agreement (stage 6), so no stage of `bss:journey/new-service-introduction` needs to be split.

**Result: Consent.** Final wording: Option A: no stage of `bss:journey/new-service-introduction` is split; stage 5 "Check of the service against the service standards" stays before stage 6 "Agreement of the service in the service agreements", and nothing else changes. (`bss-service-management`)

#### bss2-060

**Question:** Whether Data Management & Security agrees that an AI agent reads only commitment facts

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with [candidate]. It matches my round-1 answer. Naming `work-to-commitment-matching` as the place the agent proposes matches, reading through `read-commitment-facts` of `tmlu-record-keeping`, is correct. The access grant limited to that one operation and recorded in Identity & access management is the safeguard my side needs.
- `bss-team-management`: Can live with [candidate]. It is my round 1 answer and `bss-data-management-security`'s together, and it follows Business Support `decisions-steward-survey.md` Team Management 8 (matching reads commitment facts only, never TMLU content; an AI agent may propose).

**Result: Consent.** Final wording: A, agreed: an AI agent that proposes matches in `bss:capability/work-to-commitment-matching` reads only commitment facts (capacity and availability) through `read-commitment-facts` of `bss:capability/tmlu-record-keeping`, never TMLU content, under an access grant limited to that operation and recorded in Identity & access management. `bss-team-management` adds: record it as Business Support's decision and replace the "agreement not recorded" notes in both contracts, the catalog entry and the `open_note` of `read-commitment-facts`. (`bss-data-management-security`, `bss-team-management`) Both agents agree the grant is limited to that one operation and recorded in Identity & access management (`bss-data-management-security`).

#### tech2-001

**Question:** New capability `ambiguity-criteria-writing` `requires` `domain-modeling-and-context-mapping-method`: keep or drop the edge

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-ai-agent-engineering`: Can live with [candidate (Option B)]. Same as my round 1 answer and `tech-knowledge-engineering`'s: the criteria are written from the domain-agent method, not from the context-mapping method, so the `requires` edge has no basis.
- `tech-knowledge-engineering`: Can live with [candidate (Option B)]. Same as my round 1 answer: the criteria are a domain-agent reading aid, not a product of the domain-modelling method, so the `requires` edge overstates the dependency.

**Result: Consent.** Final wording: Option B: drop the edge `tech:capability/ambiguity-criteria-writing` `requires` `tech:capability/domain-modeling-and-context-mapping-method`; no other edge is added. (`tech-ai-agent-engineering`, `tech-knowledge-engineering`)

#### tech2-002

**Question:** Widen `tech.not-ready.ambiguity-criteria-not-written` to 'reading criteria not yet approved', or keep two codes

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-ai-agent-engineering`: Can live with [candidate (Option A, two codes)]. Same as my round 1 answer: "not written" (raised by `ambiguity-detection`) and "written but not approved" (raised by `ambiguity-criteria-writing`) are different states with different remedies.
- `tech-knowledge-engineering`: Can live with [candidate (Option A)]. Same as my round 1 answer: two codes keep "not written" and "written, not approved" apart, which is what each raising capability can actually tell.

**Result: Consent.** Final wording: Option A: keep two codes. `tech.not-ready.ambiguity-criteria-not-written` stays narrow (the criteria have not been written; raised by `ambiguity-detection`), and `tech.not-ready.ambiguity-criteria-not-approved` covers criteria written but not approved (raised by `ambiguity-criteria-writing`). (`tech-ai-agent-engineering`, `tech-knowledge-engineering`)

#### tech2-004

**Question:** Stage 2 gap of `tech:journey/agent-incident-learning` (and the stage 2 agreement it needs from the delivery agent): keep the gap for the move to Automation & agent tooling, or remove it

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-ai-agent-engineering`: Can live with [candidate (Option A), with `tech-delivery-practices-tooling`'s wording]. Same substance as my wording; I prefer its text because Incident practice guidance is that agent's capability, and it says where the findings come in. I can also live with my own wording, so either may be used.
- `tech-delivery-practices-tooling`: Can live with [Option A, with `tech-ai-agent-engineering`'s wording ("Findings about an AI agent, its tools or its model go into Incident practice guidance (Delivery Practices & Tooling 3). ...]. Same substance as my round 1 wording, and the journey is `tech-ai-agent-engineering`'s, so its text is the one to keep (close reading: I take its wording to settle the item). I can also live with my own wording if that agent prefers it.

**Result: Consent.** Final wording: Option A, with the wording of `tech-ai-agent-engineering` (the journey's agent; `tech-delivery-practices-tooling` takes it to settle the item): keep a gap at stage 2 ("Sharing of the findings with the Technical Team") of `tech:journey/agent-incident-learning`: "Findings about an AI agent, its tools or its model go into Incident practice guidance (Delivery Practices & Tooling 3). No context-map row carries them from Reliability & observability practices to Automation & agent tooling for the analysis at stage 3." Keep the stage 2 `uses` of `tech:capability/incident-practice-guidance`; add no `uses` of `pt:capability/innovation-sharing`.

#### tech2-019

**Question:** No operation records a matter being sent to The Board with each member's position: add one or not

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-team-management`: Can live with [candidate (Option A, **Proposal**)]. It is my own round 1 answer. It carries FINAL-SET tech-066 (status quo stands, matter to The Board with each member's position) into a tool-design operation. The caller role stays a candidate and is not an agreed role.

**Result: Consent.** Final wording: Option A. **Proposal:** add `tech:operation/escalation-to-management/record-board-referral` (kind command; `ai_agent: none`; caller `tech:role/consensus-facilitator`, candidate) to `ontologies/technical/tools/operations/escalation-to-management.yaml`: inputs the returned matter, the escalation outcome already recorded and each member's position (from `tech:subdomain/consensus-decisions-escalation`); outputs the matter with each member's position to `mgmt:role/board-member` and "status quo stands, matter with The Board" to the team; guarantee 10 of the contract; errors `tech.not-found.no-escalated-issue`. Then remove "no operation records that hand-over to The Board" from the `record-escalation-outcome` open note and run `generate_tools.py`. (`tech-team-management`)

#### tech2-021

**Question:** Whether `ontology-check-integration` and `mandatory-change-tooling` get their own `issue-fault-warning` operation (E&I 4), or the warning stays a guarantee

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-delivery-practices-tooling`: Can live with [candidate]. It is my round 1 answer (Option A): the two capabilities get an `issue-fault-warning` command modelled on `pipeline-tooling-provision`'s, citing ontology-check-integration guarantee 9 and mandatory-change-tooling guarantee 10, with packaged innovations left to `adopter-fault-notification`.
- `tech-experimentation-innovation`: Can live with [candidate (Option A)]. It is the option I gave in round 1. The two operations are modelled on `pipeline-tooling-provision/issue-fault-warning`, and packaged innovations still go to `adopter-fault-notification` in Packaging & dissemination, so nothing moves out of my subdomains.
- `tech-knowledge-engineering`: Can live with [candidate (Option A)]. The fault warnings sit on the Delivery side's operations for the published checks; my validation tooling (`publish-consistency-checks`, `publish-coverage-tooling`, `publish-freshness-tooling`) is unchanged and no second register is created.

**Result: Consent.** Final wording: Option A: add a command `issue-fault-warning` to `ontologies/technical/tools/operations/ontology-check-integration.yaml` and to `mandatory-change-tooling.yaml`, modelled on `tech:operation/pipeline-tooling-provision/issue-fault-warning` (same purpose, same use of the one register, same approval, exclusion of packaged innovations, which go to `adopter-fault-notification`); each cites a guarantee in its contract (`tech-delivery-practices-tooling`: ontology-check-integration guarantee 9, mandatory-change-tooling guarantee 10, worded as pipeline-tooling-provision's guarantee 8); then run `generate_tools.py`. Details of the output and approval are in `tech-delivery-practices-tooling`'s answer. (`tech-delivery-practices-tooling`, `tech-experimentation-innovation`)

#### tech2-022

**Question:** Which operations carry KE 3 (direct tools route to Catalog stewardship) and KE 6 (shared non-adoption)

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-delivery-practices-tooling`: Stand aside. KE 3 and KE 6 are carried by Knowledge Engineering's own operations; `pipeline-ontology-checks` keeps only the CI/CD route, which the candidate leaves unchanged for my domain.
- `tech-knowledge-engineering`: Can live with [candidate]. My round 1 answer: KE 3 is carried by the three existing publish operations (each outputs to `pt:subdomain/catalog-stewardship-change-control`), and KE 6 by the new `record-shared-non-adoption` command, never counted as an adoption (contract guarantee 6).

**Result: Consent.** Final wording: KE 3: no new operation. The direct route to Catalog stewardship & change control on "ontology validation tooling" is carried by the existing `tech:operation/ontology-coverage-measurement/publish-coverage-tooling`, `tech:operation/ontology-freshness-measurement/publish-freshness-tooling` and `tech:operation/ontology-consistency-checking/publish-consistency-checks` (each outputs to `pt:subdomain/catalog-stewardship-change-control`); `pipeline-ontology-checks` keeps only the CI/CD route, and its open question that "no operation is designed for the second route" is reworded to name those three. KE 6: add the command `tech:operation/model-adoption-record/record-shared-non-adoption` to `tech:capability/model-adoption-record` (deterministic, caller `tech:role/semantic-registry-curator`), input "a decision not to adopt, with its reason, that the team chose to share" from `pt:subdomain/domain-modeling-context-mapping` (the Product Team's `record-adoption-decline`), output to `tech:subdomain/shared-semantic-model-registry`, never recorded as an adoption (contract guarantee 6). (`tech-knowledge-engineering`)

#### tech2-025

**Question:** Edge showing that the approval of a version in `domain-agent-method-release` waits on the missed-ambiguity test

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-ai-agent-engineering`: Can live with [candidate (draw no edge)]. My round 1 answer: both the test and the approval sit in `tech:capability/ambiguity-detection`, so an edge would point the capability at itself; stage order and guarantee 7 of `contracts/ambiguity-detection.md` already carry the wait.

**Result: Consent.** Final wording: Draw no edge. The approval of a version and the missed-ambiguity test both belong to `tech:capability/ambiguity-detection`: the test is stage 5 of `tech:journey/domain-agent-method-release`, and the approval belongs to the capability's own approve operation. A capability-to-capability edge would point the capability at itself. The wait is already carried by stage order (stage 5 comes before the stewards check and publication) and by `contracts/ambiguity-detection.md` (guarantee 7, error `tech.not-ready.method-version-not-trialled-and-tested`). (`tech-ai-agent-engineering`)

#### tech2-028

**Question:** Rename operation `approve-design-system-release` of `design-system-maintenance` (it is the design-quality check, not the release approval)

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with [candidate]. It is my own answer. It rests on `FINAL-SET.md` tech-048: design-system maintenance checks design quality, and the release is approved in `component-maintenance-and-release`. The knock-on work from round 1 still applies: the operation's output and the event `design-system-released` move to `component-maintenance-and-release`.

**Result: Consent.** Final wording: Rename `tech:operation/design-system-maintenance/approve-design-system-release` to `tech:operation/design-system-maintenance/record-design-quality-check` (permission `tech:permission/design-system-maintenance/record-design-quality-check`), purpose "Record the Design system steward's check of a drafted change for design quality and consistency, before the release approval in Component maintenance and release"; then run `generate_tools.py`. (`tech-architecture-standards`)

**Knock-on:** The operation's output and the event `design-system-released` move to `component-maintenance-and-release` (`tech-architecture-standards`).

#### tech2-030

**Question:** Whether the drafting operation in `backup-and-recovery-requirements-proposal.yaml` moves wholesale to `backup-and-recovery-practice` or stays

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with [candidate]. `tech-delivery-practices-tooling` and I gave the same answer. It rests on `FINAL-SET.md` tech-042: Reliability & observability practices drafts the requirements, and the proposal capability only submits them.
- `tech-delivery-practices-tooling`: Can live with [candidate]. It is my round 1 answer: `backup-and-recovery-practice/propose-backup-recovery-requirements` already holds the drafting in Reliability & observability practices, so the duplicate operation goes and its inputs merge; the continuity-plan input stays open.

**Result: Consent.** Final wording: Option A, carried as a merge: remove `tech:operation/backup-and-recovery-requirements-proposal/propose-backup-requirements-draft` and its permission; `tech:operation/backup-and-recovery-practice/propose-backup-recovery-requirements` already does the drafting and takes over its inputs not yet there (backup and recovery patterns from `tech:subdomain/reference-architectures-patterns`; security and privacy policies from `tech:subdomain/technical-standards`; the approved requirements in force from `mgmt:subdomain/standards`, for a revision; the continuity-plan input stays open). `approve-backup-requirements-proposal` then reads the draft from `tech:subdomain/reliability-observability-practices` after Business Support's review. (`tech-architecture-standards`, `tech-delivery-practices-tooling`)

#### tech2-034

**Question:** Code for the placeholders 'Code to be defined', 'code to add' or 'No code is defined' left in contracts (`cross-context-validation`, `cross-team-migration-method`, `practical-experimentation`, `sandbox-provisioning` (2 rows) and others; 16 lines in 10 Technical contracts)

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-ai-agent-engineering`: Can live with [candidate]. My line (`cross-context-validation`, new `tech.not-ready.agent-tooling-not-used-beyond-origin`, a Proposal) is agreed with `tech-experimentation-innovation`; the other agents answer only for their own lines, and the lines of `tech-architecture-standards` are for that agent, not me.
- `tech-architecture-standards`: Can live with [candidate, adding my two lines]. I can live with the other agents' codes for their own lines, and they do not touch mine. My lines are rows 93 and 94 of `ontologies/technical/knowledge-catalog/contracts/standards-proposal-drafting.md`. **Proposal:** row 93 uses a new code, `tech.declined.innovation-not-a-proven-pattern` (guarantee 9). ...
- `tech-delivery-practices-tooling`: Stand aside. None of the 10 contracts with placeholder codes belongs to Delivery Practices & Tooling; each owning agent answers for its own lines.
- `tech-experimentation-innovation`: Can live with [candidate]. My lines (`practical-experimentation`, `cross-context-validation`, `cross-team-migration-method`, `sandbox-provisioning` rows 1 and 2) are as I answered, and the new codes stay labelled **Proposal**. The other agents' lines do not overlap mine. The lines owned by `tech-architecture-standards` are for that agent to answer.
- `tech-talent-development`: Can live with [candidate]. My two lines (`practical-experimentation` reusing `tech.not-ready.researcher-has-not-agreed-to-host`; `tmlu-negotiation` reusing `tech.not-ready.development-plan-not-agreed` and the widened `tech.not-ready.member-has-no-mentor`) are in it as I gave them, and the other agents' codes do not touch Talent Development contracts; ...
- `tech-team-management`: Can live with [candidate]. My lines (`team-work-planning`, `membership-change-handling`, `tmlu-negotiation` line 80, `tmlu-record-keeping`, `conduct-and-conflict-of-interest-application`) are taken as I answered them. ...

**Result: Consent.** Final wording: Each agent answers for its own contract lines only, and the answers do not overlap or conflict. `practical-experimentation`: reuse `tech.not-ready.researcher-has-not-agreed-to-host` (`tech-experimentation-innovation`, `tech-talent-development`). `cross-context-validation`: new `tech.not-ready.agent-tooling-not-used-beyond-origin` (`tech-ai-agent-engineering`, `tech-experimentation-innovation`; **Proposal** wording of the first). `cross-team-migration-method`: new `tech.not-ready.migration-method-late-for-fixed-date` (`tech-experimentation-innovation`, **Proposal**). `sandbox-provisioning` row 1: new `tech.declined.person-sandbox-access-not-granted-here`; row 2: new `tech.not-ready.lab-access-not-granted` (`tech-experimentation-innovation`, **Proposal**). `tmlu-negotiation`: reuse `tech.not-ready.development-plan-not-agreed` and `tech.not-ready.member-has-no-mentor`, widened (`tech-talent-development`). `team-work-planning`, `membership-change-handling`, `tmlu-negotiation` line 80, `tmlu-record-keeping`, `conduct-and-conflict-of-interest-application`: the codes listed in `tech-team-management`'s answer (new codes `tech.declined.move-not-agreed-by-member` and `tech.not-ready.too-few-members-to-decide` are **Proposals**). The lines owned by `tech-architecture-standards` are covered by no one in round 1 (see "Assigned but not covered"). (`tech-ai-agent-engineering`, `tech-experimentation-innovation`, `tech-talent-development`, `tech-team-management`; `tech-delivery-practices-tooling` stands aside) `tech-architecture-standards` adds its two lines as **Proposals** (rows 93 and 94 of `ontologies/technical/knowledge-catalog/contracts/standards-proposal-drafting.md`): row 93 (guarantee 9) uses a new code `tech.declined.innovation-not-a-proven-pattern`; row 94 (precondition 6, guarantee 8) uses a new code `tech.not-ready.binding-teams-not-heard`; `tech.undecided.innovation-to-standard-route-not-decided` and `tech.undecided.standards-consultation-before-submission` go on the steward's retirement list under the mgmt-099 rule. It proposes no code for the "No code is defined" notes for a request to build the billing service (`billing-service-sourcing.md`, `build-or-buy-evaluation.md`), which are not table rows in the 10 contracts. No agent objects to these lines. `tech-delivery-practices-tooling` stands aside.

**Knock-on:** Two new codes proposed and two `undecided` codes to retire (`tech-architecture-standards`).

#### tech2-041

**Question:** Who runs the ontology check in a Technical Team trial or pattern on a sample application (result is marked 'ontology check missing')

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-experimentation-innovation`: Can live with [candidate]. It is my round-1 answer. Knowledge Engineering runs the check, and `technology-transfer-experiments` and `portability-pattern-capture` only read the result. It still needs agreement from `tech-knowledge-engineering`, and which role runs the check stays parked as a role question (R).
- `tech-knowledge-engineering`: Can live with [candidate]. Where a catalog exists, the check uses Ontology quality & validation tooling (`ontology-consistency-checking`, `ontology-coverage-measurement`), as at stage 4 of `tech:journey/migration-method-development`; a Technical Team trial is lab work, not production, so this fits "owns practices and tooling, runs nothing in production". ...

**Result: Consent.** Final wording: Where a catalog exists, the ontology check in a Technical Team trial or pattern is run by `tech:capability/ontology-consistency-checking` and `tech:capability/ontology-coverage-measurement` (Knowledge Engineering), as at stage 4 of `tech:journey/migration-method-development`. `tech:capability/technology-transfer-experiments` and `tech:capability/portability-pattern-capture` only read the result and run no check of their own. Which role runs it is a role question (R, parked). Needs agreement from `tech-knowledge-engineering`. (`tech-experimentation-innovation`)

#### tech2-042

**Question:** Which capability of Generalization & validation generalizes a pattern (open question 2 of `portability-pattern-capture`)

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-experimentation-innovation`: Can live with [candidate]. It is my round-1 answer. The existing edge `portability-pattern-capture` `requires` `innovation-generalization` already carries it, so no new edge is needed.

**Result: Consent.** Final wording: `tech:capability/innovation-generalization` generalizes a portability pattern out of one team's terms. The existing edge `tech:capability/portability-pattern-capture` `requires` `tech:capability/innovation-generalization` carries it, so no new edge is needed. Close open question 2 of `portability-pattern-capture` by naming it. (`tech-experimentation-innovation`)

#### tech2-047

**Question:** Whether `product-ontology-guideline-drafting` stays related to Standards directly now that it `precedes` `standards-proposal-drafting`

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with [candidate]. `tech-knowledge-engineering` and I gave the same answer. It rests on `FINAL-SET.md` tech-043: there is one submitter to Standards, `standards-proposal-drafting`.
- `tech-knowledge-engineering`: Can live with [candidate (Option B)]. Same as my round 1 answer: the route to Standards goes through `standards-proposal-drafting` (Architecture & Standards); a direct `relates_to` would bypass it.

**Result: Consent.** Final wording: Option B: remove the edge `tech:capability/product-ontology-guideline-drafting` `relates_to` `mgmt:subdomain/standards`; the route to Standards is the existing edge `product-ontology-guideline-drafting` `precedes` `tech:capability/standards-proposal-drafting`, which `relates_to` `mgmt:subdomain/standards`. The existing `precedes` `mgmt:capability/standards-publication-and-versioning` stays. (`tech-architecture-standards`, `tech-knowledge-engineering`)

#### tech2-054

**Question:** Owner's agreement to the reworded specifications of `commitment-matching`, `responsibility-allocation` and `tmlu-negotiation` ('the role holder has decided the placement')

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-talent-development`: Can live with [candidate (Option A)]. The wording follows conflicts OUTCOME row 7 and is already in the three specifications; the team still admits the person at stage 3 of `tech:journey/graduate-and-developing-employee-placement` (`tech:capability/placed-person-admission`), so no rewording is needed.
- `tech-team-management`: Can live with [candidate (Option A)]. It rests on conflicts OUTCOME row 7. "a person's" and my "the person's" mean the same, so I accept the candidate's wording.

**Result: Consent.** Final wording: Option A: the wording "the role holder has decided a person's placement in the Technical Team" stays as now in `commitment-matching.feature` (line 54), `responsibility-allocation.feature` (line 63) and `tmlu-negotiation.feature` (line 65); no further rewording. Basis: conflicts OUTCOME row 7. (`tech-talent-development`, `tech-team-management`)

#### tech2-055

**Question:** Typed edge between `advancement-criteria-definition` and `advancement-and-transfer-reporting`

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-talent-development`: Can live with [candidate]. `precedes` (order, not prerequisite or trigger) matches `open-register/FINAL-SET.md` tech-063 and tech-059: agreed criteria go into the next advancement and transfer report, and the report also runs for transfers with no new criteria.

**Result: Consent.** Final wording: Add one typed edge: `tech:capability/advancement-criteria-definition` `precedes` `tech:capability/advancement-and-transfer-reporting`, basis `open-register/FINAL-SET.md` (tech-063, tech-059). (`tech-talent-development`)

#### tech2-064

**Question:** Does a branch ever need a stage the main route lacks, or a loop back?

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-knowledge-engineering`: Can live with [candidate (Option A)]. My round 1 answer: no recorded journey needs a branch with its own stages or a loop; option D is revisited only when a domain agent records one.

**Result: Consent.** Final wording: Option A: no; option B stands. A branch has no stages of its own and does not loop; option D is revisited only when a domain agent records a journey that needs one. (`tech-knowledge-engineering`)

#### pt2-002

**Question:** Edge `support-service-design` precedes the new `support-launch-readiness-confirmation`

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-customer-experience`: Can live with [candidate]. My own round-1 wording: the agreed design is an input checked under guarantee 1 of `pt:catalog/contract/support-launch-readiness-confirmation` (an unagreed design gives `pt.not-ready.support-service-design-not-agreed`), not a precondition, so `precedes` is right.

**Result: Consent.** Final wording: Draw `pt:capability/support-service-design` `precedes` `pt:capability/support-launch-readiness-confirmation` in the Product Team graph (props.basis `pt:catalog/contract/support-launch-readiness-confirmation, Related capabilities; open-register-2 pt2-002`; note "The design is agreed before readiness is confirmed; mere order: an unagreed design gives not ready, not a failed precondition"). (`pt-customer-experience`)

#### pt2-003

**Question:** Whether the Account executive keeps `relates_to` `product-launch-coordination` now that sales readiness has its own capability

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-go-to-market`: Can live with [candidate]. My own round 1 answer: the Account executive's part in a launch is now held as `owned_by` on `pt:capability/sales-readiness-confirmation`, so the older `relates_to` on `product-launch-coordination` only duplicates it.

**Result: Consent.** Final wording: Remove the edge `pt:role/account-executive` `relates_to` `pt:capability/product-launch-coordination` ("Sales readiness for the release"); the role's part in a launch is now `pt:role/account-executive` `owned_by` on `pt:capability/sales-readiness-confirmation`. (`pt-go-to-market`)

#### pt2-017

**Question:** Context-map row for the DevOps capability sending delivery risk to Project management ("the existing row" was not found)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-management`: Can live with [candidate, with `pt-product-development`'s parenthesis "(from release planning and rollback)"]. The row follows pt2-036, where I take B; DevOps is `pt-product-development`'s, and `pt:capability/release-planning-and-rollback` is the capability that weighs deployment risk (graph description), so its wording fits better than my "(from release deployment)". ...
- `pt-product-development`: Can live with [candidate, with either parenthesis]. Close reading: I can live with the merged wording. The parenthesis and the capability named in `team-risk-reporting` ("DevOps, through the existing row" becomes the named capability on the new row) follow whichever capability pt2-036 settles on, so "(from release deployment)" is acceptable if pt2-036 lands on A.

**Result: Consent.** Final wording: Draw a new Product Team context-map row (table and diagram), DevOps to Project management, for the periodic delivery risk "(from release planning and rollback)", an input to the team's risk report, source open register pt-029. `pt-product-development` changes "DevOps, through the existing row" in `pt:catalog/contract/team-risk-reporting` and its entry to name the capability and the new row. `pt-management` takes `pt-product-development`'s parenthesis (the row follows pt2-036, where it takes B); `pt-product-development` accepts either parenthesis and "(from release deployment)" only if pt2-036 lands on A.

#### pt2-023

**Question:** Whether `pt-go-to-market` agrees to the row from Sales & customer contracts to Customer support (service levels promised, read); `promised-service-levels-to-customer-support-not-agreed` stays until then

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-customer-experience`: Can live with [candidate]. `pt-go-to-market` confirmed it does not object (round 1), the row is drawn in `ontologies/product-team/domain-models/context-map.md`, and the basis is Customer Experience 6 (PT `decisions-steward-survey.md`); the undecided code and the "agreement not recorded" statements can go.
- `pt-go-to-market`: Can live with [candidate]. Sales & customer contracts agrees to the row to Customer support as drawn (Product Team context map line 114); the contract register holds the service levels promised to each customer (Go-to-Market subdomain table), so Customer support reading them is the intended use.

**Result: Consent.** Final wording: Keep the row Sales & customer contracts to Customer support (service levels promised to each customer, read from the contract register; Product Team context map line 114). `pt-go-to-market` agrees, with no objection; retire `pt.undecided.promised-service-levels-to-customer-support-not-agreed` with no replacement, and remove the "agreement of pt-go-to-market not recorded" statements from `support-service-design` and `support-request-handling` (entries and contracts). (`pt-customer-experience`, `pt-go-to-market`)

#### pt2-024

**Question:** The revised draft budget goes to consensus, against the 5 December 2026 decision that changing the budget first does not open the vacancy; and whether a later check may give "fits"

**Round 1 status:** Differ

**Round 2 responses:**

- `pt-finance`: Can live with [B (also A)]. B is closer to the recorded decision than my A. The Management domain map's Decisions from review (5 December 2026) chose not to adopt "changing the budget by consensus first so that the hire fits", so a "fits" result can't rest on a budget the team changed by its own consensus to make that hire fit. ...
- `pt-management`: Can live with [A (also B)]. Both keep the reading of FINAL-SET pt-123 and the 5 December 2026 decision: a revised draft budget never opens the vacancy for the hire that gave "does not fit"; under A a "fits" result comes only in a new hiring journey restarted from the need, which then needs its own consensus to open the vacancy (Project management's side is ...

**Result: Consent, choice of options.** Acceptable to both agents: **A** (`pt-finance`: the revised draft budget never opens the vacancy in the journey that gave "does not fit"; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check; contract Q9 "the existing budget" means that budget; Q10 **Proposal**: `operating-budget-planning` records each result with its date and the agreed-budget version, a "fits" result stands until the vacancy is opened or that budget changes, and the consensus to open the vacancy cites it; Q11: guarantee 6 is an invariant of the common hiring shape) and **B** (`pt-management`: a new check may give "fits" only against the agreed budget of a later period or a budget raised by extra funding through Product portfolio management, never against a budget the team changed by its own consensus to make that hire fit; the consensus to open the vacancy cites the result in `pt:capability/team-decision-record`; how long "fits" stands is `pt-finance`'s to say). Preferences and tension: `pt-management` prefers A and withdraws B's limit on a budget changed by consensus (the team's budget is its own); `pt-finance` prefers B (closer to the 5 December 2026 decision not to adopt changing the budget by consensus first so that the hire fits) and withdraws the clause in its Q9 that counted such a budget as "the existing budget". Each can live with the other's option. No choice is made here.

#### pt2-032

**Question:** The detail of the SRE confirmation of a plan's service levels, and how it reaches Pricing & subscriptions

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-go-to-market`: Can live with [candidate]. The fields match those I gave for Pricing & subscriptions' side, and the confirmation reaches us through the `requires` edge FINAL-SET pt-052 already settled, so no new row is needed.
- `pt-product-development`: Can live with [candidate]. It is my round 1 Proposal, and `pt-go-to-market` gives the same fields for the Pricing & subscriptions side; the route stays as FINAL-SET pt-052 settled (the `requires` edge, no new row). The stale "SRE -> Pricing & subscriptions" row is noted under Cross-team conflicts, not a condition.

**Result: Consent.** Final wording: A plan service level confirmation records the drafted plan it refers to and, for each service level the plan offers: the level, whether SRE confirms it can be met, its basis (measured reliability with the period measured, or "the team's recorded target" where nothing is measured), approved or declined by the Site reliability engineer, and the date. It replaces contract open question 2 and the output row's "Kind of fact". It reaches Pricing & subscriptions as FINAL-SET pt-052 settled: the `requires` edge, no new row. (`pt-product-development`, **Proposal**; `pt-go-to-market` answers the Pricing & subscriptions side with the same fields)

**Knock-on:** The Product Team context map still carries the row "SRE -> Pricing & subscriptions: Confirmation that a plan's service levels can be delivered" against FINAL-SET pt-052; work for `context-map-cartographer` (`pt-product-development`).

#### pt2-036

**Question:** Typed edge from `production-ai-agent-oversight` (SRE) or a DevOps capability to `pt:capability/team-risk-reporting` (none exists)

**Round 1 status:** Differ

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [A or B]. Either pair of `precedes` edges brings AI-agent and delivery risk into the team's risk report that reaches Enterprise risk (domain map: each Product Team reports its own AI agents' risk); which DevOps capability feeds it is the Product Team's choice, and events keeping their own route matches Enterprise risk's side.
- `pt-management`: Can live with [B]. Same two `precedes` edges and the same reading for events; only the DevOps capability differs, and that is `pt-product-development`'s domain. `release-planning-and-rollback` is where deployment risk is weighed, so it is the right source of the periodic delivery risk (basis FINAL-SET pt-029).
- `pt-product-development`: Can live with [B preferred; can live with A]. B names `release-planning-and-rollback`, which "weighs deployment risk" (graph description), while `release-deployment` is deterministic. I can live with A because `release-deployment` already carries the "Delivery risk" output row (its contract), provided that row is rerouted to `team-risk-reporting` and its open question 2 clo ...

**Result: Consent.** Final wording: Option B: Add two edges, each with `basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)"` and `note: "An input to the team's risk report."`. They are `pt:capability/production-ai-agent-oversight` `precedes` `pt:capability/team-risk-reporting` and `pt:capability/release-planning-and-rollback` `precedes` `pt:capability/team-risk-reporting`. An event (AI-agent incident, customer data loss, emergency) keeps its own route, so it gets no edge. Needs agreement from `pt-management`. (`pt-product-development`) Adding, as `pt-product-development` asks under either option, `basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)"` and `note: "An input to the team's risk report."` to both edges. `pt-management` names B (release-planning-and-rollback is where deployment risk is weighed); `pt-product-development` prefers B and can live with A if `release-deployment`'s "Delivery risk" output row is rerouted to `team-risk-reporting` and its open question 2 closed by pt-029; `mgmt-risk-compliance` can live with A or B. B is the option `pt-management` confirms.

**Knock-on:** `pt-product-development` proposes: remove the edge `release-deployment` `relates_to` `mgmt:subdomain/enterprise-risk` and retire or rewrite `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` (as pt-032 did for `financial-risk-reporting`); needs `mgmt-risk-compliance`, which did not comment on it.

#### pt2-050

**Question:** The row carrying the imposed-change assessment to Product roadmap & improvement; and who writes the entry set of the new capability (the apply notes disagree)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-development`: Can live with [candidate]. Close reading: I can live with it as agreed. Matches my round 1 answer: row at Product Team context map line 95 (Product Evolution 3), "open register pt-053" added to its source, and the entry set stays with Product Development because the capability is `part_of` `pt:subdomain/product-engineering`.
- `pt-product-evolution`: Can live with [candidate]. It matches my round 1 answer: the existing row (Product Team context map line 95, survey decision Product Evolution 3) carries the assessment, `pt-product-development` writes the entry set, and I edit only what FINAL-SET pt-053 gives Product roadmap & improvement (owner role, stage 2 use, `precedes` edge to `roadmap-prioritizati ...

**Result: Consent.** Final wording: No new row: the existing row "Product engineering -> Product roadmap & improvement: Assessment of an imposed change" (Product Team context map line 95, found; steward survey Product Evolution 3) carries it; add "open register pt-053" to its source column; close open question 1 of the `imposed-change-assessment` contract and entry. `pt-product-development` writes the entry set (the capability is `part_of` `pt:subdomain/product-engineering`); `pt-product-evolution` edits only what FINAL-SET pt-053 gives it (owner role, stage 2 use of `production-ai-agent-oversight`, `precedes` edge to `roadmap-prioritization`). (`pt-product-development`, `pt-product-evolution`)

#### pt2-057

**Question:** Whether the code `catalog-entries-on-withdrawn-source` keeps its `undecided` name now that the route is decided

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-ontology`: Can live with [candidate (Option A)]. Ids are stable (CLAUDE.md conventions: rename the label, never the id); the reworded error-table row already points to the route FINAL-SET pt-006 decided.

**Result: Consent.** Final wording: Option A: keep the id `pt.undecided.catalog-entries-on-withdrawn-source` unchanged; its error-table row (already reworded) says it points to the route of FINAL-SET pt-006 (note on provenance in Catalog version history, entries to `pt:capability/rule-correctness-review`). (`pt-product-ontology`)

#### mgmt2-002

**Question:** Whether `mgmt:capability/calculated-allocation-confirmation` `requires` `mgmt:capability/team-and-consolidated-bookkeeping`

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with [candidate]. Confirmation against the books needs the closed per-team and consolidated books (FINAL-SET mgmt-077, bss-027); the edge is Management's to draw.
- `mgmt-finance-investor-relations`: Can live with [candidate]. My own answer. `bss-financial-advisory` agrees (FINAL-SET mgmt-077, bss-027).

**Result: Consent.** Final wording: Option A: draw `mgmt:capability/calculated-allocation-confirmation` `requires` `mgmt:capability/team-and-consolidated-bookkeeping` (basis FINAL-SET mgmt-077, bss-027). (`mgmt-finance-investor-relations`; `bss-financial-advisory` agrees, the edge being Management's to draw)

#### mgmt2-003

**Question:** Reword of the stage 3 `gap` of `mgmt:journey/profit-participation-determination`

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-financial-advisory`: Can live with [B (also A)]. Close reading: I can live with the merged wording, which is B. Naming `mgmt:capability/calculated-allocation-confirmation` instead of a candidate role follows "subdomains are not roles" (CLAUDE.md), keeps role questions parked, and keeps the Financial Advisory 9 dispute route unchanged.
- `mgmt-finance-investor-relations`: Can live with [B. I can also live with a merged wording: B's text followed by "; the confirming role is a candidate".]. B names the confirmation capability that FINAL-SET mgmt-077 and bss-027 settled. Adding the candidate-role clause is harmless, because every role is still a candidate (CONFIRMATIONS point 3).

**Result: Consent.** Final wording: Option B: Option A, with the role clause updated: the stage 3 `gap` of `mgmt:journey/profit-participation-determination` becomes "The shares are confirmed against the books in `mgmt:capability/calculated-allocation-confirmation` before Business Support issues them; a team's dispute of a confirmed share goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (Financial Advisory 9)." (`mgmt-finance-investor-relations`) `mgmt-finance-investor-relations` can also live with B followed by "; the confirming role is a candidate" (harmless, as every role is a candidate); `bss-financial-advisory` takes B (naming the capability, not a candidate role, follows "subdomains are not roles" and leaves the Financial Advisory 9 dispute route unchanged) and did not comment on the added clause; no agent objects to it.

#### mgmt2-004

**Question:** What the confirmation tests against the books, `calculated-allocation-confirmation`

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-financial-advisory`: Can live with [B (also A)]. Close reading: B covers both of my tests (per-team results against closed books, and totals against the consolidated results) and adds a rules-version check. The rules are Management's own (`profit-participation-rule-setting`), and B still leaves how the rules were applied to a team to the Financial Advisory 9 route, so it does ...
- `mgmt-finance-investor-relations`: Can live with [B. I can live with A only if its second test reads "the sum of the calculated shares equals the participation total the rules give on the closed consolidated results".]. Before issue, the shares are not yet in the consolidated books, so the sum can only be tested against the total the rules give on those books. The rules-version test (B's third) rests on Finance & Investor Relations 10, under which an entry rests on a policy in force. ...

**Result: Consent.** Final wording: Option B: **Proposal:** `calculated-allocation-confirmation` tests three things and nothing else: (1) each team's results the calculation used equal that team's closed results for the period in `mgmt:capability/team-and-consolidated-bookkeeping`; (2) the sum of the teams' shares equals the participation total the rules give on the closed consolidated results; (3) the rules version applied is the one in force for the period in `mgmt:capability/profit-participation-rule-setting`. It does not re-judge how the rules were applied to a team; that dispute keeps the Financial Advisory 9 route. (`mgmt-finance-investor-relations`) `bss-financial-advisory` says B covers both of its tests (per-team results against closed books; totals against the consolidated results), adds a rules-version check that does not duplicate its review, and leaves how the rules were applied to the Financial Advisory 9 route. `mgmt-finance-investor-relations` can live with A only if its second test reads "the sum of the calculated shares equals the participation total the rules give on the closed consolidated results", and would drop B's third test only if `bss-financial-advisory` showed it duplicates its own review, which `bss-financial-advisory` does not say.

#### mgmt2-005

**Question:** Whether a declined confirmation carries a reason

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with [candidate]. A reason in words, with no personal data, lets Product economics & profit participation recalculate without asking again (Financial Advisory 9).
- `mgmt-finance-investor-relations`: Can live with [candidate]. Both answers chose the same option. The detail I added (which test failed and the difference found, with no personal data) is in the candidate.

**Result: Consent.** Final wording: Option A: a decline carries a reason, in words, saying which team's figure or which total does not agree with the books (`mgmt-finance-investor-relations`: stated as which of the tests of mgmt2-004 failed and the difference found, with no personal data). It is an input of `decline-calculated-allocation` and goes to Business Support (`bss:subdomain/product-economics-profit-participation`) with the decline. (`bss-financial-advisory`, `mgmt-finance-investor-relations`)

#### mgmt2-006

**Question:** Whether a decline needs its own event id

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with [candidate]. A separate decline event keeps `calculated-allocation-confirmed` limited to the confirmed outcome (bss2-020). It also gives `propose-profit-participation` a clear trigger for recalculation.
- `mgmt-finance-investor-relations`: Can live with [candidate]. My own answer, which `bss-financial-advisory` agrees with. The row wording goes to `context-map-cartographer`.

**Result: Consent.** Final wording: Option A: add the event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined`, emitted by `decline-calculated-allocation`, carrying the reason (mgmt2-005); `calculated-allocation-confirmed` carries the confirmed outcome only. `bss:operation/profit-participation-calculation/propose-profit-participation` consumes the decline event to start the recalculation. `mgmt-finance-investor-relations` puts the event on the cross-domain contract `mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`. Needs the `context-map-cartographer` for the row wording. (`bss-financial-advisory`, `mgmt-finance-investor-relations`)

**Knock-on:** The row wording goes to `context-map-cartographer` (`mgmt-finance-investor-relations`, `bss-financial-advisory`).

#### mgmt2-007

**Question:** Which existing capability stage 2 of `yearly-pay-rate-adjustment` uses where the decision names only the Business Support subdomain

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with [candidate]. Costing a pay adjustment against budgets is budget-planning advice (Pricing, budgeting & expense advisory). The stage gap on how the adjustment reaches each team's budget stays open.
- `mgmt-human-resources`: Can live with [candidate]. Same as my round 1 answer; Business Support's costing advice at stage 2 fits steward survey Human Resources 11 (adjustment agreed by consensus once costed), and the stage's gap stays.

**Result: Consent.** Final wording: Stage 2 ("Costing of the adjustment against budgets and envelopes") of `mgmt:journey/yearly-pay-rate-adjustment` gets one `uses` edge to `bss:capability/budget-planning-advice` with `props.stage: 2`; the stage's existing `gap` stays. (`bss-financial-advisory`, `mgmt-human-resources`)

#### mgmt2-010

**Question:** Whether `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision`

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with [candidate (Option A)]. Same as my round-1 answer and `pt-go-to-market`'s; FINAL-SET pt-022, S&G 5.
- `pt-go-to-market`: Can live with [candidate (A)]. `precedes`, not `requires`, because most prices never leave the team; the edge applies only to a price, credit or refund outside the team pricing limit, as FINAL-SET pt-022 records.

**Result: Consent.** Final wording: Option A: draw `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision` (not `requires`: most prices never leave the team), only for a price, credit or refund outside the team pricing limit; props `basis: FINAL-SET pt-022` and a `condition` to that effect. (`mgmt-strategy-governance`, `pt-go-to-market`)

#### mgmt2-014

**Question:** Termination stage 6 of the leaver journey: the row names only voluntary separation

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with [candidate]. It is my round-1 Option B, word for word on the hold re-check (open register mgmt-032; Conflict 25). The hand to `workplace-leaver-recovery` with its hold-check stage keeps the retention schedule and legal holds reaching the leaver's records (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
- `mgmt-human-resources`: Can live with [candidate]. Same as my round 1 answer; basis Conflict 25 and open register mgmt-032.
- `mgmt-shared-operations`: Can live with [candidate (Option B)]. All three answers name the same stage 6 wording and the same gap as `mgmt:journey/voluntary-separation`, on the basis of Conflict 25. The hand-over to `mgmt:journey/workplace-leaver-recovery` matches mgmt2-015.

**Result: Consent.** Final wording: Option B: stage 6 of `mgmt:journey/termination` covers termination too: rename it "Offboarding: removal of access, then recovery of devices", keep its roles, and give it the same `gap` as stage 6 of `mgmt:journey/voluntary-separation`: "The hold is re-checked when the disposal takes effect (open register mgmt-032)." It hands to `mgmt:journey/workplace-leaver-recovery` with its hold-check stage. Basis: Conflict 25. (`mgmt-human-resources`, `mgmt-shared-operations`, `bss-data-management-security`)

#### mgmt2-027

**Question:** Whether Corporate records keeping is a hold-notice holder

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with [candidate (Option A)]. Governance has now confirmed it, which was the only thing my round-1 answer waited for. Adding Corporate records keeping to the Management holder list completes FINAL-SET bss-059 on Governance's side.
- `mgmt-human-resources`: Stand aside. Whether Corporate records keeping holds a hold notice is Governance's to confirm; it does not touch Human Resources' subdomains.
- `mgmt-strategy-governance`: Can live with [candidate (Option A)]. Governance confirms the condition FINAL-SET bss-059 left open.

**Result: Consent.** Final wording: Option A: Governance confirms that Corporate records keeping is a hold-notice holder: `mgmt:capability/corporate-records-keeping` (`mgmt:subdomain/governance`) is added to the Management Team's list of holders for the records it keeps (register of directors and officers, board minutes and resolutions, shareholder register, official mail), and the context-map row from Records management & retention reaches Governance on that list. (`mgmt-strategy-governance`, `bss-data-management-security`; `mgmt-human-resources` stands aside and leaves it to Governance)

#### mgmt2-034

**Question:** How records are preserved in the outside investigation

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with [candidate]. The legal hold route and the `requires` edge to `bss:capability/legal-hold-handling` match my answer. My restricted-repository addition stays labelled a **Proposal** for the steward to adopt or drop. The holder gap for Accounting & financial reporting is under Cross-team conflicts, not a condition here.
- `mgmt-finance-investor-relations`: Can live with [candidate, with one wording change in the Proposal: "the implicated person" instead of "the implicated Financial controller"]. This follows mgmt2-032 (Finance & Investor Relations 9 covers anyone in Accounting & financial reporting). Accounting & financial reporting owns the finance system's configuration, so for the hold's duration it withdraws the implicated person's ability to change or dispose of records, through Identity & access management.
- `mgmt-risk-compliance`: Can live with [candidate, including the `bss-data-management-security` Proposal (copies in a restricted repository, no ability of the implicated Financial controller to change or dispose of held records)]. Compliance may request a legal hold directly (domain map); how the held records are kept and accessed is Data Management & Security's side, needs agreement from `bss-data-management-security`.
- `mgmt-strategy-governance`: Can live with [candidate, with `bss-data-management-security`'s Proposal]. Governance's side: the corporate records Governance holds are covered by the holder list of mgmt2-027. Whether Accounting & financial reporting is a hold-notice holder (the conflict on FINAL-SET bss-059) is for `mgmt-finance-investor-relations`, not Governance.

**Result: Consent.** Final wording: The legal hold route: when the outside investigation starts, Compliance requests a legal hold directly through `bss:capability/legal-hold-handling` (stage 3 of `mgmt:journey/suspected-financial-fraud`, before the investigator is instructed). `mgmt-risk-compliance`: add the edge `mgmt:capability/controller-fraud-outside-investigation` `requires` `bss:capability/legal-hold-handling` and a contract precondition "a legal hold covering the records has been requested"; no preservation rule of its own. `bss-data-management-security` adds a **Proposal**: the investigator works from copies in a restricted repository (`bss:capability/restricted-repository-management`) with access through Identity & access management, and the implicated Financial controller keeps no ability to change or dispose of the held records while the hold lasts. (`mgmt-risk-compliance`, `bss-data-management-security`) Change by `mgmt-finance-investor-relations`, in the Proposal of `bss-data-management-security`: "the implicated person" in place of "the implicated Financial controller" (Finance & Investor Relations 9 covers anyone in Accounting & financial reporting, mgmt2-032); Accounting & financial reporting owns the finance system's configuration, so for the hold's duration it withdraws that person's ability to change or dispose of records through Identity & access management. `bss-data-management-security` keeps its restricted-repository addition labelled a **Proposal** for the steward to adopt or drop; `mgmt-risk-compliance` and `mgmt-strategy-governance` can live with it. Not settled by this consent: whether Accounting & financial reporting is a hold-notice holder (see the cross-team conflicts).

#### mgmt2-052

**Question:** Whether the edge `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` is drawn

**Round 1 status:** Differ

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with [A or B (B acceptable)]. I proposed A, but I can live with B. As `tech-architecture-standards` says, for a vendor every product depends on, the Management graph already shows the order through `mgmt:capability/shared-vendor-contract-ownership` `requires` and `mgmt:capability/supplier-risk-and-exit-planning` `requires` `tech:capability/shared-vendor-sele ...
- `tech-architecture-standards`: Can live with [B only]. I cannot live with A. Under Management `decisions-steward-survey.md` Open point 4, Procurement *confirms* a shared vendor and does not select it again. `vendor-sourcing-and-selection` is Procurement's selection for its own purchases, and `mgmt:journey/shared-vendor-contracting` does not use it, so an edge into it would read as a ...

**Result: Consent.** Final wording: Option B: Option B: drop it. Do not draw `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection`; the order is already shown by the existing edges `mgmt:capability/supplier-risk-and-exit-planning` `requires` and `mgmt:capability/shared-vendor-contract-ownership` `requires` `tech:capability/shared-vendor-selection` (Management graph). (`tech-architecture-standards`) `mgmt-shared-operations` proposed A and can live with B (for a vendor every product depends on, the Management graph already shows the order through `shared-vendor-contract-ownership` `requires` and `supplier-risk-and-exit-planning` `requires` `tech:capability/shared-vendor-selection`; if B is taken its apply note for this edge, open-register apply notes mgmt-053, is dropped). `tech-architecture-standards` can live with B only: under Management Open point 4 Procurement confirms a shared vendor and does not select it again, so an edge into `vendor-sourcing-and-selection` would read as a second selection; it would change its mind if the edge pointed at `shared-vendor-contract-ownership` or `supplier-risk-and-exit-planning`, or if a decision put the confirmation of a shared vendor inside `vendor-sourcing-and-selection`.

#### mgmt2-053

**Question:** The three Standards decisions on the Technical Team's contract template, error scheme and graph types

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [candidate]. Compliance raises no condition on the three approvals; approving remains a Management Team decision with the CTO's agreement after the checks (FINAL-SET mgmt-098), so this is a proposal toward that decision.
- `mgmt-shared-operations`: Can live with [candidate]. It is my round-1 answer, put as three separate decisions, each by Management Team consensus with the CTO's agreement, after the Data Management & Security and Compliance checks (FINAL-SET mgmt-098; Shared Operations 1). The `props` conventions stay Technical Team proposals. ...
- `tech-architecture-standards`: Stand aside. Technical standards proposes and does not approve its own proposals. The three decisions are Standards' to take (Management consensus with the CTO's agreement, `FINAL-SET.md` mgmt-098). Any change they ask for comes back to the Technical Team as a revised proposal.
- `tech-knowledge-engineering`: Stand aside. Approving the template, error scheme and graph types is Standards' decision (Management Team consensus with the CTO's agreement, FINAL-SET mgmt-098). I note, without objecting, that the candidate keeps the `props` conventions (mode, abstract journeys and deviations, branches) as Technical Team proposals, which matches mgmt2-098.

**Result: Consent.** Final wording: Three separate decisions, each by Management Team consensus with the CTO's agreement, after Data Management & Security's check against Business Support's security policies and Compliance's check against obligations (FINAL-SET mgmt-098): (1) approve `ontologies/_templates/contract.md` as a standard, unchanged; (2) approve the error scheme (the per-team `contracts/errors.md` vocabulary and code form) as a standard, unchanged; (3) approve the node and edge types of `ontologies/_schemas/README.md` and `knowledge-graph.schema.json` (11 node types, 11 edge types), excluding the `props` conventions (mode, abstract journeys and deviations, branches), which stay Technical Team proposals. (`mgmt-shared-operations`; `mgmt-risk-compliance` raises no condition and can live with it; `tech-architecture-standards` and `tech-knowledge-engineering` stand aside) These are proposals toward Standards' decisions, which are Management Team consensus with the CTO's agreement (FINAL-SET mgmt-098); `tech-architecture-standards` and `tech-knowledge-engineering` stand aside (Standards takes the decisions); `mgmt-risk-compliance` raises no condition.

#### mgmt2-056

**Question:** Who decides the corporate bonus rules

**Round 1 status:** Already settled

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with [candidate (already settled, Option A)]. S&G 1 (DSS line 102) and FINAL-SET mgmt-088.
- `mgmt-team-management`: Can live with [candidate (Already settled, Option A)]. Strategy & Governance 1 settles it; board approval where the rules are the profit rules the Management Team is paid under is consistent with this domain's profit-share allocation "with the board's approval".
- `pt-management`: Stand aside. The corporate bonus rules are the Management Team's own matter (Strategy & Governance 1); no Product Team management stake.

**Result: Consent.** Final wording: Already settled, Option A: Management Team consensus decides the corporate bonus rules, drafted in `mgmt:capability/corporate-bonus-rule-setting`; the board approves only where they are the profit rules the Management Team is paid under. Cited: Strategy & Governance 1 (Management `decisions-steward-survey.md`, line 102; found). (`mgmt-strategy-governance`; `pt-management` stands aside and leaves it to `mgmt-strategy-governance` and `mgmt-team-management`) `pt-management` stands aside.

#### mgmt2-058

**Question:** Whether a count of exceptions to the team pricing limit is recorded

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with [candidate (Option B)]. Same as my round-1 answer; FINAL-SET pt-022. The reading of the count at stage 1 stays my **Proposal** until The Board confirms it.
- `pt-go-to-market`: Can live with [candidate (B)]. Pricing & subscriptions records no count and owes no report; each exception is already recorded once in `mgmt:capability/above-limit-price-decision`. How Governance reads those records in `delegated-limit-setting` is Governance's side and its Proposal.

**Result: Consent.** Final wording: Option B: no separate count of exceptions to the team pricing limit is recorded; each above-limit price decision is already a recorded exception in `mgmt:capability/above-limit-price-decision`, and stage 1 of `mgmt:journey/delegated-limit-setting` reads the number of exceptions from those records as evidence that a limit may no longer fit (**Proposal** of `mgmt-strategy-governance`). Pricing & subscriptions records no count and owes no report (`pt-go-to-market`).

#### mgmt2-059

**Question:** Whether a member's own TMLU is a personal stake (part (c) of `pt-099`, stays a Proposal)

**Round 1 status:** Differ

**Round 2 responses:**

- `mgmt-strategy-governance`: Not a team question (P) [A]. Whether a member's own TMLU is a stake is rule text of Governance's conflict-of-interest rule; FINAL-SET pt-099, confirmed by The Board, kept part (c) a Proposal. I do not object to `pt-management`'s B going to The Board as the rule's wording.
- `pt-management`: Can live with [A (also B)]. FINAL-SET pt-099 recorded that (c) "stays a Proposal", and whether something counts as a stake under Governance's conflict-of-interest rule is that rule's content (P). The team-side consequence I care about, that no member is barred from a TMLU they are party to, is already in pt-099; ...

**Result: Not a team question.** Proposed kind **P** (policy content): whether a member's own TMLU is a stake is the content of Governance's conflict-of-interest rule (FINAL-SET pt-099, confirmed by The Board, kept part (c) a Proposal). `mgmt-strategy-governance` says so and does not object to `pt-management`'s B going to The Board as the rule's wording; `pt-management` takes A (also B) and itself says that whether something counts as a stake is that rule's content (P). The team-side consequence `pt-management` cares about, that no member is barred from a TMLU they are party to, is already in pt-099, and `pt:capability/conflict-of-interest-handling` keeps "stays a Proposal" until Governance's rule says otherwise. Nobody contests the kind.

#### mgmt2-064

**Question:** Whether an AI agent may read a Management TMLU record

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with [candidate]. It rests on guarantee 8 of `mgmt:catalog/contract/member-tmlu-record-keeping` and Business Support "Team Management 8": facts only, never content, a person accountable. ...
- `bss-data-management-security`: Can live with [candidate]. It is Option B for all three agents, and the facts each one lists are compatible with a narrow grant. My condition is met by "never its content", a person accountable (guarantee 8) and other operations staying `ai_agent: none`. The access grant should list exactly the facts that are finally agreed.
- `mgmt-team-management`: Can live with [candidate]. Facts only, never content, a person accountable (contract guarantee 8), mirroring BSS DSS Team Management 8. Carry the facts as the union the three agents list (existence, status and dates, closed, retention status, legal hold, capacity and availability), read only for a disposal list a person approves or a commitment match; ...

**Result: Consent.** Final wording: B, facts only: an AI agent may read only the facts of a Management TMLU record in `mgmt:capability/member-tmlu-record-keeping`, never its content, and only with a person accountable (guarantee 8 of `mgmt:catalog/contract/member-tmlu-record-keeping`); the facts are the union the three agents list: that a TMLU exists, its status and dates, whether it is closed, its retention status, any legal hold, and commitment facts (capacity and availability), read only to prepare a disposal list a person approves or a commitment match (`mgmt-team-management`); other operations stay `ai_agent: none`. The access grant lists exactly the facts finally agreed (`bss-data-management-security`). `bss-coaching-advice` can live with whichever list is settled, as long as no TMLU content and no coaching content is read. Mirrors Business Support DSS Team Management 8.

#### mgmt2-065

**Question:** How the original of a Management TMLU record passes to Governance

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-coaching-advice`: Stand aside. Custody of originals sits in Governance and the record in the Management Team's Responsibilities & TMLUs; Coaching & Advice holds no TMLU record (policy `tmlu-facilitation-holds-no-tmlu-record`). Both A and B leave Coaching & Advice out of custody, so neither touches my domain.
- `mgmt-strategy-governance`: Can live with [B, with a new Management context-map row "Responsibilities & TMLUs -> Governance: the original Management TMLU record when a termination case opens (the team keeps a copy)", mirroring row 386 for the Technical Team]. Withdrawing A: B follows Technical TM 10 and guarantee 6 of the `member-tmlu-record-keeping` contract. The row is needed because the two subdomains are in different domains (CLAUDE.md: between domains only agreed messages cross); the stale gap at stage 2 of `termination-tmlu-custody` goes with it.
- `mgmt-team-management`: Can live with [B (preferred); A also, if combined with B]. B keeps one route for every team at stage 2 of `mgmt:journey/termination-tmlu-custody` (Technical DSS Team Management 10). A's new context-map row "Responsibilities & TMLUs -> Governance" is acceptable as the cross-domain message for that same stage, so long as the hand-over is not a separate Management-only route.

**Result: Consent.** Final wording: Option B: The same route as the other teams: custody of the original passes to Governance only when a termination case opens, at stage 2 ("Transfer of the original from the team") of `mgmt:journey/termination-tmlu-custody`; that stage `uses` `mgmt:capability/member-tmlu-record-keeping` alongside the other teams' record keeping, the team keeps a copy and records only the fact of the hand-over, and `mgmt:role/management-responsibilities-steward` is added to the stage's roles. (`mgmt-team-management`) With one Management context-map row, drawn in table and diagram, as `mgmt-strategy-governance` asks: "Responsibilities & TMLUs -> Governance: the original Management TMLU record when a termination case opens (the team keeps a copy)", mirroring row 386 for the Technical Team (the two subdomains are in different domains); `mgmt-team-management` accepts A's row as the cross-domain message for the same stage 2 as long as the hand-over is not a separate Management-only route; `mgmt-strategy-governance` withdraws A. The stale gap at stage 2 of `termination-tmlu-custody` ("When custody passes ... is not decided") goes with it (`mgmt-strategy-governance`, `bss-coaching-advice`). `bss-coaching-advice` stands aside (it holds no TMLU record).

#### mgmt2-098

**Question:** Whether the `variants` and `replaces` property names for journey branches are acceptable or go to the guidelines as Proposed rules

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with [candidate (Option A)]. It merges my answer and `tech-knowledge-engineering`'s, and I accept the addition of `omits`. Branches stay a Technical Team proposal adopted for this repository (CONFIRMATIONS), with no guide 9 rule now. They reach Standards only with the `props` conventions or the graph-types decision.
- `tech-knowledge-engineering`: Can live with [candidate (Option A)]. Matches my round 1 answer, with `omits` named: the branch names stay a Technical Team proposal in `ontologies/_schemas/README.md` (Branches), adopted for this repository by CONFIRMATIONS; no guide 9 rule now.

**Result: Consent.** Final wording: Option A: `branches`, `variants`, `replaces` and `adds` (and `omits`, as `tech-knowledge-engineering` names it) are acceptable as named; they stay a Technical Team proposal in `ontologies/_schemas/README.md` (Branches), adopted for this repository (CONFIRMATIONS); no rule goes into the product-ontology guidelines (guide 9) now; the names reach Standards only with the other `props` conventions or the graph-types decision (mgmt2-053). (`mgmt-shared-operations`, `tech-knowledge-engineering`)

#### bss2-011

**Question:** Approval before effect for approved kinds of change in `bss:capability/data-catalog-maintenance`: how to show it in the tool design

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with [candidate (Option A)]. It is my round-1 answer as merged with `mgmt-shared-operations`. Approval before effect is limited to the FINAL-SET bss-078 kinds of change.
- `mgmt-shared-operations`: Can live with [candidate (Option A)]. Both answers agree: one approve operation before effect, used only for the approved kinds of change, while routine refreshes stay unattended. It is the same pattern as mgmt-082 (b). Who holds the operation (the Data steward role) is Business Support's choice.

**Result: Consent.** Final wording: Option A: give `bss:capability/data-catalog-maintenance` `mode_secondary` including `ai-led-human-approved` (primary stays `ai-autonomous`; `deterministic` kept) and one approve operation before effect, `bss:operation/data-catalog-maintenance/approve-catalog-change` (held by the Data steward role), used only for the approved kinds of change: settling a disagreement between two records, or changing an asset's owner, classification or meaning. Routine additions and refreshes stay unattended, with sampling or review afterwards. Same pattern as mgmt-082 (b). (`bss-data-management-security`, `mgmt-shared-operations`)

#### bss2-014

**Question:** Whether the restricted research store (`bss-061`: Knowledge acquisition & practitioner research) is the Product Team's product research repository held by Product design & UX (conflict 24)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with [candidate (Option B)]. There are two stores, each with one named holder, which reconciles FINAL-SET bss-061 with Conflict 24 and FINAL-SET pt-010. If the stores were read as one, the two decisions would name different holders (see Cross-team conflicts).
- `pt-product-development`: Can live with [candidate (B)]. Two stores with one named holder each follows FINAL-SET bss-061 (Board choice) and Conflict 24 / FINAL-SET pt-010; the glossary and contract open question 7 changes are mine and are in the wording.
- `pt-product-ontology`: Can live with [candidate (B), with `pt-product-development`'s addition]. Two stores with one named holder each keeps both FINAL-SET bss-061 (Knowledge acquisition & practitioner research) and Conflict 24 / FINAL-SET pt-010 (Product design & UX) true without one overriding the other; `research-privacy-safeguards` naming each store once with its holder sits in my subdomain and I accept it.
- `tech-talent-development`: Stand aside. Which restricted store the Product Team's product research repository is does not touch Talent Development's own restricted stores, already placed by `FINAL-SET.md` bss-061 (Option C).

**Result: Consent.** Final wording: B: two restricted stores, each with one named holder under the retention schedule. The restricted research store (practitioner-research personal data) is held in `pt:subdomain/knowledge-acquisition-practitioner-research` (FINAL-SET bss-061); the product research repository (usability and research session material) is held by Product design & UX, `pt:subdomain/product-design-ux` (Conflict 24). `pt:capability/research-privacy-safeguards` names each store once with its holder. `pt-product-development` adds: drop the sentence "Whether the team's restricted store ... is this repository stays open" from the glossary term "Product research repository" and close contract open question 7 of `research-privacy-safeguards`. (`bss-data-management-security`, `pt-product-development`, `pt-product-ontology`; `tech-talent-development` stands aside)

#### bss2-018

**Question:** Stage in `profit-participation-calculation` that uses `mgmt:capability/calculated-allocation-confirmation`, and the typed edge between them

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-financial-advisory`: Can live with [B (also A)]. Both options draw the one `requires` edge I need: issue waits for confirmation (Financial Advisory 9). The reverse `relates_to` is in the Management graph, so whether to keep or replace it is Management's call. Replacing it with no reverse `requires` still leaves no cycle.
- `mgmt-finance-investor-relations`: Can live with [A or B]. Both put the use at stage 4 and draw `bss:capability/profit-participation-calculation` `requires` `mgmt:capability/calculated-allocation-confirmation`. Keeping the reverse `relates_to` creates no `requires` cycle, and keeping it or removing it changes nothing on my side.

**Result: Consent, choice of options.** Acceptable to both agents: **A** and **B**, which both put the use at stage 4 and draw `bss:capability/profit-participation-calculation` `requires` `mgmt:capability/calculated-allocation-confirmation`; they differ only on the reverse edge: A keeps the `relates_to` from `mgmt:capability/calculated-allocation-confirmation` to `bss:capability/profit-participation-calculation` that Management's contract proposes (the graph then has no `requires` cycle); B replaces it. `bss-financial-advisory` says the choice is Management's and either leaves no cycle; `mgmt-finance-investor-relations` says keeping or removing it changes nothing on its side. No choice is made here.

**Knock-on:** The stale stage 4 gap of `bss:journey/profit-participation-calculation` is removed under either option (`mgmt-finance-investor-relations`).

#### bss2-020

**Question:** Event id consumed by `issue-profit-participation` (the agent's proposal)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with [candidate]. Consistent with mgmt2-006: the confirmed event carries the confirmed outcome only.
- `mgmt-finance-investor-relations`: Can live with [candidate]. My own answer. It matches the Management tool design `calculated-allocation-confirmation.yaml`.

**Result: Consent.** Final wording: Option A: keep `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed` as the event `bss:operation/profit-participation-calculation/issue-profit-participation` consumes; it carries the confirmed outcome only (a decline travels on its own event, mgmt2-006). (`bss-financial-advisory`, `mgmt-finance-investor-relations`)

#### bss2-021

**Question:** Whether issued profit participation itself reaches Team budget & P&L

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with [candidate]. The issued participation must reach Team budget & P&L, where the team allocates it. The context-map row is reworded in both teams' maps.
- `mgmt-finance-investor-relations`: Stand aside. This is the interface between `bss-financial-advisory` and `pt-finance`. Accounting & financial reporting books the liability from the confirmed shares, not from the issued statement.
- `pt-finance`: Can live with [candidate]. This is my round 1 answer, and it rests on BSS Financial Advisory 3 and PT Product Evolution 19 (Team budget & P&L is the one landing point). The rewording of Product Team row 272 is work for `context-map-cartographer`.

**Result: Consent.** Final wording: Option A: the issued profit participation itself, not only the explanation, lands in `pt:subdomain/team-budget-pl`, where Profit participation allocation reads it (Pricing & subscriptions too, per `pt-finance`). The edge `bss:capability/profit-participation-calculation` `relates_to` `pt:subdomain/team-budget-pl` stays. The context-map row "team P&L explained" is reworded in both teams' maps (Product Team row 272) to include the issued profit participation. (`bss-financial-advisory`, `pt-finance`; `mgmt-finance-investor-relations` stands aside)

**Knock-on:** The context-map row "team P&L explained" (Product Team row 272) is reworded in both teams' maps (`bss-financial-advisory`, `pt-finance`); wording for `context-map-cartographer`.

#### bss2-023

**Question:** What funding-and-phasing options does when no alternative fits

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with [candidate, including `pt-finance`'s addition]. The added clause restates a recorded decision, so I accept it: extra funding is a separate request to Product portfolio management (Product Team decisions, Finance 9 and pt-055). The advice names that route and does not make the request; the team decides by consensus.
- `pt-finance`: Can live with [candidate (merged wording, with my clause)]. Close reading: I can live with the merged wording. I can also live with it if `bss-financial-advisory` drops the clause that names the funding request to Product portfolio management, because PT Finance 9 already records that route. The advice must stay advice that is never a refusal (PT Finance 5).

**Result: Consent.** Final wording: Option A: when no funding, phasing or lower-cost alternative makes the plan fit, `bss:capability/funding-and-phasing-options` still hands over advice; it states that no option fits and names what is missing (the remaining shortfall, or the inputs, funding or scope it lacked). It is never a refusal. The team decides by its own consensus what to do next. `pt-finance` adds that the advice names the separate funding request to Product portfolio management as the route for more funding; `bss-financial-advisory` does not say this. (`bss-financial-advisory`, `pt-finance`) `pt-finance`'s clause (the advice names the separate funding request to Product portfolio management as the route for more funding; PT Finance 9, pt-055) is accepted by `bss-financial-advisory` as a restatement of a recorded decision; `pt-finance` can also live with the wording if the clause is dropped. The advice stays advice, never a refusal (PT Finance 5).

#### bss2-026

**Question:** What follows if the person on the list does not sign a contract within the limit

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with [candidate (A, with C when the signer declines on the merits)]. It matches my round 1 Proposal and rests on Conflict 10: a within-limit contract stays within delegated authority and never goes to Governance as above the limit. The new code `bss.declined.within-limit-signature-declined` stays a Proposal until it is applied. ...
- `mgmt-strategy-governance`: Can live with [candidate (A, with C on the merits; not B)]. Same as my round-1 answer; S&G 5, FINAL-SET bss-013 and bss-017, conflict 10.
- `pt-go-to-market`: Can live with [candidate]. Matches Sales & customer contracts' side: unavailability passes to another listed holder, a decline on the merits returns to us with the reason and we may revise and ask again; never sent to Governance as above the limit, consistent with Conflict 10.

**Result: Consent.** Final wording: A, with C when the signer declines on the merits: if the person on Governance's list cannot sign (unavailable), `bss:capability/delegated-contract-signing` passes the contract to another holder of the Contract support signing role on the list; if a listed signer declines on the merits, or no listed holder can sign, the contract returns to the requesting team with the reason (`bss-legal`: new code `bss.declined.within-limit-signature-declined`; the team may revise and ask again). It never goes to Governance as above the limit (not B). Basis: Conflict 10. (`bss-legal`, `mgmt-strategy-governance`, `pt-go-to-market`; labelled **Proposal** by `bss-legal` and `mgmt-strategy-governance`) `bss-legal`'s new code `bss.declined.within-limit-signature-declined` stays a **Proposal** until applied; who is on the list is Governance's register and a role question.

#### bss2-027

**Question:** Where the signature record of a within-limit signing is kept

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with [candidate (A)]. Same as my round 1 Proposal. The signing record stays in `bss:capability/delegated-contract-signing`, the signed contract goes to the team, and the retention period is left to Records management & retention, as the Legal subdomain table requires.
- `mgmt-strategy-governance`: Can live with [candidate (A)]. Same as my round-1 answer; corporate records keeping holds the corporation's own records (FINAL-SET mgmt-083).
- `pt-go-to-market`: Can live with [candidate (A)]. Conflict 10 has Sales receive the signed result; our register keeps the contract and the fact and authority of signing, while the signature record stays with Contract support. Retention period is policy content for Records management & retention, not ours.

**Result: Consent.** Final wording: A: the record of a within-limit signing (who signed, when, under which entry of `mgmt:capability/signing-authority-register` and which limit) is kept by Contract support in `bss:capability/delegated-contract-signing` (`bss:subdomain/contract-support`); the signed contract itself goes to the team (for a customer contract, Sales & customer contracts' register, which keeps the contract and the fact that it was signed and under which authority). How long the record is kept is set by Records management & retention. Not B: `mgmt:capability/corporate-records-keeping` holds the corporation's own records. (`bss-legal`, `mgmt-strategy-governance`, `pt-go-to-market`; labelled **Proposal** by the first two)

#### bss2-040

**Question:** What a training gap is (definition used in people-practice materials feedback)

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-people-enablement`: Can live with [A and B together (A is the Business Support glossary wording; B is the Technical Team's side and fits inside it)]. They don't conflict. Both definitions are built on what a team reports, and neither uses a member's assessed need (`open-register/FINAL-SET.md` bss-061; DSS conflict 23 B). ...
- `tech-talent-development`: Can live with [A or B]. Both reject a gap measured against a member's assessed need, which keeps assessments in the Technical Team's restricted store (`FINAL-SET.md` bss-061; conflict 23, B); ...

**Result: Consent.** Final wording: A and B together, as `bss-people-enablement` words it: the Business Support glossary term "training gap" reads "A need for people-practice training, shown by feedback from teams (among them the Technical Team's aggregated report from `tech:capability/learning-effectiveness-review`) or screeners on the materials, that the current in-house people-practice materials do not cover; it is stated by the people-practice trainer and names no member." `bss.undecided.training-gap-not-defined` is retired from `bss:catalog/contract/people-practice-materials-feedback`. Neither definition uses a member's assessed need (FINAL-SET bss-061; Conflict 23 B). `tech-talent-development` can live with A or B and says A's glossary wording covers the Technical Team's report; the glossary wording is `bss-people-enablement`'s to give.

#### bss2-042

**Question:** Whether a cross-domain contract for member feedback is written, and between which subdomains

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-people-enablement`: Can live with [B (`tech-talent-development`: one narrowed cross-domain contract and one row in both teams' maps)]. I change my round 1 answer. The "people-practice training" row I relied on sits only under Product Teams in `business-support/domain-models/context-map.md` §4. The Technical Team section has no People-practice row, so under the CLAUDE.md rule "between domains, only agreed messages cross", A would leave the Technical Team's feedb ...
- `tech-talent-development`: Can live with [B; or A with one change]. As worded, A carries the Technical Team's feedback over `bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training`, whose parties are Business Support and `pt:subdomain/membership-hiring`, and the Technical context map has no "people-practice training" row, so under the context-map rule nothing would ...

**Result: Consent.** Final wording: Option B: A, narrowed: one cross-domain contract and one context-map row (both teams' maps) from `tech:subdomain/mentoring-skill-growth` (`tech:capability/learning-effectiveness-review`) to `bss:subdomain/people-practice-training-materials` (`bss:capability/people-practice-materials-feedback`), carrying only feedback on Business Support's people-practice materials and training, aggregated with no member names and no assessment, development-plan or coaching content; feedback on a member's own development stays in the Technical Team. Pattern customer-supplier, the Technical Team as customer (cartographer to confirm; needs agreement from `bss-people-enablement`). (`tech-talent-development`) Conditions already in B: feedback aggregated, no member names, and no assessment, development-plan or coaching content (FINAL-SET bss-061, bss-038); feedback on a member's own development stays in the Technical Team; it is feedback for `bss:capability/people-practice-materials-feedback`, not a gate. `bss-people-enablement` changes its round-1 answer and no longer holds to A (the "people-practice training" row sits only under Product Teams in the Business Support context map section 4, so under "between domains, only agreed messages cross" A would leave the Technical Team's feedback with no route). `tech-talent-development` could also live with A if the row were added, two-way, to both maps, with the same limits.

**Knock-on:** One row in both teams' context maps and both `.dot` diagrams, between `bss:subdomain/people-practice-training-materials` and `tech:subdomain/mentoring-skill-growth`; pattern customer-supplier with the Technical Team as customer, for `context-map-cartographer` to confirm (`bss-people-enablement`, `tech-talent-development`).

#### bss2-052

**Question:** Whether the approval before a deadline warning is kept (it could delay the warning) or the warning becomes a deterministic part

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-procurement-advisory`: Can live with [candidate (B)]. This is my round 1 answer, and `mgmt-shared-operations` gave the same one. A warning that the advice is not ready only helps if it arrives before the deadline, so an approval before it is sent would defeat its purpose. ...
- `mgmt-shared-operations`: Can live with [candidate (B)]. A deadline warning that waits for approval could arrive too late. Making `issue-advice-not-ready-warning` deterministic, with review after effect, removes that risk and keeps the approval on the advice itself.

**Result: Consent.** Final wording: B: `bss:capability/renewal-and-exit-advice` gets `props.mode_secondary: [deterministic]` (primary stays `ai-led-human-approved`); the operation `issue-advice-not-ready-warning` in `tools/operations/renewal-and-exit-advice.yaml` is `deterministic`, keeps `ai_agent: unattended`, has no approval before effect (`required: false`, `moment: after_effect`; the Vendor relationship advisor reviews after it is sent) and its `open_note` loses the sentence on the approval. The approval before release of the advice itself is unchanged. (`bss-procurement-advisory`, `mgmt-shared-operations`)

#### bss2-056

**Question:** Which Technical subdomain is the party to the "service catalog" row

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-service-management`: Can live with [candidate]. Same as `FINAL-SET.md` mgmt-076 and tech-081 (Board choice, Option B), so on the close reading I can also live with it being marked Already settled. Either way the row names `bss:subdomain/service-catalog-service-levels` and `tech:subdomain/packaging-dissemination` through `tech:capability/technical-service-offering`.
- `mgmt-shared-operations`: Can live with [candidate]. This matches FINAL-SET mgmt-076 and tech-081 (The Board's choice, Option B): Packaging & dissemination is the Technical party, through `tech:capability/technical-service-offering`. My Shared services management row stays the route by which agreed services are listed.
- `tech-architecture-standards`: Can live with [candidate]. This is already settled by `FINAL-SET.md` mgmt-076 and tech-081 (Board choice, Option B), and the candidate wording matches it. I accept it being marked Agreed rather than Already settled (Close readings).
- `tech-experimentation-innovation`: Can live with [candidate]. It matches `../open-register/FINAL-SET.md` tech-081 and mgmt-076 (Board choice, option B): Packaging & dissemination is the Technical party, through `technical-service-offering` as the single contact point. My round-1 "Already settled" and the candidate wording say the same thing.

**Result: Consent.** Final wording: The Technical party to the "service catalog" row (Business Support context map, Technical Team table, first row) is `tech:subdomain/packaging-dissemination`, through `tech:capability/technical-service-offering` as the single contact point; Business Support's side is `bss:subdomain/service-catalog-service-levels`. Name both in the row, matching the Technical map's "Packaging & dissemination / service catalog / Two-way" row. The Management row from Shared services management stays as the route by which agreed services are listed. (`bss-service-management`, `mgmt-shared-operations`; `tech-architecture-standards` and `tech-experimentation-innovation` say Already settled)

**Knock-on:** Name `bss:subdomain/service-catalog-service-levels` and `tech:subdomain/packaging-dissemination` through `tech:capability/technical-service-offering` in the row, matching the Technical map's "Packaging & dissemination / service catalog / Two-way" row (`bss-service-management`). `tech-architecture-standards` and `tech-experimentation-innovation` accept the item being marked Agreed rather than Already settled.

#### tech2-012

**Question:** `tech.undecided.interest-identified-not-declared`, still named by `conduct-and-conflict-of-interest-application`: keep it or replace it

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with [candidate]. Same as my round-1 answer; TM 9 (amended), TM 10, FINAL-SET pt-099.
- `tech-team-management`: Can live with [candidate]. It matches my round 1 answer and Management `decisions-steward-survey.md` Team Management 10, which the Technical contract already follows (guarantee 8). Retiring the code with no replacement is right because no refusal arises when someone declares an interest.

**Result: Consent.** Final wording: Retire `tech.undecided.interest-identified-not-declared` with no replacement code (row kept in `contracts/errors.md`, marked retired, citing Management `decisions-steward-survey.md` Team Management 10); reword the row in `conduct-and-conflict-of-interest-application.md` (line 77) to say no code: no refusal arises; anyone may raise the interest, the member declares it and stands aside (guarantee 8). A disputed stake goes to Governance's intake (Team Management 9, amended). (`mgmt-strategy-governance`, `tech-team-management`)

**Knock-on:** Whether Technical Team Management 8 (each team keeps its own conflict-of-interest shape until Governance's rule exists) is marked superseded by Management Team Management 10 is for The Board to confirm (`tech-team-management`); the Technical contract line 74 still says no source states what follows a declared interest (`mgmt-strategy-governance`, round 1).

#### tech2-017

**Question:** Whether `tmlu-review` and `tmlu-negotiation` in the Technical Team take the consensus-and-mediation rule

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-coaching-advice`: Can live with [A or B]. B already sends a dispute the Technical Team cannot settle to Business Support's consensus facilitation, then Governance, back to the team, then The Board, so it meets "Coaching & Advice 1" and my round 1 concern (no facilitation step) falls away. ...
- `bss-team-management`: Can live with [B (I can also live with A)]. How the Technical Team runs its own TMLUs is `tech-team-management`'s to decide, and B rests on Conflict 20, which is recorded in both teams' `decisions-steward-survey.md`. Business Support keeps FINAL-SET bss-118 for its own renegotiations (the later and narrower decision, for renegotiation after a held review); ...
- `tech-team-management`: Can live with [**B** only (I cannot live with A)]. B rests on Conflict 20 as recorded in the Technical `decisions-steward-survey.md` (line 164): a TMLU is recorded after agreement of those affected, and whole-team consensus applies only to a dispute. It also rests on the Technical route in Team Management 3 and FINAL-SET tech-066. ...

**Result: Consent.** Final wording: Option B: Option B: the Technical Team keeps its own rule. A renegotiation after a held `tech:capability/tmlu-review` needs the agreement of those affected (the member and affected colleagues), recorded in `tech:capability/tmlu-record-keeping`, with whole-team consensus only for a dispute; a dispute the team cannot settle follows the Technical route (Business Support's consensus facilitation, then Governance, back to the team, then The Board with each member's position). State this in `tmlu-review` and `tmlu-negotiation` (entry, contract, specification) and close open question 5 of `contracts/tmlu-negotiation.md` with it. (`tech-team-management`) `tech-team-management` can live with B only (A would apply bss-118, Business Support's decision for its own TMLUs, and add a second consensus gate against Conflict 20); `bss-team-management` can live with B (and A) and keeps bss-118 for Business Support's own renegotiations; `bss-coaching-advice` can live with A or B (B already sends a dispute to consensus facilitation, then Governance, back to the team, then The Board, so its round-1 concern falls away) and takes no side on whose agreement a renegotiation needs. What would change `tech-team-management`'s mind: a recorded Board decision that makes bss-118 apply to every team, or that amends Conflict 20 for the Technical Team.

**Knock-on:** Business Support's own Conflict 20 row and FINAL-SET bss-118 say different things about a renegotiation; `bss-team-management` reads bss-118 as the later, specific rule and Conflict 20 as the general rule for recording; `bss-coaching-advice` and `tech-team-management` flag it; it would change `tmlu-negotiation`, `tmlu-review` and `tmlu-record-keeping` only if The Board reads them otherwise (see the cross-team conflicts).

#### tech2-032

**Question:** `contract-compatibility-checking`: does the check reach teams only through the CI/CD row (open question 1; the Contract and tool curator runs it, not DevOps)?

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-development`: Can live with [candidate (A)]. Pipelines sit in DevOps (domain map) and the row "pipeline tooling, CI checks" exists in both maps; contract guarantee 5 (DPT 4) already says so. Who runs the check stays a role question.
- `pt-product-ontology`: Can live with [candidate (A)]. The check reaches the team on the existing "pipeline tooling, CI checks" row into DevOps; once inside the team, Contracts & MCP tool catalog can read the results without a new row, since subdomains in one team may share a model (CLAUDE.md context-map rules). Who runs the check stays a role question, as the candidate says.
- `tech-delivery-practices-tooling`: Can live with [candidate]. It is my round 1 answer (Option A): the check reaches Product Teams only on the "pipeline tooling, CI checks" row to `pt:subdomain/devops`, as guarantee 5 states; who runs the check stays a role question.

**Result: Consent.** Final wording: A: a release of `tech:capability/contract-compatibility-checking` reaches Product Teams only on the row "pipeline tooling, CI checks" (Technical CI/CD practices & pipeline tooling and Product Team DevOps, `pt:subdomain/devops`), as guarantee 5 already states, and DevOps takes it into the team's pipeline; its results stay inside the team; no row is drawn from API documentation & contract tooling to a Product Team. Close open question 1 of the entry and contract and remove `tech.undecided.api-contract-tooling-route-to-teams` from this capability's contract error table and tool design (the code stays defined; other capabilities use it). Who runs the check is a role question, left open. (`pt-product-development`, `tech-delivery-practices-tooling`)

#### tech2-044

**Question:** Report of an experiment's findings (stage 6 gap of `innovation-intake-and-experiment`); and whether the meaning check with the origin team (`innovation-generalization` open question 2) is closed by tech-079

**Round 1 status:** Differ

**Round 2 responses:**

- `pt-product-evolution`: Can live with [C (also B)]. C closes the meaning check without making the origin team a gate: the Innovation generalizer asks through `tech:capability/product-team-innovation-intake` on the existing two-way row to Local innovation, the answer is advice and the approval does not wait, which fits FINAL-SET tech-079 and pt-075 and the Technical Team's "demons ...
- `tech-experimentation-innovation`: Can live with [C or B]. Both options name `product-team-innovation-intake` as the stage 6 sender on the existing row to Local innovation, so the gap is filled either way. My way of closing open question 2 of `innovation-generalization` is only a **Proposal**, and it needs agreement from `pt-product-evolution`. ...

**Result: Consent, choice of options.** Acceptable to both agents: **C** (`tech-experimentation-innovation`'s: stage 6 of `tech:journey/innovation-intake-and-experiment` `uses` `tech:capability/product-team-innovation-intake`, which also sends the experiment's findings to the origin team on the existing row to Local innovation; the stage 6 gap keeps only "How long experiment records are kept is not stated" (P); **Proposal** to close open question 2 of `innovation-generalization`: before approving a draft, the Innovation generalizer asks the origin team about its meaning through `product-team-innovation-intake`, the answer is recorded as advice and the approval does not wait; `tech.undecided.meaning-check-with-origin-team-route` is then retired) or **B** (`pt-product-evolution`'s: open question 2 stays open and the code stays until it is decided; the stage 6 sender is `product-team-innovation-intake` as under C). Preferences: `pt-product-evolution` prefers C and asks for the short wording "The origin team's advice does not bind it to adopt the generalized result (FINAL-SET pt-076: an offer, not an obligation)"; who answers for the origin team stays a role question (`pt:role/innovation-liaison` is a candidate only); `tech-experimentation-innovation` proposed C and can accept B. No choice is made here.

**Knock-on:** The Technical context map (line 144) names only "adoption report back"; if C is chosen the row from Generalization & validation to Local innovation names all three: the outcome and credit, the experiment's findings and the meaning query. Work for `context-map-cartographer` (`pt-product-evolution`, `tech-experimentation-innovation`).

#### tech2-048

**Question:** Which Product Team capability records a pilot-hosting decision (`pt:capability/team-decision-record` or `pt:capability/consensus-decision-making`)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-management`: Can live with [candidate (A)]. As I answered in round 1: the decision is reached in `pt:capability/consensus-decision-making` and recorded in `pt:capability/team-decision-record`, which `research-method-piloting` reads.
- `tech-knowledge-engineering`: Can live with [candidate (A)]. Same as `pt-management`'s and my round 1 answer; `pt-management`'s side governs where the Product Team's capabilities are concerned.

**Result: Consent.** Final wording: A: `pt:capability/team-decision-record` records the hosting team's acceptance or refusal of a pilot invitation; the decision itself is reached in `pt:capability/consensus-decision-making`; `research-method-piloting` reads the accept or decline from `team-decision-record`. (`pt-management`, `tech-knowledge-engineering`)

#### tech2-049

**Question:** Practitioner recruitment and withdrawal in pilot hosting (contract open question 3)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with [candidate]. Recruiting and withdrawal sit with the hosting Product Team under `research-privacy-safeguards`, and only de-identified findings are kept, which fits Privacy & data protection. What happens to records already made when someone withdraws is policy content, so it is not answered here. Not a team question (P) for that rule.
- `pt-product-ontology`: Can live with [candidate]. It matches my round 1 Proposal: recruitment and withdrawal sit in the Product Team's practitioner research under `research-privacy-safeguards`, as the domain map places recruitment in Practitioner interviews and observation. ...
- `tech-knowledge-engineering`: Can live with [candidate]. Practitioner research methods recruits nobody and handles no withdrawal; "pilot incomplete" is a finding against the pilot's success criteria, not a result about the method. What happens to records already made is left to `bss-data-management-security` (Business Support's privacy policy), and incentive rules stay open (P).

**Result: Consent.** Final wording: The hosting Product Team finds its practitioners and handles a withdrawal in its own research: it recruits them in `pt:capability/practitioner-interviews-and-observation` after the safeguards and consent are recorded in `pt:capability/research-privacy-safeguards`; a withdrawal is recorded there and nothing more is recorded from the practitioner. Practitioner research methods recruits nobody. `tech:capability/research-method-piloting` records a pilot with too few practitioners, or one weakened by a withdrawal, as "pilot incomplete" (a finding against its success criteria, never a result about the method) and keeps only de-identified findings already made; `tech.undecided.pilot-practitioner-recruitment-not-defined` is retired and `tech.undecided.pilot-participation-shortfall-or-withdrawal` reworded to that outcome. What happens to records already made follows Business Support's privacy policy (left to `bss-data-management-security` by `pt-product-ontology`); incentive rules stay open (policy). (`pt-product-ontology`, **Proposal**; `tech-knowledge-engineering`) What happens to records already made when a practitioner withdraws is policy content (P) and is not answered here (`bss-data-management-security`, `pt-product-ontology`, `tech-knowledge-engineering`); incentive rules stay open (P).

#### tech2-052

**Question:** Knowledge formats and the Data steward's scope in the 'data catalog, stewardship' contract (open questions 2 and 3)

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-data-management-security`: Can live with [B (also A)]. Both options agree on the scope (FINAL-SET bss-078) and on "fields that cross, not a storage format". `tech-knowledge-engineering`'s field list for a comparison is enough for this contract. Classification and the personal-data marking stay in the data catalog entry itself, so I do not need them listed in this contract.
- `tech-knowledge-engineering`: Can live with [A or B; merged wording preferred]. Both close the Data steward's scope on FINAL-SET bss-078 and set no storage format. Merged wording I can live with: the data catalog exposes A's fields (asset id, label, meaning, location, owning subdomain, classification, personal-data marking, status), the registry exposes B's (identifier, label, meaning, owning side, data ass ...

**Result: Consent.** Final wording: Merged wording (`tech-knowledge-engineering`'s; `bss-data-management-security` can live with A or B and says KE's field list for a comparison is enough): the Data steward's scope is settled by FINAL-SET bss-078 (a catalog change that settles a disagreement between two records, or changes an asset's owner, classification or meaning), written into the contract and the open question closed. The contracts set no storage format. The data catalog exposes asset id, label, meaning, location, owning subdomain, classification, personal-data marking and status; the registry exposes identifier, label, meaning, owning side, data asset reference and status; the comparison uses the fields both share (identifier, label, meaning, owner, status); precondition 3 of `registry-and-data-catalog-alignment` reads "both sides expose those fields"; `bss.undecided.data-catalog-format` is no longer cited. Classification and personal-data marking stay in the data catalog entry itself and need not be listed in this contract (`bss-data-management-security`).

#### tech2-059

**Question:** Field for a stage note in the graph schema (stage note on stage 3 of `graduate-and-developing-employee-placement` is held in the journey `description`)

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with [candidate]. Same as my round 1 answer; `mgmt:journey/technical-team-placement` keeps the matching text in its stage 2 `gap` (FINAL-SET mgmt-062).
- `tech-knowledge-engineering`: Can live with [candidate (Option A)]. Same as my round 1 answer: one note on one stage does not justify a new schema field; the `description` and the matching `gap` (FINAL-SET mgmt-062) carry it.
- `tech-talent-development`: Can live with [candidate (Option A)]. `FINAL-SET.md` mgmt-062 decided no new edge or property type, and the stage note is already in the journey `description`; nothing in the schema needs to change.

**Result: Consent.** Final wording: Option A: add no stage-note field. The stage 3 note of `tech:journey/graduate-and-developing-employee-placement` stays in the journey `description` (and `mgmt:journey/technical-team-placement` keeps the matching text in its stage 2 `gap`, FINAL-SET mgmt-062); nothing is added to `ontologies/_schemas/README.md` or the JSON Schema. (`mgmt-human-resources`, `tech-knowledge-engineering`, `tech-talent-development`)

#### tech2-063

**Question:** Is a branch into another journey (vulnerability exploited, discrimination alleged) a branch of the adopted shape or a `hands_to`?

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with [candidate (Option A)]. It is my round-1 answer for `bss:journey/vulnerability-remediation`: a `hands_to` into `bss:journey/security-incident-response`, with no branch. The discrimination case is left to its owners.
- `tech-knowledge-engineering`: Can live with [candidate (Option A)]. Same as my round 1 answer: work that starts another journey with its own trigger and outcome is a `hands_to`, not a branch (consistent with tech2-064: a branch has no stages of its own). The discrimination case is for its owning agents.

**Result: Consent.** Final wording: Option A: a branch that sends the work into another journey with its own trigger and outcome is a `hands_to`, not a branch. For `bss:journey/vulnerability-remediation`: keep `props.hands_to: ["Responding to a security incident (this domain), if exploited"]`, add no entry to `props.branches`, and the stage 5 gap becomes "If the vulnerability has been exploited, the journey hands to `bss:journey/security-incident-response`." The discrimination case is left to its owning agents. (`bss-data-management-security`, `tech-knowledge-engineering`)

#### tech2-066

**Question:** Does a branch condition need a decision row of its own each time?

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with [candidate (Option A)]. Same as my round-1 answer and `tech-knowledge-engineering`'s.
- `tech-knowledge-engineering`: Can live with [candidate (Option A)]. Matches my round 1 answer and the deviation rule; the added FINAL-SET or CONFIRMATIONS id and "names each by journey and key" make the trace checkable.

**Result: Consent.** Final wording: Option A: yes. Each declared branch's `decision` names the "Decisions from review" row (domain map or decisions file, and date, or a FINAL-SET or CONFIRMATIONS id) that adopted it; one row may cover several branches if it names each by journey and key; an empty `decision` stays a validator warning, as for deviations. (`mgmt-strategy-governance`, `tech-knowledge-engineering`)

#### pt2-001

**Question:** Edge and `relates_to` for the new capability `customer-breach-notice-delivery`: `bss:capability/breach-notification` precedes it, and `relates_to` its domain

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-data-management-security`: Can live with [B (also A)]. `requires` states the dependency more strongly than `precedes`: delivery rests on the notice Privacy & data protection approved. That edge already ties the capability to my side, so the extra `relates_to` is not needed. ...
- `pt-customer-experience`: Objection [Objection to A's first edge only. I can live with B, or with this merged wording: draw `pt:capability/customer-breach-notice-delivery` `requires` `bss:capability/breach-notification` (props.basis `open-register-2 pt2-001; ...]. The approved notice is precondition 1 of the contract (lines 41-44) and FINAL-SET pt-056 says the capability `requires` the row from Privacy & data protection; the schema's `requires` ("needs the target first", `ontologies/_schemas/README.md`) fits that and `precedes` (order only) understates it, the same distinction I applied t ...

**Result: Consent, choice of options.** Option A as worded is not acceptable to everyone: `pt-customer-experience` objects to its first edge (`bss:capability/breach-notification` `precedes` `pt:capability/customer-breach-notice-delivery`): the approved notice is precondition 1 of the contract (lines 41-44) and FINAL-SET pt-056 says the capability `requires` the row from Privacy & data protection; the schema's `requires` ("needs the target first") fits and `precedes` (order only) understates it. Acceptable to both agents: **B** (draw `pt:capability/customer-breach-notice-delivery` `requires` `bss:capability/breach-notification` in the Product Team graph, props.basis `open-register-2 pt2-001; pt:catalog/contract/customer-breach-notice-delivery, precondition 1`, and update the contract's Related capabilities row from `precedes` to `requires`; no `relates_to` to the Customer Experience domain) or **B plus A's second edge** (the same `requires` edge, and also `pt:capability/customer-breach-notice-delivery` `relates_to` `bss:subdomain/privacy-data-protection` with `props.role: "source of the approved breach notice"`, a pattern the Product Team graph already uses). `pt-customer-experience` accepts either, in place of its "no edge"; `bss-data-management-security` accepts B (and A) and says the extra `relates_to` is not needed, which is not an objection. `requires` in place of `precedes` is what would change `pt-customer-experience`'s mind. No choice is made here.

**Knock-on:** Retire the older Business Support edge `bss:capability/breach-notification` `precedes` `pt:capability/support-request-handling` (basis "stage 2 before stage 3") once this edge is drawn (`bss-data-management-security`, `pt-customer-experience`).

#### pt2-005

**Question:** `pt:journey/team-vendor-exit` stage 5 still `uses` `mgmt:capability/supplier-risk-and-exit-planning`

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with [candidate (Option B)]. This follows open point 2 (9 December 2026): a Product Team's own vendor contract within its limits needs no Procurement result, so supplier risk and exit planning leaves stage 5. The risk reaches Enterprise risk through `pt:capability/team-risk-reporting`. ...
- `pt-finance`: Can live with [candidate (B)]. This matches the confirmed Open point 2 (conflict 12) in PT `decisions-steward-survey.md`: a Product Team's own vendor needs no Procurement result, and a team vendor's risk reaches Enterprise risk through the team's own risk report. The roles at stage 5 are a role question, and I take no position on them.
- `pt-management`: Can live with [candidate (B)]. Matches my round 1 answer and FINAL-SET's routing of supplier risk through the team's one risk report (leftover decision L3) to Enterprise risk. The roles named on stage 5 are as I wrote them and remain candidate roles (a role question, parked in Management domain map open question 13), not a decision of this item.

**Result: Consent.** Final wording: Option B: remove the `uses` edge from stage 5 of `pt:journey/team-vendor-exit` to `mgmt:capability/supplier-risk-and-exit-planning`; stage 5 keeps `pt:capability/team-risk-reporting`. `mgmt-shared-operations`: change `hands_to` "Management: supplier risk and exit planning" to "Management: Enterprise risk, through pt:capability/team-risk-reporting". `pt-management`: stage 5 becomes "Input to the team's risk report", roles `pt:role/team-purchasing-coordinator` and `pt:role/work-coordinator` (`mgmt:role/corporate-buyer` and `mgmt:role/enterprise-risk-officer` leave the stage). (`mgmt-shared-operations`, `pt-management`) The roles named on stage 5 stay a role question (`pt-management`, `pt-finance`, `mgmt-shared-operations`).

#### pt2-006

**Question:** Edges around the rule correction method (`precedes` the method, `parallel_with` error correction) in `pt:journey/catalog-error-correction`

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-ontology`: Can live with [candidate]. Both edges follow FINAL-SET pt-007 and the Technical contract's Related capabilities table; replacing the stale Technical edges is `tech-knowledge-engineering`'s side, and I agree to it.
- `tech-knowledge-engineering`: Can live with [candidate]. Matches my round 1 answer, including replacing the two stale edges in the Technical graph so both graphs and the Technical contract's Related capabilities table agree (FINAL-SET pt-007).

**Result: Consent.** Final wording: Draw both edges: `pt:capability/rule-correctness-review` `precedes` `tech:capability/ontology-rule-correction-method` (order only; the method is optional), and `tech:capability/ontology-rule-correction-method` `parallel_with` `pt:capability/catalog-error-correction` (both at stage 5 of `pt:journey/catalog-error-correction`; optional coaching during the correction), each with basis FINAL-SET pt-007 and `tech:catalog/contract/ontology-rule-correction-method`. `tech-knowledge-engineering` adds: in the Technical graph they replace the stale `ontology-rule-correction-method` `parallel_with` `rule-correctness-review` and `ontology-rule-correction-method` `precedes` `catalog-error-correction`. (`pt-product-ontology`, `tech-knowledge-engineering`)

#### pt2-007

**Question:** The older `parallel_with` between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing`

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with [candidate]. The `requires` edge decided in Conflict 10 replaces the older `parallel_with`. Business Support's side agrees to remove it from the Product Team graph.
- `pt-go-to-market`: Can live with [candidate]. The `parallel_with` edge is superseded by `contract-signature-routing` `requires` `bss:capability/signature-routing` (Conflict 10); `bss-legal` agrees for Business Support's side.

**Result: Consent.** Final wording: Remove the edge `pt:capability/contract-signature-routing` `parallel_with` `bss:capability/signature-routing` from the Product Team graph; it is superseded by the `requires` edge between the same two capabilities (basis Conflict 10). Business Support's side agrees. (`bss-legal`)

#### pt2-011

**Question:** What replaces `mgmt.undecided.emergency-closure` in `emergency-referral-and-response` (Product Team side)

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [candidate, including `pt-product-development`'s addition to guarantee 8 and closing its open question 5]. The closure is Enterprise risk's output (`record-emergency-closure`, guarantee 9) and the emergency stays declared for the team until it arrives; the addition matches what the binding decisions do at closure.
- `pt-management`: Can live with [candidate]. Project management has no stake beyond the team's risk report: an emergency keeps its own route (pt2-036), and the closure arriving as an input from Enterprise risk does not touch consensus, escalation or the risk report.
- `pt-product-development`: Can live with [candidate]. It is my round 1 wording on the Product Team side and rests on Management contract guarantee 9 and operation `record-emergency-closure`; rule mgmt-099 lets the code leave this contract once nothing here uses it.

**Result: Consent.** Final wording: No code replaces `mgmt.undecided.emergency-closure` in `pt:catalog/contract/emergency-referral-and-response`: delete the error row that cites it and remove the code from `pt/tools/operations/emergency-referral-and-response.yaml`; the closure is an input from Enterprise risk (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9; operation `record-emergency-closure`) and the emergency stays declared for the team until it arrives. `mgmt-risk-compliance` words the closure row "Enterprise risk closes the emergency ... and tells the team over the row Product Teams – Enterprise risk (emergency declaration and coordination out)". `pt-product-development` words the input row "The closure" and adds to guarantee 8 "until the emergency is closed; at closure the binding decisions stop prevailing and the incident is the Incident coordinator's again", and closes open question 5. (`mgmt-risk-compliance`, `pt-product-development`)

#### pt2-018

**Question:** Context-map row Purchasing & outside services to Component sourcing adoption (`pt-finance` row 4)

**Round 1 status:** Differ

**Round 2 responses:**

- `pt-finance`: Can live with [B (also A)]. `tech-architecture-standards` asked for the adoption record under pt-085 and owns the register. Technical Architecture & Standards 9 counts adoption from the shipped-component record, so B keeps the record without asking a report of the team. That suits a team buying within its own limits. ...
- `tech-architecture-standards`: Can live with [B only]. I cannot live with A as worded. Technical `decisions-steward-survey.md` Architecture & Standards 9 counts adoption from each product's shipped-component record (register contract, precondition 3). FINAL-SET pt-085 says "as for any adopter", which points to that same route. ...

**Result: Consent.** Final wording: Option B: Draw no new row from Purchasing & outside services to Component sourcing (build or buy): the adoption from a team's own purchase of a recommended component reaches `tech:capability/recommendation-and-adoption-register` on the existing row Product engineering to Reusable frameworks & components, "Shipped-component records, read for adoption" (Technical map line 170), and the output "That the team bought a component Durion has recommended, as an adoption" to `tech:subdomain/component-sourcing-build-or-buy` is removed from `pt:operation/product-purchasing/approve-order` (needs agreement from `pt-finance`). (`tech-architecture-standards`) `pt-finance` can live with B (also A) and agrees to remove the adoption output from `pt:operation/product-purchasing/approve-order` and keep the `pt:capability/product-purchasing` `relates_to` `tech:capability/recommendation-and-adoption-register` edge. `tech-architecture-standards` can live with B only and not with A as worded (adoption is counted from each product's shipped-component record, Technical Architecture & Standards 9; an adoption output from `approve-order` would be a second route and double-count); it would change its mind if A were worded so that the widened row only *describes* the purchase, which is recorded as an adoption from the shipped-component record, and the adoption output is removed (needs `pt-finance`; `pt-finance` has not answered that rewording).

#### pt2-019

**Question:** Which Customer success & accounts or Privacy channel and record of delivery serves a breach notice, and who tells individuals under a business customer's contract

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-data-management-security`: Can live with [B, adding one clause]. Wording I need added to B: "and returns 'notice delivered' for each customer to Privacy & data protection for the breach record". A breach record must show that notification was completed, not only that a delivery failed. Without the clause I would object. ...
- `pt-customer-experience`: Can live with [A or B (both Proposals); merged wording acceptable]. Per the Close readings, I read this as agreed in direction: both options deliver through the Customer success partner to a recorded notice contact, keep the record in Customer success & accounts, report back to Privacy & data protection, and leave who tells individuals to pt2-020 (E) and `bss-data-management-security`. ...

**Result: Consent.** Final wording: Option B: Proposal (Customer success & accounts): the approved notice is delivered in writing to each affected customer's notice contact recorded in the customer contract register (Sales & customer contracts, read), sent by the Customer success partner, with the same text posted to the customer's open support channel so replies reach `pt:capability/support-request-handling`; the record of delivery, kept in Customer success & accounts, holds per customer the notice id and version, contact, channel, time sent and delivered or failed, and a failed delivery is retried on the account's other recorded contact and reported to Privacy & data protection. Who tells individuals under a business customer's contract is not answered here: it waits on the law (pt2-020, E) and stays with `bss-data-management-security`. (`pt-customer-experience`) Condition of `bss-data-management-security` for consent (it would otherwise object): B adds "and returns 'notice delivered' for each customer to Privacy & data protection for the breach record" (a breach record must show that notification was completed, not only that a delivery failed); the record of delivery falls under the retention schedule and legal holds by the existing policy, so B need not say so. `pt-customer-experience` can live with A or B and with a merged wording (it suggests, without needing it, adding B's failed-delivery handling to A); the clause is not objected to. Who tells individuals under a business customer's contract is not answered here (pt2-020, E; `bss-data-management-security`). Option A is `bss-data-management-security`'s own round-1 proposal; it did not restate it in round 2.

#### pt2-025

**Question:** Whether `role-and-pay-frameworks` stays in stage 1 of `pt:journey/bonus-structure-and-payout` now that `corporate-bonus-rule-setting` is added

**Round 1 status:** Differ

**Round 2 responses:**

- `mgmt-human-resources`: Can live with [B]. `mgmt:capability/role-and-pay-frameworks` (Talent acquisition) sets roles and base pay rates only and holds no bonus rules; bonus rules are Governance's (Product Team Finance 3, FINAL-SET pt-050), and the published frameworks still reach the stage through `bss:capability/role-and-pay-framework-alignment`. ...
- `mgmt-strategy-governance`: Can live with [A or B]. `role-and-pay-frameworks` is Human Resources' capability, so whether stage 1 still reads it is for `mgmt-human-resources` and `pt-finance`; Governance's part, `corporate-bonus-rule-setting` at stage 1 (FINAL-SET pt-050), is in both options.
- `pt-finance`: Can live with [B preferred; A acceptable]. I can live with A if the stage reads "the corporate bonus and pay rules", with `corporate-bonus-rule-setting` used beside `role-and-pay-frameworks`. The `bonus-structure-design` entry and contract must then say "beside", where they now say the new capability is used "in place of Role and pay frameworks" (carry-through work). ...

**Result: Consent, choice of options.** Acceptable to all three agents: **B** (`pt-finance`: drop the use of `mgmt:capability/role-and-pay-frameworks` at stage 1 and the edge `role-and-pay-frameworks` `precedes` `pt:capability/bonus-structure-design`; stage 1 uses `corporate-bonus-rule-setting` and keeps `bss:capability/role-and-pay-framework-alignment`; stage 1 renamed "Reading of the corporate bonus rules"; `mgmt-human-resources` prefers it: role-and-pay-frameworks sets roles and base pay only and holds no bonus rules) or **A** (`mgmt-strategy-governance`: keep the use beside `corporate-bonus-rule-setting`, the stage reading "the corporate bonus and pay rules"), under conditions: `mgmt-human-resources` accepts A only if it keeps just the stage-1 use and drops the `precedes` edge to `pt:capability/bonus-structure-design`, which no source supports; `pt-finance` accepts A if the stage reads "the corporate bonus and pay rules" and the `bonus-structure-design` entry and contract say "beside" where they now say the new capability is used "in place of Role and pay frameworks" (carry-through work). The conditions do not conflict. `mgmt-strategy-governance` can live with either; whether stage 1 still reads `role-and-pay-frameworks` is for `mgmt-human-resources` and `pt-finance`. No choice is made here.

#### pt2-027

**Question:** Whether an event and a cross-domain contract carry `hand-over-agreed-budget` and the funding requests

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with [candidate]. The agreed-budget part is my own answer (conflict 6; the books are the one register of the budget). I stand aside on the funding-request part, which is for `mgmt-strategy-governance` (Product portfolio management).
- `mgmt-strategy-governance`: Can live with [candidate, including the funding-request part]. PT Finance 9 and Conflict 16: extra funding is a separate request to Product portfolio management, which decides with Capital planning; row exists (Management line 235, Product Team line 219). ...
- `pt-finance`: Can live with [candidate]. This is my round 1 answer: PT Finance 8 and 9, FINAL-SET pt-055 and pt-089, and the rows at Product Team context map lines 217 and 219. The funding-request contract still needs `mgmt-strategy-governance`, which holds Product portfolio management, to agree as the other side.

**Result: Consent.** Final wording: For the agreed budget: define the event `pt:event/operating-budget-planning/agreed-budget-handed-over`, emitted by `pt:operation/operating-budget-planning/hand-over-agreed-budget` and consumed by `mgmt:capability/team-and-consolidated-bookkeeping`, and one cross-domain contract on the existing row "The team's agreed budget, registered" (Product Team context map line 217; Management line 271) (`pt-finance`, `mgmt-finance-investor-relations`). For the funding requests: only `pt-finance` answers: events `pt:event/operating-budget-planning/extra-funding-requested` and `pt:event/budget-tracking-and-variance/extra-funding-requested`, and a two-way cross-domain contract on the row Team budget & P&L to Product portfolio management, "Funding requests; the decision back" (line 219). `mgmt-finance-investor-relations` stands aside on that part, so its Management side (`mgmt-strategy-governance`) has not answered. Funding-request part: `mgmt-strategy-governance` (Product portfolio management) accepts the two-way contract on the row Team budget & P&L to Product portfolio management (PT Finance 9; Conflict 16; Product Team line 219, Management line 235), which settles the point `pt-finance` left open. **Proposal** of `mgmt-strategy-governance`: the Management side of the contract is `mgmt:capability/investment-case-management`, with the decision back given with Capital planning; `mgmt-finance-investor-relations` stood aside on the funding part and has not confirmed the Capital planning link.

#### pt2-028

**Question:** Which subdomain sends a price request to Governance: no row carries it from Pricing & subscriptions

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with [candidate (no new row)]. Same as my round-1 answer; the register text is stale.
- `pt-go-to-market`: Can live with [candidate]. The row exists in both maps (Product Team line 226; Management line 241); the register's "no row" was stale text.

**Result: Consent.** Final wording: No new row: the existing two-way row Pricing & subscriptions to the Management Team, "Requests for a price outside the team pricing limit; the answer back" (Product Team context map, line 226; Management context map, line 241, Product Teams to Governance) carries the price request, sent by `pt:capability/price-setting` and received by `mgmt:capability/above-limit-price-decision`. (`pt-go-to-market`)

#### pt2-030

**Question:** How Revenue collection & billing operations' acceptance is carried back to the launch; what else makes sales ready; how a launch that does not sell is recognised

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-service-management`: Stand aside. Billing acceptance and sales readiness sit with Go-to-Market and Revenue collection & billing operations, not with the Business Support service catalog. Part (2) is already parked as policy content (pt2-021, P).
- `mgmt-finance-investor-relations`: Can live with [candidate]. Part (1) suits Revenue collection & billing operations: the acceptance states only that billing is configured (or returns it with reasons) and does not re-check the price, so it is a service and not a gate. ...
- `pt-go-to-market`: Can live with [candidate]. My own round 1 answer; part (2) stays parked as pt2-021 (P) and part (3) stays a Proposal. The widening of the row to two-way still needs agreement from `mgmt-finance-investor-relations` for the Revenue collection & billing operations side.

**Result: Consent.** Final wording: (1) Widen the row Pricing & subscriptions to Revenue collection & billing operations (Product Team context map, line 225; Management, line 272) to two-way, with "the acceptance of the hand-over (configured, or returned with reasons) back", received by `pt:capability/billing-service-configuration` and read by `pt:capability/sales-readiness-confirmation` inside Go-to-Market; the acceptance is that it is configured, not a re-check of the price. (2) What else makes sales ready is the readiness criteria, policy content parked as pt2-021 (P). (3) **Proposal:** a launch "sells" when its release puts a new or changed plan or price on sale, marked when `pt:capability/product-launch-coordination` takes the launch in; any other launch has no billing condition. (`pt-go-to-market`)

**Knock-on:** On the apply, Management context-map line 272 is widened to two-way too, naming the Revenue collection & billing operations capability that sends the acceptance (`mgmt-finance-investor-relations`). Part (2) stays parked as pt2-021 (P); part (3) stays a **Proposal**.

#### pt2-034

**Question:** No row carries the request for chargeback evidence (to Customer contract register)

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with [candidate (I read my "Already settled" and the candidate as the same answer)]. Go-to-Market 16 and FINAL-SET pt-057 settle it. On the apply, the Management row (line 273) should name Sales & customer contracts. The stale open question and the stale code `mgmt.undecided.chargeback-evidence-route` in `tools/operations/payment-dispute-handling.yaml` should then be updated to cite the rows.
- `pt-go-to-market`: Can live with [candidate]. Agreed or already settled reads the same (Go-to-Market 16 with FINAL-SET pt-057). I can also live with `mgmt-finance-investor-relations`' addition that the Management row (line 273) name Sales & customer contracts as the Product Team subdomain.

**Result: Consent.** Final wording: No new row: the existing two-way row Sales & customer contracts to the Management Team, "Requests for chargeback evidence; the evidence back" (Product Team context map, line 224; Management context map, line 273, Product Teams to Revenue collection & billing operations) carries the request, answered by the operation `hand-over-chargeback-evidence` of `pt:capability/customer-contract-register`. (`pt-go-to-market`) Added by `mgmt-finance-investor-relations` (and accepted by `pt-go-to-market`): on the apply the Management row (line 273) names Sales & customer contracts as the Product Team subdomain; the stale open question and the stale code `mgmt.undecided.chargeback-evidence-route` in `tools/operations/payment-dispute-handling.yaml` are then updated to cite the rows.

#### pt2-039

**Question:** Whether the Management Team's outcome on a matter other than a hiring decision binds the team; `escalation-outcome-for-other-matters` and `escalation-procedure-not-defined`

**Round 1 status:** Already settled

**Round 2 responses:**

- `bss-team-management`: Can live with [candidate (Already settled, Option B)]. Management S&G 6 and 7 settle it, and they match Business Support's route (mediation by a Coaching & Advice member, then Governance, back to the team; Business Support domain map, 7 December 2026). ...
- `mgmt-strategy-governance`: Can live with [candidate (already settled, Option B)]. S&G 6 and 7, FINAL-SET tech-066, Technical TM 3.
- `pt-management`: Can live with [Already settled, Option B]. Settled by Management Strategy & Governance 6 and 7, FINAL-SET tech-066 and Technical Team Management 3: the outcome is direction that returns the matter to the team, binding only on a reserved matter, and a team that still cannot agree takes it to The Board with each member's position. ...
- `tech-team-management`: Can live with [candidate (Already settled, Option B)]. My round 1 answer said the same. It is cited from Management Strategy & Governance 6 and 7, FINAL-SET tech-066 and Technical Team Management 3. For the Technical Team, the outcome is direction only on any matter, and the team must still agree itself. ...

**Result: Consent.** Final wording: Already settled, Option B: on a matter other than a hiring decision the Management Team's outcome is direction that returns the matter to the team, binding only on a reserved matter; a team that still cannot agree sends the matter to The Board with each member's position. Cited: Management `decisions-steward-survey.md` Strategy & Governance 6 (line 107) and 7 (line 108); FINAL-SET tech-066; Technical `decisions-steward-survey.md` Team Management 3 (line 133). All four found. (`mgmt-strategy-governance`, `pt-management`, `tech-team-management`)

**Knock-on:** The escalation contracts that still call the outcome undecided are a carry-through gap, not a new question (`pt-management`, `bss-team-management`, `tech-team-management`, `mgmt-strategy-governance`).

#### pt2-047

**Question:** Whether agent logs are covered by `backup-and-restore-operation`

**Round 1 status:** Differ

**Round 2 responses:**

- `bss-data-management-security`: Can live with [B (also A)]. "Whoever holds the record carries out the rule" (domain map, Records management & retention), and SRE holds the agent's trail. B already has the hold check, the published period and the SRE approval (contract preconditions 2 to 4, guarantees 3 to 5). ...
- `pt-product-development`: Can live with [B preferred; can live with A, with one added clause]. A is a literal reading of FINAL-SET bss-039 (my own earlier answer), and both options keep disposal inside Product Development. To live with A, add: "Before an agent-log entry is disposed of, `pt:capability/production-ai-agent-oversight` confirms that no open AI-agent incident or review still needs it", so the oversight contract ...

**Result: Consent, choice of options.** Acceptable to both agents: **B** (`pt-product-development`: entries in the AI agent's action trail are disposed of in `pt:capability/production-ai-agent-oversight` (SRE), which keeps its `requires` edges to `bss:capability/retention-schedule-management` and `bss:capability/legal-hold-handling` and its stage 5 use in `bss:journey/retention-and-disposal-cycle`; `backup-and-restore-operation` covers trail entries only as part of a backup it disposes of; `bss-data-management-security` can live with it: B already has the hold check, the published period and the SRE approval, and evidence of disposal still goes to `bss:capability/records-disposal`) or **A** (`bss-data-management-security`: agent logs held in production, including backups, are disposed of by `backup-and-restore-operation` to the retention schedule after a fresh hold check, reported to `records-disposal`; logs held elsewhere stay with their holders), A with one condition of `pt-product-development`: "Before an agent-log entry is disposed of, `pt:capability/production-ai-agent-oversight` confirms that no open AI-agent incident or review still needs it", so the oversight contract's guarantees 3 to 5 become that input. `pt-product-development` prefers B. No choice is made here.

#### pt2-051

**Question:** Whether `team-vendor-exit` stage 4 uses `vendor-data-recovery`

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with [candidate (A)]. `bss:capability/contract-ending-and-transfer-support` passes on what the vendor contract obliges on data return. Which capability `vendor-data-recovery` replaces at stage 4 is for `pt-product-development`, and I stand by that split.
- `pt-finance`: Can live with [candidate (A)]. The team's exit from its own vendor is where Purchasing & outside services ends a contract. Recovering the data the vendor contract obliges it to return, at stage 4 with Business Support's contract-ending support, does not change the team's limits or who pays. Which capability it replaces is `pt-product-development`'s choice.
- `pt-product-development`: Can live with [candidate (A)]. `vendor-data-recovery` sits in DevOps (FINAL-SET bss-037) and its accountable role is already on stage 4; `customer-environment-and-data-migration` sets up a new customer's environment and does not belong there. `pt-finance` owns the journey.

**Result: Consent.** Final wording: A: stage 4 ("Return of data and closure of the contract") of `pt:journey/team-vendor-exit` `uses` `pt:capability/vendor-data-recovery`, alongside `bss:capability/contract-ending-and-transfer-support`, which passes it what the vendor contract obliges on data return. `pt-product-development` places it in place of `pt:capability/customer-environment-and-data-migration` (which sets up a new customer's environment); `bss-legal` leaves that to `pt-product-development`. (`bss-legal`, `pt-product-development`)

#### pt2-054

**Question:** New wording of the outcome of `pt:journey/local-innovation-sharing` (a Proposal)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-evolution`: Can live with [candidate]. It is my round 1 wording, accepted by `tech-experimentation-innovation`; it follows FINAL-SET pt-075 and names no Technical capability inside the outcome, so it stays true whatever the Technical side does with its stages.
- `tech-experimentation-innovation`: Can live with [candidate]. It is the wording I accepted in round 1. The report back is sent by `product-team-innovation-intake` at stage 5 of `tech:journey/innovation-generalization-and-validation`, which is on my side.

**Result: Consent.** Final wording: Adopt the wording already in the graph as the outcome of `pt:journey/local-innovation-sharing`: "The innovation is recorded, tried and handed to the Technical Team, which reports the outcome and the credit back through its own journey"; its status changes from Proposal to decided once The Board confirms it. On the Technical side the report back is sent by `tech:capability/product-team-innovation-intake` at stage 5 of `tech:journey/innovation-generalization-and-validation`. (`pt-product-evolution`, `tech-experimentation-innovation`)

#### pt2-055

**Question:** The graph has no field for "read as an offer" (the edge `innovation-sharing` triggers `semantic-model-registration`)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-evolution`: Can live with [candidate (Option A)]. It matches my round 1 answer and FINAL-SET pt-076 (Board choice A, read as an offer); `props.note` and `props.basis` are already on the edge, and edges already carry notes, so no schema change or stage gap is needed.
- `tech-knowledge-engineering`: Can live with [candidate (Option A)]. Same as my round 1 answer: `props.note` and `props.basis` (FINAL-SET pt-076) on the `triggers` edge carry "an offer, not an obligation"; no schema change is needed for one edge.

**Result: Consent.** Final wording: Option A: the edge `pt:capability/innovation-sharing` `triggers` `tech:capability/semantic-model-registration` carries `props.note` "An offer, not an obligation..." and `props.basis` citing FINAL-SET pt-076, as already applied; no new field, no schema change, no stage gap. (`pt-product-evolution`, `tech-knowledge-engineering`)

## Consent, choice of options (7)

| Item | Acceptable options | One-line summary |
| --- | --- | --- |
| mgmt2-011 | A or B (C only if The Board keeps branches to the fraud journey) | Founder-role case in `mgmt-member-hiring` as a branch, shown by `omits` (A) or by stage `variants` with `mgmt:role/board-member` (B); both agents prefer B; `mgmt-team-management` accepts A only with the note "the team gives the board its view". |
| bss2-018 | A or B | Both put the use at stage 4 and draw `requires`; they differ only on keeping (A) or replacing (B) the reverse `relates_to`; neither agent minds. |
| tech2-044 | B or C | Stage 6 sender is `product-team-innovation-intake` under both; C also closes open question 2 of `innovation-generalization` (meaning check by advice, approval does not wait), B leaves it open; `pt-product-evolution` prefers C and asks for one sentence (an offer, not an obligation). |
| pt2-001 | B, or B plus A's `relates_to` | A's first edge (`precedes`) is objected to by `pt-customer-experience`; both agents accept `requires` with the reverse-side retirement of the older Business Support edge; the second edge to `bss:subdomain/privacy-data-protection` is accepted by `pt-customer-experience`, not needed by `bss-data-management-security`. |
| pt2-024 | A or B | Revised draft budget never opens the vacancy for the hire that gave "does not fit"; they differ on when a later check may give "fits" (A: new journey against the budget in force; B: not against a budget the team changed by its own consensus); each agent prefers one and can live with the other, and each withdrew a clause of its own. |
| pt2-025 | A or B | Whether `role-and-pay-frameworks` stays at stage 1 of `bonus-structure-and-payout`; B preferred by `pt-finance` and `mgmt-human-resources`; A with conditions (drop the `precedes` edge; the stage reads "the corporate bonus and pay rules" and the entry and contract say "beside"). |
| pt2-047 | A or B | Disposal of AI agent logs: `backup-and-restore-operation` (A) or `production-ai-agent-oversight` (B); `pt-product-development` prefers B and takes A with a clause confirming no open incident or review still needs the entry. |

## Unresolved (0)

None. In every item some one wording or option is acceptable to every responding agent. Where an agent named an option as the only one it could live with (mgmt2-032 A, mgmt2-052 B, pt2-018 B, tech2-017 B, pt2-019 B with a clause, mgmt2-042 A taken by the agent that withdrew B), the other agents named could live with that option, so no two conditions conflict. Points that the agents themselves left unresolved but that are not conditions of an item's consent are in "Cross-team conflicts reported in round 2".

## No answer (0)

None. Every item had at least one response.

## Not a team question (1)

- **mgmt2-059** (whether a member's own TMLU is a personal stake, part (c) of pt-099): proposed kind **P**. `mgmt-strategy-governance` answered "Not a team question (P)" and `pt-management` says the same in its reason; nobody contests it. `mgmt-strategy-governance` does not object to `pt-management`'s B going to The Board as the rule's wording. Round 1 had marked this item Differ because an Answer met a Not a team question; in round 2 the Answer gives way to P.

## For The Board

The items that have no single wording are the Consent, choice of options items, listed above with the options and each agent's conditions: mgmt2-011, bss2-018, tech2-044, pt2-001, pt2-024, pt2-025, pt2-047. There are no Unresolved items. In addition, the agents' own words in the consent items point to these points for The Board (none is a condition of an item's consent unless said):

- **mgmt2-011** (`mgmt-team-management`): whether `props.branches` may be used beyond `mgmt:journey/suspected-financial-fraud`, and whether `validate_graphs.py` counts a branch shown through stage `variants` alone; it would change the journey's stages. If The Board holds that branches stay limited to the fraud journey, both agents' second choice is the `omit-capability` deviation (option C).
- **tech2-017** (`bss-coaching-advice`, `bss-team-management`, `tech-team-management`): Conflict 20 (a TMLU is recorded after the agreement of those affected, whole-team consensus only for a dispute) and FINAL-SET bss-118 (a renegotiation after a held review needs the consensus of the member and the team) say different things for Business Support's own TMLUs; consent on B holds the Technical Team to Conflict 20. `bss-team-management` reads bss-118 as the later, specific rule; `tech-team-management` would change its mind only on a Board decision that makes bss-118 apply to every team or amends Conflict 20 for the Technical Team.
- **tech2-012** (`tech-team-management`): whether Technical Team Management 8 is marked superseded by Management Team Management 10.
- **mgmt2-032** (`mgmt-risk-compliance`): the team cannot narrow Finance & Investor Relations 9 as amended; consent on A means no such narrowing is asked. Nothing is needed from The Board unless the route is to be narrowed.
- **mgmt2-065** (`mgmt-strategy-governance`, raised by `mgmt-team-management`): where the member in a termination case works in Governance, Governance would take custody of a record about one of its own people while Team Management 8 and 9 send complaints about someone in Governance to Employment & separation; owners `mgmt-strategy-governance` and `mgmt-human-resources` (which was not asked on this item); which role holds the record is a role question.
- **mgmt2-059** (Not a team question, P): Governance's conflict-of-interest rule text, with `pt-management`'s B as the proposed wording if it goes to The Board.

## Cross-team conflicts reported in round 2

Reported by the agents; listed here, not resolved. Items are in the first column.

| Items | Reported by | The conflict | State after round 2 |
| --- | --- | --- | --- |
| tech2-017 | `bss-coaching-advice`, `bss-team-management`, `tech-team-management` | Conflict 20 against FINAL-SET bss-118 for a TMLU renegotiation; owners `bss-team-management` and `tech-team-management`; it would change `tmlu-negotiation`, `tmlu-review` and `tmlu-record-keeping` (Business Support) only if The Board reads them otherwise. `bss-team-management` says it is Business Support's own to carry through. | Not resolved; the item reaches consent on B. |
| mgmt2-034 | `bss-data-management-security` (and `mgmt-strategy-governance`) | FINAL-SET bss-059 lists Workplace technology & support and Procurement as Management hold-notice holders (Corporate records keeping now confirmed by mgmt2-027; Human Resources pending) and does not name Accounting & financial reporting, which holds the financial records an investigation of the Financial controller must preserve. For `mgmt-finance-investor-relations`, with `bss-data-management-security`; `mgmt-strategy-governance` takes no position. It would change whether the hold reaches those records through a named holder (`controller-fraud-outside-investigation`). `mgmt-finance-investor-relations` did not say whether Accounting & financial reporting is a holder. | Not resolved; not a condition of consent. |
| mgmt2-065 | `mgmt-strategy-governance` (raised by `mgmt-team-management`) | Governance holding the original of the TMLU of one of its own people, against Team Management 8 and 9 (amended). Owners `mgmt-strategy-governance` and `mgmt-human-resources`; it would change `tmlu-procedure-stewardship` and `member-tmlu-record-keeping`. | Not resolved; the item reaches consent on B with the row. |
| mgmt2-065 | `bss-coaching-advice` | Stage 2 of `mgmt:journey/termination-tmlu-custody` still carries the gap "When custody passes from the team to Governance is not decided"; a stale gap; it changes no stage, owner or outcome; park it in the Management domain map's open questions. | Goes with the consent (the gap is removed, `mgmt-strategy-governance`). |
| pt2-039 | `mgmt-strategy-governance` | The Product Team, Business Support and Technical escalation contracts still treat the outcome on other matters as undecided although S&G 6 settles it. Owners `pt-management`, `bss-team-management`, `tech-team-management`; carry-through gap. | Consent; the gap is carry-through work. |
| bss2-014 | `bss-data-management-security` | If FINAL-SET bss-061 and Conflict 24 / pt-010 were read as one store they would name different holders; option B (two stores) avoids it. | Resolved by the consent on B. |
| pt2-027 | `pt-finance` | `mgmt-strategy-governance` had to accept being the Management side of the funding-request contract. | Resolved in round 2 (`mgmt-strategy-governance` can live with it and proposes `mgmt:capability/investment-case-management` as the side). |
| pt2-036 | `pt-product-development` | `pt:capability/release-deployment` still `relates_to` `mgmt:subdomain/enterprise-risk` and `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` still exists, although delivery risk now reaches Enterprise risk only inside the team's risk report. Needs `mgmt-risk-compliance`. | Open Proposal; `mgmt-risk-compliance` did not comment on it; park in the Product Team domain map's open questions if not taken up. |
| pt2-032 | `pt-product-development` | The Product Team map still carries "SRE -> Pricing & subscriptions: Confirmation that a plan's service levels can be delivered" against FINAL-SET pt-052 (Product Team only). | Not resolved; work for `context-map-cartographer`. |
| pt2-011 | `pt-product-development` | The Management cross-domain contract `enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination` still marks the closure row "Open" (file of `mgmt-risk-compliance`). | Not resolved; changes none. |
| tech2-044, pt2-054 | `pt-product-evolution`, `tech-experimentation-innovation` | The Product Team map (line 312) carries the row for the outcome and credit of a shared innovation; the Technical map (line 144) has only "adoption report back" and no row from Generalization & validation. | Not resolved; work for `context-map-cartographer`; under C the row also carries the findings and the meaning query. |
| bss2-042 | `tech-talent-development` | Option A as worded relied on a row that exists only between Business Support and the Product Team. | Resolved: `bss-people-enablement` changed to B. |
| tech2-012 | `tech-team-management` | Technical Team Management 8 keeps each team's own conflict-of-interest shape until Governance's rule exists; Management Team Management 10 now records one shape; the Technical contract already follows the latter. For The Board to confirm; changes none of a stage, owner or outcome. | Not resolved; park in the Technical domain map's open questions. |
| mgmt2-052 | `tech-architecture-standards`, `mgmt-shared-operations` | Draw or drop the edge `shared-vendor-selection` `precedes` `vendor-sourcing-and-selection`. | Resolved: `mgmt-shared-operations` can live with B. |
| pt2-018 | `tech-architecture-standards`, `pt-finance` | New row or the existing shipped-component route for an adoption from a team's own purchase. | Resolved: `pt-finance` can live with B. |
| mgmt2-032 | `mgmt-risk-compliance` | Whether the team may narrow Finance & Investor Relations 9 as amended; it changes the fraud journey's branch condition. | Resolved: `mgmt-finance-investor-relations` withdrew its answer. |
| mgmt2-011 | `mgmt-team-management` | Whether branches may be used beyond the fraud journey and whether `variants` alone count. | Not resolved; listed for The Board. |
| bss2-018, mgmt2-006, bss2-020 | `mgmt-finance-investor-relations` | The stage 4 gap of `bss:journey/profit-participation-calculation` and a Business Support tool design that treats `calculated-allocation-confirmed` as carrying both outcomes. | Resolved by the candidates (the gap is removed; the decline has its own event). |
| pt2-001 | `pt-customer-experience` | The Business Support edge `bss:capability/breach-notification` `precedes` `pt:capability/support-request-handling` is stale. | Knock-on of pt2-001: retire it. |

## Knock-ons named by the agents

For the apply. Each names the agent and the item.

- **pt2-001** (`bss-data-management-security`, `pt-customer-experience`): retire the older Business Support edge `bss:capability/breach-notification` `precedes` `pt:capability/support-request-handling` once the new edge is drawn; update the contract's Related capabilities row from `precedes` to `requires`.
- **mgmt2-032** (`mgmt-finance-investor-relations`): the capability label of FINAL-SET mgmt-065 ("Outside investigation of fraud implicating the Financial controller") and the `controller-implicated` branch condition name only the Financial controller, so both need widening to anyone in Accounting & financial reporting.
- **mgmt2-034** (`mgmt-finance-investor-relations`): "the implicated person" in place of "the implicated Financial controller" in the Proposal; (`bss-data-management-security`): the holder gap for Accounting & financial reporting.
- **mgmt2-097** (`mgmt-risk-compliance`): also remove the stage 5 gap; **mgmt2-038** (`mgmt-risk-compliance`): stage 4's gap of `enterprise-risk-reporting-cycle` is removed.
- **mgmt2-065** (`mgmt-strategy-governance`): a new Management context-map row "Responsibilities & TMLUs -> Governance" mirroring row 386 for the Technical Team (table and diagram); remove the stale stage 2 gap of `termination-tmlu-custody`.
- **mgmt2-006** (`mgmt-finance-investor-relations`): put the decline event on the cross-domain contract `accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`; the row wording goes to `context-map-cartographer`.
- **bss2-018** (`mgmt-finance-investor-relations`): remove the stale stage 4 gap of `bss:journey/profit-participation-calculation`.
- **bss2-021** (`bss-financial-advisory`, `pt-finance`): reword the Product Team row 272 ("team P&L explained") in both maps to include the issued profit participation.
- **bss2-001** (`bss-coaching-advice`): renumber typed edges and review notes that cite the old stage numbers of `bss:journey/new-member-onboarding`.
- **bss2-040** (`bss-people-enablement`): retire `bss.undecided.training-gap-not-defined`.
- **bss2-042** (`bss-people-enablement`, `tech-talent-development`): one cross-domain contract and one row in both maps and `.dot` diagrams; the cartographer confirms the pattern.
- **bss2-056** (`bss-service-management`): name `bss:subdomain/service-catalog-service-levels` and `tech:subdomain/packaging-dissemination` in the row; it matches FINAL-SET mgmt-076 and tech-081.
- **bss2-014** (`pt-product-development`): drop the sentence on the restricted store from the glossary term "Product research repository"; close open question 7 of `research-privacy-safeguards`.
- **mgmt2-052** (`mgmt-shared-operations`): its apply note for this edge (open-register apply notes, mgmt-053) is dropped, as B is taken.
- **pt2-018** (`pt-finance`, `tech-architecture-standards`): remove the adoption output of `pt:operation/product-purchasing/approve-order` to `tech:subdomain/component-sourcing-build-or-buy`; keep the `relates_to` edge to `tech:capability/recommendation-and-adoption-register`; no new row.
- **pt2-017** (`pt-product-development`): in `pt:catalog/contract/team-risk-reporting` and its entry, name the capability and the new row in place of "DevOps, through the existing row"; **pt2-036** (`pt-product-development`): add `basis` (FINAL-SET pt-029) and the note "An input to the team's risk report." to both edges; Proposal to remove `release-deployment` `relates_to` `enterprise-risk` and retire or rewrite the contract `devops-to-enterprise-risk-delivery-risk` (needs `mgmt-risk-compliance`).
- **pt2-011** (`pt-product-development`): add to guarantee 8 and close open question 5; `mgmt-risk-compliance`: the closure row of the Management contract is marked "Open".
- **pt2-025** (`pt-finance`): if A is chosen, the `bonus-structure-design` entry and contract say "beside" where they now say "in place of Role and pay frameworks".
- **pt2-030** (`mgmt-finance-investor-relations`): widen Management context-map line 272 to two-way, naming the Revenue collection & billing operations capability that sends the acceptance.
- **pt2-034** (`mgmt-finance-investor-relations`): the Management row (line 273) names Sales & customer contracts; update the stale code `mgmt.undecided.chargeback-evidence-route` in `tools/operations/payment-dispute-handling.yaml` and the stale open question.
- **pt2-027** (`mgmt-strategy-governance`): **Proposal** that the Management side is `mgmt:capability/investment-case-management`, the decision back given with Capital planning; not yet confirmed by `mgmt-finance-investor-relations`.
- **pt2-032** (`pt-product-development`): the stale row "SRE -> Pricing & subscriptions" in the Product Team map.
- **tech2-028** (`tech-architecture-standards`): the operation's output and the event `design-system-released` move to `component-maintenance-and-release`.
- **tech2-034** (`tech-architecture-standards`): two new codes (Proposals) and two `undecided` codes to put on the retirement list under the mgmt-099 rule.
- **tech2-044**, **pt2-054** (`pt-product-evolution`, `tech-experimentation-innovation`): the row from Generalization & validation to Local innovation names all three messages under C.
- **tech2-052** (`tech-knowledge-engineering`): `bss.undecided.data-catalog-format` no longer cited; precondition 3 of `registry-and-data-catalog-alignment` reworded.
- **tech2-017** (`bss-team-management`, `tech-team-management`): state the Technical rule in `tmlu-review` and `tmlu-negotiation` (entry, contract, specification) and close open question 5 of `contracts/tmlu-negotiation.md`; Business Support reconciles Conflict 20 and bss-118 itself.
- **tech2-012** (`mgmt-strategy-governance`, `tech-team-management`): the Technical contract `conduct-and-conflict-of-interest-application` line 74 still says no source states what follows a declared interest; Technical Team Management 8 may be marked superseded (The Board).
- **pt2-039** (`mgmt-strategy-governance`, `bss-team-management`, `pt-management`, `tech-team-management`): carry S&G 6 through the escalation contracts and the Technical `errors.md`.
- **mgmt2-054** (`mgmt-shared-operations`): narrow `mgmt.undecided.exception-register-and-review` to the maximum length and review interval.
- **mgmt2-009**, **mgmt2-037** (`mgmt-risk-compliance`, `mgmt-strategy-governance`): wording chosen as in the results; whether the note is carried beside the `role` text on the edge is left to the apply.
- **bss2-060** (`bss-team-management`): replace the "agreement not recorded" notes in both contracts, the catalog entry and the `open_note` of `read-commitment-facts`.

## Other points

- Policy, role and evidence points left inside consent items for their owners: pt2-005 (roles at stage 5, a role question: `pt-management`, `mgmt-shared-operations`, `pt-finance`); pt2-021 (readiness criteria, P, inside pt2-030); tech2-049 (what happens to records already made when a practitioner withdraws, P; incentive rules, P); tech2-032, tech2-041 (who runs a check, R); mgmt2-054 (maximum length and review interval of an exception, P); pt2-020 (who tells individuals under a business customer's contract, E, inside pt2-019); mgmt2-061 (what is "weighty enough" for a reserved matter, P, inside mgmt2-060).
- Agents that stood aside (10 responses): `bss-coaching-advice` (mgmt2-065), `mgmt-human-resources` (mgmt2-027), `tech-talent-development` (bss2-014), `mgmt-finance-investor-relations` (bss2-021), `bss-service-management` (pt2-030), `tech-architecture-standards` and `tech-knowledge-engineering` (mgmt2-053), `pt-management` (mgmt2-056), `tech-delivery-practices-tooling` (tech2-022, tech2-034). No stand-aside left an item without an answer; each of these items has at least one agent who can live with the wording.
- The mgmt2-097 candidate names stage 5 of `mgmt:journey/suspected-financial-fraud` ("Reporting of findings and follow-on action" in the graph, where stage 4 is "Investigation of the facts and loss"); the item's question is about stage 5 and is carried as collated.
- In mgmt2-042 the two agents exchanged positions between rounds: `mgmt-risk-compliance` now prefers B and `mgmt-strategy-governance` now takes A only; the result is A, the only option both can live with.
- In pt2-024 the two agents each withdrew a clause (`pt-finance` its Q9 clause, `pt-management` B's limit), so their stated substance is closer to each other's original than to its own; both still accept both options.
- The Close readings of `ROUND-2.md` (mgmt2-011, mgmt2-013, mgmt2-003, mgmt2-004, tech2-052, pt2-019 as wording-only differences) were taken by the agents as follows: mgmt2-013, mgmt2-003, mgmt2-004, tech2-052 and pt2-019 reach Consent on one wording; mgmt2-011 stays a choice of options because both A and B are accepted by both agents.
