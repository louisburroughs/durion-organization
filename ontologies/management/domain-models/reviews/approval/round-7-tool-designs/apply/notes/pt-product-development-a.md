# Round 7 apply notes: pt-product-development-a

Files changed: 16 of 17 (imposed-change-assessment.yaml needed no edit). After the edits: 80 operations, 75 proposed and 5 decided; 31 events, 9 proposed and 22 decided.

Decided operations: `architecture-and-framework-selection/request-standards-exception` and `request-standard-change`, `billing-integration-operation/check-integration-status`, `customer-data-loss-handling/record-data-loss`, `imposed-change-assessment/propose-imposed-change-assessment`.

Where a findings row gave new text with double quotes inside it, the YAML uses single quotes inside the double-quoted string (the same words; CHANGES.md, point 3).

## (a) Changes other files need

- **Technical tool design, for information only (no change asked):** `ontologies/technical/tools/operations/contract-compatibility-checking.yaml` emits `tech:event/contract-compatibility-checking/fault-warning-issued` with a longer fact ("... : what is affected and what teams can do; advice only, no team is required to move"). The new consumes entry in `delivery-pipeline-operation.yaml` uses the contract row's name, as findings row 107 gives it: "A warning of a fault in a released version of the contract compatibility check". If the tool check wants the two facts word for word the same, the fix is for `tech-delivery-practices-tooling` to choose; I give no text.
- **Product Team and Management context maps:** `delivery-pipeline-operation/record-pipeline-run` now sends "What the pipeline shows of the mandatory change" to `mgmt:subdomain/shared-services-management` (old `to: "open"`). The source is the capability contract's output row. I did not check that both context maps carry a row for it; for the cartographer.
- **`permissions.yaml` and `access-capabilities.yaml`:** no wrong hand-written description was found for these 17 capabilities. They were searched for stale wording, not read one by one (B38). None of the rows on the team's assembled files in my worklist is in Product Development.
- **Error vocabulary, glossary, graph, lexicon:** nothing needed. No error code was added or removed, and no fact was renamed.

## (b) Stale text in accepted contracts and entries (later work; not changed)

- `pt:catalog/contract/architecture-and-framework-selection`, open question 5: says no contract between domains carries the exception row; `mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions` now does.
- `pt:catalog/contract/customer-integration-building`, Links and open question 3: say no contract between domains is written for the integration-work row; `pt:catalog/contract/customer-onboarding-education-to-product-engineering-integration-work` is.
- `pt:catalog/contract/customer-environment-and-data-migration`, open question 6: the same, for `pt:catalog/contract/customer-onboarding-education-to-devops-data-migration-and-environment`.
- `pt:catalog/contract/feature-implementation` and `pt:catalog/contract/automated-testing`, Links on "contracts, MCP catalog": the contract between domains is written.
- `pt:catalog/contract/accessibility-design`, Links: the same kind of stale line.
- `bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling`, Required row 1: holds "Open: the criteria" with no *Proposed* mark. Under A7 the event `suspected-security-incident-reported` is therefore decided; the row's mark is for Business Support to look at.
- `customer-integration-building.yaml`, header comment: still ends "(contract open question 1)" for reaching the customer's technical people, which Product Development 10 settled. No row gave new text for the comment, so it is left.

## (c) Rows not applied, or applied differently, and why

- **Findings row 107, last part ("The event is decided"):** gives way to B17 and my round 2 consent. `fault-warning-issued` is added as a consumes entry and listed as proposed: the contract marks the event id *Proposed* (pt5-030).
- **Findings header, "Decided events (29)":** I read events narrowly in the review (a row whose timing is *Proposed* still carried a decided fact). Under A5 and A6 as settled, a row that is *Proposed* in its "when it is available" cell or in part of its fact is proposed. Read again, these move to proposed: `report-of-actions-taken` (what else the report contains), `reported-incident` (confirmation and timing), `joint-incident-handling` and `product-team-reached` (how fast), `model-change-notice` (how soon), `catalog-refresh-step-offered` and `release-and-roll-back-tooling-available` (timing cell). Each matches what the emitting side's marks say where the other side has written them.
- **Findings header, decided operation `go-live-readiness-check/propose-go-live`:** read again under A6 (strict). Its input row "The team's own recorded targets" is *Proposed* in part (where the targets are recorded is open), so the operation is proposed. I left `open: false`: no row gives the text for an `open_note`.
- **`pt-management-b:75` on `pt:event/work-planning/planned-work` ("proposed in one part"):** not listed as proposed. The only *Proposed* part of the contract row is its personal-data cell (A5), and an event does not follow the operation that emits it (A7). No file change. If Management's marks list the emits side as proposed, the two sides differ and the point is open.
- **Findings row 93, second part:** `record-pipeline-run` still says in `when_not_to_use` "It sends nothing to Shared services management as evidence of completion", while its output now names Shared services management. Which operation sends the evidence is open; the row gives no text, so the sentence is left.
- **Findings row 33, last part:** whether `request-standards-exception` emits an event is open; nothing added.
- **Findings row 107, last part:** a fault warning for the OpenAPI generation tooling has no contract row or event; open, nothing added.
- **B35, lines kept:** four lines said more than "the flags are unreviewed" (backup-and-restore-operation, customer-environment-and-data-migration, customer-environment-closure, customer-integration-building). I kept the first clause and replaced only the unreviewed part with the agreed sentence. Three other lines were left as they are, because they are not only about review: `incident-response/record-incident-handling` open_note ("... follows the incident record's and is not reviewed"), `on-call-and-operating-procedures` open question 5 (who in the team may see who is on call), and `billing-integration-operation` open question 4 ("the personal-data flags are provisional").
- **A8, the same fact marked two ways in one file:** no flag row was written on my files (`findings/flags-pt-a.md` has no kind 5 or 6 finding), so I changed no flag. For later work: in `customer-integration-building.yaml` "The integration request" is `true` as an input and `false` on the event, and "The built integration" is `true` in three places and `false` in `read-customer-integrations`; in `customer-environment-and-data-migration.yaml` "The migration result" is `true` in three places and `false` in `read-customer-environment-setup`. The contract cells behind them are *Proposed* or open.
- **A3, moving an open point:** no point was moved. Every operation that keeps `open: true` is proposed on another ground as well (a draft code or a *Proposed* term), and its open point is either its own or already stands in the file's `open_questions`.
- **A9:** every unattended operation in the 17 files already has `on_behalf_of: required`. No change.
- **Realization notes (B15):** no row gives new text for my files. The notes describe kinds of tooling and name no vendor or product; left as they are.

## (d) `open` values changed

Set from `true` to `false`:

- `pt:operation/architecture-and-framework-selection/request-standards-exception`: the request travels on the accepted contract between domains `mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions`, Required row "The request for an exception" (round 6). The note now says so.
- `pt:operation/automated-testing/record-test-run`: every point its note names is settled (Delivery Practices & Tooling 6; Architecture & Standards 14; open register 2 confirmation 16; Product Development 7 and 15). The note is kept as the record. The operation stays proposed for its draft code.

Set from `false` to `true` (findings rows 51 and 121):

- `pt:operation/billing-integration-operation/record-service-stop-or-resumption`: contract open question 4.
- `pt:operation/live-product-maintenance/propose-live-product-change`: contract open question 5.
