---
id: mgmt:domain-model/review/open-register-2/confirm-apply/mgmt-team-management
status: draft
owner: Management Team (Governance)
---

# Confirm-apply, Step 2: Team Management (Management Team)

Domain agent `mgmt-team-management`. Carries The Board's confirmations of 10 December 2026 ([`../CONFIRMATIONS.md`](../CONFIRMATIONS.md)) into this domain's own catalog entries, contracts, specifications and tool designs, under [`BRIEF.md`](BRIEF.md) Step 2. Points that touch this domain: 1, 2, 15 (b), 16, 19 (profit-share side only) and 23. Points 3, 5, 9, 10, 13, 14 and 20 touch no file this domain owns (point 3 is listed under "Other domains' files"). Every file edited stays `status: draft`; a `sources` line `ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point N)` was added to each entry and contract changed (tool designs carry the reference in `open_note` or `open_questions`). No graph, `errors.md`, glossary, domain map, context map, generated file or other domain's file was edited. No shell was available in this run, so `validate_catalog.py` and `validate_tools.py` were not run.

## Changed

| Point | File (under `ontologies/management/`) | What changed |
| --- | --- | --- |
| 1 | `knowledge-catalog/contracts/team-hiring-within-procedures.md` | Precondition 1, guarantee 5 and open question 6 now state Confirmation 1: the team states the need, describes the role, and screens and proposes candidates, giving its view by consensus; the board chooses and appoints (Governance); the appointee joins through the usual new-hire intake. Still open: which capability passes the appointee to intake; whether the budget check takes part |
| 1 | `knowledge-catalog/capabilities/team-hiring-within-procedures.md` | C-level exception and open question 3 rewritten the same way (assisting steps mapped to Membership needs assessment, Vacancy definition and Member selection) |
| 1 | `knowledge-catalog/specifications/team-hiring-within-procedures.feature` | Header and scenario "A founder is not hired; the board appoints a successor CEO or CTO" now name the assisting steps, the team's view by consensus, the board's choice and the usual new-hire intake |
| 1 | `tools/operations/team-hiring-within-procedures.yaml` | `open_note` of `check-hire-readiness`, `when_not_to_use` of `hand-over-selected-member` (not used for an appointee until the route is named) and the Team Management 14 open question reworded |
| 1 | `knowledge-catalog/capabilities/member-selection.md` | Open question 1: screening and proposing candidates is an assisting step; the proposal with the team's view is the hand-over to the board |
| 1 | `knowledge-catalog/capabilities/membership-needs-assessment.md` | Open question 5: stating the need is an assisting step |
| 1 | `knowledge-catalog/capabilities/vacancy-definition.md` | Open question 3: describing the role is an assisting step; whether a vacancy is opened for it is not named |
| 1 | `knowledge-catalog/capabilities/consensus-decision-making.md` | Open question 2: the team gives its view by consensus; assisting steps named |
| 1 | `knowledge-catalog/capabilities/operating-budget-planning.md` | Open question 4: the budget check is not among the named assisting steps; whether it takes part stays open |
| 1 | `knowledge-catalog/capabilities/member-resignation-intake.md`, `knowledge-catalog/contracts/member-resignation-intake.md` (guarantee 8) | Adds that, after a founder's resignation, the board chooses and appoints the successor (Governance) with the team's hiring journey assisting; none of that is this capability's |
| 2 | `knowledge-catalog/contracts/member-tmlu-record-keeping.md` | Open question 5 cites Confirmation 2 (each team keeps its own originals; Governance receives one only when a termination case starts, from the member's team; the person covering the governance role stores it). Guarantee 6 already said this; unchanged |
| 16 | `knowledge-catalog/contracts/own-deadlock-handling.md` | Row `mgmt.undecided.persistent-deadlock-criteria` removed; new guarantee 16 (Strategy & Governance 7 applied to the team's own route: direct discussion, then coaching; once coaching has failed any member may refer; a listed or reserved matter is referred as the list says); input row, `coaching-outcome-not-known` row and open question 2 updated |
| 16 | `tools/operations/own-deadlock-handling.yaml` | Code removed from `record-deadlock` (guarantee 16 added; `open: false`); notes of `record-deadlock` and `record-coaching-outcome` updated |
| 16 | `knowledge-catalog/contracts/decision-conflict-handling.md`, `tools/operations/decision-conflict-handling.yaml` | Row and `errors` entry `mgmt.undecided.personal-stake-disputed` removed (the referral is guarantee 8, Team Management 9 as amended); open question 4 and `open_note` updated |
| 16 | `knowledge-catalog/contracts/corporate-capital-spending-planning.md`, `tools/operations/corporate-capital-spending-planning.yaml` | Row `mgmt.undecided.personal-stake-in-decision` removed; new guarantee 9 (Team Management 10: declare and stand aside in Decision conflict handling; the item is still decided by consensus); `record-routine-item-decision` guarantees and note updated |
| 16 | `knowledge-catalog/contracts/team-spending-decisions.md`, `tools/operations/team-spending-decisions.yaml` | Same as above, new guarantee 7 |
| 16, 19 | `knowledge-catalog/contracts/profit-share-allocation.md`, `tools/operations/profit-share-allocation.yaml` | `personal-stake-in-decision` row narrowed to a stake every member shares (Confirmation 19 parks it open); new guarantee 11 (Team Management 10 for a stake of one or some members). Row and `errors` entry `mgmt.undecided.profit-share-allocation-route-to-payroll` removed: the row "Team budget & profit-share allocation -> Payroll & benefits: Bonus allocations" is drawn (Human Resources 13); output row, open question 3, Links and tool-design notes updated |
| 16 | `knowledge-catalog/contracts/member-departure-handover.md`, `tools/operations/member-departure-handover.yaml` | Row and `errors` entry `mgmt.undecided.access-and-shared-secrets-in-handover` removed; new guarantee 9 (Conflict 2; Shared Operations 14; Team Management 5: handover planned before the departure takes effect, does not delay revocation, continues from preserved records and break-glass custody; a sole-held secret goes to break-glass custody). Long-absence input now names the Human Resources 16 row; the "access nobody else holds" output names the Team Management 5 row |
| 16 | `knowledge-catalog/contracts/responsibility-deputy-cover.md` | Long-absence input names the Human Resources 16 row; the Related-capabilities `Why` no longer cites `mgmt.undecided.absence-notice-to-team`; open question 1 settled in part |
| 16 | `knowledge-catalog/contracts/member-tmlu-agreement.md`, `tools/operations/member-tmlu-agreement.yaml` | `mgmt.undecided.member-tmlu-commitment-disputed` replaced by the existing `mgmt.not-ready.member-tmlu-not-agreed-by-team` (Strategy & Governance 4: nothing stands; conflict coaching is the next step); open question 5 settled |
| 16 | `knowledge-catalog/contracts/key-person-dependency-management.md`, `tools/operations/key-person-dependency-management.yaml` | Row and `errors` entry `mgmt.undecided.team-people-risk-signal-route` removed; output row, guarantee 6 and open question 3 restated (Risk & Compliance 5 and 7: residual dependency in the team's one approved risk report per cycle; small group merged or withheld with reason) |

## Graph changes needed

| Point | Team graph | Change (exact ids) |
| --- | --- | --- |
| 1 | Management | `mgmt:journey/mgmt-member-hiring` stage 3 `gap` ("Where a C-level role is being filled ... how a board-level search joins the team's own selection is not modelled"): reword to Confirmation 1 ("For a successor CEO or CTO the team states the need, describes the role, and screens and proposes candidates, giving its view by consensus; the board chooses and appoints in Governance; the appointee joins through the usual new-hire intake"), or remove it if the steward reads Confirmation 1 as settling it. No branch, variant or deviation is added (Board answer 1) |
| 16 | Management | Optional: `mgmt:capability/leave-administration` `precedes` `mgmt:capability/responsibility-deputy-cover` could become `triggers` now that the notice is decided (Human Resources 16). Not named by any decision; for the steward to confirm or leave |

## Error codes needed

| Point | Team | Code | Meaning or action |
| --- | --- | --- | --- |
| 16 | Management | `mgmt.undecided.own-hire-c-level-role` | retire (Team Management 14 corrected by Board answer 1 and Confirmation 1). No contract table or `errors` list cites it |
| 16 | Management | `mgmt.undecided.personal-stake-disputed` | retire (Team Management 9 as amended). No other citer |
| 16 | Management | `mgmt.undecided.profit-share-allocation-route-to-payroll` | retire (Human Resources 13; row drawn) |
| 16 | Management | `mgmt.undecided.access-and-shared-secrets-in-handover` | retire (Conflict 2; Shared Operations 14; Team Management 5) |
| 16 | Management | `mgmt.undecided.handover-and-allocation-division` | retire (Team Management 5). Cited only in `errors.md` |
| 16 | Management | `mgmt.undecided.member-unable-to-hand-over` | retire (Team Management 5; Conflict 2). Cited only in `errors.md` |
| 16 | Management | `mgmt.undecided.retirement-intake` | retire (Human Resources 2). Cited only in contract prose that says it is no longer used |
| 16 | Management | `mgmt.undecided.member-tmlu-commitment-disputed` | retire (Strategy & Governance 4); replacement `mgmt.not-ready.member-tmlu-not-agreed-by-team` |
| 16 | Management | `mgmt.not-ready.member-tmlu-not-agreed-by-team` | widen "Raised by" to add `mgmt:catalog/contract/member-tmlu-agreement` (the member and the team have not reached agreement; nothing stands; conflict coaching is the next step) |
| 16 | Management | `mgmt.undecided.persistent-deadlock-criteria` | my side confirmed (no longer cited by `own-deadlock-handling`). Retire only once `mgmt-strategy-governance` (`escalated-deadlock-resolution`), `tech-team-management` (`escalation-to-management`) and the owner of `common-consensus-decision-making` confirm |
| 16 | Management | `mgmt.undecided.absence-notice-to-team` | my side confirmed (no longer cited by `responsibility-deputy-cover`). Retire once `mgmt-human-resources` (`leave-administration`) and `pt-management` (`long-absence-cover`) confirm |
| 16 | Management | `mgmt.undecided.team-people-risk-signal-route` | my side confirmed (no longer cited by `key-person-dependency-management`). Retire once `mgmt-human-resources` (`aggregate-people-risk-reporting`) confirms |
| 16 | Management | `mgmt.undecided.personal-stake-in-decision` | **not** to retire: still raised by `decision-conflict-handling` (what standing aside covers, Governance's rule content not recorded) and `profit-share-allocation` (a stake every member shares, Confirmation 19). Its meaning could be narrowed to those two cases; removed from `corporate-capital-spending-planning` and `team-spending-decisions` |

Step 2 decisions on the steward's List 1 rows owned (wholly or partly) by `mgmt-team-management`:

| List 1 # | Code | Decision |
| --- | --- | --- |
| 1 | `own-hire-c-level-role` | Confirmed; retire |
| 7 | `persistent-deadlock-criteria` | Confirmed for `own-deadlock-handling` |
| 8 | `personal-stake-in-decision` | Partly confirmed (capital and team spending); rejected for `decision-conflict-handling` and `profit-share-allocation`; keep |
| 11 | `personal-stake-disputed` | Confirmed; retire |
| 28 | `management-profit-share-not-set` | **Rejected**: Management domain map open question 5 ("How the Management Team's share of corporate profits is set and who agrees it") is still tabled; the board's approval of the profit rules does not set the share. Keep |
| 37, 38, 39 | `access-and-shared-secrets-in-handover`, `handover-and-allocation-division`, `member-unable-to-hand-over` | Confirmed; retire |
| 46 | `absence-notice-to-team` | Confirmed for `responsibility-deputy-cover` |
| 47 | `retirement-intake` | Confirmed; retire |
| 67 | `profit-share-allocation-route-to-payroll` | Confirmed; retire |
| 68 | `member-tmlu-commitment-disputed` | Confirmed; replace and retire |
| 88 | `deadlock-decider-not-set` | **Rejected**: the row is already narrowed to "weighty enough", which stays open (domain map open question 1 and 6; mgmt2-061 policy content). Keep |
| 89 | `deadlock-decider-party-to-matter` | **Rejected**: Strategy & Governance 6 covers an escalated matter only; the team's own matter where the deciding executive is among those who disagree is not decided. Keep |
| 95 | `team-people-risk-signal-route` | Confirmed for `key-person-dependency-management` |

Doubtful list, rows owned by `mgmt-team-management`: all kept open (`hire-outside-procedures-budget-or-rate`, `own-hire-conflict-of-interest`, `decision-record-naming-a-person`, `executive-outcome-recording`, `resignation-recipient-not-named`, `tmlu-facilitation-for-management-team`, `no-consensus-after-direction`). None is settled by a recorded decision on my reading.

## Context-map links implied

| Point | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 1 | Management, Membership & hiring (Team Management) | Board of directors & advisors (external party; the board acts in Governance) | Reword the existing row ("A successor CEO or CTO when a founder leaves ... Which hiring steps assist, and where the hand-over to the board sits, are to be confirmed") to Confirmation 1: the team states the need, describes the role, screens and proposes candidates and gives its view by consensus; the board chooses and appoints; the appointee joins through the usual new-hire intake | Existing two-way row; cartographer rewords; no new row |
| 16 (RC 5) | Management, Team Management (Project management, as in the other teams' rows) | Management, Enterprise risk (Risk & Compliance) | "One approved risk report per cycle from the team's Project management ('no risk' when none), with key-person dependency and continuity input; risk insight back", for the Management Team's own Team Management, mirroring the rows for the three other teams | Between two domains of the Management Team. Risk & Compliance 5 says a row runs from each team's Team Management; the Management Team's own is not drawn. Which subdomain it leaves from is to confirm with `mgmt-risk-compliance` |

## Domain map

None.

## Other domains' files

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| 23 | `mgmt-human-resources` | `tools/operations/offboarding.yaml`, operation `record-departure` | Add `consumes` of `mgmt:event/member-resignation-intake/management-team-members-resignation` (cross-domain contract `membership-hiring-to-employment-separation-management-team-members-resignation`). The input "A team member's resignation, passed on for the employment side" (`from: open`) is that event's receiving side for a Management Team member. The emitting side is correct in `member-resignation-intake.yaml`; nothing changes there |
| 1 | `mgmt-human-resources` | `new-hire-intake` entry, contract, specification, tool design | Confirmation 1: the board's appointee joins through the usual new-hire intake. Which capability passes the appointee to intake is not named (see Open points) |
| 1 | `mgmt-strategy-governance` | Governance's files on the board's appointment of a successor CEO or CTO | The board chooses and appoints; the Management Team's proposal of candidates with its view by consensus is the hand-over |
| 3 | `mgmt-human-resources` (policy `hiring-within-corporate-procedures`, whose `graph_nodes` are Talent acquisition's) and the owner of the slot `common-operating-budget-planning` | Policy, invariant `budget-check-result-binds-the-vacancy`, slot contract and entry | Confirmation 3: merge the rule into the policy as a numbered point; remove the invariant entry and node; the slot is `governed_by` the policy. The Management Team's filler `operating-budget-planning` (mine) cites neither file directly; nothing to change here |
| 16 | Owner of the common slots (`common-consensus-decision-making`, `common-operating-budget-planning`, `common-hiring-within-corporate-procedures`, `common-vacancy-definition`, `common-need-identification`) | List 1 rows 4, 5, 6, 9, 10 and 7 | My view, as the Management Team's filler: row 7 (`persistent-deadlock-criteria`) is settled by Strategy & Governance 7 for every team. Row 4 (`corporate-budget-procedures-not-defined`) and row 10 (`vacancy-outside-corporate-procedures`) are doubtful: the decisions say no corporate budget confirmation exists, but the corporate personnel and budget procedures themselves are still undefined (Product Team domain map open question 3). Row 5 (`hire-handover-message-not-agreed`): the route is settled (Human Resources 8) and rows exist for the Business Support and Technical Teams, but no Management context-map row carries the Management Team's own selected hire to Talent acquisition (`team-hiring-within-procedures` contract open question 1), so for the Management Team it stays open |
| 16 | `mgmt-human-resources` | `leave-administration` (contract table, tool design), `aggregate-people-risk-reporting` | Confirm or reject `absence-notice-to-team` and `team-people-risk-signal-route` on their side |
| 16 | `mgmt-strategy-governance`, `tech-team-management` | `escalated-deadlock-resolution`, `escalation-to-management` | Confirm or reject `persistent-deadlock-criteria` on their side |
| 15 (b) | `mgmt-strategy-governance`; `bss-coaching-advice` | `tmlu-procedure-stewardship` contract prose; Business Support `errors.md` row `bss.undecided.tmlu-commitment-coaching-for-team-without-link` | They mention `mgmt.undecided.management-tmlu-not-ratified`; see Open points for the replacement question |

## Open points

| Point | What stays open |
| --- | --- |
| 15 (b) | `mgmt.undecided.management-tmlu-not-ratified`: no decision names a replacement code, so nothing was removed (Step 2 rule). Citations in this domain: contract tables of `commitment-matching`, `member-departure-handover`, `member-tmlu-agreement`, `member-tmlu-record-keeping`, `new-member-onboarding`, `responsibility-allocation`, `responsibility-coverage-review`; `errors` lists of the same seven tool designs; prose in `knowledge-catalog/capabilities/member-tmlu-agreement.md`. The condition can no longer arise: Management domain map open question 2 is resolved (Management Team members have TMLUs, Coaching & Advice 13, 7 December 2026), yet precondition 1 of `member-tmlu-agreement` and `member-tmlu-record-keeping` still reads "Not true today". For The Board: (a) remove the rows with no replacement and restate those preconditions as met; (b) replace with a code still to be named; (c) keep. Recommendation (a), since the decision removes the condition rather than moving it |
| 1 | Which capability passes a successor CEO or CTO the board appoints to new-hire intake: `team-hiring-within-procedures` (on the board's appointment in place of the team's selection) or Governance. Whether the team's own budget check (stage 2) takes part. Whether a vacancy is opened for it. To be checked against the founding documents once they are in the RAG |
| 16 | `deadlock-decider-not-set`, `deadlock-decider-party-to-matter`, `management-profit-share-not-set` and the two remaining uses of `personal-stake-in-decision` stay open (see Error codes needed) |
| 16 | `key-person-dependency-management`: the route is decided, but the Management Team has no context-map row to Enterprise risk for its own per-cycle report and no capability is named to send it (the Product Team has `pt:capability/team-risk-reporting`). Which Management capability sends it is not decided; none is proposed here |
| 16 | `member-tmlu-agreement` open question 4 (whether the team confirms a TMLU by consensus) also looks settled by Strategy & Governance 4 ("the team confirms by consensus"); no code is attached, so it was not changed in this pass |
| 19 | A stake every member shares in a profit-share split stays open (Confirmation 19); `profit-share-allocation` keeps `personal-stake-in-decision` for that case only |
| All | `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` were not run (no shell). `record-deadlock` in `own-deadlock-handling.yaml` was set `open: false`; the generator should be run |

## Proposals for The Board

None: points 8 and 21 are for `pt-finance`, `pt-product-development` and `mgmt-shared-operations`.
