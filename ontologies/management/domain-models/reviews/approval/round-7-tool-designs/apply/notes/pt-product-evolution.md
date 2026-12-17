# Round 7 apply notes: pt-product-evolution

Files changed: 16 of 20 (`ontologies/product-team/tools/operations/`): authorized-venture-handover, improvement-outcome-review, innovation-capture, innovation-sharing, key-dependency-tracking, local-innovation-trials, new-product-idea-referral, opportunity-assessment, product-continuity-planning, product-handover, product-health-assessment, product-results-reporting, product-retirement-execution, roadmap-prioritization, scope-change-initiation, succession-case-preparation. Not changed: new-venture-proposal, product-business-model-outline, proposed-ontology-drafting, roadmap-item-handoff (no row gives a change on them).

Every kind 2, 3 and 4 row of my findings that gives a text was applied with the row's exact text, and the four kind 5 rows of the flag review that give a fix. No operation or event was added or removed. No value of `open`, `ai_agent`, `on_behalf_of`, a caller or an approval block was changed.

Result: 79 operations, 79 proposed and none decided; 19 event entries, 7 proposed and 12 decided.

## What changed against my findings (the one reading)

My findings held 3 operations decided. Under the one reading all three are proposed:

- `innovation-capture/list-innovations` and `innovation-sharing/record-innovation-outcome-and-adoption-report` (A2): the accepted code `pt.not-found.innovation-not-found` sits on an error row each contract marks *Proposed* (`contracts/innovation-capture.md` and `contracts/innovation-sharing.md`, Error behaviour).
- `opportunity-assessment/approve-opportunity-assessment` (A2 and A6, re-read): it cites `pt.declined.idea-within-existing-product-scope`, whose error row in `contracts/opportunity-assessment.md` is *Proposed* in part ("Open: how it gets there", open question 4). My review read this narrowly. Its preconditions 1 to 3, guarantees 1 to 5, its input and output rows and the code added in this apply are all decided, so only that part of that row stands against it.

The 7 proposed events are those of my findings. The four events my findings held decided on the personal-data cell alone stay decided under A5: `venture-proposal-submitted`, `roadmap-items-handed-off`, `usage-insights-reported`, `scope-change-handed-over`.

## (a) Changes other files need

- **Error vocabulary** (`ontologies/product-team/knowledge-catalog/contracts/errors.md`): none. The four codes added to `errors` lists are already `accepted` there: `pt.not-ready.venture-ip-assignment-not-executed` (hand-over-authorized-venture), `pt.not-permitted.new-product-idea-not-from-innovation` (propose-new-product-idea-referral), `pt.not-ready.opportunity-customer-evidence-missing` (approve-opportunity-assessment), `pt.not-ready.imposed-change-not-assessed` (record-prioritization-proposal).
- **Assembled files** (`permissions.yaml`, `access-capabilities.yaml`): reassemble after this apply. Four personal-data flags changed, so the permission of `product-retirement-execution/propose-retirement-plan` now touches personal data (the other three operations already did). I edited neither file.
- **Hand-written descriptions (B38):** I found no wrong description for a Product Evolution permission or access bundle; I searched them and did not read them all in full. The worklist's seven rows on `permissions.yaml` belong to Go-to-Market (four) and Management (three); none is in my domain.
- **Glossary, graph, context map:** no change needed by my edits.

## (b) Stale or doubtful text met in accepted contracts (later work; not changed)

- `contracts/innovation-capture.md` and `contracts/innovation-sharing.md`, Error behaviour: the row for `pt.not-found.innovation-not-found` is marked *Proposed*, while `contracts/local-innovation-trials.md` carries the same accepted code on a decided row. This mark alone makes two operations proposed.
- `contracts/product-retirement-execution.md`, Inputs, row "The customer contracts to be ended": the personal-data cell is *Proposed* and open, while `contracts/customer-contract-register.md` marks a register entry "yes" (flag review, `flags-pt-c` rows 17 and 18). The tool design now says `true` in both operations; the input note "Open: whether a register entry names a person at the customer." was left, because the cell is still open.
- `contracts/product-handover.md`, Outputs, row "The product handed over": the cell is *Proposed* (open question 7), while guarantees 11 and 12 are decided and say customer personal data may pass once a privacy check is on record. The tool design now says `true`.
- `contracts/product-continuity-planning.md`, Outputs, row "The agreed continuity plan": the cell is *Proposed* (open question 3). The vendor-failure-notice output is now `true`, so the file agrees with itself; the mark stays a proposal.
- Wording a row did not cover, left as it is: `local-innovation-trials.yaml` (input note "... is defined in errors.md") and `new-product-idea-referral.yaml` (open_questions item 2, the same phrase); `product-handover.yaml`, input "The receiving members' on-call duty and production access" ("No context-map row carries it yet"; I did not check the context map for it); `roadmap-prioritization.yaml`, the phrase "a change the team asked Legal about" in one input, one output and one event fact (the event fact mirrors the Business Support side).

## (c) Rows not applied, and why

- **`flags-pt-c:16`, `product-handover`, "The handover material"** (output of propose-product-handover-material, input of hand-over-product): open, as the row says. No decided cell settles it; both stay `false`.
- **`mgmt-strategy-governance-a:165`, `product-results-reported`:** open. No Management tool design consumes the event and no source names the receiving operation. No change on my side; the event is proposed on its own row anyway (marks file).
- **B28:** open. No event was added for the adoption report back or a fault warning; no source names an id. `innovation-sharing/record-innovation-outcome-and-adoption-report` keeps the report as an input.
- **Worklist verdict rows that give no file change:** `mgmt-strategy-governance-b:58` (venture-proposal-submitted), `pt-management-b:76` (roadmap-items-handed-off) and `pt-go-to-market-b:81` (usage-insights-reported) name only a *Proposed* personal-data cell, so under A5 the three entries are decided and not in the marks file. `mgmt-strategy-governance-b:93`, `pt-product-ontology-b:90` and `pt-customer-experience-a:58` agree with my own rows; those events are in the marks file.
- **`innovation-sharing.yaml`, open_questions item 3** ("Verify the subdomain ids ..."): removed, as my findings row allows. I could not run the tool check; I read `ontologies/technical/knowledge-graph/graph.yaml` instead, where `tech:subdomain/generalization-validation` and `tech:subdomain/reusable-frameworks-components` are both nodes. If the check finds otherwise, the item goes back.
- **Worklist rows on the assembled files:** not my domain's permissions; not edited (rule 5).

## (d) `open: true` set to `false`

None. Readings applied:

- **A3:** no open point was moved. Every operation with `open: true` is proposed for another reason as well (a draft code, a *Proposed* term or a *Proposed* row), so moving a point would decide none of them. One point is of the "who else may read" kind and is not yet in its file's `open_questions`: `proposed-ontology-drafting/read-proposed-ontology` (whether Management or Technical Team roles read the proposed ontology). It was left in the note, because the operation stays proposed on its output row "The proposed ontology", *Proposed* in part: later work.
- **A4:** no `open_note` names only settled points.
- **A8:** four flags set to `true`, each on the flag review's row: `product-continuity-planning/record-vendor-failure-notice` (output); `product-handover/hand-over-product` (output "The product handed over"); `product-retirement-execution/propose-retirement-plan` and `issue-customer-retirement-notice` (input "The customer contracts to be ended"). Each rests on a contract cell that is still open or *Proposed*, so each stays a proposal.
- **A9:** every operation with `ai_agent: unattended` in the 20 files already has `on_behalf_of: required`. No change.
- **B35:** the line was replaced in all 16 files my consent named. The clause that says what the flags assume, or why they are set, was kept as a sentence, then the B35 text in full. Two lead-ins were reworded so they stay true after the flag changes: `product-handover.yaml` (adds "and so is the product handed over", citing contract guarantee 12 and open question 7) and `product-retirement-execution.yaml` ("One output is personal data ..." became a list of the four facts the file marks).

Decided events (12): `venture-proposal-submitted`, `venture-decision-returned`, `proposed-product-pricing-advice-requested`, `cover-arranged`, `product-returned-to-team`, `retirement-steps-done`, `roadmap-items-handed-off`, `usage-insights-reported`, `r-d-fund-committed`, `strategic-themes-published`, `compliant-alternatives-given`, `scope-change-handed-over`.

Not checked by me: no script was run, so the YAML was checked by reading each edited passage only. The 12 decided events rest on my review's reading of their contract rows; I did not read those contracts again in this apply.
