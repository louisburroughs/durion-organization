---
id: mgmt:domain-model/review/open-register/apply/stage2-business-support
status: draft
owner: Business Support Team
---

# Open register apply, stage 2: Business Support steward

Applied for the Business Support Team only (`ontologies/business-support/`), from every `apply/*.md` and the Business Support register's W rows. No generator was run. Source line used: `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`, or the item id in the text where an edge or code row has no source list.

Two notes on the brief:
- `FINAL-SET.md` lists only the 176 T items; it has no row `bss-085` (a W row). The removal rests on the register row bss-085, the notes of `bss-coaching-advice`, and the recorded decision Coaching & Advice 8 (`decisions-steward-survey.md`, line 29: "one case of conflict coaching ... not a capability of its own"). Nothing in `FINAL-SET.md` contradicts it.
- No W row of the Business Support register has the owner "none named (business-support steward)". The W rows addressed to the steward by the notes were applied (bss-007, bss-071 retirements, bss-085, bss-094, bss-114).

| Notes file | Item | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| bss-coaching-advice | bss-085 | Graph | Remove `bss:capability/tmlu-commitment-mediation`, its specification and contract nodes and every edge | Applied: 3 nodes and 9 edges removed (part_of, 2 relates_to, owned_by, 3 governed_by, 2 documented_by). The `governed_by` edges to the two policies, the `tmlu-review precedes disagreement-mediation` edge, the `tmlu-facilitator` role edge and the journey `uses` edges (tmlu-commitment-dispute 3 and 5, unfulfilled-commitment-resolution 3, escalation-support 4) were already on `disagreement-mediation`. Two edge `basis` texts that named the removed ids were reworded |
| bss-coaching-advice | bss-085 | Graph | Journey stages left empty or dangling? | Checked: each of the four stages still uses `disagreement-mediation`; no stage is empty. No `uses` edge had to be dropped |
| bss-coaching-advice | bss-085 | Graph | Product Team edge `tmlu-negotiation precedes` the folded capability | Not mine (Product Team graph). It was removed by the Product Team steward: `validate_graphs.py` is clean |
| bss-coaching-advice | pt-073 | Graph | Product Team edge `tmlu-review precedes deadlock-escalation` | Not mine (Product Team graph) |
| bss-coaching-advice | bss-035 | Graph | New Management node `member-tmlu-record-keeping` | Not mine (Management graph); the node exists. The Business Support side was applied (see mgmt-team-management below) |
| bss-coaching-advice | bss-116 | Error codes | Retire `bss.undecided.walk-shows-member-work` | Applied: row kept, marked retired, replacement `bss.not-permitted.walk-material-withheld`. That row's "Raised by" now names the two walk contracts (was "No contract cites it yet"). Competency question flagged for retest |
| bss-coaching-advice | bss-065 | Error codes | Retire `bss.undecided.tmlu-facilitation-for-team-without-link` | Applied: retired, no replacement. Competency questions flagged for retest |
| bss-coaching-advice | bss-116, bss-065, bss-047 | Domain map | Close parked points (walk, TMLU facilitation, kaizen mode) | Already done / nothing to change: the domain map states "no open questions left from review" and holds none of these points |
| bss-coaching-advice | bss-007 | Other domains' files | Add the suitability-check fact to "Steps already taken" (glossaries) | Applied to the Business Support glossary (wording from the row). The Management glossary is the Management steward's |
| bss-coaching-advice | bss-085 | Other domains' files | Delete the four files; reword references | Applied: capability entry, contract, specification and `tools/operations/tmlu-commitment-mediation.yaml` deleted with `rm`. `tmlu-review` (entry and contract) front-matter sources and the contract's link now name `disagreement-mediation`; `disagreement-mediation` entry and contract wording says the capability was folded and removed; the glossary row "TMLU commitment conflict coaching" says it is folded. Left: the four codes in `errors.md` whose "Raised by" names the deleted contract (see list below), competency questions and review notes (historical) |
| bss-coaching-advice | bss-062 | Other domains' files | Confirm the sender in `what-a-walk-shows-or-a-pattern-shares.md` | Already done: the policy (point 3) states the rule reaches Team & individual coaching from Privacy & data protection; no change |
| bss-coaching-advice | bss-071, bss-084 | Other domains' files | Retirement rows; run `generate_tools.py` | Retirement rows applied (two rows above). `generate_tools.py` is the main session's: stale permissions for the deleted capability are still in `tools/permissions.yaml` and `tools/access-capabilities.yaml` |
| bss-coaching-advice | bss-046 (register W) | Changed section | Reorder stages 3 and 4 of `bss:journey/new-member-onboarding` | Not applied: stage 3 (allocation) already comes before stage 4 (negotiation); carrying the decision needs a new stage "Identification of the member's needs", which no decision names and which renumbers stages and edges |
| bss-coaching-advice | bss-087 (register W) | Changed section | Add the operations Coaching & Advice's decisions need | Not applied: no row names an exact operation beyond those already added |
| bss-data-management-security | pt-074 | Graph | Stage 5 of `person-access-lifecycle`: drop the use of `pt:capability/member-departure-handling` | Applied |
| bss-data-management-security | pt-074 | Graph | Edge `member-departure-handling precedes access-revocation` | Applied (also in pt-management's row, applied once) |
| bss-data-management-security | bss-003 | Graph | Reword the `relates_to` edge of `access-revocation` ("source of leaver signals") | Applied: the edge reads that `joiner-and-leaver-setup` is the one source of the leaver signal and triggers revocation. The edge's target is `mgmt:subdomain/workplace-technology-support`, the only such edge in the graph |
| bss-data-management-security | bss-048 | Graph | No new edge; add citation to the note of `legal-hold-requests triggers legal-hold-handling` | Applied (citation added to the note) |
| bss-data-management-security | bss-102 | Graph | Stage 3 of `contract-request-to-signature`: add the use of `data-classification` before `vendor-security-requirements` | Applied (no stage added or reordered) |
| bss-data-management-security | bss-078 | Graph | None | Already done: nothing to change |
| bss-data-management-security | bss-057 | Graph | Edge `vulnerability-tracking triggers tech:capability/component-advisory-and-withdrawal` | Applied |
| bss-data-management-security | bss-003 | Error codes | Retire `bss.undecided.team-move-signal-not-defined` | Applied: retired, replacement `bss.not-ready.team-move-not-confirmed`. Competency question flagged for retest |
| bss-data-management-security | bss-075 | Error codes | 53 "(new)" codes defined | Already done: no change needed |
| bss-data-management-security | bss-077 | Error codes | `bss.undecided.breach-notice-approval-and-delivery` not retired | Already done: nothing to change. No Business Support file cites it; the Management contract that does is the Management steward's (not retired here) |
| bss-data-management-security | bss-113 | Domain map | Correct the last Decisions-from-review row ("knock-on effects ... not yet carried through") | Not applied: that row is a Decisions-from-review row already added, which the brief says not to change (the notes repeat the same instruction in the same row). The row still states the old position; left for the main session or The Board |
| bss-data-management-security | tech-076 | Domain map | Park the event-forwarding remainder in the Business Support context map's open questions | Not applied: the context map is the cartographer's |
| bss-data-management-security | other rows (pt-074, bss-057 to bss-061, mgmt-073, mgmt-090, tech-052, tech-076, tech-042, tech-047, pt-014, pt-038, pt-056, pt-082, bss-039) | Other domains' files | Files of other teams | Not mine: files of other teams' agents |
| bss-financial-advisory | bss-027 | Graph | Set mode and provider of `mgmt:capability/calculated-allocation-confirmation` | Not mine (Management graph) |
| bss-financial-advisory | bss-054 | Graph | `budget-and-limit-guidance`: mode `ai-led-human-approved`, keep `mode_secondary` | Applied. The two notes (Financial Advisory, Procurement Advisory) word the `mode_reason` differently; the owner's (Procurement Advisory) wording was used |
| bss-financial-advisory | bss-095 | Graph | Edge `profit-participation-calculation relates_to pt:subdomain/team-budget-pl` | Applied (the existing edge to `pt:subdomain/profit-participation-allocation` is kept) |
| bss-financial-advisory | bss-101 | Graph | Management journey `yearly-pay-rate-adjustment` stage 2 `uses budget-planning-advice` | Not mine (Management graph; the register says the Management steward edits). The capability named is only a proposal ("the steward is to confirm") |
| bss-financial-advisory | bss-027 | Error codes | Retire `bss.undecided.management-confirmation-of-calculated-allocations` | Applied: retired, replacements `bss.not-ready.allocation-not-confirmed-by-accounting` and `bss.declined.allocation-not-confirmed-by-accounting`. Competency question flagged for retest |
| bss-financial-advisory | bss-053 | Error codes | `bss.undecided.no-product-results-baseline` stays, drop two users | Applied: kept; "Raised by" now lists the four contracts that still raise it |
| bss-financial-advisory | bss-081 | Error codes | Retire `bss.undecided.profit-participation-of-product-on-funding-envelope` if no other user | Applied: no other user found (only prose naming it as replaced); retired, replacement `bss.not-ready.product-has-no-profit`. Competency question flagged for retest |
| bss-financial-advisory | bss-080 | Error codes | Update "Used by" of the two `declined` codes to the approve operations | Applied (operations named in the "Raised by" column) |
| bss-financial-advisory | bss-010, bss-055, bss-069 | Domain map | State no team-triggered service and no pricing-limit link | Applied: a paragraph under Financial Advisory in `domain-map.md`. The map held no open question on these. The context-map wording fix (bss-069, line 295) is the cartographer's |
| bss-financial-advisory | bss-053, bss-027, bss-080, bss-081 | Domain map | Close open questions / replace old text | Already done: the domain map holds none of these points |
| bss-financial-advisory | bss-054 | Other domains' files | `budget-and-limit-guidance` entry, contract and tool design: propose and approve operations, mode, source line | Already done by the Procurement Advisory agent (tool design has the propose and approve operations and mode `ai-led-human-approved`). Permissions are for `generate_tools.py` |
| bss-financial-advisory | bss-079 | Other domains' files | `tmlu-procedure-guidance.yaml` commands carry approval before effect | Already done (checked by `bss-coaching-advice`) |
| bss-financial-advisory | bss-027, bss-095, bss-101 | Other domains' files | Management and Product Team files | Not mine |
| bss-legal | bss-013 | Graph | New capability `delegated-contract-signing`, its edges, specification and contract nodes, journey stage 7 use | Applied: node (`human-only`, in-house), `part_of`, `owned_by`, role edge, Governance edge, `requires` to `signature-routing` and `signing-authority-register`, `precedes` the customer contract register, journey `uses` at stage 7, `documented_by` x2, `governed_by` x2, two Document nodes. `signature-routing requires signing-authority-register` was not added, as the row says |
| bss-legal | bss-037 | Graph | Edge `contract-ending-and-transfer-support relates_to pt:capability/vendor-data-recovery` | Applied |
| bss-legal | bss-048 | Graph | Citation in the `legal-hold-requests` edge note | Applied (same as the Data Management & Security row) |
| bss-legal | pt-081 | Graph | Remove `ip-recording precedes existing-knowledge-inventory` | Already done: the edge does not exist in the Business Support graph |
| bss-legal | pt-080 | Graph | Product Team journey `existing-product-ontology-build` | Not mine (Product Team graph) |
| bss-legal | bss-013 | Error codes | Define `bss.declined.above-limit-contract-not-signed-in-contract-support` | Applied (new row) |
| bss-legal | bss-076 | Error codes | Define `bss.not-ready.obligation-change-not-approved` and `bss.not-ready.obligation-change-not-in-register`; retire `bss.not-ready.obligation-view-change-not-approved` | Applied (two new rows; the old row retired with both replacements). Two competency questions flagged for retest |
| bss-legal | bss-119 | Error codes | Define `bss.declined.financing-documents-not-drafted-in-contract-support`; retire `bss.undecided.transaction-contract-support-scope` | Applied (new row; old row retired, the sale and spin-off half noted as having no replacement). Competency question flagged for retest |
| bss-legal | bss-122 | Error codes | Define `bss.declined.financing-counsel-instructed-from-finance-investor-relations` if missing | Already done: the row exists |
| bss-legal | none | Domain map | None | Already done: nothing to change |
| bss-legal | bss-096, bss-056, bss-017, bss-037, pt-080, bss-013, bss-119, bss-120 | Other domains' files | Product Team, Management and Governance files | Not mine |
| bss-legal | bss-093 | Other domains' files | Assemble permissions of the new operations | Not mine: `generate_tools.py` is the main session's |
| bss-marketing-analytics-enablement | bss-089 | Graph | None (optional `uses` edges at stage 2 of `method-library-review`) | Already done: the three `uses` edges exist |
| bss-marketing-analytics-enablement | bss-089 | Error codes | Define four `declined` codes for the review marks | Applied (four new rows) |
| bss-marketing-analytics-enablement | mgmt-086 | Error codes | Retire `bss.undecided.management-subdomain-using-analytics-methods` once the cross-domain contract drops it | Applied: the contract's row and open question 1 were closed first (Strategy), then the code retired |
| bss-marketing-analytics-enablement | mgmt-086 | Domain map | Correct any "until decided" text | Already done: the Business Support domain map holds no such text |
| bss-marketing-analytics-enablement | mgmt-086 | Other domains' files | Cross-domain contract `business-analytics-methods-training-to-strategy-analytics-methods-training` | Applied (row removed, open question 1 closed, source line added, the context paragraph corrected) |
| bss-marketing-analytics-enablement | bss-089, pt-048, pt-110 | Other domains' files | `service-catalog*.yaml`; Product Team files | Already done / not mine: no operation receives review marks, no event is written; the Product Team items are theirs |
| bss-people-enablement | bss-030 | Graph | `people-practice-materials-feedback`: `mode: ai-assisted`, in-house, mode reason | Applied (the node had no mode before) |
| bss-people-enablement | bss-033 | Graph | No change | Already done |
| bss-people-enablement | bss-038 | Graph | Management and Technical journeys | Not mine (Management and Technical graphs) |
| bss-people-enablement | bss-041 | Graph | Edge `recruiting-partner-engagement-support requires vendor-security-requirements` | Applied |
| bss-people-enablement | bss-103 | Graph | `external-programme-adoption`: drop stage 1 gap; add the people-practice trainer to stage 2 | Applied (stage 2 read as the purchase stage, as the row says; to be confirmed) |
| bss-people-enablement | bss-032 | Error codes | Define four codes for `training-provider-review` | Applied (four new rows, meanings from the contract's own table) |
| bss-people-enablement | bss-031 | Error codes | `bss.undecided.training-gap-not-defined`: change "Used in" | Applied: kept, now `people-practice-materials-feedback` |
| bss-people-enablement | bss-074 | Error codes | `bss.declined.recruiting-partner-failed-checks` | Already done: row exists |
| bss-people-enablement | bss-041, bss-067 | Domain map | Close "to be named" text; applicant-record subdomain | Already done / not mine: the Business Support map holds no such text; bss-067 is the Management map's |
| bss-people-enablement | bss-038, bss-041, bss-032, bss-084 | Other domains' files | Files of other agents | Already done where in Business Support: the vendor security entry states the recruiting-partner check; `vendor-performance-review-guidance` and `renewal-and-exit-advice` already point to the Training provider review by name. Others not mine |
| bss-procurement-advisory | bss-054 | Graph | `budget-and-limit-guidance` mode | Applied (see Financial Advisory row) |
| bss-procurement-advisory | none | Error codes, Domain map | None | Already done: nothing to change |
| bss-procurement-advisory | bss-054, bss-091 | Other domains' files | Permissions to add and remove | Not mine: assembled by `generate_tools.py` (main session) |
| bss-procurement-advisory | bss-022 | Other domains' files | Product Team context map | Not mine |
| bss-service-management | bss-040 | Graph | `capacity-shortfall-response` stage 4: spend confirmed in `operating-budget-management`, not placing orders | Applied (as the stage's `gap`: a stage has no free-text field other than `gap`) |
| bss-service-management | bss-100 | Graph | `capacity-shortfall-response` stage 5 note; `service-change-or-retirement` stage 2 | Applied (both as `gap` text; no stage renamed or added) |
| bss-service-management | bss-099 | Graph | No change | Already done |
| bss-service-management | bss-016 | Domain map | Close open question on the row to Contract support | Already done: the map holds no such question |
| bss-service-management | pt-022, mgmt-075, bss-040 | Other domains' files | Management graph and context maps; `operating-budget-management` entry | Not mine (Management files and cartographer); the budget capability entry is covered by the stage text above |
| bss-team-management | bss-049 | Graph | `gap` on stage 4 of `team-process-improvement` and stage 3 of `kaizen-gemba-walk` | Applied |
| bss-team-management | bss-040 | Graph | Stage 4 of `capacity-shortfall-response` | Applied (once, see Service Management row) |
| bss-team-management | bss-083 | Graph | None | Already done |
| bss-team-management | bss-073, bss-118, bss-092 | Error codes | None | Already done |
| bss-team-management | bss-118, bss-117 | Domain map | Close "renegotiated TMLU needs consensus" if listed | Already done: the map does not list it |
| bss-team-management | bss-072 | Other domains' files | Remove pointers to `pt.undecided.tmlu-acceptance-procedure` and `pt.undecided.resolution-before-removal` | Applied: `tmlu-procedure-guidance` contract (now says members' TMLUs are agreed by consensus, Coaching & Advice 13), `disagreement-mediation` entry and contract (two places) and tool design. The Product Team codes are still defined in the Product Team's vocabulary; their retirement is the Product Team steward's |
| bss-team-management | bss-114 | Other domains' files | Reword "Unfulfilled TMLU commitment" in the glossary | Applied (wording of Team Management 7) |
| bss-team-management | bss-094 | Other domains' files | Retest competency questions citing old stage numbers or retired codes | Partly applied: 10 questions that cite a retired Business Support code or a `pt.undecided.*` code now carry a "Retest" line. Not applied: the 18 questions that cite Team Management 7 or 14 by stage number (the notes give no list of which stage numbers changed) |
| bss-team-management | bss-049 | Other domains' files | Management graph, `service-performance-review` | Not mine (nothing to reword, per the notes) |
| mgmt-team-management | bss-035 | Graph (Business Support) | `tmlu-establishment-for-new-member` stage 4 `uses mgmt:capability/member-tmlu-record-keeping`; reword the gap | Applied (the Management node exists); the gap now says the record keeping is a candidate not yet agreed |
| pt-customer-experience | pt-056 | Graph (Business Support) | `personal-data-breach-notification` stage 3: replace `support-request-handling` by `customer-breach-notice-delivery` | Applied (the Product Team node exists). The optional `breach-notification precedes` edge was left out, as the row allows |
| pt-product-development | bss-039 | Graph (Business Support) | `retention-and-disposal-cycle` stage 5: `live-product-maintenance` becomes `backup-and-restore-operation` | Applied |
| pt-management | pt-074 | Graph (Business Support) | Same as the Data Management & Security row | Applied once |
| pt-management | pt-125 | Error codes | Product Team codes cited by Business Support files | Applied on the Business Support side: the citations were removed (bss-072 above) |
| pt-product-ontology | pt-081 | Graph | Remove an edge `ip-recording precedes existing-knowledge-inventory` | Already done: no such edge |
| mgmt-risk-compliance | mgmt-099 | Other domains' files | Four Business Support files still use `mgmt.undecided.emergency-closure` | Applied: the wording now states that Enterprise risk closes the emergency (Management domain map, Risk & Compliance 1) in the two entries and two contracts. The code is no longer cited in Business Support files; retiring it is the Management steward's |
| mgmt-finance-investor-relations, mgmt-human-resources, mgmt-shared-operations, mgmt-strategy-governance, pt-finance, pt-go-to-market, pt-product-evolution, tech-* (all) | various | all four sections | Rows for other teams' graphs, vocabularies and maps | Not mine. The Business Support files they mention in passing (for example `bss:role/regulatory-advisor` in Management journeys) need no Business Support change |

## Check results

- `python3 scripts/validate_graphs.py`: clean (4 graphs, 0 errors, 0 warnings).
- `python3 scripts/validate_catalog.py`: 0 errors (all `bss.` codes used by Business Support contracts are defined; 12 new rows added).
- `python3 scripts/validate_tools.py`: no undefined `bss.` code. Errors left in Business Support files:

## Check errors left in Business Support files

1. `ontologies/business-support/tools/operations/kaizen-and-gemba-walk-organization.yaml`: `issue-walk-invitation` is unattended while the capability's primary mode is `ai-assisted` ("an AI-assisted command is never unattended"). The decision (bss-047) keeps the primary mode and adds `ai-autonomous` as secondary for invitations and logistics only; the validator checks the primary mode. Which side changes is a design choice for `bss-coaching-advice`; not changed here.
2. Generated tool files out of date (for `generate_tools.py`, main session): `tools/permissions.yaml` and `tools/access-capabilities.yaml` lack the permissions of the new or changed operations (`delegated-contract-signing`, `analytics-method-library`, `analytics-training-delivery`, `budget-and-limit-guidance`, `expense-advice`, the walk operations and others), still hold the permissions of the deleted `tmlu-commitment-mediation` and of `budget-and-limit-guidance/issue-budget-and-limit-guidance`; `lexicon.yaml` needs regenerating. `generate_catalog_index.py` is also needed (deleted entries are still in the `index.md` files).
3. Not errors, left for later: `errors.md` rows `bss.undecided.earlier-steps-before-tmlu-commitment-coaching`, `bss.undecided.tmlu-commitment-coaching-outcome-told` and `bss.undecided.unfulfilled-commitment-hand-over-content` name the deleted contract in "Raised by" and no remaining contract or tool design uses them (no notes row retires them; `bss.undecided.tmlu-commitment-coaching-for-team-without-link` is still used by `tmlu-review`). Competency questions and review notes that cite the deleted capability, its contract or retired codes were not rewritten (history).
