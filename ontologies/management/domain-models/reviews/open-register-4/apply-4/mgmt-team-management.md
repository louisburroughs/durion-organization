# Apply 4, step 1: mgmt-team-management (Team Management)

Draft notes. Everything below is `status: draft`; nothing is agreed or implemented. Paths are relative to `ontologies/management/` unless stated.

## Changed

**Team risk reporting** (`mgmt:capability/team-risk-reporting`; P-22, P-32, mgmt4-040, mgmt4-042, mgmt4-048)
- `knowledge-catalog/contracts/team-risk-reporting.md`: the old input "Risks to the team's own work and budget" is replaced by the P-32 inputs (top risks including budget risk, delivery risk, AI agent risk, security and vendor dependencies, changes since the last report and their treatments). Guarantee 10 widened (mgmt4-048: no exception for a team under five; role facts allowed). New guarantee 11 (P-22: what a team risk is) and 12 (mgmt4-040 B: the first report stands, a correction goes as a note, a new risk waits for the next report or goes as an emergency referral). Row for `mgmt.undecided.team-risk-not-defined` removed; the already-received row reworded. Open questions 2, 4, 5 and 6 updated.
- `tools/operations/team-risk-reporting.yaml`: same inputs on `list-team-risk-inputs` and `propose-team-risk-report`; `team-risk-not-defined` removed; guarantees 11 and 12 added; `list-team-risk-inputs` no longer open.
- `knowledge-catalog/capabilities/team-risk-reporting.md`: inputs, P-22, open questions 2, 4, 7 and a new 9; sources.

**Own deadlock handling** (`mgmt:capability/own-deadlock-handling`; C1, bss4-042, mgmt4-035 A)
- `tools/operations/own-deadlock-handling.yaml`: `record-coaching-outcome` now takes the outcome of coaching from `mgmt:role/management-consensus-facilitator` and, conditionally, "That the help has ended" from Business Support; no longer open. `request-executive-decision` notes the steps already taken (bss4-042). `hand-over-matter-to-board` and `record-board-answer` take "Whose matter" (mgmt4-035 A) and cite new guarantee 18; `record-board-answer` gives The Board's answer to `mgmt:subdomain/governance`. Two `consumes` events added under `bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching`: `bss:event/consensus-facilitation/help-ended` and `bss:event/escalation-process-history/steps-already-taken`.
- `knowledge-catalog/contracts/own-deadlock-handling.md`: the matching input and output rows, guarantee 18, the cross-domain contract under Links, open question 4 partly settled, a note on 9 (C27); sources.
- `knowledge-catalog/capabilities/own-deadlock-handling.md`: open question 8 marked settled; sources.

**Member selection** (`mgmt:capability/member-selection`; mgmt4-043, R-03, tech4-069)
- New `tools/operations/member-selection.yaml`, the first tool design for this slot filler, governed by `mgmt:catalog/contract/common-member-selection`. It is human-only and in-house, with realization not decided. It has two operations, `request-screening` and `request-training`, and no events yet (see Open points).
- `knowledge-catalog/capabilities/member-selection.md`: the tool design is named, open question 2 is carried through, and open question 7 is settled by R-03 and tech4-069.

**Operating budget planning** (`mgmt:capability/operating-budget-planning`; mgmt4-044, P-28, P-10, P-39)
- `knowledge-catalog/capabilities/operating-budget-planning.md`: the budget goes to the board each year; it includes the corporation's own capital spending and leaves out funding envelopes, retained funds and other teams' budgets; it is registered once, in Accounting. A budget deadlock follows the route with no weight test.

**Team spending decisions** (`mgmt:capability/team-spending-decisions`; P-07, mgmt4-037, P-31, P-39)
- `knowledge-catalog/contracts/team-spending-decisions.md`: new input "Whether the item is on the short list"; guarantee 8 (P-07 short list; the 0.5% figure is a Proposal, figure not checked) and 9 (mgmt4-037); row for `mgmt.undecided.team-spending-limits-not-set` removed; a row for an item wrongly treated as on the short list, marked "Open: no code is defined"; open question 1 settled.
- `tools/operations/team-spending-decisions.yaml`: the short-list input, the old code removed, the guarantees added.
- `knowledge-catalog/capabilities/team-spending-decisions.md`: open question 1 settled, mode reason.
- `knowledge-catalog/specifications/team-spending-decisions.feature`: two scenarios added (an item on the short list needs no collective decision; an item off it goes to the team's consensus).

**Profit-share allocation** (`mgmt:capability/profit-share-allocation`; P-12, C-04, bss4-047)
- Contract: an input row from Business Support, guarantee 12, a note on the error row, Links, open question 1 settled and 7 updated.
- Tool design: one `consumes` event, `bss:event/profit-participation-calculation/profit-participation-issued`, under `bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation` (operation `record-allocation-decision`).
- Capability entry: open question 1 extended.

**Member TMLU record keeping** (`mgmt:capability/member-tmlu-record-keeping`; tech4-043, R-41)
- Contract, capability entry and tool-design `open_note`: the member concerned never keeps the original of their own TMLU, and this applies to every team. New scenario in `specifications/member-tmlu-record-keeping.feature`.

**Commitment matching, responsibility coverage review** (mgmt4-050)
- `knowledge-catalog/contracts/commitment-matching.md` and `responsibility-coverage-review.md`: a Related capabilities row `requires` `mgmt:capability/member-tmlu-record-keeping`. The graph edges already exist.

**Team hiring within procedures** (mgmt4-003)
- `tools/operations/team-hiring-within-procedures.yaml`: three `consumes` events (hire approved, hire declined on a condition, selected person withdrew) under `mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes`, on `hand-over-selected-member`. The contract's Links section was updated to match.

**New member onboarding** (tech4-069)
- `tools/operations/new-member-onboarding.yaml` `read-onboarding-context`: a conditional input from `tech:subdomain/advancement-transfer-pathways`. No event, because no contract exists (C51 is parked). Contract input row added.

**Competency questions** (mgmt4-001)
- `domain-models/competency-questions.md`: retest lines for `mgmt-budgetrevision-02` (P-07) and `mgmt-profitpayout-01` (bss4-047, P-12). Both results are unchanged: partly.

**Generated tools files: descriptions only** (mgmt4-002)
- `tools/permissions.yaml`: descriptions written and `described: true` for the permissions of member-tmlu-record-keeping (7), team-decision-recording (3) and team-risk-reporting (5), and for own-deadlock-handling's `hand-over-matter-to-board` and `record-board-answer`.
- `tools/access-capabilities.yaml`: label and description written and `described: true` for `mgmt:access/member-tmlu-record-keeping`, `own-deadlock-handling`, `team-decision-recording` and `team-risk-reporting`.

## Graph changes needed

- R-03: the accountable role for receiving a Technical Team transfer hand-over is `mgmt:role/management-membership-steward`, which is already `owned_by` on `mgmt:capability/member-selection`, so no new edge is needed. Add `mgmt:role/management-consensus-facilitator` `relates_to` `mgmt:capability/member-selection` (as a contributor) if it is missing.
- R-30: `mgmt:capability/team-risk-reporting` `owned_by` `mgmt:role/management-work-coordinator`. The tool files already use this role; add the edge if the graph still lacks it.
- mgmt4-050: `requires` edges from `mgmt:capability/commitment-matching` and `mgmt:capability/responsibility-coverage-review` to `mgmt:capability/member-tmlu-record-keeping` already exist. No change.
- mgmt4-054: add a `triggers` edge from `mgmt:capability/new-hire-intake` to `mgmt:capability/team-hiring-within-procedures` only if the Business Support and Technical equivalents are added. Otherwise nothing.
- Member selection's tool design needs no graph change (mode human-only and provider in-house are taken from the graph).

## Error codes needed

- **Retire** `mgmt.undecided.team-risk-not-defined`: P-22 settles it, and no Management contract or tool design cites it now. Competency questions may still cite it.
- **Retire** `mgmt.undecided.team-spending-limits-not-set`: P-07 settles it. Only the retested competency question still cites it.
- **Widen** "Raised by" of `mgmt.declined.team-risk-report-already-received` to add `mgmt:catalog/contract/team-risk-reporting` (mgmt4-040).
- **Keep** `mgmt.not-ready.management-profit-share-not-calculated` (bss4-047 keeps the case).
- **No code added.** A code for "item wrongly treated as on the P-07 short list" is needed but not named by any source (see Open points).

## Context-map links implied

- Business Support, Product economics & profit participation → Management, Team budget & profit-share allocation: "The Management Team's own share of company profits, calculated and confirmed by Accounting & financial reporting" (bss4-047). This belongs in both teams' context maps. Check whether it is already drawn before adding it.
- Business Support, Consensus facilitation & escalation support → Management, Consensus decisions & escalation: the existing coaching row now also carries the steps already taken (bss4-042). No new row is needed; widen the label if the row names only coaching.
- C51 (Technical Team transfer hand-over into Management, Membership & hiring): widen the existing Management row once the contract is written. Parked.

## Other domains' files

- **bss-coaching-advice** (bss4-042): in the Business Support tool design `escalation-process-history.yaml`, add a second `emits` entry for `bss:event/escalation-process-history/steps-already-taken`, with counterpart `mgmt:subdomain/consensus-decisions-escalation`. Add the Exposed row to the deadlock-coaching cross-domain contract. Until then, the tool check may warn on my `consumes`.
- **mgmt-strategy-governance** (mgmt4-035): the escalated-deadlock-resolution tool design's hand-over outcome should accept The Board's answer from own-deadlock-handling `record-board-answer`, and its contract's output row should be reworded to match. Management domain map open question 1 is resolved by P-10 and P-28.
- **bss-people-enablement** (bss4-014): write the cross-domain contracts for screening and training requests. After that I add `emits` entries to `member-selection.yaml` (proposed ids `mgmt:event/member-selection/screening-requested` and `training-requested`; not added).
- **tech-talent-development** (C51): write the contract for the member-transfer hand-over. After that I add a `consumes` entry to `new-member-onboarding.yaml`.
- **mgmt-finance-investor-relations** (mgmt4-044): align point 5 of the policy `portfolio-capital-apart-from-corporate-own-spending` and open question 1 of `corporate-capital-spending-planning` with the operating budget wording (the corporation's own capital spending is in the Management Team's budget; funding envelopes and retained funds are not).
- **mgmt-shared-operations** (mgmt4-037): reconcile the wording in the corporate-purchasing note with the team-spending-decisions guarantees 8 and 9.

## W rows done and not done

- **mgmt4-001**: done for my two competency questions (`mgmt-budgetrevision-02`, `mgmt-profitpayout-01`). My other questions were not retested.
- **mgmt4-002**: done for the permissions and access capabilities of member-tmlu-record-keeping, own-deadlock-handling, team-decision-recording and team-risk-reporting. Not done: `member-selection` permissions, because they do not exist until `python3 scripts/generate_tools.py` runs. Other TODO descriptions belong to other domains.
- **mgmt4-003**: partly done. `consumes` entries were added for help ended, steps already taken, profit participation issued and the three hire outcomes. None was added where no contract exists (risk insight issued, member transfer, member selection).
- **mgmt4-035, -037, -040, -042, -043, -044, -048, -050**: done as listed under Changed, except the mgmt4-048 point below.

## Open points

- The risk-insight-issued row has no Management contract and no named consumer, so no `consumes` entry was added.
- bss4-056 needs a member count, and no Management operation gives it. Who gives it is a role question that is still open.
- P-09's stall notice does not apply to the Management Team's own route. Nothing was changed.
- mgmt4-048 allows role facts in the risk report. This is not yet written into `responsibility-coverage-review`, because no source names the field.
- Own deadlock handling, open question 6 (a hiring decision after The Board's direction): still open. C26 and C27 are parked.
- The 0.5% short-list figure (P-07) is marked "figure not checked".
- No error code is named for an item wrongly treated as on the short list.
- No operation sends the request for the steps already taken; only receiving them is designed.
- No checks were run in this step.
