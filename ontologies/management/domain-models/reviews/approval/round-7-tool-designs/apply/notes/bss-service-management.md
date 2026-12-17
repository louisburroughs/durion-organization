# Round 7 apply notes: bss-service-management

Files changed: 8 of 9 (`service-level-performance-reporting.yaml` needed no change). Operations: 26 (25 proposed, 1 decided). Own event entries: 8, all decided (A7): `limits-set`, `published-limits`, `service-agreement-changed`, `service-agreement-made`, and `usage-report` four times, each on its own accepted contract between domains in a row not marked *Proposed*.

All 14 "other findings" rows of `findings/bss-service-management.md` that touch my own files were applied with the row's exact text. The worklist carries no row by another reviewer on my nine files.

## (a) Changes other files need

**`ontologies/business-support/tools/permissions.yaml`** (hand-written descriptions; B38):

- `bss:permission/service-catalog-publication/read-service-catalog`: "which Business Support services exist and how to ask for each" -> "which Business Support and Technical Team services are listed and how to ask for each" (contract `service-catalog-publication`, guarantee 9; Shared Operations 10).
- `bss:permission/service-usage-recording/record-service-usage`: "Lets the holder record a team's recorded service request as service usage, by rule;" -> "Lets the holder record a team's recorded service request, a delivered screening or a count of deal requests as service usage, by rule;" (contract `service-usage-recording`, guarantees 7 and 9).
- `bss:permission/team-usage-reporting/read-usage-report`: "a team reads its own, and the Service demand analyst reads the reports it has issued." -> "a team reads its own or another team's, and the Service demand analyst reads the reports issued." (contract `team-usage-reporting`, guarantee 2; Team Management other 17).

**`ontologies/business-support/tools/access-capabilities.yaml`** (B30; People Enablement 6):

- `bss:access/satisfaction-result-reading`, description: "Reading the reported satisfaction result for a service, to review the catalog and service levels or the people-practice materials. The People-practice trainer's reading rests on the journey map only; no context-map row carries the result to People Enablement." -> "Reading the reported satisfaction result for a service, to review the catalog and service levels."
- Same bundle, roles: remove `bss:role/people-practice-trainer`. It is not a caller of `read-satisfaction-result` in the operations file, so the file gives no source for it. I did not edit the assembled file; whether reassembly drops the role on a bundle marked `described: true` I could not check.

The other rows in the worklist's "assembled files" section (Legal, Marketing & Analytics Enablement, Team Management) are not in the Service Management domain; their own agents note them.

**Business Support domain map, open questions (B12; not written by me):** the Business Support contract `delegated-limits-publication` (open question 5) says no limit has a value; the Management contract `governance-to-service-catalog-service-levels-delegated-limits` (Exposed, row 1) says the limits have draft values (P-31). Whether a limit in relative form may be published now is settled by neither. Needs agreement from `mgmt-strategy-governance`. It changes no journey stage, capability owner or specification outcome.

No change is needed to an error vocabulary, a glossary, a graph or a context map.

## (b) Stale text in accepted contracts and entries (later work; not changed)

- `contracts/demand-and-capacity-planning.md`, Inputs row 1 and open question 5: still say it is open whether a usage record names the person who asked. Q-110 settled it (contract `service-usage-recording`, guarantee 8).
- `contracts/delegated-limits-publication.md`, open question 5: "no limit has a value" against P-02 and P-05 (relative form now, a dollar figure at the first operating budget), and against the Management contract above (B12).
- `contracts/service-request-intake.md`: the Outputs table has one row, "The routed service request"; the tool design's three outputs to Coaching & Advice ("Request for consensus facilitation", "Request for conflict coaching", "Request for individual coaching") are not rows of it. Which side changes is not in the record; `hand-over-service-request` stays proposed.
- `contracts/service-level-definition.md`, Links: calls the contract between domains `service-catalog-service-levels-to-purchasing-outside-services-service-catalog` "draft"; round 6 accepted every contract.
- `contracts/service-level-definition.md`, the line under Error behaviour: `bss.undecided.service-level-without-service-agreement` "is to be retired". I did not check its status in `errors.md`.

## (c) Rows not applied, and why

- `bss:access/satisfaction-result-reading` (findings row, B30): an assembled file; the fix is in (a).
- The three `permissions.yaml` description rows of my findings: an assembled file; the fixes are in (a).
- "Point for the team's consent" (B12): no file change; parked, see (a).
- A3 on operations that stay proposed: where an `open_note` names a point that is not the operation's own (for example `propose-catalog-change`, `read-performance-report`, `read-service-usage`, `read-satisfaction-result`, `read-service-catalog`), I left `open: true` and the note as they are. Each rests on a draft code or a *Proposed* row as well, so moving the point would not make it decided.
- A4: no `open_note` in my files names only settled points. None was changed on that ground.
- A6, second reading: I read no row narrowly in the review. `read-service-levels` was read again: guarantees 1, 4 and 5 are decided terms, its one code is accepted, and the Outputs row "The published service levels" is not marked *Proposed* (it carries an "Open" on further readers only, contract open question 6).
- A9: every operation with `ai_agent: unattended` in my nine files already has `on_behalf_of: required`. Nothing to fix.
- A8: the flag review wrote no row on my files; no flag changed.

Two edits beyond my findings rows, both under B35 in `service-satisfaction-measurement.yaml` (the open point is kept, only the reason is reworded):

- `open_questions`, item 3: "The satisfaction answer is flagged as personal data on a cautious reading; Privacy & data protection has not reviewed the flags (contract open question 5)." -> "The satisfaction answer is flagged as personal data on a cautious reading. No decision settles this flag; the round 7 review left it a proposal (contract open question 5)."
- `publish-satisfaction-result`, `open_note`, last clause: "the result is written as holding no personal data until Privacy & data protection has reviewed it." -> "the result is written as holding no personal data. No decision settles this flag; the round 7 review left it a proposal."

To check: the contract's Inputs row for the satisfaction answer says "yes: flagged" and is not marked *Proposed*, while its open question 5 leaves the point open. If the cell counts as decided, the first B35 sentence overstates the doubt for the answer; the flag value (`true`) is right either way.

## (d) `open: true` set to `false`

- `bss:operation/service-level-definition/read-service-levels` (A3, the middle reading; `CONSENT.md`, Round 2 outcome, A3-M; confirmed by The Board, 16 December 2026). Contract open question 6 (whether Management and Technical Team roles read the levels) is not the operation's own point. It moved to the file's `open_questions` as a new last item, and the `open_note` was deleted. The operation is decided on guarantees 1, 4 and 5.

No other `open` value changed.
