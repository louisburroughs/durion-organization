---
id: mgmt:domain-model/review/open-register-5/round-1/mgmt-human-resources
status: draft
owner: Management Team (Human Resources)
---

# Fifth open register, round 1: mgmt-human-resources

Rows answered: the T, P and R rows in `README.md` that name `mgmt-human-resources` as an owning agent. Rows that only say "needs" or "takes part" (mgmt5-009, tech5-041, tech5-042, tech5-045, tech5-054) are left to their owning agents; this agent will give its view when they ask.

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| mgmt5-017 | Answer | **Stage:** stage 2 of `mgmt:journey/management-member-complaint-investigation` ("Check that no investigator is the subject"). When the check finds every holder of `mgmt:role/employee-relations-investigator` is the subject of the complaint or named in it, Employment & separation asks Procurement to engage the outside firm, and the stage-2 gap is closed with that route (with mgmt5-018). Stage 4 (Investigation) adds `mgmt:role/outside-employee-relations-investigator`; stage 5 (findings) has the outside investigator pass the findings to the deciding role only (the CEO and the CTO, or the board where either is named). **Rows:** (1) Management context map, section 1: "Employment & separation \| Procurement \| Engagement of the outside employee relations investigator as a corporate purchase, when every holder of Employee relations investigator is the subject of the complaint or named in it \| Fourth open register, R-02", drawn like the existing "Disputes & claims \| Procurement \| Engagement of outside counsel" row. (2) Section 3, external parties: "Outside employee relations investigator \| Employment & separation \| Engagement and the case papers in; findings out to the deciding role only (R-02) \| Two-way". No row from the investigator to Governance: the findings reach the deciding role through `mgmt:capability/executive-decision-list` (stage 5), and Employment & separation only receives the recorded outcome (corrective outcome decisions, guarantee 4). | R-02 fixes who investigates and to whom they report; stage 2 is where the conflict is found, so the engagement starts there. The outside-counsel row is the existing pattern for an outside firm engaged as a corporate purchase. | `mgmt-shared-operations` (Procurement side); `mgmt-strategy-governance` (findings at stage 5 through the executive decision list) |
| mgmt5-020 | Answer | **Proposal.** Treat a decider who made, or approved, the pay decision complained about as if named in the complaint. Wording for guarantee 9 of `knowledge-catalog/contracts/corrective-outcome-decisions.md`: "A holder of the Employment and separation officer role who made or approved the pay decision a wage complaint is about decides as if named in it, whether or not the complaint names that holder." The existing route then applies unchanged: a holder who neither made nor is named decides; when every holder made it or is named, the CEO and the CTO decide jointly, or the board where either of them made it. Widen the "When" of the error row `mgmt.not-ready.executive-or-board-outcome-not-decided` (every holder named) to "named in the complaint or made or approved the pay decision it is about". No new code. Close OQ8 in the capability entry. | The conflict is the same whether or not the complainant names the person; the reserved route of R-21 and R-02 already handles it. No new role or code is needed. | `mgmt-strategy-governance` (conflict-of-interest rule at stage 2; CEO and CTO decision) |
| mgmt5-031 | Answer | **(a) Rename.** Confirm `mgmt:operation/employment-agreements/record-withdrawn-hire-closure`, the name the main session already applied (`open-register-4/LEFT-OPEN-4.md`, L4-28; operation, permission, lexicon and access capability already carry it). Do not add "close" to the verb list. Two stale texts remain for the steward: the `open_note` at `tools/operations/employment-agreements.yaml` line 169 and guarantee 7 of `knowledge-catalog/contracts/employment-agreements.md`, which still say `close-withdrawn-hire-records`. | Decision mgmt4-045 (b) names only the operation, so a rename keeps the decision. "Record" fits: the operation records the records as "withdrawn, not used"; it disposes of nothing at once. | Technical agents who own `validate_tools.py` (no change needed from them) |
| bss5-055 | Answer | **No row.** Do not draw Recruiting partner sourcing to the Management Team's Membership & hiring. A Management Team hire that needs a recruiting partner buys it as a corporate purchase through Procurement, inside the Management Team; Sourcing & purchasing advice already reads Procurement's vendor list. Revisit only if the Management Team's Membership & hiring asks for the service, as bss3-028 did for screening and training. | No source asks for it, and Procurement sits inside the Management Team, so a third row would duplicate a route that exists. Hiring stays with the team. | `mgmt-team-management` (owns Membership & hiring); `bss-people-enablement`; `mgmt-shared-operations` |

## P rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| mgmt5-050 | Options | **A. Proposal (recommended):** Keep the decision to decide later (P-11): one South Carolina rate per role applies in every US state until Durion knows which states its people work in and has its first operating budget. **B. Proposal:** Rule out bands for good: one published rate per role applies in every US state, with no area adjustment. **C. Proposal:** Add an area adjustment on top of the South Carolina rate for named high-wage areas; the areas, the size of each band and the wage source it is based on are for The Board to set. *Needs evidence* for C (state pay-transparency and minimum-wage law; US first, then any Canadian province). | P-11 chose A, and the facts it waits for (states, budget) are still unknown. No source in the repository gives a band figure, so none is given. | `mgmt-finance-investor-relations` (budget, for C) |

## R rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| None | | No R row names `mgmt-human-resources`. | | |

## Cross-team conflicts

None found. Possible point to watch: on bss5-055, `bss-people-enablement` may prefer a row for symmetry with the Product Team and Business Support rows; this answer prefers none.
