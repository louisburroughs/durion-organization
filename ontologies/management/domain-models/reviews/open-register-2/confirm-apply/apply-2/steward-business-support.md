---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/steward-business-support
status: draft
owner: Business Support Team (knowledge steward)
---

# Apply 2, step 2: steward for the Business Support Team (10 December 2026)

Carried from `BOARD-ANSWERS.md` (including C-32), `ROUND-3-OUTCOME.md`, `ROUND-2-OUTCOME.md` and the notes of the nine Business Support domain agents, plus the rows other agents addressed to this team's files. Files are under `ontologies/business-support/`. Nothing committed. Context-map tables, generated files, `domain-models/capability-map.md` and the other teams' files were not touched.

## Applied

**1. errors.md** (`knowledge-catalog/contracts/errors.md`). Each retired code was checked by grep: no contract table or tool-design `errors` list in any team cites it (only prose notes of retirement).

- Retired (row kept, status `retired`, "second confirmation cycle, 10 December 2026" added), 11: `bss.undecided.consensus-facilitation-for-team-without-link` (C-09 A, Q-103), `no-product-results-baseline` (Q-090), `cost-allocation-method-not-defined` (replaced, Q-091), `credit-or-refund-outside-pricing-limit` (Q-093), `disputed-figure-route` (Q-095), `ip-assignment-decision-return-message` and `ip-record-report-to-owner` (Q-107), `training-participant-record` (Q-106), `outside-counsel-buying-and-budget` (Q-105), `own-hire-handover-message` (Q-104, C-06 A), `bss.declined.vendor-check-result-not-accepted` (Q-100, replaced by `bss.declined.vendor-assessment-result-not-accepted`).
- Added, 2: `bss.not-ready.cost-allocation-method-not-in-force` (Q-091), `bss.undecided.privacy-check-before-pattern-sharing` (Q-102 option A; the name is the source's example).
- Narrowed or reworded, 7: `ip-asset-notice-route` (Q-129), `privacy-check-required` (Q-102), `vendor-check-required` (Q-101, Q-067), `obligation-view-handover-message` (Q-097, drops Marketing methods & training), `pricing-advice-for-proposed-product` (Q-089), `bss.not-ready.vendor-check-result-not-approved` and `bss.not-found.no-vendor-check-result` (Q-100, sign-off now in Security policy & risk).
- Widened, 2: "Raised by" of `bss.not-ready.ip-registration-application-not-approved` and `...-not-approved-by-management` (Q-107).
- C-11 item 7 confirmed in the rows of `escalation-readiness-guidance-for-team-without-link`, `process-history-outside-team-escalation` and `screening-criteria`.

**2. Other domains' files that name an exact file and change**
- `knowledge-catalog/glossary.md`: "Vendor check result" reworded (the Vendor assessment result as signed off in Security policy & risk, explained, never made, in Vendor management advice; `bss-procurement-advisory`); "Prepared IP registration application" in `bss-legal`'s wording.
- `domain-models/competency-questions.md`, `bss-emergency-01` Gap: the retired `mgmt.undecided.emergency-closure` replaced by the decided closure; flagged for a retest (Q-003).
- `knowledge-catalog/contracts/contract-ending-and-transfer-support.md`: Related capabilities row `vendor-data-recovery` `requires` this capability (C-26 item 3, `bss-legal`'s agreement), scope note widened.
- `knowledge-catalog/contracts/vendor-security-requirements.md`: "to be added to the graph" changed to "in the graph" (two rows).

**3. Graph** (`knowledge-graph/graph.yaml`; `validate_graphs.py`: 0 errors, 0 warnings)
- C-28 A: `bss:capability/vendor-security-requirements-guidance` mode `ai-autonomous`, `mode_secondary` removed, description and `mode_reason` follow `bss-procurement-advisory`'s notes (the reason wording is mine, from Q-100, C-27 and C-28; no source gives one).
- C-27 A: `uses` `bss:capability/vendor-security-requirements` at `bss:journey/recruiting-partner-engagement` stage 3, `bss:journey/recruiting-partner-sourcing-advice` stage 3 and `bss:journey/external-programme-adoption` stage 2 (the guidance's `uses` kept); the `precedes` `pt:capability/team-vendor-management` edge re-pointed to `bss:capability/vendor-security-requirements`.
- C-31 B item 2: `recruiting-partner-search` `precedes` and `external-training-programme-sourcing` `precedes` `vendor-security-requirements` (agreed notes); note on the existing `external-training-programme-sourcing` `precedes` guidance edge reworded. Not added: `sourcing-options-advice` `precedes` `vendor-security-requirements`.
- C-31 item 1 (Q-049): removed `bss:capability/consensus-facilitation` `precedes` `pt:capability/deadlock-escalation` (its replacement is in the Product Team graph).
- Q-038: `bss:capability/tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship` with the agreed props.
- Q-115: `bss:journey/escalation-support` outcome wording replaced; `legal-hold-handling` `relates_to` `mgmt:subdomain/compliance` `role` widened.
- Q-033, C-01 A: the stage 5 gap of `bss:journey/unfulfilled-commitment-resolution` removed (the copy and who tells the team are decided; the retention period of the copy is policy content).
- Q-054: new `Document` node `bss:contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation` with `documented_by` from `bss:subdomain/product-economics-profit-participation` and three `relates_to` shared-meaning edges (`bss:term/calculated-allocation`, `tech:term/profit-share-technical-team`, `mgmt:term/profit-participation-rules`; the last two follow the Product Team contract's pattern and are my choice of terms).
- C-26 item 3: `bss-legal` agreed (`apply-2/bss-legal.md`). The edge falls in the Product Team graph (already redrawn there); nothing in this team's graph.

**4. C-32** (the board's answer on a hiring decision is direction; C-02 binds for every other matter): `bss-team-management`'s notes were written before it. I added the exception, with the Board's wording, to `consensus-decision-making` (contract guarantee 9 and the output row, capability entry two places, tool design two places, and one new scenario in the specification) and to `escalation-to-management-team` (contract guarantee 9 and open question 10, capability entry, tool design). This adds a scenario to the specification (the generated index must be regenerated).

**5. Decisions:** `domain-models/decisions-steward-survey.md` has the section "The second open register: questions left by the carry-through (10 December 2026)": 16 rows for The Board's answers (C-01, C-02 with C-32, C-03, C-05, C-06, C-09, C-11, C-17, C-20, C-21 and C-22, C-23, C-26, C-27, C-28, C-30, C-31) and 38 rows for the questions the teams settled by consent. The catalog `log.md` has an entry for 10 December.

## Not applied, and why

- `bss.undecided.service-level-without-service-agreement` (Q-111, W-55): `bss-service-management` proposes retiring it; the source says "reword the code" and gives no new meaning. Left as it is. No contract or tool design cites it now. Needs a reading from The Board or `bss-service-management`: retire, or reword.
- `bss.undecided.confidential-service-use-in-usage-report` narrowing (Q-110): optional, "the steward's choice"; not applied.
- Of the six check codes Q-100 retires: only `bss.declined.vendor-check-result-not-accepted` is cited by nothing. `bss.not-ready.vendor-evidence-not-provided` and `bss.undecided.vendor-evidence-acceptable` are cited by `vendor-security-requirements`; `bss.not-ready.vendor-check-result-not-approved`, `bss.not-found.no-vendor-check-result` (also `recruiting-partner-engagement-support`) and `bss.declined.vendor-check-is-not-a-purchase-decision` (also `data-classification`) by the kept read. Kept, two narrowed (above). Listed, not chosen.
- `bss.undecided.own-tmlu-procedures-not-available`: kept until Governance's contract for Responsibilities & TMLUs exists (Q-051 B). `bss.undecided.own-personal-stake-in-decision`: kept (C-03 A). `bss.undecided.tmlu-commitment-coaching-for-team-without-link`: its source still names the deleted `tmlu-commitment-mediation` (Q-116, parked).
- Journey-stage Proposals that no Board answer or consent covers (not applied): `bss:journey/pricing-advice` stage 5 gap (answered by Go-to-Market 7, no source names the removal); `bss:journey/credit-refund-financial-effect` has no stage for a credit or refund above the limit; `bss:journey/profit-participation-query` stage 3 gap (waits on Q-095's second leg); `bss:journey/consensus-facilitation` stage 3 gap (independence of the facilitator; settled by 7 December 2026 and Coaching & Advice 6, not in this cycle's sources); `bss:journey/unresolved-issue-escalation` outcome ("or settled by the board's answer"; and no hiring exception named); optional `relates_to` edges from `team-usage-reporting` to the three Team budget & profit-share allocation subdomains; the other `pt:`/`tech:` journey stage changes (C-25, C-30 items 1, 3, 4) are in other teams' graphs. `pt-go-to-market`'s role-and-rename Proposal (C-30) and `bss-procurement-advisory`'s optional edge (C-31) stay held.
- Two typed edges from the guidance (`precedes` `vendor-selection-guidance`, `parallel_with` `data-protection-impact-checks`): the Q-067 rule moves edges that order the check, but no source names these; needs `bss-data-management-security`'s agreement.
- Competency questions citing retired codes or removed operations (`bss-emergency-01` apart): lines near 373, 877, 886, 1072, 1214, 1392, 1419, 1428, 1429, 2284, 2912 to 3014 (incl. 3014, `pt.undecided.bundle-licence-advice`) still cite them; flag for retest.

## Still open or to check

- `own-hire-handover-message` was retired on the strength of Q-104 and C-06 A. `bss-team-management` asked that it retire only once the cartographer has drawn the Talent acquisition to Membership & hiring row (not in the Business Support map when I looked) and `record-withdrawal` exists (written by `mgmt-human-resources`). If the row is not drawn, the retirement should be reversed.
- Generated files need regenerating by the main session: `generate_catalog_index.py` (bss specifications index is stale: `consensus-decision-making` gains a scenario, `service-level-definition` 3, `external-training-programme-sourcing` 1, others), `generate_tools.py` (operations removed from `vendor-security-requirements-guidance`), `generate_capability_maps.py` (mode change C-28).
- Events named only in input notes, with no `consumes` entry because no cross-domain contract exists: TMLU procedures for Responsibilities & TMLUs (Governance's contract, W-21), the hire outcomes (Q-104), the board's answer (Q-086), the case notice (C-01), the signed-off vendor result (no event id). A cross-domain contract for the two pricing rows (Q-089) is unwritten.
- The mode reason, `privacy-check-before-pattern-sharing`'s name and the three term links on the new contract are drafts of mine or of the agents, from the sources' examples.
- For The Board: the Q-111 code (retire or reword), and whether C-32's exception should also be shown in the journey `bss:journey/unresolved-issue-escalation`.
